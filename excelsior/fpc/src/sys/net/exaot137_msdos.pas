unit ExAot137_MSDOS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/MSDOS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init137(var Image: TCodeModule);
procedure Run137(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init137(var Image: TCodeModule);
  const DataBytes: array[0..583] of Byte = (
    77,83,68,79,83,0,0,0,152,2,0,0,172,2,0,0,176,2,0,0,183,2,0,0,190,2,0,0,197,2,0,0,
    204,2,0,0,233,2,0,0,240,2,0,0,241,2,0,0,248,2,0,0,255,2,0,0,0,3,0,0,77,83,68,79,
    83,0,0,0,0,0,0,0,46,46,0,0,46,0,0,0,46,46,0,0,46,46,0,0,46,0,0,0,0,0,0,0,
    46,46,0,0,46,0,0,0,46,46,0,0,46,0,0,0,0,0,0,0,77,83,68,79,83,0,0,0,77,83,68,79,
    83,32,101,114,114,111,114,32,37,100,0,0,117,115,97,103,101,58,32,109,115,100,111,115,46,49,51,55,46,112,97,115,
    32,91,45,119,124,45,99,93,32,100,101,118,105,99,101,32,112,97,116,104,32,108,111,99,97,108,102,105,108,101,32,79,
    82,32,91,45,109,124,45,100,93,32,100,101,118,105,99,101,32,112,97,116,104,0,0,0,114,119,0,0,114,0,0,0,
    0,0,0,0,114,0,0,0,119,0,0,0,77,83,68,79,83,32,79,75,0,0,0,0,77,83,68,79,83,32,37,100,
    32,98,121,116,101,115,0,0,24,38,0,0,40,1,0,0,123,1,0,0,27,2,0,0,118,2,0,0,215,2,0,0,
    16,3,0,0,27,3,0,0,35,3,0,0,41,3,0,0,67,3,0,0,76,3,0,0,137,3,0,0,198,3,0,0,
    7,4,0,0,84,4,0,0,199,4,0,0,159,5,0,0,222,5,0,0,142,6,0,0,174,6,0,0,6,7,0,0,
    168,7,0,0,68,8,0,0,120,8,0,0,34,9,0,0,107,9,0,0,175,9,0,0,34,10,0,0,165,11,0,0,
    172,12,0,0,133,13,0,0,31,14,0,0,137,14,0,0,30,15,0,0,95,15,0,0,251,15,0,0,18,16,0,0,
    36,16,0,0,150,16,0,0,158,16,0,0,158,18,0,0,223,18,0,0,242,19,0,0,94,20,0,0,119,20,0,0,
    214,21,0,0,227,22,0,0,190,22,0,0,107,24,0,0,192,24,0,0,111,25,0,0,172,25,0,0,178,25,0,0,
    65,26,0,0,245,25,0,0,24,26,0,0,38,26,0,0,56,28,0,0,64,28,0,0,71,28,0,0,113,28,0,0,
    50,29,0,0,187,28,0,0,17,29,0,0,27,29,0,0,115,32,0,0,221,32,0,0,229,32,0,0,108,33,0,0,
    115,33,0,0,89,34,0,0,53,34,0,0,76,34,0,0,7,0,0,0,4,0,0,0,5,0,0,0,4,0,0,0,
    4,0,0,0,27,0,0,0);

  begin with Image do begin
    Name := 'MSDOS'; Path := Name+'.pas';
    Pool := 66; Procs := 74; Code := Procs;
    Multi := 3; Extra := 35;
    Globals := 26; SetLength(Imports,14);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 43;
    Imports[2].Target := 35;
    Imports[3].Target := 46;
    Imports[4].Target := 34;
    Imports[5].Target := 55;
    Imports[6].Target := 56;
    Imports[7].Target := 51;
    Imports[8].Target := 58;
    Imports[9].Target := 50;
    Imports[10].Target := 0;
    Imports[11].Target := 32;
    Imports[12].Target := 45;
    Imports[13].Target := 36;
  end end;

procedure Run137(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B296, B328, B338, B360, B371, B378;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      296: goto B296;
      328: goto B328;
      338: goto B338;
      360: goto B360;
      371: goto B371;
      378: goto B378;
    else D.Trap('invalid continuation') end;
  B296:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(7),2);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+18)] := 1;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (1));
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Global(6)];
    v13 := Ord(v12 = 2147483520);
    if v13=0 then begin D.Step(338); goto B338 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    begin D.Step(360); goto B360 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+3)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+3)] := v11;
    begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 371;
    D.Invoke(D.Target(4),11);
    Exit;
  B371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (13));
    D.ResultWord(v2);
    PC := 378;
    D.Invoke(D.Target(4),18);
    Exit;
  B378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B379, B393, B400, B408, B416, B424, B435, B444, B446, B455, B461, B464, B537;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43: LongInt;
  begin
    case PC of
      379: goto B379;
      393: goto B393;
      400: goto B400;
      408: goto B408;
      416: goto B416;
      424: goto B424;
      435: goto B435;
      444: goto B444;
      446: goto B446;
      455: goto B455;
      461: goto B461;
      464: goto B464;
      537: goto B537;
    else D.Trap('invalid continuation') end;
  B379:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(446); goto B446 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(435); goto B435 end else begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(435); goto B435 end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(435); goto B435 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(435); goto B435 end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+18);
    Inc(D.Words[D.Check(v5)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(393); goto B393 end else begin D.Step(444); goto B444 end;
  B444:
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(446); goto B446 end;
  B446:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    PC := 455;
    D.Invoke(D.Target(4),28);
    Exit;
  B455:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(464); goto B464 end else begin D.Step(461); goto B461 end;
  B461:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+20)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Check(Int64(v12)+24)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    D.Words[D.Check(Int64(v16)+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    D.Words[D.Check(Int64(v20)+6)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := D.Words[D.Check(Int64(v25)+7)];
    D.Words[D.Check(Int64(v24)+22)] := v26;
    v27 := D.Words[D.Check(D.Frame^+6)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(D.Frame^+5)];
    v30 := D.Words[D.Check(Int64(v29)+4)];
    D.Words[D.Check(Int64(v28)+21)] := v30;
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(Int64(v31)+0)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := D.Words[D.Check(Int64(v33)+6)];
    D.Words[D.Check(Int64(v32)+19)] := v34;
    v35 := D.Words[D.Check(D.Frame^+6)];
    v36 := D.Words[D.Check(Int64(v35)+0)];
    if v36=$7FFFFF80 then D.Trap('NIL');
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := D.Words[D.Check(Int64(v37)+3)];
    D.Words[D.Check(Int64(v36)+23)] := v38;
    v39 := D.Words[D.Check(D.Frame^+6)];
    v40 := D.Words[D.Check(Int64(v39)+0)];
    if v40=$7FFFFF80 then D.Trap('NIL');
    v41 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v40)+8)] := v41;
    v42 := D.Words[D.Check(D.Frame^+6)];
    v43 := D.Words[D.Check(Int64(v42)+0)];
    D.ResultWord(v43);
    PC := 537;
    D.Enter(1,D.Frame^);
    Exit;
  B537:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B539, B549, B558, B567, B573, B578, B582, B587, B591, B607, B629;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      539: goto B539;
      549: goto B549;
      558: goto B558;
      567: goto B567;
      573: goto B573;
      578: goto B578;
      582: goto B582;
      587: goto B587;
      591: goto B591;
      607: goto B607;
      629: goto B629;
    else D.Trap('invalid continuation') end;
  B539:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(573); goto B573 end else begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(567); goto B567 end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(573); goto B573 end;
  B567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+1)] := 0;
    begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(582); goto B582 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Global(6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(6)] := v2;
    begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(591); goto B591 end else begin D.Step(587); goto B587 end;
  B587:
    D.Words[D.Global(6)] := 2147483520;
    begin D.Step(607); goto B607 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.ExternalWord(D.Target(4),9);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(25);
    PC := 629;
    D.Invoke(D.Target(4),29);
    Exit;
  B629:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B630, B644, B649, B652, B655, B661, B664, B672, B677, B684, B688, B695, B702, B709, B716, B722, B726;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      630: goto B630;
      644: goto B644;
      649: goto B649;
      652: goto B652;
      655: goto B655;
      661: goto B661;
      664: goto B664;
      672: goto B672;
      677: goto B677;
      684: goto B684;
      688: goto B688;
      695: goto B695;
      702: goto B702;
      709: goto B709;
      716: goto B716;
      722: goto B722;
      726: goto B726;
    else D.Trap('invalid continuation') end;
  B630:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.ResultWord(0); begin D.Step(649); goto B649 end end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(655); goto B655 end else begin D.Step(652); goto B652 end;
  B652:
    D.Trap('TRAP 72');
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(722); goto B722 end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B664:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(677); goto B677 end else begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 64;
    D.ReturnFrame();
    Exit;
  B677:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+23)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+24)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B722:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B726:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B727, B742, B745, B752, B753, B760, B767, B768, B769, B773;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      727: goto B727;
      742: goto B742;
      745: goto B745;
      752: goto B752;
      753: goto B753;
      760: goto B760;
      767: goto B767;
      768: goto B768;
      769: goto B769;
      773: goto B773;
    else D.Trap('invalid continuation') end;
  B727:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord((v5>=0) and (v5<=5));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(769); goto B769 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    begin D.Step(773); goto B773 end;
  B752:
    D.ReturnFrame();
    Exit;
  B753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+22)] := v2;
    begin D.Step(773); goto B773 end;
  B760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+22)] := v2;
    begin D.Step(773); goto B773 end;
  B767:
    D.ReturnFrame();
    Exit;
  B768:
    D.ReturnFrame();
    Exit;
  B769:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+19)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B784;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      784: goto B784;
    else D.Trap('invalid continuation') end;
  B784:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+15;
    D.ForwardWords(v3,v4,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B795;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      795: goto B795;
    else D.Trap('invalid continuation') end;
  B795:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+24)];
    v4 := v3 and (2);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B803;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      803: goto B803;
    else D.Trap('invalid continuation') end;
  B803:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+19)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B809, B821, B823, B827, B833;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      809: goto B809;
      821: goto B821;
      823: goto B823;
      827: goto B827;
      833: goto B833;
    else D.Trap('invalid continuation') end;
  B809:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (13));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 821;
    D.Invoke(D.Target(4),21);
    Exit;
  B821:
    v1 := D.Argument();
    if v1=0 then begin D.Step(827); goto B827 end else begin D.Step(823); goto B823 end;
  B823:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(833); goto B833 end;
  B827:
    D.Words[D.Check(D.Frame^+6)] := -2147483135;
    begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B835, B843;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      835: goto B835;
      843: goto B843;
    else D.Trap('invalid continuation') end;
  B835:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    D.ResultWord(v3);
    PC := 843;
    D.Invoke(D.Target(4),20);
    Exit;
  B843:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B844, B849, B857, B858, B864, B870, B874, B882, B888, B892, B900, B903;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      844: goto B844;
      849: goto B849;
      857: goto B857;
      858: goto B858;
      864: goto B864;
      870: goto B870;
      874: goto B874;
      882: goto B882;
      888: goto B888;
      892: goto B892;
      900: goto B900;
      903: goto B903;
    else D.Trap('invalid continuation') end;
  B844:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(858); goto B858 end else begin D.Step(849); goto B849 end;
  B849:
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
    PC := 857;
    D.Invoke(D.Target(5),20);
    Exit;
  B857:
    D.ReturnFrame();
    Exit;
  B858:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 864;
    D.Invoke(D.Target(1),16);
    Exit;
  B864:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(874); goto B874 end else begin D.Step(870); goto B870 end;
  B870:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B874:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 882;
    D.Invoke(D.Target(1),32);
    Exit;
  B882:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(892); goto B892 end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B892:
    v1 := D.ExternalWord(D.Target(1),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(903); goto B903 end else begin D.Step(900); goto B900 end;
  B900:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B903:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B905, B910, B918, B919, B925, B931, B935, B943, B949, B953, B961, B964;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      905: goto B905;
      910: goto B910;
      918: goto B918;
      919: goto B919;
      925: goto B925;
      931: goto B931;
      935: goto B935;
      943: goto B943;
      949: goto B949;
      953: goto B953;
      961: goto B961;
      964: goto B964;
    else D.Trap('invalid continuation') end;
  B905:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(919); goto B919 end else begin D.Step(910); goto B910 end;
  B910:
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
    PC := 918;
    D.Invoke(D.Target(5),21);
    Exit;
  B918:
    D.ReturnFrame();
    Exit;
  B919:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 925;
    D.Invoke(D.Target(1),16);
    Exit;
  B925:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(935); goto B935 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B935:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 943;
    D.Invoke(D.Target(1),33);
    Exit;
  B943:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(953); goto B953 end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B953:
    v1 := D.ExternalWord(D.Target(1),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(964); goto B964 end else begin D.Step(961); goto B961 end;
  B961:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B964:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B966, B992, B1000, B1003, B1030;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      966: goto B966;
      992: goto B992;
      1000: goto B1000;
      1003: goto B1003;
      1030: goto B1030;
    else D.Trap('invalid continuation') end;
  B966:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) * (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.ExternalWord(D.Target(4),9);
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Check(Int64(v8)+17);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) + (3));
    v12 := SarLongInt(v11,2 and 31);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 992;
    D.Invoke(D.Target(4),28);
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1003); goto B1003 end else begin D.Step(1000); goto B1000 end;
  B1000:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(Int64(v1)+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+17)];
    v14 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(v14);
    PC := 1030;
    D.Enter(11,D.Frame^);
    Exit;
  B1030:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1031, B1041, B1043, B1069, B1100, B1104, B1106;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1031: goto B1031;
      1041: goto B1041;
      1043: goto B1043;
      1069: goto B1069;
      1100: goto B1100;
      1104: goto B1104;
      1106: goto B1106;
    else D.Trap('invalid continuation') end;
  B1031:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1043); goto B1043 end else begin D.Step(1041); goto B1041 end;
  B1041:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) * (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+17)];
    v15 := D.Check(D.Frame^+5);
    D.ResultWord(v7);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(0);
    D.ResultWord(v15);
    PC := 1069;
    D.Enter(12,D.Frame^);
    Exit;
  B1069:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) * (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+10)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+4)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) * (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+17)];
    v19 := D.Check(D.Frame^+5);
    D.ResultWord(v8);
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(0);
    D.ResultWord(v19);
    PC := 1100;
    D.Enter(12,D.Frame^);
    Exit;
  B1100:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=0 then begin D.Step(1106); goto B1106 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1108, B1117, B1122, B1125, B1128, B1134, B1177, B1181, B1187;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1108: goto B1108;
      1117: goto B1117;
      1122: goto B1122;
      1125: goto B1125;
      1128: goto B1128;
      1134: goto B1134;
      1177: goto B1177;
      1181: goto B1181;
      1187: goto B1187;
    else D.Trap('invalid continuation') end;
  B1108:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1122); goto B1122 end end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 <= v3);
    D.ResultWord(v4);
    begin D.Step(1122); goto B1122 end;
  B1122:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1125); goto B1125 end;
  B1125:
    D.Trap('TRAP 72');
    Exit;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=0 then begin D.Step(1187); goto B1187 end else begin D.Step(1134); goto B1134 end;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+17)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>16777215) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+17)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>16777215) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v9,v11)];
    v13 := LongInt(Cardinal(v12) shl (8 and 31));
    v14 := LongInt(Int64(v7) + (v13));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := v15 and (1);
    if v16=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,4 and 31);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (4095);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>16777215) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+17)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    if (v10<0) or (v10>16777215) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v8,v10)];
    v12 := LongInt(Cardinal(v11) shl (8 and 31));
    v13 := LongInt(Int64(v6) + (v12));
    D.ResultWord(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1223, B1234, B1240, B1244, B1249, B1254, B1257, B1260, B1265, B1268, B1271, B1274, B1280, B1291, B1344, B1399;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1223: goto B1223;
      1234: goto B1234;
      1240: goto B1240;
      1244: goto B1244;
      1249: goto B1249;
      1254: goto B1254;
      1257: goto B1257;
      1260: goto B1260;
      1265: goto B1265;
      1268: goto B1268;
      1271: goto B1271;
      1274: goto B1274;
      1280: goto B1280;
      1291: goto B1291;
      1344: goto B1344;
      1399: goto B1399;
    else D.Trap('invalid continuation') end;
  B1223:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+16)];
    if v5=0 then begin D.Step(1240); goto B1240 end else begin D.Step(1234); goto B1234 end;
  B1234:
    D.Words[D.Check(D.Frame^+8)] := 4095;
    begin D.Step(1244); goto B1244 end;
  B1240:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(2 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1254); goto B1254 end end else begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 <= v3);
    D.ResultWord(v4);
    begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1257); goto B1257 end;
  B1257:
    D.Trap('TRAP 72');
    Exit;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1268); goto B1268 end end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1268); goto B1268 end;
  B1268:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1271); goto B1271 end;
  B1271:
    D.Trap('TRAP 72');
    Exit;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1280); goto B1280 end;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (1);
    if v5=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>16777215) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+17)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>16777215) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := v7 and (15);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := v9 and (15);
    v11 := LongInt(Cardinal(v10) shl (4 and 31));
    v12 := LongInt(Int64(v8) + (v11));
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+17)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := LongInt(Int64(v15) + (1));
    if (v16<0) or (v16>16777215) then D.Trap('range');
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := SarLongInt(v17,4 and 31);
    D.Bytes[D.ByteIndex(v14,v16)] := Byte(v18);
    D.ReturnFrame();
    Exit;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>16777215) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (255);
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+17)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>16777215) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+17)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (1));
    if (v13<0) or (v13>16777215) then D.Trap('range');
    v14 := D.Bytes[D.ByteIndex(v11,v13)];
    v15 := v14 and (240);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := SarLongInt(v16,8 and 31);
    v18 := v15 or (v17);
    D.Bytes[D.ByteIndex(v7,v9)] := Byte(v18);
    D.ReturnFrame();
    Exit;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>16777215) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (255);
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+17)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>16777215) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := SarLongInt(v12,8 and 31);
    D.Bytes[D.ByteIndex(v9,v11)] := Byte(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1439, B1450, B1456, B1460, B1465, B1472, B1475, B1481, B1490, B1493, B1495, B1501;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1439: goto B1439;
      1450: goto B1450;
      1456: goto B1456;
      1460: goto B1460;
      1465: goto B1465;
      1472: goto B1472;
      1475: goto B1475;
      1481: goto B1481;
      1490: goto B1490;
      1493: goto B1493;
      1495: goto B1495;
      1501: goto B1501;
    else D.Trap('invalid continuation') end;
  B1439:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+16)];
    if v5=0 then begin D.Step(1456); goto B1456 end else begin D.Step(1450); goto B1450 end;
  B1450:
    D.Words[D.Check(D.Frame^+8)] := 4095;
    begin D.Step(1460); goto B1460 end;
  B1456:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1475;
    D.Enter(15,D.Frame^);
    Exit;
  B1475:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1481;
    D.Enter(16,D.Frame^);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+19)] := 1;
    begin D.Step(1460); goto B1460 end;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1493); goto B1493 end;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1495;
    D.Enter(14,D.Frame^);
    Exit;
  B1495:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+19)] := 0;
    begin D.Step(1501); goto B1501 end;
  B1501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1502, B1510, B1513, B1521, B1534, B1537, B1540, B1543, B1552, B1557, B1559, B1561, B1564, B1567, B1572, B1577, B1582, B1587, B1594, B1599, B1601, B1605, B1611, B1618, B1620, B1627, B1630, B1636, B1643, B1647, B1649, B1656, B1660, B1671, B1676;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1502: goto B1502;
      1510: goto B1510;
      1513: goto B1513;
      1521: goto B1521;
      1534: goto B1534;
      1537: goto B1537;
      1540: goto B1540;
      1543: goto B1543;
      1552: goto B1552;
      1557: goto B1557;
      1559: goto B1559;
      1561: goto B1561;
      1564: goto B1564;
      1567: goto B1567;
      1572: goto B1572;
      1577: goto B1577;
      1582: goto B1582;
      1587: goto B1587;
      1594: goto B1594;
      1599: goto B1599;
      1601: goto B1601;
      1605: goto B1605;
      1611: goto B1611;
      1618: goto B1618;
      1620: goto B1620;
      1627: goto B1627;
      1630: goto B1630;
      1636: goto B1636;
      1643: goto B1643;
      1647: goto B1647;
      1649: goto B1649;
      1656: goto B1656;
      1660: goto B1660;
      1671: goto B1671;
      1676: goto B1676;
    else D.Trap('invalid continuation') end;
  B1502:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1510); goto B1510 end;
  B1510:
    D.Trap('TRAP 72');
    Exit;
  B1513:
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(9)];
    if v2=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1521); goto B1521 end;
  B1521:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 2);
    if v3=0 then begin D.Step(1552); goto B1552 end else begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1537;
    D.Enter(15,D.Frame^);
    Exit;
  B1537:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1534); goto B1534 end else begin D.Step(1552); goto B1552 end;
  B1552:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1557); goto B1557 end;
  B1557:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1559:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1564;
    D.Enter(15,D.Frame^);
    Exit;
  B1564:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1577); goto B1577 end else begin D.Step(1572); goto B1572 end;
  B1572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1582); goto B1582 end;
  B1577:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1582;
    D.Enter(16,D.Frame^);
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1599); goto B1599 end end else begin D.Step(1594); goto B1594 end;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(1599); goto B1599 end;
  B1599:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1605); goto B1605 end;
  B1605:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=0 then begin D.Step(1620); goto B1620 end else begin D.Step(1611); goto B1611 end;
  B1611:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4095);
    PC := 1618;
    D.Enter(16,D.Frame^);
    Exit;
  B1618:
    begin D.Step(1627); goto B1627 end;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(65535);
    PC := 1627;
    D.Enter(16,D.Frame^);
    Exit;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1636); goto B1636 end else begin D.Step(1630); goto B1630 end;
  B1630:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1636;
    D.Enter(16,D.Frame^);
    Exit;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+19)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 1643;
    D.Enter(14,D.Frame^);
    Exit;
  B1643:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1647); goto B1647 end;
  B1647:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1649:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+19)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1660); goto B1660 end;
  B1660:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1671;
    D.Enter(17,D.Frame^);
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+19)] := v2;
    begin D.Step(1676); goto B1676 end;
  B1676:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1678, B1685, B1688, B1691, B1694, B1704;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1678: goto B1678;
      1685: goto B1685;
      1688: goto B1688;
      1691: goto B1691;
      1694: goto B1694;
      1704: goto B1704;
    else D.Trap('invalid continuation') end;
  B1678:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1685); goto B1685 end;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1688;
    D.Enter(15,D.Frame^);
    Exit;
  B1688:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1694); goto B1694 end else begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1694); goto B1694 end;
  B1694:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1685); goto B1685 end else begin D.Step(1704); goto B1704 end;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v1) * (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1710, B1721, B1727, B1731, B1736, B1741, B1744, B1746, B1749, B1776, B1780, B1782, B1793, B1796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1710: goto B1710;
      1721: goto B1721;
      1727: goto B1727;
      1731: goto B1731;
      1736: goto B1736;
      1741: goto B1741;
      1744: goto B1744;
      1746: goto B1746;
      1749: goto B1749;
      1776: goto B1776;
      1780: goto B1780;
      1782: goto B1782;
      1793: goto B1793;
      1796: goto B1796;
    else D.Trap('invalid continuation') end;
  B1710:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1721); goto B1721 end;
  B1721:
    D.Words[D.Check(D.Frame^+11)] := 4095;
    begin D.Step(1731); goto B1731 end;
  B1727:
    D.Words[D.Check(D.Frame^+11)] := 65535;
    begin D.Step(1731); goto B1731 end;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1736); goto B1736 end;
  B1736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1744); goto B1744 end end else begin D.Step(1741); goto B1741 end;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(1744); goto B1744 end;
  B1744:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1749); goto B1749 end else begin D.Step(1746); goto B1746 end;
  B1746:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B1749:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+14)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := LongInt(Int64(v12) * (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 1776;
    D.Enter(11,D.Frame^);
    Exit;
  B1776:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1780); goto B1780 end;
  B1780:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1793;
    D.Enter(15,D.Frame^);
    Exit;
  B1793:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1731); goto B1731 end;
  B1796:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1798, B1807, B1824, B1826, B1831, B1838, B1848, B1862, B1869, B1875, B1885, B1892, B1897, B1903, B1909, B1911, B1912, B1918, B1923, B1928, B1935, B1949, B1959;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1798: goto B1798;
      1807: goto B1807;
      1824: goto B1824;
      1826: goto B1826;
      1831: goto B1831;
      1838: goto B1838;
      1848: goto B1848;
      1862: goto B1862;
      1869: goto B1869;
      1875: goto B1875;
      1885: goto B1885;
      1892: goto B1892;
      1897: goto B1897;
      1903: goto B1903;
      1909: goto B1909;
      1911: goto B1911;
      1912: goto B1912;
      1918: goto B1918;
      1923: goto B1923;
      1928: goto B1928;
      1935: goto B1935;
      1949: goto B1949;
      1959: goto B1959;
    else D.Trap('invalid continuation') end;
  B1798:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 10;
    begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1807); goto B1807 end else begin D.Step(1824); goto B1824 end;
  B1824:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 8);
    if v2=0 then begin D.Step(1869); goto B1869 end else begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1869); goto B1869 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(1869); goto B1869 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v6);
    PC := 1862;
    D.Invoke(D.Target(3),3);
    Exit;
  B1862:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(1826); goto B1826 end;
  B1869:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(1897); goto B1897 end else begin D.Step(1875); goto B1875 end;
  B1875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(1897); goto B1897 end else begin D.Step(1885); goto B1885 end;
  B1885:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1897); goto B1897 end else begin D.Step(1892); goto B1892 end;
  B1892:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1869); goto B1869 end;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 31);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1909); goto B1909 end end else begin D.Step(1903); goto B1903 end;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(1909); goto B1909 end;
  B1909:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1912); goto B1912 end else begin D.Step(1911); goto B1911 end;
  B1911:
    D.ReturnFrame();
    Exit;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 8;
    begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 11);
    if v2=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1923); goto B1923 end;
  B1923:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v6);
    PC := 1949;
    D.Invoke(D.Target(3),3);
    Exit;
  B1949:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(1918); goto B1918 end;
  B1959:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1960, B1969, B1982, B1987, B2011;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46: LongInt;
  begin
    case PC of
      1960: goto B1960;
      1969: goto B1969;
      1982: goto B1982;
      1987: goto B1987;
      2011: goto B2011;
    else D.Trap('invalid continuation') end;
  B1960:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 1969;
    D.Invoke(D.Target(12),3);
    Exit;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,11)] := Byte(32);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+24)];
    v4 := v3 and (2);
    if v4=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1982); goto B1982 end;
  B1982:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,11)] := Byte(16);
    begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Check(D.Frame^+11);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+9);
    v8 := D.Check(D.Frame^+8);
    v9 := D.Check(D.Frame^+7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2011;
    D.Invoke(D.Target(13),9);
    Exit;
  B2011:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (1980));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Cardinal(v6) shl (6 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v4) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v11,22)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := SarLongInt(v14,8 and 31);
    D.Bytes[D.ByteIndex(v13,23)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^+12)];
    v19 := LongInt(Cardinal(v18) shl (4 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := LongInt(Cardinal(v20) shl (5 and 31));
    v22 := LongInt(Int64(v16) + (v21));
    D.Words[D.Check(D.Frame^+10)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v23,24)] := Byte(v24);
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := SarLongInt(v26,8 and 31);
    D.Bytes[D.ByteIndex(v25,25)] := Byte(v27);
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    v30 := D.Words[D.Check(Int64(v29)+7)];
    D.Bytes[D.ByteIndex(v28,26)] := Byte(v30);
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(D.Frame^+4)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := D.Words[D.Check(Int64(v32)+7)];
    v34 := SarLongInt(v33,8 and 31);
    D.Bytes[D.ByteIndex(v31,27)] := Byte(v34);
    v35 := D.Words[D.Check(D.Frame^+5)];
    v36 := D.Words[D.Check(D.Frame^+4)];
    if v36=$7FFFFF80 then D.Trap('NIL');
    v37 := D.Words[D.Check(Int64(v36)+21)];
    D.Bytes[D.ByteIndex(v35,28)] := Byte(v37);
    v38 := D.Words[D.Check(D.Frame^+5)];
    v39 := D.Words[D.Check(D.Frame^+4)];
    if v39=$7FFFFF80 then D.Trap('NIL');
    v40 := D.Words[D.Check(Int64(v39)+21)];
    v41 := SarLongInt(v40,8 and 31);
    D.Bytes[D.ByteIndex(v38,29)] := Byte(v41);
    v42 := D.Words[D.Check(D.Frame^+5)];
    v43 := D.Words[D.Check(D.Frame^+4)];
    if v43=$7FFFFF80 then D.Trap('NIL');
    v44 := D.Words[D.Check(Int64(v43)+21)];
    v45 := SarLongInt(v44,16 and 31);
    D.Bytes[D.ByteIndex(v42,30)] := Byte(v45);
    v46 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v46,31)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2116, B2127, B2133, B2137, B2144, B2149, B2154, B2163, B2166;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2116: goto B2116;
      2127: goto B2127;
      2133: goto B2133;
      2137: goto B2137;
      2144: goto B2144;
      2149: goto B2149;
      2154: goto B2154;
      2163: goto B2163;
      2166: goto B2166;
    else D.Trap('invalid continuation') end;
  B2116:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+16)];
    if v5=0 then begin D.Step(2133); goto B2133 end else begin D.Step(2127); goto B2127 end;
  B2127:
    D.Words[D.Check(D.Frame^+7)] := 4095;
    begin D.Step(2137); goto B2137 end;
  B2133:
    D.Words[D.Check(D.Frame^+7)] := 65535;
    begin D.Step(2137); goto B2137 end;
  B2137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2144); goto B2144 end;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2149); goto B2149 end;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2154); goto B2154 end;
  B2154:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2163;
    D.Enter(15,D.Frame^);
    Exit;
  B2163:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2137); goto B2137 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2168, B2178, B2184, B2188, B2192, B2224, B2225, B2230, B2233, B2235, B2238, B2244, B2250, B2253, B2255, B2258, B2265, B2270, B2282, B2284, B2313, B2317, B2319, B2333, B2336;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2168: goto B2168;
      2178: goto B2178;
      2184: goto B2184;
      2188: goto B2188;
      2192: goto B2192;
      2224: goto B2224;
      2225: goto B2225;
      2230: goto B2230;
      2233: goto B2233;
      2235: goto B2235;
      2238: goto B2238;
      2244: goto B2244;
      2250: goto B2250;
      2253: goto B2253;
      2255: goto B2255;
      2258: goto B2258;
      2265: goto B2265;
      2270: goto B2270;
      2282: goto B2282;
      2284: goto B2284;
      2313: goto B2313;
      2317: goto B2317;
      2319: goto B2319;
      2333: goto B2333;
      2336: goto B2336;
    else D.Trap('invalid continuation') end;
  B2168:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=0 then begin D.Step(2184); goto B2184 end else begin D.Step(2178); goto B2178 end;
  B2178:
    D.Words[D.Check(D.Frame^+11)] := 4095;
    begin D.Step(2188); goto B2188 end;
  B2184:
    D.Words[D.Check(D.Frame^+11)] := 65535;
    begin D.Step(2188); goto B2188 end;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2225); goto B2225 end else begin D.Step(2192); goto B2192 end;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := LongInt(Int64(v5) * (v7));
    v9 := D.Words[D.Check(D.Frame^-1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^-1)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v11) * (v13));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 2224;
    D.Enter(12,D.Frame^);
    Exit;
  B2224:
    D.ReturnFrame();
    Exit;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2233); goto B2233 end end else begin D.Step(2230); goto B2230 end;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(2233); goto B2233 end;
  B2233:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2238); goto B2238 end else begin D.Step(2235); goto B2235 end;
  B2235:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B2238:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2244;
    D.Enter(23,D.Frame^);
    Exit;
  B2244:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 <= 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2253); goto B2253 end end else begin D.Step(2250); goto B2250 end;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2255); goto B2255 end;
  B2255:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v1,v3,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(2265); goto B2265 end;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2270); goto B2270 end;
  B2270:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2284); goto B2284 end else begin D.Step(2282); goto B2282 end;
  B2282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2284); goto B2284 end;
  B2284:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^-1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := D.Words[D.Check(D.Frame^-1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+14)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^-1)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v10) * (v12));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 2313;
    D.Enter(12,D.Frame^);
    Exit;
  B2313:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(2319); goto B2319 end else begin D.Step(2317); goto B2317 end;
  B2317:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2319:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2333;
    D.Enter(15,D.Frame^);
    Exit;
  B2333:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2265); goto B2265 end;
  B2336:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2338, B2355, B2361, B2363, B2365, B2369, B2374, B2392, B2399, B2409;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2338: goto B2338;
      2355: goto B2355;
      2361: goto B2361;
      2363: goto B2363;
      2365: goto B2365;
      2369: goto B2369;
      2374: goto B2374;
      2392: goto B2392;
      2399: goto B2399;
      2409: goto B2409;
    else D.Trap('invalid continuation') end;
  B2338:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+19)];
    v7 := v6 and (1);
    v8 := Ord(v7=0);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(2361); goto B2361 end end else begin D.Step(2355); goto B2355 end;
  B2355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(2361); goto B2361 end;
  B2361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2365); goto B2365 end else begin D.Step(2363); goto B2363 end;
  B2363:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2365:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2369;
    D.Enter(22,D.Frame^);
    Exit;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2374;
    D.Enter(21,D.Frame^);
    Exit;
  B2374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Cardinal(v7) shl (5 and 31));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(32);
    PC := 2392;
    D.Enter(24,D.Frame^);
    Exit;
  B2392:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2409); goto B2409 end else begin D.Step(2399); goto B2399 end;
  B2399:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := v3 and not (1);
    D.Words[D.Check(Int64(v1)+19)] := v4;
    begin D.Step(2409); goto B2409 end;
  B2409:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2411, B2426, B2432, B2434, B2436, B2440, B2460, B2467, B2477;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2411: goto B2411;
      2426: goto B2426;
      2432: goto B2432;
      2434: goto B2434;
      2436: goto B2436;
      2440: goto B2440;
      2460: goto B2460;
      2467: goto B2467;
      2477: goto B2477;
    else D.Trap('invalid continuation') end;
  B2411:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := v4 and (1);
    v6 := Ord(v5=0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2432); goto B2432 end end else begin D.Step(2426); goto B2426 end;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2434); goto B2434 end;
  B2434:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2440;
    D.Enter(22,D.Frame^);
    Exit;
  B2440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Cardinal(v7) shl (5 and 31));
    v9 := LongInt(Int64(v8) + (11));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(11);
    D.ResultWord(21);
    PC := 2460;
    D.Enter(24,D.Frame^);
    Exit;
  B2460:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2477); goto B2477 end else begin D.Step(2467); goto B2467 end;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := v3 and not (1);
    D.Words[D.Check(Int64(v1)+19)] := v4;
    begin D.Step(2477); goto B2477 end;
  B2477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2479, B2493, B2498, B2500, B2503, B2507, B2514, B2524, B2531, B2536, B2543, B2551, B2560, B2562, B2570, B2573, B2574, B2576, B2579, B2581, B2588, B2592;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2479: goto B2479;
      2493: goto B2493;
      2498: goto B2498;
      2500: goto B2500;
      2503: goto B2503;
      2507: goto B2507;
      2514: goto B2514;
      2524: goto B2524;
      2531: goto B2531;
      2536: goto B2536;
      2543: goto B2543;
      2551: goto B2551;
      2560: goto B2560;
      2562: goto B2562;
      2570: goto B2570;
      2573: goto B2573;
      2574: goto B2574;
      2576: goto B2576;
      2579: goto B2579;
      2581: goto B2581;
      2588: goto B2588;
      2592: goto B2592;
    else D.Trap('invalid continuation') end;
  B2479:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(128);
    D.Release(128);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2498); goto B2498 end end else begin D.Step(2493); goto B2493 end;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(2498); goto B2498 end;
  B2498:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2503); goto B2503 end else begin D.Step(2500); goto B2500 end;
  B2500:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B2503:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2507;
    D.Invoke(D.Target(4),15);
    Exit;
  B2507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 2514;
    D.Invoke(D.Target(4),15);
    Exit;
  B2514:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2531); goto B2531 end else begin D.Step(2524); goto B2524 end;
  B2524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+18);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(2536); goto B2536 end;
  B2531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+18)] := 0;
    begin D.Step(2536); goto B2536 end;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2543); goto B2543 end;
  B2543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(2562); goto B2562 end else begin D.Step(2551); goto B2551 end;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2560;
    D.Enter(17,D.Frame^);
    Exit;
  B2560:
    begin D.Step(2574); goto B2574 end;
  B2562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2570); goto B2570 end;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2573;
    D.Enter(26,D.Frame^);
    Exit;
  B2573:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2574); goto B2574 end;
  B2574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2576;
    D.Enter(3,D.Frame^);
    Exit;
  B2576:
    PC := 2579;
    D.Invoke(D.Target(4),7);
    Exit;
  B2579:
    begin D.Step(2588); goto B2588 end;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 2588;
    D.Invoke(D.Target(4),12);
    Exit;
  B2588:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2592;
    D.Invoke(D.Target(4),12);
    Exit;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2594, B2617, B2619, B2627, B2629, B2636, B2638, B2666, B2671, B2682, B2699, B2706, B2714, B2729, B2734, B2745, B2762, B2772, B2788, B2796, B2803, B2810, B2817, B2823, B2905, B2913, B2920, B2929, B2941;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      2594: goto B2594;
      2617: goto B2617;
      2619: goto B2619;
      2627: goto B2627;
      2629: goto B2629;
      2636: goto B2636;
      2638: goto B2638;
      2666: goto B2666;
      2671: goto B2671;
      2682: goto B2682;
      2699: goto B2699;
      2706: goto B2706;
      2714: goto B2714;
      2729: goto B2729;
      2734: goto B2734;
      2745: goto B2745;
      2762: goto B2762;
      2772: goto B2772;
      2788: goto B2788;
      2796: goto B2796;
      2803: goto B2803;
      2810: goto B2810;
      2817: goto B2817;
      2823: goto B2823;
      2905: goto B2905;
      2913: goto B2913;
      2920: goto B2920;
      2929: goto B2929;
      2941: goto B2941;
    else D.Trap('invalid continuation') end;
  B2594:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (3 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    D.ForwardWords(v4,v10,8);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Bytes[D.ByteIndex(v11,0)];
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2617); goto B2617 end;
  B2617:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2619:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 229);
    if v3=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2627); goto B2627 end;
  B2627:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Bytes[D.ByteIndex(v1,11)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(2638); goto B2638 end else begin D.Step(2636); goto B2636 end;
  B2636:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Pool()+17;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+4)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+7)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+3)] := 1;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2666); goto B2666 end;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 8);
    if v2=0 then begin D.Step(2706); goto B2706 end else begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(2706); goto B2706 end else begin D.Step(2682); goto B2682 end;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.ResultWord(v6);
    PC := 2699;
    D.Invoke(D.Target(3),2);
    Exit;
  B2699:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(2666); goto B2666 end;
  B2706:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(2772); goto B2772 end else begin D.Step(2714); goto B2714 end;
  B2714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(46);
    v4 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Check(D.Frame^+8)] := 8;
    begin D.Step(2729); goto B2729 end;
  B2729:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 11);
    if v2=0 then begin D.Step(2772); goto B2772 end else begin D.Step(2734); goto B2734 end;
  B2734:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(2772); goto B2772 end else begin D.Step(2745); goto B2745 end;
  B2745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.ResultWord(v6);
    PC := 2762;
    D.Invoke(D.Target(3),2);
    Exit;
  B2762:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(2729); goto B2729 end;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Bytes[D.ByteIndex(v4,11)];
    v6 := Ord((Cardinal(1)<32) and Odd(Cardinal(v5) shr (1 and 31)));
    if v6=0 then begin D.Step(2796); goto B2796 end else begin D.Step(2788); goto B2788 end;
  B2788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := v2 or (1024);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    begin D.Step(2796); goto B2796 end;
  B2796:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Bytes[D.ByteIndex(v1,11)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(2810); goto B2810 end else begin D.Step(2803); goto B2803 end;
  B2803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 or (16);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(2810); goto B2810 end;
  B2810:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Bytes[D.ByteIndex(v1,11)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(2823); goto B2823 end else begin D.Step(2817); goto B2817 end;
  B2817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 or (2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(2823); goto B2823 end;
  B2823:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Bytes[D.ByteIndex(v1,22)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Bytes[D.ByteIndex(v3,23)];
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := v6 and (31);
    v8 := LongInt(Int64(v7) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := SarLongInt(v9,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := v10 and (63);
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := SarLongInt(v12,6 and 31);
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := v13 and (31);
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Bytes[D.ByteIndex(v15,24)];
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := D.Bytes[D.ByteIndex(v17,25)];
    v19 := LongInt(Cardinal(v18) shl (8 and 31));
    v20 := LongInt(Int64(v16) + (v19));
    D.Words[D.Check(D.Frame^+7)] := v20;
    v21 := v20 and (31);
    D.Words[D.Check(D.Frame^+13)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := SarLongInt(v22,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v23;
    v24 := v23 and (15);
    D.Words[D.Check(D.Frame^+14)] := v24;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := SarLongInt(v25,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v26;
    v27 := v26 and (127);
    v28 := LongInt(Int64(v27) + (1980));
    D.Words[D.Check(D.Frame^+15)] := v28;
    v29 := Ord(v28 < 1986);
    if v29=0 then begin D.Step(2913); goto B2913 end else begin D.Step(2905); goto B2905 end;
  B2905:
    D.Words[D.Check(D.Frame^+13)] := 1;
    D.Words[D.Check(D.Frame^+14)] := 1;
    D.Words[D.Check(D.Frame^+15)] := 1986;
    begin D.Step(2913); goto B2913 end;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 2017);
    if v2=0 then begin D.Step(2929); goto B2929 end else begin D.Step(2920); goto B2920 end;
  B2920:
    D.Words[D.Check(D.Frame^+13)] := 31;
    D.Words[D.Check(D.Frame^+14)] := 12;
    D.Words[D.Check(D.Frame^+15)] := 2017;
    begin D.Step(2929); goto B2929 end;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2941;
    D.Invoke(D.Target(13),8);
    Exit;
  B2941:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Bytes[D.ByteIndex(v5,26)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Bytes[D.ByteIndex(v7,27)];
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v4)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Bytes[D.ByteIndex(v12,28)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Bytes[D.ByteIndex(v14,29)];
    v16 := LongInt(Cardinal(v15) shl (8 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Words[D.Check(D.Frame^+12)];
    v19 := D.Bytes[D.ByteIndex(v18,30)];
    v20 := LongInt(Cardinal(v19) shl (16 and 31));
    v21 := LongInt(Int64(v17) + (v20));
    D.Words[D.Check(Int64(v11)+4)] := v21;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2981, B2993, B2999, B3003, B3009, B3033, B3039, B3044, B3051, B3060, B3069, B3071, B3074, B3082, B3085, B3101, B3111, B3117, B3120, B3131, B3159, B3162, B3173, B3174, B3176, B3182, B3192, B3197, B3207, B3212, B3233, B3242;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2981: goto B2981;
      2993: goto B2993;
      2999: goto B2999;
      3003: goto B3003;
      3009: goto B3009;
      3033: goto B3033;
      3039: goto B3039;
      3044: goto B3044;
      3051: goto B3051;
      3060: goto B3060;
      3069: goto B3069;
      3071: goto B3071;
      3074: goto B3074;
      3082: goto B3082;
      3085: goto B3085;
      3101: goto B3101;
      3111: goto B3111;
      3117: goto B3117;
      3120: goto B3120;
      3131: goto B3131;
      3159: goto B3159;
      3162: goto B3162;
      3173: goto B3173;
      3174: goto B3174;
      3176: goto B3176;
      3182: goto B3182;
      3192: goto B3192;
      3197: goto B3197;
      3207: goto B3207;
      3212: goto B3212;
      3233: goto B3233;
      3242: goto B3242;
    else D.Trap('invalid continuation') end;
  B2981:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+16)];
    if v5=0 then begin D.Step(2999); goto B2999 end else begin D.Step(2993); goto B2993 end;
  B2993:
    D.Words[D.Check(D.Frame^+10)] := 4095;
    begin D.Step(3003); goto B3003 end;
  B2999:
    D.Words[D.Check(D.Frame^+10)] := 65535;
    begin D.Step(3003); goto B3003 end;
  B3003:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3033); goto B3033 end else begin D.Step(3009); goto B3009 end;
  B3009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v4,v7,kdDiv);
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v8) * (v11));
    v13 := SarLongInt(v12,5 and 31);
    D.Words[D.Check(D.Frame^+6)] := v13;
    begin D.Step(3101); goto B3101 end;
  B3033:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3039); goto B3039 end;
  B3039:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(3085); goto B3085 end else begin D.Step(3044); goto B3044 end;
  B3044:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (7));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(3085); goto B3085 end else begin D.Step(3051); goto B3051 end;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v1 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3069); goto B3069 end end else begin D.Step(3060); goto B3060 end;
  B3060:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v1 >= v5);
    D.ResultWord(v6);
    begin D.Step(3069); goto B3069 end;
  B3069:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3074); goto B3074 end else begin D.Step(3071); goto B3071 end;
  B3071:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B3074:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3082;
    D.Enter(15,D.Frame^);
    Exit;
  B3082:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3039); goto B3039 end;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v1) * (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v5) * (v8));
    v10 := SarLongInt(v9,5 and 31);
    D.Words[D.Check(D.Frame^+6)] := v10;
    begin D.Step(3101); goto B3101 end;
  B3101:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3111;
    D.Invoke(D.Target(4),28);
    Exit;
  B3111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3120); goto B3120 end else begin D.Step(3117); goto B3117 end;
  B3117:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B3120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3162); goto B3162 end else begin D.Step(3131); goto B3131 end;
  B3131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) * (v16));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Check(D.Frame^+6);
    D.ResultWord(v6);
    D.ResultWord(v17);
    D.ResultWord(v19);
    D.ResultWord(0);
    D.ResultWord(v20);
    PC := 3159;
    D.Enter(11,D.Frame^);
    Exit;
  B3159:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3174); goto B3174 end;
  B3162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3173;
    D.Enter(20,D.Frame^);
    Exit;
  B3173:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3174); goto B3174 end;
  B3174:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3176); goto B3176 end;
  B3176:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3197); goto B3197 end else begin D.Step(3182); goto B3182 end;
  B3182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (3 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    if v7=0 then begin D.Step(3197); goto B3197 end else begin D.Step(3192); goto B3192 end;
  B3192:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3176); goto B3176 end;
  B3197:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3242); goto B3242 end else begin D.Step(3207); goto B3207 end;
  B3207:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 31;
    begin D.Step(3212); goto B3212 end;
  B3212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(v2) shl (3 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(0);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(3212); goto B3212 end else begin D.Step(3233); goto B3233 end;
  B3233:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3207); goto B3207 end else begin D.Step(3242); goto B3242 end;
  B3242:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3244, B3258, B3262, B3264, B3272, B3278, B3280, B3293, B3295, B3300, B3308, B3319, B3333, B3340, B3342, B3348, B3356, B3367, B3372, B3378, B3386, B3399, B3404, B3410, B3421, B3429, B3443, B3453;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3244: goto B3244;
      3258: goto B3258;
      3262: goto B3262;
      3264: goto B3264;
      3272: goto B3272;
      3278: goto B3278;
      3280: goto B3280;
      3293: goto B3293;
      3295: goto B3295;
      3300: goto B3300;
      3308: goto B3308;
      3319: goto B3319;
      3333: goto B3333;
      3340: goto B3340;
      3342: goto B3342;
      3348: goto B3348;
      3356: goto B3356;
      3367: goto B3367;
      3372: goto B3372;
      3378: goto B3378;
      3386: goto B3386;
      3399: goto B3399;
      3404: goto B3404;
      3410: goto B3410;
      3421: goto B3421;
      3429: goto B3429;
      3443: goto B3443;
      3453: goto B3453;
    else D.Trap('invalid continuation') end;
  B3244:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3258;
    D.Invoke(D.Target(5),10);
    Exit;
  B3258:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(3264); goto B3264 end else begin D.Step(3262); goto B3262 end;
  B3262:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3264:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+18;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3278); goto B3278 end end else begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+19;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(3278); goto B3278 end;
  B3278:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3293); goto B3293 end else begin D.Step(3280); goto B3280 end;
  B3280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (31<0) or (31>v3) then D.Trap('range');
    v4 := LongInt(Int64(31) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3293:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3295); goto B3295 end;
  B3295:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3300); goto B3300 end;
  B3300:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3308); goto B3308 end;
  B3308:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 46);
    if v4=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3319); goto B3319 end;
  B3319:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.ResultWord(v6);
    PC := 3333;
    D.Invoke(D.Target(3),2);
    Exit;
  B3333:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(3295); goto B3295 end;
  B3340:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3342); goto B3342 end;
  B3342:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(3372); goto B3372 end else begin D.Step(3348); goto B3348 end;
  B3348:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3372); goto B3372 end else begin D.Step(3356); goto B3356 end;
  B3356:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 46);
    if v4=0 then begin D.Step(3372); goto B3372 end else begin D.Step(3367); goto B3367 end;
  B3367:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3342); goto B3342 end;
  B3372:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(3453); goto B3453 end else begin D.Step(3378); goto B3378 end;
  B3378:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3453); goto B3453 end else begin D.Step(3386); goto B3386 end;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v4 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(3399); goto B3399 end;
  B3399:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 11);
    if v2=0 then begin D.Step(3453); goto B3453 end else begin D.Step(3404); goto B3404 end;
  B3404:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(3453); goto B3453 end else begin D.Step(3410); goto B3410 end;
  B3410:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 46);
    if v4=0 then begin D.Step(3453); goto B3453 end else begin D.Step(3421); goto B3421 end;
  B3421:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3453); goto B3453 end else begin D.Step(3429); goto B3429 end;
  B3429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.ResultWord(v6);
    PC := 3443;
    D.Invoke(D.Target(3),2);
    Exit;
  B3443:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(3399); goto B3399 end;
  B3453:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3461, B3474, B3478, B3480, B3485, B3490, B3496, B3498, B3506, B3511, B3524, B3527, B3530, B3544, B3549, B3565, B3580, B3582, B3588, B3595, B3600, B3613;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3461: goto B3461;
      3474: goto B3474;
      3478: goto B3478;
      3480: goto B3480;
      3485: goto B3485;
      3490: goto B3490;
      3496: goto B3496;
      3498: goto B3498;
      3506: goto B3506;
      3511: goto B3511;
      3524: goto B3524;
      3527: goto B3527;
      3530: goto B3530;
      3544: goto B3544;
      3549: goto B3549;
      3565: goto B3565;
      3580: goto B3580;
      3582: goto B3582;
      3588: goto B3588;
      3595: goto B3595;
      3600: goto B3600;
      3613: goto B3613;
    else D.Trap('invalid continuation') end;
  B3461:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3474;
    D.Enter(29,D.Frame^);
    Exit;
  B3474:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(3480); goto B3480 end else begin D.Step(3478); goto B3478 end;
  B3478:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3480:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 143;
    begin D.Step(3485); goto B3485 end;
  B3485:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3600); goto B3600 end else begin D.Step(3490); goto B3490 end;
  B3490:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3496;
    D.Enter(28,D.Frame^);
    Exit;
  B3496:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3595); goto B3595 end else begin D.Step(3498); goto B3498 end;
  B3498:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (8));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(3595); goto B3595 end else begin D.Step(3506); goto B3506 end;
  B3506:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(3527); goto B3527 end else begin D.Step(3511); goto B3511 end;
  B3511:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Bytes[D.ByteIndex(v5,31)];
    if v6=0 then begin D.Step(3527); goto B3527 end else begin D.Step(3524); goto B3524 end;
  B3524:
    D.Words[D.Check(D.Frame^+11)] := 164;
    begin D.Step(3527); goto B3527 end;
  B3527:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(3588); goto B3588 end else begin D.Step(3530); goto B3530 end;
  B3530:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Bytes[D.ByteIndex(v5,11)];
    v7 := v6 and (5);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3580); goto B3580 end end else begin D.Step(3544); goto B3544 end;
  B3544:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3588); goto B3588 end else begin D.Step(3549); goto B3549 end;
  B3549:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Bytes[D.ByteIndex(v6,11)];
    v8 := Ord(v7 = 15);
    if v8=0 then begin D.Step(3588); goto B3588 end else begin D.Step(3565); goto B3565 end;
  B3565:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    v8 := Ord(v7 <> 229);
    D.ResultWord(v8);
    begin D.Step(3580); goto B3580 end;
  B3580:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3588); goto B3588 end else begin D.Step(3582); goto B3582 end;
  B3582:
    D.Words[D.Check(D.Frame^+11)] := -2147482623;
    begin D.Step(3588); goto B3588 end;
  B3588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(3595); goto B3595 end;
  B3595:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3485); goto B3485 end;
  B3600:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 3613;
    D.Invoke(D.Target(4),29);
    Exit;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3615, B3628, B3634, B3638, B3640, B3645, B3650, B3657, B3664, B3666, B3668, B3674, B3677, B3683, B3688, B3691, B3692, B3697, B3701, B3706, B3720;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3615: goto B3615;
      3628: goto B3628;
      3634: goto B3634;
      3638: goto B3638;
      3640: goto B3640;
      3645: goto B3645;
      3650: goto B3650;
      3657: goto B3657;
      3664: goto B3664;
      3666: goto B3666;
      3668: goto B3668;
      3674: goto B3674;
      3677: goto B3677;
      3683: goto B3683;
      3688: goto B3688;
      3691: goto B3691;
      3692: goto B3692;
      3697: goto B3697;
      3701: goto B3701;
      3706: goto B3706;
      3720: goto B3720;
    else D.Trap('invalid continuation') end;
  B3615:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+16)];
    if v6=0 then begin D.Step(3634); goto B3634 end else begin D.Step(3628); goto B3628 end;
  B3628:
    D.Words[D.Check(D.Frame^+8)] := 4088;
    begin D.Step(3638); goto B3638 end;
  B3634:
    D.Words[D.Check(D.Frame^+8)] := 65528;
    begin D.Step(3638); goto B3638 end;
  B3638:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3640); goto B3640 end;
  B3640:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(3677); goto B3677 end else begin D.Step(3645); goto B3645 end;
  B3645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3677); goto B3677 end else begin D.Step(3650); goto B3650 end;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3664); goto B3664 end end else begin D.Step(3657); goto B3657 end;
  B3657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 >= v4);
    D.ResultWord(v5);
    begin D.Step(3664); goto B3664 end;
  B3664:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3668); goto B3668 end else begin D.Step(3666); goto B3666 end;
  B3666:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3668:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3674;
    D.Enter(15,D.Frame^);
    Exit;
  B3674:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3640); goto B3640 end;
  B3677:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(3692); goto B3692 end else begin D.Step(3683); goto B3683 end;
  B3683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3691); goto B3691 end end else begin D.Step(3688); goto B3688 end;
  B3688:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(3691); goto B3691 end;
  B3691:
    D.ReturnFrame();
    Exit;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3701); goto B3701 end else begin D.Step(3697); goto B3697 end;
  B3697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3720); goto B3720 end end else begin D.Step(3706); goto B3706 end;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    v11 := Ord(v1 = v10);
    D.ResultWord(v11);
    begin D.Step(3720); goto B3720 end;
  B3720:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3721, B3736, B3741, B3743, B3746, B3755, B3758, B3769, B3775, B3782, B3787, B3793, B3795, B3802, B3806, B3808, B3812, B3819, B3826, B3830, B3834, B3840, B3843, B3846, B3853, B3857, B3863, B3864, B3868;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3721: goto B3721;
      3736: goto B3736;
      3741: goto B3741;
      3743: goto B3743;
      3746: goto B3746;
      3755: goto B3755;
      3758: goto B3758;
      3769: goto B3769;
      3775: goto B3775;
      3782: goto B3782;
      3787: goto B3787;
      3793: goto B3793;
      3795: goto B3795;
      3802: goto B3802;
      3806: goto B3806;
      3808: goto B3808;
      3812: goto B3812;
      3819: goto B3819;
      3826: goto B3826;
      3830: goto B3830;
      3834: goto B3834;
      3840: goto B3840;
      3843: goto B3843;
      3846: goto B3846;
      3853: goto B3853;
      3857: goto B3857;
      3863: goto B3863;
      3864: goto B3864;
      3868: goto B3868;
    else D.Trap('invalid continuation') end;
  B3721:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3741); goto B3741 end end else begin D.Step(3736); goto B3736 end;
  B3736:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3741); goto B3741 end;
  B3741:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3746); goto B3746 end else begin D.Step(3743); goto B3743 end;
  B3743:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B3746:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3758); goto B3758 end else begin D.Step(3755); goto B3755 end;
  B3755:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Pool()+20;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(3795); goto B3795 end else begin D.Step(3769); goto B3769 end;
  B3769:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3795); goto B3795 end else begin D.Step(3775); goto B3775 end;
  B3775:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 3782;
    D.Invoke(D.Target(5),15);
    Exit;
  B3782:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3793); goto B3793 end else begin D.Step(3787); goto B3787 end;
  B3787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+20)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(3793); goto B3793 end;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3795:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3802;
    D.Enter(30,D.Frame^);
    Exit;
  B3802:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(3808); goto B3808 end else begin D.Step(3806); goto B3806 end;
  B3806:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3808:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 3812;
    D.Invoke(D.Target(4),15);
    Exit;
  B3812:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 3819;
    D.Invoke(D.Target(4),15);
    Exit;
  B3819:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 3826;
    D.Enter(31,D.Frame^);
    Exit;
  B3826:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(9)];
    if v2=0 then begin D.Step(3846); goto B3846 end else begin D.Step(3830); goto B3830 end;
  B3830:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3846); goto B3846 end else begin D.Step(3834); goto B3834 end;
  B3834:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3840;
    D.Enter(32,D.Frame^);
    Exit;
  B3840:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3846); goto B3846 end else begin D.Step(3843); goto B3843 end;
  B3843:
    D.Words[D.Check(D.Frame^+9)] := 164;
    begin D.Step(3846); goto B3846 end;
  B3846:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 3853;
    D.Invoke(D.Target(4),12);
    Exit;
  B3853:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3864); goto B3864 end else begin D.Step(3857); goto B3857 end;
  B3857:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3863;
    D.Enter(2,D.Frame^);
    Exit;
  B3863:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3864); goto B3864 end;
  B3864:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 3868;
    D.Invoke(D.Target(4),12);
    Exit;
  B3868:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3870, B3882, B3888, B3892, B3897, B3903, B3928, B3930, B3932;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3870: goto B3870;
      3882: goto B3882;
      3888: goto B3888;
      3892: goto B3892;
      3897: goto B3897;
      3903: goto B3903;
      3928: goto B3928;
      3930: goto B3930;
      3932: goto B3932;
    else D.Trap('invalid continuation') end;
  B3870:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+16)];
    if v5=0 then begin D.Step(3888); goto B3888 end else begin D.Step(3882); goto B3882 end;
  B3882:
    D.Words[D.Check(D.Frame^+6)] := 4095;
    begin D.Step(3892); goto B3892 end;
  B3888:
    D.Words[D.Check(D.Frame^+6)] := 65535;
    begin D.Step(3892); goto B3892 end;
  B3892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3903); goto B3903 end else begin D.Step(3897); goto B3897 end;
  B3897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3903:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+3)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v8,v11,kdDiv);
    v13 := D.Words[D.Check(D.Frame^+5)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := LongInt(Int64(v13) + (7));
    D.ResultWord(v2);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(0);
    PC := 3928;
    D.Enter(18,D.Frame^);
    Exit;
  B3928:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3932); goto B3932 end else begin D.Step(3930); goto B3930 end;
  B3930:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3932:
    D.ResultWord(167);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3935, B3941, B3946, B3948, B3951, B3960, B3963, B3966, B3975, B3981, B3984, B3987, B3999, B4001, B4006, B4010, B4019, B4024, B4079, B4082, B4086, B4089;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      3935: goto B3935;
      3941: goto B3941;
      3946: goto B3946;
      3948: goto B3948;
      3951: goto B3951;
      3960: goto B3960;
      3963: goto B3963;
      3966: goto B3966;
      3975: goto B3975;
      3981: goto B3981;
      3984: goto B3984;
      3987: goto B3987;
      3999: goto B3999;
      4001: goto B4001;
      4006: goto B4006;
      4010: goto B4010;
      4019: goto B4019;
      4024: goto B4024;
      4079: goto B4079;
      4082: goto B4082;
      4086: goto B4086;
      4089: goto B4089;
    else D.Trap('invalid continuation') end;
  B3935:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3946); goto B3946 end end else begin D.Step(3941); goto B3941 end;
  B3941:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3946); goto B3946 end;
  B3946:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3951); goto B3951 end else begin D.Step(3948); goto B3948 end;
  B3948:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B3951:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3963); goto B3963 end else begin D.Step(3960); goto B3960 end;
  B3960:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B3963:
    PC := 3966;
    D.Invoke(D.Target(4),6);
    Exit;
  B3966:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    PC := 3975;
    D.Invoke(D.Target(4),28);
    Exit;
  B3975:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3987); goto B3987 end else begin D.Step(3981); goto B3981 end;
  B3981:
    PC := 3984;
    D.Invoke(D.Target(4),7);
    Exit;
  B3984:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B3987:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(4001); goto B4001 end else begin D.Step(3999); goto B3999 end;
  B3999:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(4001); goto B4001 end;
  B4001:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4006;
    D.Enter(34,D.Frame^);
    Exit;
  B4006:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(4024); goto B4024 end else begin D.Step(4010); goto B4010 end;
  B4010:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    PC := 4019;
    D.Invoke(D.Target(4),29);
    Exit;
  B4019:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(4086); goto B4086 end;
  B4024:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+20)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+21)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(Int64(v9)+22)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v15)+24)] := 0;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v17)+23)] := 0;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v19)+19)] := 0;
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := -(1);
    D.Words[D.Check(Int64(v21)+6)] := v22;
    v23 := D.Words[D.Global(7)];
    D.ResultWord(v23);
    PC := 4079;
    D.Invoke(D.Target(4),15);
    Exit;
  B4079:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4082;
    D.Enter(1,D.Frame^);
    Exit;
  B4082:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4086;
    D.Invoke(D.Target(4),12);
    Exit;
  B4086:
    PC := 4089;
    D.Invoke(D.Target(4),7);
    Exit;
  B4089:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4091, B4097, B4102, B4104, B4107;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4091: goto B4091;
      4097: goto B4097;
      4102: goto B4102;
      4104: goto B4104;
      4107: goto B4107;
    else D.Trap('invalid continuation') end;
  B4091:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4102); goto B4102 end end else begin D.Step(4097); goto B4097 end;
  B4097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4102); goto B4102 end;
  B4102:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4107); goto B4107 end else begin D.Step(4104); goto B4104 end;
  B4104:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B4107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+18);
    Inc(D.Words[D.Check(v2)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4114, B4120, B4125, B4127, B4130;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4114: goto B4114;
      4120: goto B4120;
      4125: goto B4125;
      4127: goto B4127;
      4130: goto B4130;
    else D.Trap('invalid continuation') end;
  B4114:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4125); goto B4125 end end else begin D.Step(4120); goto B4120 end;
  B4120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4125); goto B4125 end;
  B4125:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4130); goto B4130 end else begin D.Step(4127); goto B4127 end;
  B4127:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B4130:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4132, B4144, B4150, B4154, B4176, B4181, B4186, B4191, B4198, B4204, B4209, B4211, B4220, B4223, B4226, B4230, B4244;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4132: goto B4132;
      4144: goto B4144;
      4150: goto B4150;
      4154: goto B4154;
      4176: goto B4176;
      4181: goto B4181;
      4186: goto B4186;
      4191: goto B4191;
      4198: goto B4198;
      4204: goto B4204;
      4209: goto B4209;
      4211: goto B4211;
      4220: goto B4220;
      4223: goto B4223;
      4226: goto B4226;
      4230: goto B4230;
      4244: goto B4244;
    else D.Trap('invalid continuation') end;
  B4132:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+16)];
    if v5=0 then begin D.Step(4150); goto B4150 end else begin D.Step(4144); goto B4144 end;
  B4144:
    D.Words[D.Check(D.Frame^+8)] := 4095;
    begin D.Step(4154); goto B4154 end;
  B4150:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(4154); goto B4154 end;
  B4154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v6,v9,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v10;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+7)];
    D.Words[D.Check(D.Frame^+7)] := v12;
    begin D.Step(4176); goto B4176 end;
  B4176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4204); goto B4204 end else begin D.Step(4181); goto B4181 end;
  B4181:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(4204); goto B4204 end else begin D.Step(4186); goto B4186 end;
  B4186:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4204); goto B4204 end else begin D.Step(4191); goto B4191 end;
  B4191:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4198;
    D.Enter(15,D.Frame^);
    Exit;
  B4198:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(4176); goto B4176 end;
  B4204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4211); goto B4211 end else begin D.Step(4209); goto B4209 end;
  B4209:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4220;
    D.Enter(18,D.Frame^);
    Exit;
  B4220:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4226); goto B4226 end else begin D.Step(4223); goto B4223 end;
  B4223:
    D.ResultWord(167);
    D.ReturnFrame();
    Exit;
  B4226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4244); goto B4244 end else begin D.Step(4230); goto B4230 end;
  B4230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+19)];
    v6 := v5 or (1);
    D.Words[D.Check(Int64(v3)+19)] := v6;
    begin D.Step(4244); goto B4244 end;
  B4244:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4246, B4253;
  var v1, v2: LongInt;
  begin
    case PC of
      4246: goto B4246;
      4253: goto B4253;
    else D.Trap('invalid continuation') end;
  B4246:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Trap('TRAP 70');
    Exit;
  B4253:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4254, B4273, B4276, B4284, B4291, B4296, B4303, B4309, B4313, B4318, B4321, B4333, B4338, B4341, B4356, B4361, B4367, B4368, B4385, B4389, B4394, B4410, B4431, B4455, B4572, B4577, B4611, B4729, B4746, B4763;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48: LongInt;
  begin
    case PC of
      4254: goto B4254;
      4273: goto B4273;
      4276: goto B4276;
      4284: goto B4284;
      4291: goto B4291;
      4296: goto B4296;
      4303: goto B4303;
      4309: goto B4309;
      4313: goto B4313;
      4318: goto B4318;
      4321: goto B4321;
      4333: goto B4333;
      4338: goto B4338;
      4341: goto B4341;
      4356: goto B4356;
      4361: goto B4361;
      4367: goto B4367;
      4368: goto B4368;
      4385: goto B4385;
      4389: goto B4389;
      4394: goto B4394;
      4410: goto B4410;
      4431: goto B4431;
      4455: goto B4455;
      4572: goto B4572;
      4577: goto B4577;
      4611: goto B4611;
      4729: goto B4729;
      4746: goto B4746;
      4763: goto B4763;
    else D.Trap('invalid continuation') end;
  B4254:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(4276); goto B4276 end else begin D.Step(4273); goto B4273 end;
  B4273:
    D.ResultWord(167);
    D.ReturnFrame();
    Exit;
  B4276:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    if v3=0 then begin D.Step(4291); goto B4291 end else begin D.Step(4284); goto B4284 end;
  B4284:
    D.Words[D.Check(D.Frame^+18)] := 4095;
    begin D.Step(4296); goto B4296 end;
  B4291:
    D.Words[D.Check(D.Frame^+18)] := 65535;
    begin D.Step(4296); goto B4296 end;
  B4296:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <= 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4309); goto B4309 end end else begin D.Step(4303); goto B4303 end;
  B4303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 >= v3);
    D.ResultWord(v4);
    begin D.Step(4309); goto B4309 end;
  B4309:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(4321); goto B4321 end else begin D.Step(4313); goto B4313 end;
  B4313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4321); goto B4321 end else begin D.Step(4318); goto B4318 end;
  B4318:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B4321:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v3) + (v6));
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4333;
    D.Enter(38,D.Frame^);
    Exit;
  B4333:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    if v1=0 then begin D.Step(4341); goto B4341 end else begin D.Step(4338); goto B4338 end;
  B4338:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4341:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 4356;
    D.Invoke(D.Target(4),28);
    Exit;
  B4356:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4368); goto B4368 end else begin D.Step(4361); goto B4361 end;
  B4361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4367;
    D.Enter(39,D.Frame^);
    Exit;
  B4367:
    D.ReturnFrame();
    Exit;
  B4368:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := SarLongInt(v7,2 and 31);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 4385;
    D.Invoke(D.Target(12),3);
    Exit;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(4729); goto B4729 end else begin D.Step(4389); goto B4389 end;
  B4389:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 4394;
    D.Invoke(D.Target(12),3);
    Exit;
  B4394:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(46);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v2,11)] := Byte(16);
    D.Words[D.Check(D.Frame^+16)] := 1;
    D.Words[D.Check(D.Frame^+19)] := 10;
    begin D.Step(4410); goto B4410 end;
  B4410:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4410); goto B4410 end else begin D.Step(4431); goto B4431 end;
  B4431:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+10);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Check(D.Frame^+11);
    v6 := D.Check(D.Frame^+12);
    v7 := D.Check(D.Frame^+14);
    v8 := D.Check(D.Frame^+15);
    v9 := D.Check(D.Frame^+16);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4455;
    D.Invoke(D.Target(13),9);
    Exit;
  B4455:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1980));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Cardinal(v6) shl (6 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v4) + (v9));
    D.Words[D.Check(D.Frame^+16)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v11,22)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := SarLongInt(v14,8 and 31);
    D.Bytes[D.ByteIndex(v13,23)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := LongInt(Cardinal(v18) shl (4 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := LongInt(Cardinal(v20) shl (5 and 31));
    v22 := LongInt(Int64(v16) + (v21));
    D.Words[D.Check(D.Frame^+12)] := v22;
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v23,24)] := Byte(v24);
    v25 := D.Words[D.Check(D.Frame^+13)];
    v26 := D.Words[D.Check(D.Frame^+12)];
    v27 := SarLongInt(v26,8 and 31);
    D.Bytes[D.ByteIndex(v25,25)] := Byte(v27);
    v28 := D.Words[D.Check(D.Frame^+13)];
    v29 := D.Words[D.Check(D.Frame^+6)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    v30 := D.Words[D.Check(Int64(v29)+7)];
    D.Bytes[D.ByteIndex(v28,26)] := Byte(v30);
    v31 := D.Words[D.Check(D.Frame^+13)];
    v32 := D.Words[D.Check(D.Frame^+6)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := D.Words[D.Check(Int64(v32)+7)];
    v34 := SarLongInt(v33,8 and 31);
    D.Bytes[D.ByteIndex(v31,27)] := Byte(v34);
    v35 := D.Words[D.Check(D.Frame^+13)];
    v36 := D.Words[D.Check(D.Frame^+6)];
    if v36=$7FFFFF80 then D.Trap('NIL');
    v37 := D.Words[D.Check(Int64(v36)+21)];
    D.Bytes[D.ByteIndex(v35,28)] := Byte(v37);
    v38 := D.Words[D.Check(D.Frame^+13)];
    v39 := D.Words[D.Check(D.Frame^+6)];
    if v39=$7FFFFF80 then D.Trap('NIL');
    v40 := D.Words[D.Check(Int64(v39)+21)];
    v41 := SarLongInt(v40,8 and 31);
    D.Bytes[D.ByteIndex(v38,29)] := Byte(v41);
    v42 := D.Words[D.Check(D.Frame^+13)];
    v43 := D.Words[D.Check(D.Frame^+6)];
    if v43=$7FFFFF80 then D.Trap('NIL');
    v44 := D.Words[D.Check(Int64(v43)+21)];
    v45 := SarLongInt(v44,16 and 31);
    D.Bytes[D.ByteIndex(v42,30)] := Byte(v45);
    v46 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v46,31)] := Byte(0);
    v47 := D.Words[D.Check(D.Frame^+7)];
    v48 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v47);
    D.ResultWord(0);
    D.ResultWord(v48);
    D.ResultWord(0);
    D.ResultWord(32);
    PC := 4572;
    D.Invoke(D.Target(12),2);
    Exit;
  B4572:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 4577;
    D.Invoke(D.Target(12),3);
    Exit;
  B4577:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(46);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(46);
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+22)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Check(D.Frame^+10);
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+12);
    v9 := D.Check(D.Frame^+14);
    v10 := D.Check(D.Frame^+15);
    v11 := D.Check(D.Frame^+16);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 4611;
    D.Invoke(D.Target(13),9);
    Exit;
  B4611:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1980));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Cardinal(v6) shl (6 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v4) + (v9));
    D.Words[D.Check(D.Frame^+16)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v11,22)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := SarLongInt(v14,8 and 31);
    D.Bytes[D.ByteIndex(v13,23)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := LongInt(Cardinal(v18) shl (4 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := LongInt(Cardinal(v20) shl (5 and 31));
    v22 := LongInt(Int64(v16) + (v21));
    D.Words[D.Check(D.Frame^+12)] := v22;
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v23,24)] := Byte(v24);
    v25 := D.Words[D.Check(D.Frame^+13)];
    v26 := D.Words[D.Check(D.Frame^+12)];
    v27 := SarLongInt(v26,8 and 31);
    D.Bytes[D.ByteIndex(v25,25)] := Byte(v27);
    v28 := D.Words[D.Check(D.Frame^+13)];
    v29 := D.Words[D.Check(D.Frame^+5)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    v30 := D.Words[D.Check(Int64(v29)+7)];
    D.Bytes[D.ByteIndex(v28,26)] := Byte(v30);
    v31 := D.Words[D.Check(D.Frame^+13)];
    v32 := D.Words[D.Check(D.Frame^+5)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := D.Words[D.Check(Int64(v32)+7)];
    v34 := SarLongInt(v33,8 and 31);
    D.Bytes[D.ByteIndex(v31,27)] := Byte(v34);
    v35 := D.Words[D.Check(D.Frame^+13)];
    v36 := D.Words[D.Check(D.Frame^+5)];
    if v36=$7FFFFF80 then D.Trap('NIL');
    v37 := D.Words[D.Check(Int64(v36)+21)];
    D.Bytes[D.ByteIndex(v35,28)] := Byte(v37);
    v38 := D.Words[D.Check(D.Frame^+13)];
    v39 := D.Words[D.Check(D.Frame^+5)];
    if v39=$7FFFFF80 then D.Trap('NIL');
    v40 := D.Words[D.Check(Int64(v39)+21)];
    v41 := SarLongInt(v40,8 and 31);
    D.Bytes[D.ByteIndex(v38,29)] := Byte(v41);
    v42 := D.Words[D.Check(D.Frame^+13)];
    v43 := D.Words[D.Check(D.Frame^+5)];
    if v43=$7FFFFF80 then D.Trap('NIL');
    v44 := D.Words[D.Check(Int64(v43)+21)];
    v45 := SarLongInt(v44,16 and 31);
    D.Bytes[D.ByteIndex(v42,30)] := Byte(v45);
    v46 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v46,31)] := Byte(0);
    v47 := D.Words[D.Check(D.Frame^+7)];
    v48 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v47);
    D.ResultWord(32);
    D.ResultWord(v48);
    D.ResultWord(0);
    D.ResultWord(32);
    PC := 4729;
    D.Invoke(D.Target(12),2);
    Exit;
  B4729:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 4746;
    D.Enter(24,D.Frame^);
    Exit;
  B4746:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.ExternalWord(D.Target(4),9);
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 4763;
    D.Invoke(D.Target(4),29);
    Exit;
  B4763:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4766, B4777, B4783, B4787, B4795, B4801, B4807, B4815, B4824, B4830;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4766: goto B4766;
      4777: goto B4777;
      4783: goto B4783;
      4787: goto B4787;
      4795: goto B4795;
      4801: goto B4801;
      4807: goto B4807;
      4815: goto B4815;
      4824: goto B4824;
      4830: goto B4830;
    else D.Trap('invalid continuation') end;
  B4766:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+16)];
    if v5=0 then begin D.Step(4783); goto B4783 end else begin D.Step(4777); goto B4777 end;
  B4777:
    D.Words[D.Check(D.Frame^+8)] := 4095;
    begin D.Step(4787); goto B4787 end;
  B4783:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(4787); goto B4787 end;
  B4787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(4795); goto B4795 end;
  B4795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(4830); goto B4830 end else begin D.Step(4801); goto B4801 end;
  B4801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(4830); goto B4830 end else begin D.Step(4807); goto B4807 end;
  B4807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4830); goto B4830 end else begin D.Step(4815); goto B4815 end;
  B4815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4824;
    D.Enter(15,D.Frame^);
    Exit;
  B4824:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(4795); goto B4795 end;
  B4830:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4831, B4839, B4844, B4846, B4849, B4857, B4860, B4865, B4867, B4873, B4876, B4884, B4890, B4894, B4904, B4911, B4917, B4922, B4925, B4932, B4934, B4938, B4947, B4952, B4955, B4957, B4964, B4967, B4980, B4983, B4988, B4993, B4996, B4998, B5005, B5008, B5019, B5034, B5036, B5069, B5073, B5080, B5082, B5097, B5104;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      4831: goto B4831;
      4839: goto B4839;
      4844: goto B4844;
      4846: goto B4846;
      4849: goto B4849;
      4857: goto B4857;
      4860: goto B4860;
      4865: goto B4865;
      4867: goto B4867;
      4873: goto B4873;
      4876: goto B4876;
      4884: goto B4884;
      4890: goto B4890;
      4894: goto B4894;
      4904: goto B4904;
      4911: goto B4911;
      4917: goto B4917;
      4922: goto B4922;
      4925: goto B4925;
      4932: goto B4932;
      4934: goto B4934;
      4938: goto B4938;
      4947: goto B4947;
      4952: goto B4952;
      4955: goto B4955;
      4957: goto B4957;
      4964: goto B4964;
      4967: goto B4967;
      4980: goto B4980;
      4983: goto B4983;
      4988: goto B4988;
      4993: goto B4993;
      4996: goto B4996;
      4998: goto B4998;
      5005: goto B5005;
      5008: goto B5008;
      5019: goto B5019;
      5034: goto B5034;
      5036: goto B5036;
      5069: goto B5069;
      5073: goto B5073;
      5080: goto B5080;
      5082: goto B5082;
      5097: goto B5097;
      5104: goto B5104;
    else D.Trap('invalid continuation') end;
  B4831:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4844); goto B4844 end end else begin D.Step(4839); goto B4839 end;
  B4839:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4844); goto B4844 end;
  B4844:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4849); goto B4849 end else begin D.Step(4846); goto B4846 end;
  B4846:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B4849:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(4860); goto B4860 end else begin D.Step(4857); goto B4857 end;
  B4857:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B4860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4867); goto B4867 end else begin D.Step(4865); goto B4865 end;
  B4865:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(4876); goto B4876 end else begin D.Step(4873); goto B4873 end;
  B4873:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B4876:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    if v3=0 then begin D.Step(4890); goto B4890 end else begin D.Step(4884); goto B4884 end;
  B4884:
    D.Words[D.Check(D.Frame^+14)] := 4095;
    begin D.Step(4894); goto B4894 end;
  B4890:
    D.Words[D.Check(D.Frame^+14)] := 65535;
    begin D.Step(4894); goto B4894 end;
  B4894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(7)];
    D.ResultWord(v4);
    PC := 4904;
    D.Invoke(D.Target(4),15);
    Exit;
  B4904:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 4911;
    D.Invoke(D.Target(4),15);
    Exit;
  B4911:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 4917;
    D.Enter(38,D.Frame^);
    Exit;
  B4917:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    PC := 4922;
    D.Invoke(D.Target(4),12);
    Exit;
  B4922:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(4934); goto B4934 end else begin D.Step(4925); goto B4925 end;
  B4925:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 4932;
    D.Invoke(D.Target(4),12);
    Exit;
  B4932:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4934:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(4938); goto B4938 end;
  B4938:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(4983); goto B4983 end else begin D.Step(4947); goto B4947 end;
  B4947:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4955); goto B4955 end end else begin D.Step(4952); goto B4952 end;
  B4952:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(4955); goto B4955 end;
  B4955:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4967); goto B4967 end else begin D.Step(4957); goto B4957 end;
  B4957:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 4964;
    D.Invoke(D.Target(4),12);
    Exit;
  B4964:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B4967:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    Dec(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4980;
    D.Enter(15,D.Frame^);
    Exit;
  B4980:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(4938); goto B4938 end;
  B4983:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5097); goto B5097 end else begin D.Step(4988); goto B4988 end;
  B4988:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4996); goto B4996 end end else begin D.Step(4993); goto B4993 end;
  B4993:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(4996); goto B4996 end;
  B4996:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5008); goto B5008 end else begin D.Step(4998); goto B4998 end;
  B4998:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 5005;
    D.Invoke(D.Target(4),12);
    Exit;
  B5005:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B5008:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5019;
    D.Enter(41,D.Frame^);
    Exit;
  B5019:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v1) * (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(5036); goto B5036 end else begin D.Step(5034); goto B5034 end;
  B5034:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(5036); goto B5036 end;
  B5036:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v5) * (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+8)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+14)];
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+8)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v13) * (v16));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    PC := 5069;
    D.Enter(12,D.Frame^);
    Exit;
  B5069:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(5082); goto B5082 end else begin D.Step(5073); goto B5073 end;
  B5073:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 5080;
    D.Invoke(D.Target(4),12);
    Exit;
  B5080:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5082:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+11);
    v6 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v5)],v6);
    begin D.Step(4983); goto B4983 end;
  B5097:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 5104;
    D.Invoke(D.Target(4),12);
    Exit;
  B5104:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5106, B5115, B5120, B5122, B5125, B5134, B5137, B5143, B5149, B5153, B5156, B5158, B5162, B5170, B5188, B5197, B5201, B5204, B5208, B5209, B5212;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5106: goto B5106;
      5115: goto B5115;
      5120: goto B5120;
      5122: goto B5122;
      5125: goto B5125;
      5134: goto B5134;
      5137: goto B5137;
      5143: goto B5143;
      5149: goto B5149;
      5153: goto B5153;
      5156: goto B5156;
      5158: goto B5158;
      5162: goto B5162;
      5170: goto B5170;
      5188: goto B5188;
      5197: goto B5197;
      5201: goto B5201;
      5204: goto B5204;
      5208: goto B5208;
      5209: goto B5209;
      5212: goto B5212;
    else D.Trap('invalid continuation') end;
  B5106:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5120); goto B5120 end end else begin D.Step(5115); goto B5115 end;
  B5115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5120); goto B5120 end;
  B5120:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5125); goto B5125 end else begin D.Step(5122); goto B5122 end;
  B5122:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B5125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5137); goto B5137 end else begin D.Step(5134); goto B5134 end;
  B5134:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B5137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    PC := 5143;
    D.Invoke(D.Target(4),6);
    Exit;
  B5143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5149;
    D.Enter(35,D.Frame^);
    Exit;
  B5149:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(5158); goto B5158 end else begin D.Step(5153); goto B5153 end;
  B5153:
    PC := 5156;
    D.Invoke(D.Target(4),7);
    Exit;
  B5156:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5158:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 5162;
    D.Invoke(D.Target(4),15);
    Exit;
  B5162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v3);
    PC := 5170;
    D.Invoke(D.Target(4),15);
    Exit;
  B5170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+24)];
    v6 := v5 or (2);
    D.Words[D.Check(Int64(v2)+24)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 5188;
    D.Enter(40,D.Frame^);
    Exit;
  B5188:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v4);
    PC := 5197;
    D.Invoke(D.Target(4),12);
    Exit;
  B5197:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 5201;
    D.Invoke(D.Target(4),12);
    Exit;
  B5201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(5209); goto B5209 end else begin D.Step(5204); goto B5204 end;
  B5204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5208;
    D.Enter(27,D.Frame^);
    Exit;
  B5208:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(5209); goto B5209 end;
  B5209:
    PC := 5212;
    D.Invoke(D.Target(4),7);
    Exit;
  B5212:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5214;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5214: goto B5214;
    else D.Trap('invalid continuation') end;
  B5214:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-1)] := v4;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := v8 div 4+1;
    v10 := D.Reserve(v9);
    D.Words[D.Check(D.Frame^+6)] := v10;
    D.CopyWords(v10,v7,v9);
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5239, B5265, B5270, B5272, B5275, B5284, B5287, B5300, B5305, B5313, B5316, B5318, B5321, B5328, B5337, B5344, B5353, B5361, B5375, B5414, B5419, B5425, B5427, B5437, B5472, B5478, B5485, B5492, B5498, B5506, B5512, B5525, B5559, B5567, B5575, B5588;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      5239: goto B5239;
      5265: goto B5265;
      5270: goto B5270;
      5272: goto B5272;
      5275: goto B5275;
      5284: goto B5284;
      5287: goto B5287;
      5300: goto B5300;
      5305: goto B5305;
      5313: goto B5313;
      5316: goto B5316;
      5318: goto B5318;
      5321: goto B5321;
      5328: goto B5328;
      5337: goto B5337;
      5344: goto B5344;
      5353: goto B5353;
      5361: goto B5361;
      5375: goto B5375;
      5414: goto B5414;
      5419: goto B5419;
      5425: goto B5425;
      5427: goto B5427;
      5437: goto B5437;
      5472: goto B5472;
      5478: goto B5478;
      5485: goto B5485;
      5492: goto B5492;
      5498: goto B5498;
      5506: goto B5506;
      5512: goto B5512;
      5525: goto B5525;
      5559: goto B5559;
      5567: goto B5567;
      5575: goto B5575;
      5588: goto B5588;
    else D.Trap('invalid continuation') end;
  B5239:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v6 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 = 2147483520);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(5270); goto B5270 end end else begin D.Step(5265); goto B5265 end;
  B5265:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5270); goto B5270 end;
  B5270:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5275); goto B5275 end else begin D.Step(5272); goto B5272 end;
  B5272:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B5275:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5287); goto B5287 end else begin D.Step(5284); goto B5284 end;
  B5284:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B5287:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v4);
    PC := 5300;
    D.Invoke(D.Target(4),15);
    Exit;
  B5300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5305;
    D.Enter(29,D.Frame^);
    Exit;
  B5305:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v3);
    PC := 5313;
    D.Invoke(D.Target(4),12);
    Exit;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(5318); goto B5318 end else begin D.Step(5316); goto B5316 end;
  B5316:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5318:
    PC := 5321;
    D.Invoke(D.Target(4),33);
    Exit;
  B5321:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5337); goto B5337 end else begin D.Step(5328); goto B5328 end;
  B5328:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(16) * (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(5344); goto B5344 end;
  B5337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(16) * (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(5344); goto B5344 end;
  B5344:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5353;
    D.Invoke(D.Target(4),28);
    Exit;
  B5353:
    D.Words[D.Check(D.Frame^+11)] := 128;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5575); goto B5575 end else begin D.Step(5361); goto B5361 end;
  B5361:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5414); goto B5414 end else begin D.Step(5375); goto B5375 end;
  B5375:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(0) shl (4 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Pool()+21;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (0<0) or (0>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(0) shl (4 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(Int64(v12)+13)] := 4;
    v13 := D.Words[D.Check(D.Frame^+9)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+10)];
    if (0<0) or (0>v14) then D.Trap('range');
    v15 := LongInt(Cardinal(0) shl (4 and 31));
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.Check(Int64(v16)+12)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 1;
    begin D.Step(5414); goto B5414 end;
  B5414:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5567); goto B5567 end else begin D.Step(5419); goto B5419 end;
  B5419:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5425;
    D.Enter(28,D.Frame^);
    Exit;
  B5425:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5525); goto B5525 end else begin D.Step(5427); goto B5427 end;
  B5427:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Pool()+22;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5525); goto B5525 end else begin D.Step(5437); goto B5437 end;
  B5437:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v6) + (8));
    D.ForwardWords(v5,v7,8);
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (4 and 31));
    v12 := LongInt(Int64(v8) + (v11));
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v12)+12)] := v14;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := v16 and (1024);
    if v17=0 then begin D.Step(5478); goto B5478 end else begin D.Step(5472); goto B5472 end;
  B5472:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := v1 or (8);
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(5478); goto B5478 end;
  B5478:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (16);
    if v3=0 then begin D.Step(5492); goto B5492 end else begin D.Step(5485); goto B5485 end;
  B5485:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := v1 or (32);
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(5492); goto B5492 end;
  B5492:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(5506); goto B5506 end else begin D.Step(5498); goto B5498 end;
  B5498:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := v1 or (4);
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(5512); goto B5512 end;
  B5506:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := v1 or (2);
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(5512); goto B5512 end;
  B5512:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v5)+13)] := v6;
    begin D.Step(5559); goto B5559 end;
  B5525:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Pool()+23;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (4 and 31));
    v12 := LongInt(Int64(v8) + (v11));
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+15)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := LongInt(Cardinal(v15) shl (4 and 31));
    v18 := LongInt(Int64(v14) + (v17));
    D.Words[D.Check(Int64(v18)+13)] := 0;
    begin D.Step(5559); goto B5559 end;
  B5559:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(5414); goto B5414 end;
  B5567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    begin D.Step(5575); goto B5575 end;
  B5575:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 5588;
    D.Invoke(D.Target(4),29);
    Exit;
  B5588:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5590, B5598, B5603, B5605, B5608, B5616, B5619, B5627, B5633, B5637, B5644, B5654, B5663, B5668, B5671, B5673, B5680, B5683, B5696, B5699, B5704, B5709, B5712, B5714, B5721, B5724, B5735, B5750, B5752, B5785, B5789, B5796, B5798, B5813, B5820;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      5590: goto B5590;
      5598: goto B5598;
      5603: goto B5603;
      5605: goto B5605;
      5608: goto B5608;
      5616: goto B5616;
      5619: goto B5619;
      5627: goto B5627;
      5633: goto B5633;
      5637: goto B5637;
      5644: goto B5644;
      5654: goto B5654;
      5663: goto B5663;
      5668: goto B5668;
      5671: goto B5671;
      5673: goto B5673;
      5680: goto B5680;
      5683: goto B5683;
      5696: goto B5696;
      5699: goto B5699;
      5704: goto B5704;
      5709: goto B5709;
      5712: goto B5712;
      5714: goto B5714;
      5721: goto B5721;
      5724: goto B5724;
      5735: goto B5735;
      5750: goto B5750;
      5752: goto B5752;
      5785: goto B5785;
      5789: goto B5789;
      5796: goto B5796;
      5798: goto B5798;
      5813: goto B5813;
      5820: goto B5820;
    else D.Trap('invalid continuation') end;
  B5590:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5603); goto B5603 end end else begin D.Step(5598); goto B5598 end;
  B5598:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5603); goto B5603 end;
  B5603:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5608); goto B5608 end else begin D.Step(5605); goto B5605 end;
  B5605:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B5608:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(5619); goto B5619 end else begin D.Step(5616); goto B5616 end;
  B5616:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B5619:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    if v3=0 then begin D.Step(5633); goto B5633 end else begin D.Step(5627); goto B5627 end;
  B5627:
    D.Words[D.Check(D.Frame^+14)] := 4095;
    begin D.Step(5637); goto B5637 end;
  B5633:
    D.Words[D.Check(D.Frame^+14)] := 65535;
    begin D.Step(5637); goto B5637 end;
  B5637:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 5644;
    D.Invoke(D.Target(4),15);
    Exit;
  B5644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    begin D.Step(5654); goto B5654 end;
  B5654:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(5699); goto B5699 end else begin D.Step(5663); goto B5663 end;
  B5663:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5671); goto B5671 end end else begin D.Step(5668); goto B5668 end;
  B5668:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(5671); goto B5671 end;
  B5671:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5683); goto B5683 end else begin D.Step(5673); goto B5673 end;
  B5673:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 5680;
    D.Invoke(D.Target(4),12);
    Exit;
  B5680:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B5683:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    Dec(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5696;
    D.Enter(15,D.Frame^);
    Exit;
  B5696:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(5654); goto B5654 end;
  B5699:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5813); goto B5813 end else begin D.Step(5704); goto B5704 end;
  B5704:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5712); goto B5712 end end else begin D.Step(5709); goto B5709 end;
  B5709:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(5712); goto B5712 end;
  B5712:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5714); goto B5714 end;
  B5714:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 5721;
    D.Invoke(D.Target(4),12);
    Exit;
  B5721:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B5724:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5735;
    D.Enter(41,D.Frame^);
    Exit;
  B5735:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v1) * (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(5752); goto B5752 end else begin D.Step(5750); goto B5750 end;
  B5750:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(5752); goto B5752 end;
  B5752:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v5) * (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+8)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+14)];
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+8)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v13) * (v16));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    PC := 5785;
    D.Enter(11,D.Frame^);
    Exit;
  B5785:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(5798); goto B5798 end else begin D.Step(5789); goto B5789 end;
  B5789:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 5796;
    D.Invoke(D.Target(4),12);
    Exit;
  B5796:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5798:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+11);
    v6 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v5)],v6);
    begin D.Step(5699); goto B5699 end;
  B5813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 5820;
    D.Invoke(D.Target(4),12);
    Exit;
  B5820:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B5822, B5828, B5843, B5851, B5855, B5858;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5822: goto B5822;
      5828: goto B5828;
      5843: goto B5843;
      5851: goto B5851;
      5855: goto B5855;
      5858: goto B5858;
    else D.Trap('invalid continuation') end;
  B5822:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5843); goto B5843 end else begin D.Step(5828); goto B5828 end;
  B5828:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 5843;
    D.Invoke(D.Target(4),29);
    Exit;
  B5843:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v3);
    PC := 5851;
    D.Invoke(D.Target(4),12);
    Exit;
  B5851:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 5855;
    D.Invoke(D.Target(4),12);
    Exit;
  B5855:
    PC := 5858;
    D.Invoke(D.Target(4),7);
    Exit;
  B5858:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B5859, B5883, B5888, B5890, B5893, B5902, B5905, B5913, B5917, B5919, B5928, B5935, B5937, B5940, B5948, B5952, B5959, B5967, B5969, B5972, B5980, B5985, B5990, B5994, B5996, B5998, B6003, B6008, B6014, B6016, B6025, B6034, B6039, B6045, B6047, B6052, B6064, B6079, B6084, B6089, B6095, B6097, B6100, B6117, B6122, B6125, B6132, B6133, B6146, B6150, B6156, B6162, B6185, B6199, B6211, B6223, B6224, B6231, B6235, B6241, B6245, B6246, B6249;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5859: goto B5859;
      5883: goto B5883;
      5888: goto B5888;
      5890: goto B5890;
      5893: goto B5893;
      5902: goto B5902;
      5905: goto B5905;
      5913: goto B5913;
      5917: goto B5917;
      5919: goto B5919;
      5928: goto B5928;
      5935: goto B5935;
      5937: goto B5937;
      5940: goto B5940;
      5948: goto B5948;
      5952: goto B5952;
      5959: goto B5959;
      5967: goto B5967;
      5969: goto B5969;
      5972: goto B5972;
      5980: goto B5980;
      5985: goto B5985;
      5990: goto B5990;
      5994: goto B5994;
      5996: goto B5996;
      5998: goto B5998;
      6003: goto B6003;
      6008: goto B6008;
      6014: goto B6014;
      6016: goto B6016;
      6025: goto B6025;
      6034: goto B6034;
      6039: goto B6039;
      6045: goto B6045;
      6047: goto B6047;
      6052: goto B6052;
      6064: goto B6064;
      6079: goto B6079;
      6084: goto B6084;
      6089: goto B6089;
      6095: goto B6095;
      6097: goto B6097;
      6100: goto B6100;
      6117: goto B6117;
      6122: goto B6122;
      6125: goto B6125;
      6132: goto B6132;
      6133: goto B6133;
      6146: goto B6146;
      6150: goto B6150;
      6156: goto B6156;
      6162: goto B6162;
      6185: goto B6185;
      6199: goto B6199;
      6211: goto B6211;
      6223: goto B6223;
      6224: goto B6224;
      6231: goto B6231;
      6235: goto B6235;
      6241: goto B6241;
      6245: goto B6245;
      6246: goto B6246;
      6249: goto B6249;
    else D.Trap('invalid continuation') end;
  B5859:
    D.SaveValues();
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v3;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5888); goto B5888 end end else begin D.Step(5883); goto B5883 end;
  B5883:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5888); goto B5888 end;
  B5888:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5893); goto B5893 end else begin D.Step(5890); goto B5890 end;
  B5890:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B5893:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5905); goto B5905 end else begin D.Step(5902); goto B5902 end;
  B5902:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B5905:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5913;
    D.Enter(30,D.Frame^);
    Exit;
  B5913:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=0 then begin D.Step(5919); goto B5919 end else begin D.Step(5917); goto B5917 end;
  B5917:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5919:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Pool()+24;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5935); goto B5935 end end else begin D.Step(5928); goto B5928 end;
  B5928:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Pool()+25;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(5935); goto B5935 end;
  B5935:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5940); goto B5940 end else begin D.Step(5937); goto B5937 end;
  B5937:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B5940:
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    PC := 5948;
    D.Invoke(D.Target(4),6);
    Exit;
  B5948:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 5952;
    D.Invoke(D.Target(4),15);
    Exit;
  B5952:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 5959;
    D.Invoke(D.Target(4),15);
    Exit;
  B5959:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(5972); goto B5972 end else begin D.Step(5967); goto B5967 end;
  B5967:
    PC := 5969;
    D.Enter(48,D.Frame^);
    Exit;
  B5969:
    D.ResultWord(161);
    D.ReturnFrame();
    Exit;
  B5972:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5985); goto B5985 end else begin D.Step(5980); goto B5980 end;
  B5980:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+23)] := 0;
    begin D.Step(5985); goto B5985 end;
  B5985:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5990;
    D.Enter(29,D.Frame^);
    Exit;
  B5990:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=0 then begin D.Step(5998); goto B5998 end else begin D.Step(5994); goto B5994 end;
  B5994:
    PC := 5996;
    D.Enter(48,D.Frame^);
    Exit;
  B5996:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5998:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(6003); goto B6003 end;
  B6003:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6039); goto B6039 end else begin D.Step(6008); goto B6008 end;
  B6008:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6014;
    D.Enter(28,D.Frame^);
    Exit;
  B6014:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6034); goto B6034 end else begin D.Step(6016); goto B6016 end;
  B6016:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v2) + (8));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(6034); goto B6034 end else begin D.Step(6025); goto B6025 end;
  B6025:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(6034); goto B6034 end;
  B6034:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6003); goto B6003 end;
  B6039:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6125); goto B6125 end else begin D.Step(6045); goto B6045 end;
  B6045:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(6047); goto B6047 end;
  B6047:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6084); goto B6084 end else begin D.Step(6052); goto B6052 end;
  B6052:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    if v6=0 then begin D.Step(6084); goto B6084 end else begin D.Step(6064); goto B6064 end;
  B6064:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := Ord(v6 <> 229);
    if v7=0 then begin D.Step(6084); goto B6084 end else begin D.Step(6079); goto B6079 end;
  B6079:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6047); goto B6047 end;
  B6084:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(6133); goto B6133 end else begin D.Step(6089); goto B6089 end;
  B6089:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6100); goto B6100 end else begin D.Step(6095); goto B6095 end;
  B6095:
    PC := 6097;
    D.Enter(48,D.Frame^);
    Exit;
  B6097:
    D.ResultWord(167);
    D.ReturnFrame();
    Exit;
  B6100:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.ExternalWord(D.Target(4),9);
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 6117;
    D.Invoke(D.Target(4),29);
    Exit;
  B6117:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6122;
    D.Enter(40,D.Frame^);
    Exit;
  B6122:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(6133); goto B6133 end;
  B6125:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6132;
    D.Enter(2,D.Frame^);
    Exit;
  B6132:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(6133); goto B6133 end;
  B6133:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 6146;
    D.Invoke(D.Target(4),29);
    Exit;
  B6146:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6224); goto B6224 end else begin D.Step(6150); goto B6150 end;
  B6150:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6162); goto B6162 end else begin D.Step(6156); goto B6156 end;
  B6156:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+23);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(6162); goto B6162 end;
  B6162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+19)];
    v9 := v8 or (1);
    D.Words[D.Check(Int64(v6)+19)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=0 then begin D.Step(6199); goto B6199 end else begin D.Step(6185); goto B6185 end;
  B6185:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := v3 or (1024);
    D.Words[D.Check(Int64(v1)+19)] := v4;
    begin D.Step(6211); goto B6211 end;
  B6199:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := v3 and not (1024);
    D.Words[D.Check(Int64(v1)+19)] := v4;
    begin D.Step(6211); goto B6211 end;
  B6211:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+23)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 6223;
    D.Enter(25,D.Frame^);
    Exit;
  B6223:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(6224); goto B6224 end;
  B6224:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 6231;
    D.Invoke(D.Target(4),12);
    Exit;
  B6231:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 6235;
    D.Invoke(D.Target(4),12);
    Exit;
  B6235:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6246); goto B6246 end else begin D.Step(6241); goto B6241 end;
  B6241:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 6245;
    D.Enter(27,D.Frame^);
    Exit;
  B6245:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(6246); goto B6246 end;
  B6246:
    PC := 6249;
    D.Invoke(D.Target(4),7);
    Exit;
  B6249:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B6251, B6268, B6272, B6274, B6278, B6283, B6289, B6291, B6301, B6311, B6316, B6321, B6334;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6251: goto B6251;
      6268: goto B6268;
      6272: goto B6272;
      6274: goto B6274;
      6278: goto B6278;
      6283: goto B6283;
      6289: goto B6289;
      6291: goto B6291;
      6301: goto B6301;
      6311: goto B6311;
      6316: goto B6316;
      6321: goto B6321;
      6334: goto B6334;
    else D.Trap('invalid continuation') end;
  B6251:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6268;
    D.Enter(29,D.Frame^);
    Exit;
  B6268:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(6274); goto B6274 end else begin D.Step(6272); goto B6272 end;
  B6272:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6274:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(6278); goto B6278 end;
  B6278:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6321); goto B6321 end else begin D.Step(6283); goto B6283 end;
  B6283:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6289;
    D.Enter(28,D.Frame^);
    Exit;
  B6289:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6316); goto B6316 end else begin D.Step(6291); goto B6291 end;
  B6291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Pool()+26;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(6316); goto B6316 end else begin D.Step(6301); goto B6301 end;
  B6301:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Pool()+27;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(6316); goto B6316 end else begin D.Step(6311); goto B6311 end;
  B6311:
    D.Words[D.Check(D.Frame^+9)] := 143;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(6316); goto B6316 end;
  B6316:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6278); goto B6278 end;
  B6321:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 6334;
    D.Invoke(D.Target(4),29);
    Exit;
  B6334:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B6336, B6351, B6356, B6358, B6361, B6370, B6373, B6380, B6384, B6386, B6389, B6398, B6402, B6405, B6407, B6411, B6418, B6426, B6434, B6437, B6438, B6442, B6463, B6470, B6485, B6492, B6496, B6499, B6503, B6507, B6509;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6336: goto B6336;
      6351: goto B6351;
      6356: goto B6356;
      6358: goto B6358;
      6361: goto B6361;
      6370: goto B6370;
      6373: goto B6373;
      6380: goto B6380;
      6384: goto B6384;
      6386: goto B6386;
      6389: goto B6389;
      6398: goto B6398;
      6402: goto B6402;
      6405: goto B6405;
      6407: goto B6407;
      6411: goto B6411;
      6418: goto B6418;
      6426: goto B6426;
      6434: goto B6434;
      6437: goto B6437;
      6438: goto B6438;
      6442: goto B6442;
      6463: goto B6463;
      6470: goto B6470;
      6485: goto B6485;
      6492: goto B6492;
      6496: goto B6496;
      6499: goto B6499;
      6503: goto B6503;
      6507: goto B6507;
      6509: goto B6509;
    else D.Trap('invalid continuation') end;
  B6336:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(6356); goto B6356 end end else begin D.Step(6351); goto B6351 end;
  B6351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6356); goto B6356 end;
  B6356:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6361); goto B6361 end else begin D.Step(6358); goto B6358 end;
  B6358:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B6361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6373); goto B6373 end else begin D.Step(6370); goto B6370 end;
  B6370:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B6373:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6380;
    D.Enter(30,D.Frame^);
    Exit;
  B6380:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(6386); goto B6386 end else begin D.Step(6384); goto B6384 end;
  B6384:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6386:
    PC := 6389;
    D.Invoke(D.Target(4),6);
    Exit;
  B6389:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 6398;
    D.Enter(33,D.Frame^);
    Exit;
  B6398:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(6407); goto B6407 end else begin D.Step(6402); goto B6402 end;
  B6402:
    PC := 6405;
    D.Invoke(D.Target(4),7);
    Exit;
  B6405:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6407:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 6411;
    D.Invoke(D.Target(4),15);
    Exit;
  B6411:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 6418;
    D.Invoke(D.Target(4),15);
    Exit;
  B6418:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(6485); goto B6485 end else begin D.Step(6426); goto B6426 end;
  B6426:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(6438); goto B6438 end else begin D.Step(6434); goto B6434 end;
  B6434:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6437;
    D.Enter(49,D.Frame^);
    Exit;
  B6437:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(6438); goto B6438 end;
  B6438:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6485); goto B6485 end else begin D.Step(6442); goto B6442 end;
  B6442:
    D.Words[D.Check(D.Frame^+9)] := 229;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(D.Frame^+9);
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Cardinal(v7) shl (5 and 31));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6463;
    D.Enter(24,D.Frame^);
    Exit;
  B6463:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6485); goto B6485 end else begin D.Step(6470); goto B6470 end;
  B6470:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+23)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+6)] := v5;
    begin D.Step(6485); goto B6485 end;
  B6485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 6492;
    D.Invoke(D.Target(4),12);
    Exit;
  B6492:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 6496;
    D.Invoke(D.Target(4),12);
    Exit;
  B6496:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6499;
    D.Enter(27,D.Frame^);
    Exit;
  B6499:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 6503;
    D.Invoke(D.Target(4),7);
    Exit;
  B6503:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6509); goto B6509 end else begin D.Step(6507); goto B6507 end;
  B6507:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(6509); goto B6509 end;
  B6509:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B6511, B6521, B6526, B6528, B6531, B6540, B6543, B6550;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6511: goto B6511;
      6521: goto B6521;
      6526: goto B6526;
      6528: goto B6528;
      6531: goto B6531;
      6540: goto B6540;
      6543: goto B6543;
      6550: goto B6550;
    else D.Trap('invalid continuation') end;
  B6511:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(6526); goto B6526 end end else begin D.Step(6521); goto B6521 end;
  B6521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6526); goto B6526 end;
  B6526:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6531); goto B6531 end else begin D.Step(6528); goto B6528 end;
  B6528:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B6531:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6543); goto B6543 end else begin D.Step(6540); goto B6540 end;
  B6540:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B6543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v3);
    PC := 6550;
    D.Enter(19,D.Frame^);
    Exit;
  B6550:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+15)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v8) * (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) - (v14));
    D.Words[D.Check(Int64(v4)+0)] := v15;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B6572;
  var v1, v2: LongInt;
  begin
    case PC of
      6572: goto B6572;
    else D.Trap('invalid continuation') end;
  B6572:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B6578, B6587, B6592, B6594, B6597, B6605, B6608, B6613, B6616, B6620, B6627, B6631, B6639, B6643;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6578: goto B6578;
      6587: goto B6587;
      6592: goto B6592;
      6594: goto B6594;
      6597: goto B6597;
      6605: goto B6605;
      6608: goto B6608;
      6613: goto B6613;
      6616: goto B6616;
      6620: goto B6620;
      6627: goto B6627;
      6631: goto B6631;
      6639: goto B6639;
      6643: goto B6643;
    else D.Trap('invalid continuation') end;
  B6578:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6592); goto B6592 end end else begin D.Step(6587); goto B6587 end;
  B6587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6592); goto B6592 end;
  B6592:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6597); goto B6597 end else begin D.Step(6594); goto B6594 end;
  B6594:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B6597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(6608); goto B6608 end else begin D.Step(6605); goto B6605 end;
  B6605:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B6608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6616); goto B6616 end else begin D.Step(6613); goto B6613 end;
  B6613:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B6616:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 6620;
    D.Invoke(D.Target(4),15);
    Exit;
  B6620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 6627;
    D.Invoke(D.Target(4),15);
    Exit;
  B6627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6631;
    D.Enter(38,D.Frame^);
    Exit;
  B6631:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v3);
    PC := 6639;
    D.Invoke(D.Target(4),12);
    Exit;
  B6639:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 6643;
    D.Invoke(D.Target(4),12);
    Exit;
  B6643:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B6645, B6653, B6670, B6675, B6679;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6645: goto B6645;
      6653: goto B6653;
      6670: goto B6670;
      6675: goto B6675;
      6679: goto B6679;
    else D.Trap('invalid continuation') end;
  B6645:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6670); goto B6670 end else begin D.Step(6653); goto B6653 end;
  B6653:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) + (3));
    v8 := SarLongInt(v7,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 6670;
    D.Invoke(D.Target(4),29);
    Exit;
  B6670:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 6675;
    D.Invoke(D.Target(7),10);
    Exit;
  B6675:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 6679;
    D.Invoke(D.Target(4),7);
    Exit;
  B6679:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B6680;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6680: goto B6680;
    else D.Trap('invalid continuation') end;
  B6680:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B6694;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      6694: goto B6694;
    else D.Trap('invalid continuation') end;
  B6694:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+11)];
    if (v12<0) or (v12>v14) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := SarLongInt(v15,8 and 31);
    D.Bytes[D.ByteIndex(v10,v12)] := Byte(v16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B6721, B6754, B6758, B6762, B6765, B6767, B6775, B6779, B6781, B6783, B6792, B6801, B6809, B6815, B6817, B6824, B6829, B6831, B6836, B6845, B6868, B6875, B6877, B6882, B6885, B6887, B6889, B6903, B6908, B6910, B6913, B6929, B6959, B6961, B6964, B6982, B6986, B6992, B6996, B7003, B7008, B7012, B7016, B7021, B7027, B7033, B7038, B7043, B7054, B7060, B7065, B7076, B7080, B7082, B7084, B7095, B7098, B7104, B7108, B7111, B7117, B7139, B7143, B7145, B7147, B7158, B7163, B7168, B7179, B7186, B7207, B7211, B7213, B7215, B7220, B7222;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      6721: goto B6721;
      6754: goto B6754;
      6758: goto B6758;
      6762: goto B6762;
      6765: goto B6765;
      6767: goto B6767;
      6775: goto B6775;
      6779: goto B6779;
      6781: goto B6781;
      6783: goto B6783;
      6792: goto B6792;
      6801: goto B6801;
      6809: goto B6809;
      6815: goto B6815;
      6817: goto B6817;
      6824: goto B6824;
      6829: goto B6829;
      6831: goto B6831;
      6836: goto B6836;
      6845: goto B6845;
      6868: goto B6868;
      6875: goto B6875;
      6877: goto B6877;
      6882: goto B6882;
      6885: goto B6885;
      6887: goto B6887;
      6889: goto B6889;
      6903: goto B6903;
      6908: goto B6908;
      6910: goto B6910;
      6913: goto B6913;
      6929: goto B6929;
      6959: goto B6959;
      6961: goto B6961;
      6964: goto B6964;
      6982: goto B6982;
      6986: goto B6986;
      6992: goto B6992;
      6996: goto B6996;
      7003: goto B7003;
      7008: goto B7008;
      7012: goto B7012;
      7016: goto B7016;
      7021: goto B7021;
      7027: goto B7027;
      7033: goto B7033;
      7038: goto B7038;
      7043: goto B7043;
      7054: goto B7054;
      7060: goto B7060;
      7065: goto B7065;
      7076: goto B7076;
      7080: goto B7080;
      7082: goto B7082;
      7084: goto B7084;
      7095: goto B7095;
      7098: goto B7098;
      7104: goto B7104;
      7108: goto B7108;
      7111: goto B7111;
      7117: goto B7117;
      7139: goto B7139;
      7143: goto B7143;
      7145: goto B7145;
      7147: goto B7147;
      7158: goto B7158;
      7163: goto B7163;
      7168: goto B7168;
      7179: goto B7179;
      7186: goto B7186;
      7207: goto B7207;
      7211: goto B7211;
      7213: goto B7213;
      7215: goto B7215;
      7220: goto B7220;
      7222: goto B7222;
    else D.Trap('invalid continuation') end;
  B6721:
    D.SaveValues();
    D.Reserve(11);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v5,v7);
    v9 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+9)] := v9;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v10 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Check(D.Frame^+10);
    v12 := D.Check(D.Frame^+11);
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.Words[D.Check(Int64(v11)+0)] := 2147483520;
    PC := 6754;
    D.Invoke(D.Target(4),6);
    Exit;
  B6754:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6758;
    D.Invoke(D.Target(7),9);
    Exit;
  B6758:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(6767); goto B6767 end else begin D.Step(6762); goto B6762 end;
  B6762:
    PC := 6765;
    D.Invoke(D.Target(4),7);
    Exit;
  B6765:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6767:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6775;
    D.Invoke(D.Target(5),22);
    Exit;
  B6775:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(6783); goto B6783 end else begin D.Step(6779); goto B6779 end;
  B6779:
    PC := 6781;
    D.Enter(55,D.Frame^);
    Exit;
  B6781:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6783:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 9);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6875); goto B6875 end end else begin D.Step(6792); goto B6792 end;
  B6792:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 512);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6875); goto B6875 end end else begin D.Step(6801); goto B6801 end;
  B6801:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 40);
    if v3=0 then begin D.ResultWord(0); begin D.Step(6815); goto B6815 end end else begin D.Step(6809); goto B6809 end;
  B6809:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 80);
    D.ResultWord(v3);
    begin D.Step(6815); goto B6815 end;
  B6815:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6875); goto B6875 end end else begin D.Step(6817); goto B6817 end;
  B6817:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.ResultWord(0); begin D.Step(6829); goto B6829 end end else begin D.Step(6824); goto B6824 end;
  B6824:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 2);
    D.ResultWord(v3);
    begin D.Step(6829); goto B6829 end;
  B6829:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6875); goto B6875 end end else begin D.Step(6831); goto B6831 end;
  B6831:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6875); goto B6875 end end else begin D.Step(6836); goto B6836 end;
  B6836:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(6875); goto B6875 end end else begin D.Step(6845); goto B6845 end;
  B6845:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := LongInt(Int64(v5) * (v11));
    v13 := D.Words[D.Check(D.Frame^+20)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := Ord(v12 <> v14);
    if v15<>0 then begin D.ResultWord(1); begin D.Step(6875); goto B6875 end end else begin D.Step(6868); goto B6868 end;
  B6868:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 65535);
    D.ResultWord(v3);
    begin D.Step(6875); goto B6875 end;
  B6875:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6882); goto B6882 end else begin D.Step(6877); goto B6877 end;
  B6877:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    begin D.Step(6882); goto B6882 end;
  B6882:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(6889); goto B6889 end else begin D.Step(6885); goto B6885 end;
  B6885:
    PC := 6887;
    D.Enter(55,D.Frame^);
    Exit;
  B6887:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6889:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 6903;
    D.Invoke(D.Target(4),28);
    Exit;
  B6903:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6913); goto B6913 end else begin D.Step(6908); goto B6908 end;
  B6908:
    PC := 6910;
    D.Enter(55,D.Frame^);
    Exit;
  B6910:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B6913:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) + (3));
    v8 := SarLongInt(v7,2 and 31);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 6929;
    D.Invoke(D.Target(12),3);
    Exit;
  B6929:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v5) + (2));
    v7 := LongInt(Int64(v6) * (3));
    v8 := LongInt(Int64(v7) + (1));
    v9 := SarLongInt(v8,1 and 31);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdDiv);
    D.Words[D.Check(D.Frame^+14)] := v16;
    v17 := Ord(v16 <= 0);
    if v17=0 then begin D.Step(6964); goto B6964 end else begin D.Step(6959); goto B6959 end;
  B6959:
    PC := 6961;
    D.Enter(55,D.Frame^);
    Exit;
  B6961:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B6964:
    D.Words[D.Check(D.Frame^+13)] := 248;
    v1 := 248 or (4);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v7 = 8);
    if v8=0 then begin D.Step(6986); goto B6986 end else begin D.Step(6982); goto B6982 end;
  B6982:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 or (2);
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(6986); goto B6986 end;
  B6986:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(6996); goto B6996 end else begin D.Step(6992); goto B6992 end;
  B6992:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 or (1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(6996); goto B6996 end;
  B6996:
    D.Words[D.Check(D.Frame^+15)] := 1;
    D.ResultWord(0);
    D.ResultWord(233);
    PC := 7003;
    D.Enter(56,D.Frame^);
    Exit;
  B7003:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(11);
    D.ResultWord(v2);
    PC := 7008;
    D.Enter(57,D.Frame^);
    Exit;
  B7008:
    D.ResultWord(13);
    D.ResultWord(2);
    PC := 7012;
    D.Enter(56,D.Frame^);
    Exit;
  B7012:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 7016;
    D.Enter(57,D.Frame^);
    Exit;
  B7016:
    D.ResultWord(16);
    D.ResultWord(2);
    PC := 7021;
    D.Enter(56,D.Frame^);
    Exit;
  B7021:
    D.ResultWord(17);
    D.ResultWord(112);
    PC := 7027;
    D.Enter(57,D.Frame^);
    Exit;
  B7027:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(19);
    D.ResultWord(v2);
    PC := 7033;
    D.Enter(57,D.Frame^);
    Exit;
  B7033:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(21);
    D.ResultWord(v1);
    PC := 7038;
    D.Enter(56,D.Frame^);
    Exit;
  B7038:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 7043;
    D.Enter(57,D.Frame^);
    Exit;
  B7043:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(24);
    D.ResultWord(v6);
    PC := 7054;
    D.Enter(57,D.Frame^);
    Exit;
  B7054:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(26);
    D.ResultWord(v2);
    PC := 7060;
    D.Enter(57,D.Frame^);
    Exit;
  B7060:
    D.ResultWord(28);
    D.ResultWord(0);
    PC := 7065;
    D.Enter(57,D.Frame^);
    Exit;
  B7065:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Check(D.Frame^+19);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 7076;
    D.Enter(12,D.Frame^);
    Exit;
  B7076:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(7084); goto B7084 end else begin D.Step(7080); goto B7080 end;
  B7080:
    PC := 7082;
    D.Enter(55,D.Frame^);
    Exit;
  B7082:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7084:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (3));
    v5 := SarLongInt(v4,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 7095;
    D.Invoke(D.Target(12),3);
    Exit;
  B7095:
    D.Words[D.Check(D.Frame^+18)] := 0;
    begin D.Step(7098); goto B7098 end;
  B7098:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(7168); goto B7168 end else begin D.Step(7104); goto B7104 end;
  B7104:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 7108;
    D.Enter(56,D.Frame^);
    Exit;
  B7108:
    D.Words[D.Check(D.Frame^+17)] := 0;
    begin D.Step(7111); goto B7111 end;
  B7111:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7163); goto B7163 end else begin D.Step(7117); goto B7117 end;
  B7117:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := LongInt(Int64(v10) * (v12));
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Check(D.Frame^+19);
    D.ResultWord(v3);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(0);
    D.ResultWord(v15);
    PC := 7139;
    D.Enter(12,D.Frame^);
    Exit;
  B7139:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(7147); goto B7147 end else begin D.Step(7143); goto B7143 end;
  B7143:
    PC := 7145;
    D.Enter(55,D.Frame^);
    Exit;
  B7145:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7147:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (3));
    v5 := SarLongInt(v4,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 7158;
    D.Invoke(D.Target(12),3);
    Exit;
  B7158:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7111); goto B7111 end;
  B7163:
    v1 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7098); goto B7098 end;
  B7168:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(3584,v2,kdDiv);
    D.Words[D.Check(D.Frame^+16)] := v3;
    D.Words[D.Check(D.Frame^+17)] := 0;
    begin D.Step(7179); goto B7179 end;
  B7179:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7220); goto B7220 end else begin D.Step(7186); goto B7186 end;
  B7186:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(2) * (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Int64(v9) * (v11));
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Check(D.Frame^+19);
    D.ResultWord(v3);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(v14);
    PC := 7207;
    D.Enter(12,D.Frame^);
    Exit;
  B7207:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(7215); goto B7215 end else begin D.Step(7211); goto B7211 end;
  B7211:
    PC := 7213;
    D.Enter(55,D.Frame^);
    Exit;
  B7213:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7215:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7179); goto B7179 end;
  B7220:
    PC := 7222;
    D.Enter(55,D.Frame^);
    Exit;
  B7222:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B7224;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7224: goto B7224;
    else D.Trap('invalid continuation') end;
  B7224:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B7232;
  var v1, v2: LongInt;
  begin
    case PC of
      7232: goto B7232;
    else D.Trap('invalid continuation') end;
  B7232:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B7239;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      7239: goto B7239;
    else D.Trap('invalid continuation') end;
  B7239:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-4)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-4)] := v4;
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := SarLongInt(v7,2 and 31);
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Reserve(v9);
    D.Store(v9);
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := D.Take();
    D.ForwardWords(v10,v11,v12);
    D.Words[D.Check(D.Frame^-1)] := v10;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := v14 div 4+1;
    v16 := D.Reserve(v15);
    D.Words[D.Check(D.Frame^+8)] := v16;
    D.CopyWords(v16,v13,v15);
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B7281, B7287, B7291, B7295, B7307, B7315, B7316, B7319, B7321, B7328, B7344, B7353;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7281: goto B7281;
      7287: goto B7287;
      7291: goto B7291;
      7295: goto B7295;
      7307: goto B7307;
      7315: goto B7315;
      7316: goto B7316;
      7319: goto B7319;
      7321: goto B7321;
      7328: goto B7328;
      7344: goto B7344;
      7353: goto B7353;
    else D.Trap('invalid continuation') end;
  B7281:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 7287;
    D.Enter(14,D.Frame^);
    Exit;
  B7287:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(9)];
    if v2=0 then begin D.Step(7295); goto B7295 end else begin D.Step(7291); goto B7291 end;
  B7291:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(7316); goto B7316 end;
  B7295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Check(Int64(v5)+20);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 7307;
    D.Invoke(D.Target(5),22);
    Exit;
  B7307:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 7315;
    D.Invoke(D.Target(7),10);
    Exit;
  B7315:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(7316); goto B7316 end;
  B7316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(7321); goto B7321 end else begin D.Step(7319); goto B7319 end;
  B7319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+18)];
    if v3=0 then begin D.Step(7344); goto B7344 end else begin D.Step(7328); goto B7328 end;
  B7328:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+17);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+18)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 7344;
    D.Invoke(D.Target(4),29);
    Exit;
  B7344:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    PC := 7353;
    D.Invoke(D.Target(4),29);
    Exit;
  B7353:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B7355, B7364, B7365, B7369, B7380, B7394, B7403, B7404, B7412, B7430, B7440;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7355: goto B7355;
      7364: goto B7364;
      7365: goto B7365;
      7369: goto B7369;
      7380: goto B7380;
      7394: goto B7394;
      7403: goto B7403;
      7404: goto B7404;
      7412: goto B7412;
      7430: goto B7430;
      7440: goto B7440;
    else D.Trap('invalid continuation') end;
  B7355:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7365); goto B7365 end else begin D.Step(7364); goto B7364 end;
  B7364:
    D.ReturnFrame();
    Exit;
  B7365:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7404); goto B7404 end else begin D.Step(7369); goto B7369 end;
  B7369:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.ExternalWord(D.Target(5),2);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(7404); goto B7404 end else begin D.Step(7380); goto B7380 end;
  B7380:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Check(Int64(v7)+20);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 7394;
    D.Invoke(D.Target(5),22);
    Exit;
  B7394:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 7403;
    D.Invoke(D.Target(7),10);
    Exit;
  B7403:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(7404); goto B7404 end;
  B7404:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+18)];
    if v4=0 then begin D.Step(7430); goto B7430 end else begin D.Step(7412); goto B7412 end;
  B7412:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+17);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+18)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 7430;
    D.Invoke(D.Target(4),29);
    Exit;
  B7430:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(34);
    PC := 7440;
    D.Invoke(D.Target(4),29);
    Exit;
  B7440:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B7441;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7441: goto B7441;
    else D.Trap('invalid continuation') end;
  B7441:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>511) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B7451;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      7451: goto B7451;
    else D.Trap('invalid continuation') end;
  B7451:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>511) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>511) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    v11 := LongInt(Cardinal(v10) shl (8 and 31));
    v12 := LongInt(Int64(v5) + (v11));
    D.ResultWord(v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B7474, B7494, B7500, B7503, B7537, B7541, B7545, B7546, B7549, B7551, B7553, B7569, B7576, B7584, B7585, B7588, B7590, B7592, B7614, B7653, B7660, B7668, B7669, B7672, B7674, B7676, B7690, B7694, B7696, B7698, B7706, B7714, B7716, B7719, B7726, B7735, B7744, B7754, B7764, B7774, B7784, B7794, B7804, B7814, B7824, B7833, B7851, B7865, B7871, B7879, B7885, B7888, B7896, B7904, B7913, B7917, B7919, B7921, B7924, B7934, B7936, B7939, B7947, B7949, B7952, B7960, B7962, B7965, B7973, B7975, B7978, B7986, B7988, B7991, B7999, B8001, B8004, B8020, B8022, B8025, B8091, B8113, B8120, B8128, B8136, B8146, B8153, B8173, B8175, B8183, B8198, B8200, B8202, B8205, B8227, B8229;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46: LongInt;
  begin
    case PC of
      7474: goto B7474;
      7494: goto B7494;
      7500: goto B7500;
      7503: goto B7503;
      7537: goto B7537;
      7541: goto B7541;
      7545: goto B7545;
      7546: goto B7546;
      7549: goto B7549;
      7551: goto B7551;
      7553: goto B7553;
      7569: goto B7569;
      7576: goto B7576;
      7584: goto B7584;
      7585: goto B7585;
      7588: goto B7588;
      7590: goto B7590;
      7592: goto B7592;
      7614: goto B7614;
      7653: goto B7653;
      7660: goto B7660;
      7668: goto B7668;
      7669: goto B7669;
      7672: goto B7672;
      7674: goto B7674;
      7676: goto B7676;
      7690: goto B7690;
      7694: goto B7694;
      7696: goto B7696;
      7698: goto B7698;
      7706: goto B7706;
      7714: goto B7714;
      7716: goto B7716;
      7719: goto B7719;
      7726: goto B7726;
      7735: goto B7735;
      7744: goto B7744;
      7754: goto B7754;
      7764: goto B7764;
      7774: goto B7774;
      7784: goto B7784;
      7794: goto B7794;
      7804: goto B7804;
      7814: goto B7814;
      7824: goto B7824;
      7833: goto B7833;
      7851: goto B7851;
      7865: goto B7865;
      7871: goto B7871;
      7879: goto B7879;
      7885: goto B7885;
      7888: goto B7888;
      7896: goto B7896;
      7904: goto B7904;
      7913: goto B7913;
      7917: goto B7917;
      7919: goto B7919;
      7921: goto B7921;
      7924: goto B7924;
      7934: goto B7934;
      7936: goto B7936;
      7939: goto B7939;
      7947: goto B7947;
      7949: goto B7949;
      7952: goto B7952;
      7960: goto B7960;
      7962: goto B7962;
      7965: goto B7965;
      7973: goto B7973;
      7975: goto B7975;
      7978: goto B7978;
      7986: goto B7986;
      7988: goto B7988;
      7991: goto B7991;
      7999: goto B7999;
      8001: goto B8001;
      8004: goto B8004;
      8020: goto B8020;
      8022: goto B8022;
      8025: goto B8025;
      8091: goto B8091;
      8113: goto B8113;
      8120: goto B8120;
      8128: goto B8128;
      8136: goto B8136;
      8146: goto B8146;
      8153: goto B8153;
      8173: goto B8173;
      8175: goto B8175;
      8183: goto B8183;
      8198: goto B8198;
      8200: goto B8200;
      8202: goto B8202;
      8205: goto B8205;
      8227: goto B8227;
      8229: goto B8229;
    else D.Trap('invalid continuation') end;
  B7474:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(128);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.ExternalWord(D.Target(4),9);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(34);
    PC := 7494;
    D.Invoke(D.Target(4),28);
    Exit;
  B7494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7503); goto B7503 end else begin D.Step(7500); goto B7500 end;
  B7500:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B7503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+17)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+18)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+20)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v11)+19)] := 0;
    v12 := D.Words[D.Global(9)];
    if v12=0 then begin D.Step(7541); goto B7541 end else begin D.Step(7537); goto B7537 end;
  B7537:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(7546); goto B7546 end;
  B7541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7545;
    D.Invoke(D.Target(7),9);
    Exit;
  B7545:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(7546); goto B7546 end;
  B7546:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(7553); goto B7553 end else begin D.Step(7549); goto B7549 end;
  B7549:
    PC := 7551;
    D.Enter(63,D.Frame^);
    Exit;
  B7551:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+0)] := 8;
    v7 := D.Words[D.Global(9)];
    if v7=0 then begin D.Step(7576); goto B7576 end else begin D.Step(7569); goto B7569 end;
  B7569:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(7585); goto B7585 end;
  B7576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7584;
    D.Invoke(D.Target(5),22);
    Exit;
  B7584:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(7585); goto B7585 end;
  B7585:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(7592); goto B7592 end else begin D.Step(7588); goto B7588 end;
  B7588:
    PC := 7590;
    D.Enter(63,D.Frame^);
    Exit;
  B7590:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v3,v4,14);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+20)] := 9;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := v8 and (2);
    if v9=0 then begin D.Step(7676); goto B7676 end else begin D.Step(7614); goto B7614 end;
  B7614:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(Int64(v2)+4)] := 720;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+5)] := 9;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+6)] := 512;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+7)] := 40;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+8)] := 2;
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v7)+9)] := 1;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v8)+10)] := 9;
    v9 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v9)+11)] := 0;
    v10 := D.Words[D.Global(9)];
    if v10=0 then begin D.Step(7660); goto B7660 end else begin D.Step(7653); goto B7653 end;
  B7653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(7669); goto B7669 end;
  B7660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7668;
    D.Invoke(D.Target(5),22);
    Exit;
  B7668:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(7669); goto B7669 end;
  B7669:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(7676); goto B7676 end else begin D.Step(7672); goto B7672 end;
  B7672:
    PC := 7674;
    D.Enter(63,D.Frame^);
    Exit;
  B7674:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7676:
    D.Words[D.Check(D.Frame^+8)] := 512;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 7690;
    D.Enter(11,D.Frame^);
    Exit;
  B7690:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(7698); goto B7698 end else begin D.Step(7694); goto B7694 end;
  B7694:
    PC := 7696;
    D.Enter(63,D.Frame^);
    Exit;
  B7696:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 233);
    if v3=0 then begin D.Step(7719); goto B7719 end else begin D.Step(7706); goto B7706 end;
  B7706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 235);
    if v3=0 then begin D.Step(7719); goto B7719 end else begin D.Step(7714); goto B7714 end;
  B7714:
    PC := 7716;
    D.Enter(63,D.Frame^);
    Exit;
  B7716:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B7719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.SaveValues();
    D.ResultWord(11);
    PC := 7726;
    D.Enter(65,D.Frame^);
    Exit;
  B7726:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(13);
    PC := 7735;
    D.Enter(64,D.Frame^);
    Exit;
  B7735:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(14);
    PC := 7744;
    D.Enter(65,D.Frame^);
    Exit;
  B7744:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(16);
    PC := 7754;
    D.Enter(64,D.Frame^);
    Exit;
  B7754:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(17);
    PC := 7764;
    D.Enter(65,D.Frame^);
    Exit;
  B7764:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(19);
    PC := 7774;
    D.Enter(65,D.Frame^);
    Exit;
  B7774:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(21);
    PC := 7784;
    D.Enter(64,D.Frame^);
    Exit;
  B7784:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(22);
    PC := 7794;
    D.Enter(65,D.Frame^);
    Exit;
  B7794:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(24);
    PC := 7804;
    D.Enter(65,D.Frame^);
    Exit;
  B7804:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+11)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(26);
    PC := 7814;
    D.Enter(65,D.Frame^);
    Exit;
  B7814:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+12)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    D.ResultWord(28);
    PC := 7824;
    D.Enter(65,D.Frame^);
    Exit;
  B7824:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+13)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(7879); goto B7879 end else begin D.Step(7833); goto B7833 end;
  B7833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+16)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+13)];
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.SaveValues();
    D.ResultWord(30);
    PC := 7851;
    D.Enter(65,D.Frame^);
    Exit;
  B7851:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (16 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+13)] := v5;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v8);
    D.SaveValues();
    D.ResultWord(32);
    PC := 7865;
    D.Enter(65,D.Frame^);
    Exit;
  B7865:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    D.ResultWord(34);
    PC := 7871;
    D.Enter(65,D.Frame^);
    Exit;
  B7871:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (16 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+8)] := v5;
    begin D.Step(7885); goto B7885 end;
  B7879:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+16)] := 1;
    begin D.Step(7885); goto B7885 end;
  B7885:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(7924); goto B7924 end else begin D.Step(7888); goto B7888 end;
  B7888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 <= 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7917); goto B7917 end end else begin D.Step(7896); goto B7896 end;
  B7896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and (15);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7917); goto B7917 end end else begin D.Step(7904); goto B7904 end;
  B7904:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v4);
    PC := 7913;
    D.Invoke(D.Target(1),18);
    Exit;
  B7913:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,9 and 31);
    v4 := D.Argument();
    v5 := Ord(v4 > v3);
    D.ResultWord(v5);
    begin D.Step(7917); goto B7917 end;
  B7917:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7924); goto B7924 end else begin D.Step(7919); goto B7919 end;
  B7919:
    PC := 7921;
    D.Enter(63,D.Frame^);
    Exit;
  B7921:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B7924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 512);
    if v4=0 then begin D.Step(7939); goto B7939 end else begin D.Step(7934); goto B7934 end;
  B7934:
    PC := 7936;
    D.Enter(63,D.Frame^);
    Exit;
  B7936:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B7939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(7952); goto B7952 end else begin D.Step(7947); goto B7947 end;
  B7947:
    PC := 7949;
    D.Enter(63,D.Frame^);
    Exit;
  B7949:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B7952:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(7965); goto B7965 end else begin D.Step(7960); goto B7960 end;
  B7960:
    PC := 7962;
    D.Enter(63,D.Frame^);
    Exit;
  B7962:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B7965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(7978); goto B7978 end else begin D.Step(7973); goto B7973 end;
  B7973:
    PC := 7975;
    D.Enter(63,D.Frame^);
    Exit;
  B7975:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B7978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(7991); goto B7991 end else begin D.Step(7986); goto B7986 end;
  B7986:
    PC := 7988;
    D.Enter(63,D.Frame^);
    Exit;
  B7988:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B7991:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 > 8);
    if v4=0 then begin D.Step(8004); goto B8004 end else begin D.Step(7999); goto B7999 end;
  B7999:
    PC := 8001;
    D.Enter(63,D.Frame^);
    Exit;
  B8001:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B8004:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := Ord(v7 > v10);
    if v11=0 then begin D.Step(8025); goto B8025 end else begin D.Step(8020); goto B8020 end;
  B8020:
    PC := 8022;
    D.Enter(63,D.Frame^);
    Exit;
  B8022:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B8025:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v5) * (v8));
    D.Words[D.Check(Int64(v2)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+10)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+6)];
    v21 := LongInt(Int64(v17) * (v20));
    v22 := LongInt(Int64(v14) + (v21));
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(Int64(v24)+7)];
    v26 := LongInt(Cardinal(v25) shl (5 and 31));
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(Int64(v28)+2)];
    if v29=0 then D.Trap('division by zero');
    v30 := KronosDivide(v26,v29,kdDiv);
    v31 := LongInt(Int64(v22) + (v30));
    D.Words[D.Check(Int64(v11)+14)] := v31;
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(Int64(v32)+0)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Check(Int64(v34)+0)];
    if v35=$7FFFFF80 then D.Trap('NIL');
    v36 := D.Words[D.Check(Int64(v35)+8)];
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := D.Words[D.Check(Int64(v37)+0)];
    if v38=$7FFFFF80 then D.Trap('NIL');
    v39 := D.Words[D.Check(Int64(v38)+14)];
    v40 := LongInt(Int64(v36) - (v39));
    v41 := D.Words[D.Check(D.Frame^+5)];
    v42 := D.Words[D.Check(Int64(v41)+0)];
    if v42=$7FFFFF80 then D.Trap('NIL');
    v43 := D.Words[D.Check(Int64(v42)+4)];
    if v43=0 then D.Trap('division by zero');
    v44 := KronosDivide(v40,v43,kdDiv);
    v45 := LongInt(Int64(v44) + (1));
    D.Words[D.Check(Int64(v33)+15)] := v45;
    v46 := D.Words[D.Global(9)];
    if v46=0 then begin D.Step(8205); goto B8205 end else begin D.Step(8091); goto B8091 end;
  B8091:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := Ord(v6 < 4085);
    D.Words[D.Check(Int64(v2)+16)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := Ord(v10=0);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(8198); goto B8198 end end else begin D.Step(8113); goto B8113 end;
  B8113:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8198); goto B8198 end end else begin D.Step(8120); goto B8120 end;
  B8120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8198); goto B8198 end end else begin D.Step(8128); goto B8128 end;
  B8128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v3 < 2);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8198); goto B8198 end end else begin D.Step(8136); goto B8136 end;
  B8136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v3 > 65525);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8198); goto B8198 end end else begin D.Step(8146); goto B8146 end;
  B8146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    if v3=0 then begin D.ResultWord(0); begin D.Step(8173); goto B8173 end end else begin D.Step(8153); goto B8153 end;
  B8153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v3) + (v7));
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+10)];
    v13 := LongInt(Cardinal(v12) shl (9 and 31));
    v14 := Ord(v9 > v13);
    D.ResultWord(v14);
    begin D.Step(8173); goto B8173 end;
  B8173:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8198); goto B8198 end end else begin D.Step(8175); goto B8175 end;
  B8175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8205); goto B8205 end else begin D.Step(8183); goto B8183 end;
  B8183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := LongInt(Cardinal(v8) shl (9 and 31));
    v10 := Ord(v5 > v9);
    D.ResultWord(v10);
    begin D.Step(8198); goto B8198 end;
  B8198:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8205); goto B8205 end else begin D.Step(8200); goto B8200 end;
  B8200:
    PC := 8202;
    D.Enter(63,D.Frame^);
    Exit;
  B8202:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B8205:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+12)];
    v11 := LongInt(Int64(v7) * (v10));
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v4,v11,kdDiv);
    D.Words[D.Check(Int64(v1)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := Ord(v14 <= 0);
    if v15=0 then begin PC := 8232; Exit end else begin D.Step(8227); goto B8227 end;
  B8227:
    PC := 8229;
    D.Enter(63,D.Frame^);
    Exit;
  B8229:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62_1;
  label B8232, B8235, B8273, B8280, B8288, B8289, B8292, B8294, B8296, B8299, B8303, B8305;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      8232: goto B8232;
      8235: goto B8235;
      8273: goto B8273;
      8280: goto B8280;
      8288: goto B8288;
      8289: goto B8289;
      8292: goto B8292;
      8294: goto B8294;
      8296: goto B8296;
      8299: goto B8299;
      8303: goto B8303;
      8305: goto B8305;
    else D.Trap('invalid continuation') end;
  B8232:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(8296); goto B8296 end else begin D.Step(8235); goto B8235 end;
  B8235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(Int64(v2)+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+6)] := 512;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+5)] := 9;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+12)];
    D.Words[D.Check(Int64(v8)+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+11)] := 0;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+8)];
    D.Words[D.Check(Int64(v13)+4)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v17)+0)] := 9;
    v18 := D.Words[D.Global(9)];
    if v18=0 then begin D.Step(8280); goto B8280 end else begin D.Step(8273); goto B8273 end;
  B8273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(8289); goto B8289 end;
  B8280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8288;
    D.Invoke(D.Target(5),22);
    Exit;
  B8288:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(8289); goto B8289 end;
  B8289:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(8296); goto B8296 end else begin D.Step(8292); goto B8292 end;
  B8292:
    PC := 8294;
    D.Enter(63,D.Frame^);
    Exit;
  B8294:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 8299;
    D.Enter(13,D.Frame^);
    Exit;
  B8299:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(8305); goto B8305 end else begin D.Step(8303); goto B8303 end;
  B8303:
    PC := 8305;
    D.Enter(63,D.Frame^);
    Exit;
  B8305:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B8307, B8326, B8332, B8336, B8340, B8342, B8373, B8377, B8381, B8386, B8388, B8398, B8411;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8307: goto B8307;
      8326: goto B8326;
      8332: goto B8332;
      8336: goto B8336;
      8340: goto B8340;
      8342: goto B8342;
      8373: goto B8373;
      8377: goto B8377;
      8381: goto B8381;
      8386: goto B8386;
      8388: goto B8388;
      8398: goto B8398;
      8411: goto B8411;
    else D.Trap('invalid continuation') end;
  B8307:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v3);
    PC := 8326;
    D.Invoke(D.Target(4),15);
    Exit;
  B8326:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8332;
    D.Enter(62,D.Frame^);
    Exit;
  B8332:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(8342); goto B8342 end else begin D.Step(8336); goto B8336 end;
  B8336:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 8340;
    D.Invoke(D.Target(4),12);
    Exit;
  B8340:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8342:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v6)+5)] := 2;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v9)+7)] := 0;
    v10 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v10)+3)] := 1;
    v11 := D.Check(D.Frame^+11);
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 8373;
    D.Enter(2,D.Frame^);
    Exit;
  B8373:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(8388); goto B8388 end else begin D.Step(8377); goto B8377 end;
  B8377:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 8381;
    D.Enter(61,D.Frame^);
    Exit;
  B8381:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    PC := 8386;
    D.Invoke(D.Target(4),12);
    Exit;
  B8386:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8388:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v3);
    PC := 8398;
    D.Invoke(D.Target(4),12);
    Exit;
  B8398:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+28;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 8411;
    D.Invoke(D.Target(10),3);
    Exit;
  B8411:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B8413;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8413: goto B8413;
    else D.Trap('invalid continuation') end;
  B8413:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B8421, B8432, B8437, B8439, B8442, B8451, B8454, B8458, B8465, B8475, B8482, B8484, B8494, B8496, B8504, B8513, B8519, B8524, B8526, B8529, B8531, B8538, B8540, B8550, B8554;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8421: goto B8421;
      8432: goto B8432;
      8437: goto B8437;
      8439: goto B8439;
      8442: goto B8442;
      8451: goto B8451;
      8454: goto B8454;
      8458: goto B8458;
      8465: goto B8465;
      8475: goto B8475;
      8482: goto B8482;
      8484: goto B8484;
      8494: goto B8494;
      8496: goto B8496;
      8504: goto B8504;
      8513: goto B8513;
      8519: goto B8519;
      8524: goto B8524;
      8526: goto B8526;
      8529: goto B8529;
      8531: goto B8531;
      8538: goto B8538;
      8540: goto B8540;
      8550: goto B8550;
      8554: goto B8554;
    else D.Trap('invalid continuation') end;
  B8421:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8437); goto B8437 end end else begin D.Step(8432); goto B8432 end;
  B8432:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8437); goto B8437 end;
  B8437:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8442); goto B8442 end else begin D.Step(8439); goto B8439 end;
  B8439:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B8442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8454); goto B8454 end else begin D.Step(8451); goto B8451 end;
  B8451:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B8454:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 8458;
    D.Invoke(D.Target(4),15);
    Exit;
  B8458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 8465;
    D.Invoke(D.Target(4),15);
    Exit;
  B8465:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2 > 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8482); goto B8482 end end else begin D.Step(8475); goto B8475 end;
  B8475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 > 1);
    D.ResultWord(v4);
    begin D.Step(8482); goto B8482 end;
  B8482:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8496); goto B8496 end else begin D.Step(8484); goto B8484 end;
  B8484:
    D.Words[D.Check(D.Frame^+7)] := 130;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 8494;
    D.Invoke(D.Target(4),12);
    Exit;
  B8494:
    begin D.Step(8550); goto B8550 end;
  B8496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(8540); goto B8540 end else begin D.Step(8504); goto B8504 end;
  B8504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(8540); goto B8540 end else begin D.Step(8513); goto B8513 end;
  B8513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 8519;
    D.Enter(61,D.Frame^);
    Exit;
  B8519:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8531); goto B8531 end else begin D.Step(8524); goto B8524 end;
  B8524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8526;
    D.Enter(3,D.Frame^);
    Exit;
  B8526:
    PC := 8529;
    D.Invoke(D.Target(4),7);
    Exit;
  B8529:
    begin D.Step(8550); goto B8550 end;
  B8531:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 8538;
    D.Invoke(D.Target(4),12);
    Exit;
  B8538:
    begin D.Step(8550); goto B8550 end;
  B8540:
    D.Words[D.Check(D.Frame^+7)] := 130;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 8550;
    D.Invoke(D.Target(4),12);
    Exit;
  B8550:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 8554;
    D.Invoke(D.Target(4),12);
    Exit;
  B8554:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B8556;
  var v1, v2: LongInt;
  begin
    case PC of
      8556: goto B8556;
    else D.Trap('invalid continuation') end;
  B8556:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B8563, B8743, B8751, B8753, B8755, B8756;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67: LongInt;
  begin
    case PC of
      8563: goto B8563;
      8743: goto B8743;
      8751: goto B8751;
      8753: goto B8753;
      8755: goto B8755;
      8756: goto B8756;
    else D.Trap('invalid continuation') end;
  B8563:
    D.Reserve(1);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Token(0,4);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Token(0,5);
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Token(0,7);
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.Token(0,8);
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Global(4)];
    v12 := D.Token(0,9);
    D.Words[D.Check(Int64(v11)+4)] := v12;
    v13 := D.Words[D.Global(4)];
    v14 := D.Token(0,10);
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Words[D.Global(4)];
    v16 := D.Token(0,33);
    D.Words[D.Check(Int64(v15)+6)] := v16;
    v17 := D.Words[D.Global(4)];
    v18 := D.Token(0,35);
    D.Words[D.Check(Int64(v17)+7)] := v18;
    v19 := D.Words[D.Global(4)];
    v20 := D.Token(0,27);
    D.Words[D.Check(Int64(v19)+8)] := v20;
    v21 := D.Words[D.Global(4)];
    v22 := D.Token(0,36);
    D.Words[D.Check(Int64(v21)+9)] := v22;
    v23 := D.Words[D.Global(4)];
    v24 := D.Token(0,37);
    D.Words[D.Check(Int64(v23)+10)] := v24;
    v25 := D.Words[D.Global(4)];
    v26 := D.Token(0,43);
    D.Words[D.Check(Int64(v25)+11)] := v26;
    v27 := D.Words[D.Global(4)];
    v28 := D.Token(0,44);
    D.Words[D.Check(Int64(v27)+12)] := v28;
    v29 := D.Words[D.Global(4)];
    v30 := D.Token(0,45);
    D.Words[D.Check(Int64(v29)+13)] := v30;
    v31 := D.Words[D.Global(4)];
    v32 := D.Token(0,46);
    D.Words[D.Check(Int64(v31)+14)] := v32;
    v33 := D.Words[D.Global(4)];
    v34 := D.Token(0,42);
    D.Words[D.Check(Int64(v33)+15)] := v34;
    v35 := D.Words[D.Global(4)];
    v36 := D.Token(0,59);
    D.Words[D.Check(Int64(v35)+16)] := v36;
    v37 := D.Words[D.Global(4)];
    v38 := D.Token(0,47);
    D.Words[D.Check(Int64(v37)+17)] := v38;
    v39 := D.Words[D.Global(4)];
    v40 := D.Token(0,50);
    D.Words[D.Check(Int64(v39)+18)] := v40;
    v41 := D.Words[D.Global(4)];
    v42 := D.Token(0,51);
    D.Words[D.Check(Int64(v41)+19)] := v42;
    v43 := D.Words[D.Global(4)];
    v44 := D.Token(0,52);
    D.Words[D.Check(Int64(v43)+20)] := v44;
    v45 := D.Words[D.Global(4)];
    v46 := D.Token(0,53);
    D.Words[D.Check(Int64(v45)+21)] := v46;
    v47 := D.Words[D.Global(4)];
    v48 := D.Token(0,58);
    D.Words[D.Check(Int64(v47)+22)] := v48;
    v49 := D.Words[D.Global(4)];
    v50 := D.Token(0,6);
    D.Words[D.Check(Int64(v49)+23)] := v50;
    v51 := D.Words[D.Global(4)];
    v52 := D.Token(0,60);
    D.Words[D.Check(Int64(v51)+24)] := v52;
    v53 := D.Words[D.Global(4)];
    v54 := D.Token(0,67);
    D.Words[D.Check(Int64(v53)+25)] := v54;
    v55 := D.Words[D.Global(4)];
    v56 := D.Token(0,68);
    D.Words[D.Check(Int64(v55)+26)] := v56;
    v57 := D.Words[D.Check(D.Frame^+4)];
    v58 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v57)+0)] := v58;
    v59 := D.Words[D.Check(D.Frame^+4)];
    v60 := D.Token(0,69);
    D.Words[D.Check(Int64(v59)+1)] := v60;
    v61 := D.Words[D.Check(D.Frame^+4)];
    v62 := D.Token(0,54);
    D.Words[D.Check(Int64(v61)+2)] := v62;
    v63 := D.Words[D.Check(D.Frame^+4)];
    v64 := D.Token(0,66);
    D.Words[D.Check(Int64(v63)+3)] := v64;
    v65 := D.Words[D.Check(D.Frame^+4)];
    v66 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v65)+4)] := v66;
    v67 := D.Words[D.Global(5)];
    D.ResultWord(v67);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8743;
    D.Invoke(D.Target(4),11);
    Exit;
  B8743:
    v1 := D.Pool()+29;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 8751;
    D.Invoke(D.Target(7),1);
    Exit;
  B8751:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8756); goto B8756 end else begin D.Step(8753); goto B8753 end;
  B8753:
    D.ResultWord(1);
    D.Finished^ := True;
    Exit;
  B8755:
    v1 := D.Argument();
    begin D.Step(8756); goto B8756 end;
  B8756:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B8757, B8761, B8773, B8779;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8757: goto B8757;
      8761: goto B8761;
      8773: goto B8773;
      8779: goto B8779;
    else D.Trap('invalid continuation') end;
  B8757:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(8779); goto B8779 end else begin D.Step(8761); goto B8761 end;
  B8761:
    v1 := D.Pool()+31;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 8773;
    D.Invoke(D.Target(14),5);
    Exit;
  B8773:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B8779:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B8780, B8786, B8792;
  var v1, v2: LongInt;
  begin
    case PC of
      8780: goto B8780;
      8786: goto B8786;
      8792: goto B8792;
    else D.Trap('invalid continuation') end;
  B8780:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8792); goto B8792 end else begin D.Step(8786); goto B8786 end;
  B8786:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8792;
    D.Enter(72,v2);
    Exit;
  B8792:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B8793, B8823, B8831, B8839, B8848, B8863, B8871, B8873, B8875, B8877, B8888, B8889, B8892, B8893, B8897, B8901, B8903, B8907, B8932, B8934, B8959, B8961, B8983, B8987, B8990, B8999, B9009, B9025, B9029, B9049, B9051, B9064, B9092, B9096, B9108, B9114, B9119, B9126, B9148, B9153, B9156, B9163, B9168, B9172, B9174, B9178, B9184, B9191, B9196, B9198, B9205, B9210, B9212, B9219, B9224, B9226, B9233, B9238, B9241, B9245, B9251, B9255, B9257, B9263, B9270, B9272, B9276, B9293, B9298, B9305, B9307, B9311, B9325, B9334, B9336, B9338, B9341, B9345, B9350, B9353, B9355, B9362, B9366, B9367, B9369, B9378, B9384, B9388, B9395, B9399, B9403, B9409, B9411, B9414, B9418, B9423;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      8793: goto B8793;
      8823: goto B8823;
      8831: goto B8831;
      8839: goto B8839;
      8848: goto B8848;
      8863: goto B8863;
      8871: goto B8871;
      8873: goto B8873;
      8875: goto B8875;
      8877: goto B8877;
      8888: goto B8888;
      8889: goto B8889;
      8892: goto B8892;
      8893: goto B8893;
      8897: goto B8897;
      8901: goto B8901;
      8903: goto B8903;
      8907: goto B8907;
      8932: goto B8932;
      8934: goto B8934;
      8959: goto B8959;
      8961: goto B8961;
      8983: goto B8983;
      8987: goto B8987;
      8990: goto B8990;
      8999: goto B8999;
      9009: goto B9009;
      9025: goto B9025;
      9029: goto B9029;
      9049: goto B9049;
      9051: goto B9051;
      9064: goto B9064;
      9092: goto B9092;
      9096: goto B9096;
      9108: goto B9108;
      9114: goto B9114;
      9119: goto B9119;
      9126: goto B9126;
      9148: goto B9148;
      9153: goto B9153;
      9156: goto B9156;
      9163: goto B9163;
      9168: goto B9168;
      9172: goto B9172;
      9174: goto B9174;
      9178: goto B9178;
      9184: goto B9184;
      9191: goto B9191;
      9196: goto B9196;
      9198: goto B9198;
      9205: goto B9205;
      9210: goto B9210;
      9212: goto B9212;
      9219: goto B9219;
      9224: goto B9224;
      9226: goto B9226;
      9233: goto B9233;
      9238: goto B9238;
      9241: goto B9241;
      9245: goto B9245;
      9251: goto B9251;
      9255: goto B9255;
      9257: goto B9257;
      9263: goto B9263;
      9270: goto B9270;
      9272: goto B9272;
      9276: goto B9276;
      9293: goto B9293;
      9298: goto B9298;
      9305: goto B9305;
      9307: goto B9307;
      9311: goto B9311;
      9325: goto B9325;
      9334: goto B9334;
      9336: goto B9336;
      9338: goto B9338;
      9341: goto B9341;
      9345: goto B9345;
      9350: goto B9350;
      9353: goto B9353;
      9355: goto B9355;
      9362: goto B9362;
      9366: goto B9366;
      9367: goto B9367;
      9369: goto B9369;
      9378: goto B9378;
      9384: goto B9384;
      9388: goto B9388;
      9395: goto B9395;
      9399: goto B9399;
      9403: goto B9403;
      9409: goto B9409;
      9411: goto B9411;
      9414: goto B9414;
      9418: goto B9418;
      9423: goto B9423;
    else D.Trap('invalid continuation') end;
  B8793:
    D.Reserve(21);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.ResultWord(45);
    D.ResultWord(119);
    PC := 8823;
    D.Invoke(D.Target(2),3);
    Exit;
  B8823:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 8831;
    D.Invoke(D.Target(2),3);
    Exit;
  B8831:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 8839;
    D.Invoke(D.Target(2),3);
    Exit;
  B8839:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    D.ResultWord(45);
    D.ResultWord(100);
    PC := 8848;
    D.Invoke(D.Target(2),3);
    Exit;
  B8848:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := Ord(v8 > 1);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(8875); goto B8875 end end else begin D.Step(8863); goto B8863 end;
  B8863:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(2);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8873); goto B8873 end end else begin D.Step(8871); goto B8871 end;
  B8871:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    begin D.Step(8873); goto B8873 end;
  B8873:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Argument();
    v5 := Ord(v4 <> v3);
    D.ResultWord(v5);
    begin D.Step(8875); goto B8875 end;
  B8875:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8889); goto B8889 end else begin D.Step(8877); goto B8877 end;
  B8877:
    v1 := D.Pool()+35;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(73);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8888;
    D.Invoke(D.Target(14),5);
    Exit;
  B8888:
    D.ReturnFrame();
    Exit;
  B8889:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8893); goto B8893 end end else begin D.Step(8892); goto B8892 end;
  B8892:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    begin D.Step(8893); goto B8893 end;
  B8893:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8903); goto B8903 end end else begin D.Step(8897); goto B8897 end;
  B8897:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8903); goto B8903 end end else begin D.Step(8901); goto B8901 end;
  B8901:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    begin D.Step(8903); goto B8903 end;
  B8903:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    if v1=0 then begin D.Step(8934); goto B8934 end else begin D.Step(8907); goto B8907 end;
  B8907:
    v1 := D.Global(8);
    v2 := D.ExternalWord(D.Target(2),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(2),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Pool()+54;
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2);
    PC := 8932;
    D.Invoke(D.Target(1),1);
    Exit;
  B8932:
    begin D.Step(8959); goto B8959 end;
  B8934:
    v1 := D.Global(8);
    v2 := D.ExternalWord(D.Target(2),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(2),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Pool()+55;
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 8959;
    D.Invoke(D.Target(1),1);
    Exit;
  B8959:
    PC := 8961;
    D.Enter(73,D.Frame^);
    Exit;
  B8961:
    v1 := D.Reserve(3);
    v2 := D.Check(D.Frame^+4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v3 := D.Pool()+56;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(10)];
    v6 := Ord(v5=0);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(31);
    D.ResultWord(v6);
    PC := 8983;
    D.Enter(66,D.Frame^);
    Exit;
  B8983:
    D.Release(3);
    PC := 8987;
    D.Enter(72,D.Frame^);
    Exit;
  B8987:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(9114); goto B9114 end else begin D.Step(8990); goto B8990 end;
  B8990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+23)] := v2;
    D.Words[D.Check(D.Frame^+18)] := 0;
    begin D.Step(8999); goto B8999 end;
  B8999:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+23)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := LongInt(Cardinal(v3) shl (9 and 31));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(9114); goto B9114 end else begin D.Step(9009); goto B9009 end;
  B9009:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Cardinal(v2) shl (9 and 31));
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v5 > 4096);
    if v6=0 then begin D.Step(9029); goto B9029 end else begin D.Step(9025); goto B9025 end;
  B9025:
    D.Words[D.Check(D.Frame^+12)] := 4096;
    begin D.Step(9029); goto B9029 end;
  B9029:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+23)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Cardinal(v7) shl (9 and 31));
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Check(D.Frame^+12);
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(0);
    D.ResultWord(v12);
    PC := 9049;
    D.Enter(11,D.Frame^);
    Exit;
  B9049:
    PC := 9051;
    D.Enter(72,D.Frame^);
    Exit;
  B9051:
    D.Words[D.Check(D.Frame^+19)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+24)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(9108); goto B9108 end else begin D.Step(9064); goto B9064 end;
  B9064:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+23)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := LongInt(Int64(v6) + (v7));
    if (v8<0) or (v8>16777215) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    v10 := Ord(v3 <> v9);
    if v10=0 then begin D.Step(9096); goto B9096 end else begin D.Step(9092); goto B9092 end;
  B9092:
    D.ResultWord(164);
    PC := 9096;
    D.Enter(72,D.Frame^);
    Exit;
  B9096:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9064); goto B9064 end else begin D.Step(9108); goto B9108 end;
  B9108:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(8999); goto B8999 end;
  B9114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+18)] := 0;
    begin D.Step(9119); goto B9119 end;
  B9119:
    D.Words[D.Check(D.Frame^+19)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+20)] := v1;
    begin D.Step(9126); goto B9126 end;
  B9126:
    v1 := D.ExternalWord(D.Target(2),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(2),3);
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := LongInt(Int64(1) + (1));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,v5)];
    D.Words[D.Check(D.Frame^+22)] := v8;
    v9 := Ord(v8=0);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(9153); goto B9153 end end else begin D.Step(9148); goto B9148 end;
  B9148:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 47);
    D.ResultWord(v2);
    begin D.Step(9153); goto B9153 end;
  B9153:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9293); goto B9293 end else begin D.Step(9156); goto B9156 end;
  B9156:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(9184); goto B9184 end else begin D.Step(9163); goto B9163 end;
  B9163:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9172); goto B9172 end end else begin D.Step(9168); goto B9168 end;
  B9168:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 >= 0);
    D.ResultWord(v2);
    begin D.Step(9172); goto B9172 end;
  B9172:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9178); goto B9178 end else begin D.Step(9174); goto B9174 end;
  B9174:
    D.ResultWord(131);
    PC := 9178;
    D.Enter(72,D.Frame^);
    Exit;
  B9178:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    begin D.Step(9245); goto B9245 end;
  B9184:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(9196); goto B9196 end end else begin D.Step(9191); goto B9191 end;
  B9191:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(9196); goto B9196 end;
  B9196:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9238); goto B9238 end end else begin D.Step(9198); goto B9198 end;
  B9198:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(9210); goto B9210 end end else begin D.Step(9205); goto B9205 end;
  B9205:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(9210); goto B9210 end;
  B9210:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9238); goto B9238 end end else begin D.Step(9212); goto B9212 end;
  B9212:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(9224); goto B9224 end end else begin D.Step(9219); goto B9219 end;
  B9219:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(9224); goto B9224 end;
  B9224:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9238); goto B9238 end end else begin D.Step(9226); goto B9226 end;
  B9226:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9238); goto B9238 end end else begin D.Step(9233); goto B9233 end;
  B9233:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 = 45);
    D.ResultWord(v2);
    begin D.Step(9238); goto B9238 end;
  B9238:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9245); goto B9245 end else begin D.Step(9241); goto B9241 end;
  B9241:
    D.ResultWord(131);
    PC := 9245;
    D.Enter(72,D.Frame^);
    Exit;
  B9245:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(9255); goto B9255 end end else begin D.Step(9251); goto B9251 end;
  B9251:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 >= 8);
    D.ResultWord(v2);
    begin D.Step(9255); goto B9255 end;
  B9255:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9270); goto B9270 end end else begin D.Step(9257); goto B9257 end;
  B9257:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(9276); goto B9276 end else begin D.Step(9263); goto B9263 end;
  B9263:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 3);
    D.ResultWord(v4);
    begin D.Step(9270); goto B9270 end;
  B9270:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9276); goto B9276 end else begin D.Step(9272); goto B9272 end;
  B9272:
    D.ResultWord(131);
    PC := 9276;
    D.Enter(72,D.Frame^);
    Exit;
  B9276:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+22)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+19);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(9126); goto B9126 end;
  B9293:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9305); goto B9305 end end else begin D.Step(9298); goto B9298 end;
  B9298:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(9305); goto B9305 end;
  B9305:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9311); goto B9311 end else begin D.Step(9307); goto B9307 end;
  B9307:
    D.ResultWord(131);
    PC := 9311;
    D.Enter(72,D.Frame^);
    Exit;
  B9311:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := Ord(v3=0);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(9362); goto B9362 end else begin D.Step(9325); goto B9325 end;
  B9325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 9334;
    D.Enter(33,D.Frame^);
    Exit;
  B9334:
    PC := 9336;
    D.Enter(72,D.Frame^);
    Exit;
  B9336:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 9338;
    D.Enter(7,D.Frame^);
    Exit;
  B9338:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9345); goto B9345 end else begin D.Step(9341); goto B9341 end;
  B9341:
    D.ResultWord(162);
    PC := 9345;
    D.Enter(72,D.Frame^);
    Exit;
  B9345:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(9355); goto B9355 end else begin D.Step(9350); goto B9350 end;
  B9350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 9353;
    D.Enter(27,D.Frame^);
    Exit;
  B9353:
    PC := 9355;
    D.Enter(72,D.Frame^);
    Exit;
  B9355:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(9119); goto B9119 end;
  B9362:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9367); goto B9367 end end else begin D.Step(9366); goto B9366 end;
  B9366:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    begin D.Step(9367); goto B9367 end;
  B9367:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9399); goto B9399 end else begin D.Step(9369); goto B9369 end;
  B9369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 9378;
    D.Enter(33,D.Frame^);
    Exit;
  B9378:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9388); goto B9388 end else begin D.Step(9384); goto B9384 end;
  B9384:
    D.ResultWord(141);
    PC := 9388;
    D.Enter(72,D.Frame^);
    Exit;
  B9388:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(9399); goto B9399 end else begin D.Step(9395); goto B9395 end;
  B9395:
    v1 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    PC := 9399;
    D.Enter(72,D.Frame^);
    Exit;
  B9399:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(9414); goto B9414 end else begin D.Step(9403); goto B9403 end;
  B9403:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 9409;
    D.Enter(50,D.Frame^);
    Exit;
  B9409:
    PC := 9411;
    D.Enter(72,D.Frame^);
    Exit;
  B9411:
    begin PC := 9695; Exit end;
  B9414:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin PC := 9442; Exit end else begin D.Step(9418); goto B9418 end;
  B9418:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9423;
    D.Enter(43,D.Frame^);
    Exit;
  B9423:
    PC := 9425;
    D.Enter(72,D.Frame^);
    Exit;
  end;
  procedure Routine71_1;
  label B9425, B9433, B9435, B9438, B9440, B9442, B9446, B9455, B9457, B9459, B9461, B9465, B9468, B9493, B9495, B9498, B9502, B9510, B9514, B9522, B9526, B9528, B9532, B9535, B9539, B9543, B9550, B9554, B9556, B9583, B9587, B9589, B9597, B9611, B9615, B9618, B9624, B9626, B9634, B9636, B9638, B9646, B9648, B9654, B9656, B9660, B9664, B9670, B9675, B9677, B9680, B9688, B9690, B9693, B9695, B9700, B9703, B9705, B9709, B9711, B9716, B9718, B9722, B9724, B9726, B9736, B9737, B9749;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9425: goto B9425;
      9433: goto B9433;
      9435: goto B9435;
      9438: goto B9438;
      9440: goto B9440;
      9442: goto B9442;
      9446: goto B9446;
      9455: goto B9455;
      9457: goto B9457;
      9459: goto B9459;
      9461: goto B9461;
      9465: goto B9465;
      9468: goto B9468;
      9493: goto B9493;
      9495: goto B9495;
      9498: goto B9498;
      9502: goto B9502;
      9510: goto B9510;
      9514: goto B9514;
      9522: goto B9522;
      9526: goto B9526;
      9528: goto B9528;
      9532: goto B9532;
      9535: goto B9535;
      9539: goto B9539;
      9543: goto B9543;
      9550: goto B9550;
      9554: goto B9554;
      9556: goto B9556;
      9583: goto B9583;
      9587: goto B9587;
      9589: goto B9589;
      9597: goto B9597;
      9611: goto B9611;
      9615: goto B9615;
      9618: goto B9618;
      9624: goto B9624;
      9626: goto B9626;
      9634: goto B9634;
      9636: goto B9636;
      9638: goto B9638;
      9646: goto B9646;
      9648: goto B9648;
      9654: goto B9654;
      9656: goto B9656;
      9660: goto B9660;
      9664: goto B9664;
      9670: goto B9670;
      9675: goto B9675;
      9677: goto B9677;
      9680: goto B9680;
      9688: goto B9688;
      9690: goto B9690;
      9693: goto B9693;
      9695: goto B9695;
      9700: goto B9700;
      9703: goto B9703;
      9705: goto B9705;
      9709: goto B9709;
      9711: goto B9711;
      9716: goto B9716;
      9718: goto B9718;
      9722: goto B9722;
      9724: goto B9724;
      9726: goto B9726;
      9736: goto B9736;
      9737: goto B9737;
      9749: goto B9749;
    else D.Trap('invalid continuation') end;
  B9425:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 9433;
    D.Enter(47,D.Frame^);
    Exit;
  B9433:
    PC := 9435;
    D.Enter(72,D.Frame^);
    Exit;
  B9435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9438;
    D.Enter(27,D.Frame^);
    Exit;
  B9438:
    PC := 9440;
    D.Enter(72,D.Frame^);
    Exit;
  B9440:
    begin D.Step(9695); goto B9695 end;
  B9442:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9465); goto B9465 end else begin D.Step(9446); goto B9446 end;
  B9446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 9455;
    D.Enter(33,D.Frame^);
    Exit;
  B9455:
    PC := 9457;
    D.Enter(72,D.Frame^);
    Exit;
  B9457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9459;
    D.Enter(7,D.Frame^);
    Exit;
  B9459:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9465); goto B9465 end else begin D.Step(9461); goto B9461 end;
  B9461:
    D.ResultWord(160);
    PC := 9465;
    D.Enter(72,D.Frame^);
    Exit;
  B9465:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(9556); goto B9556 end else begin D.Step(9468); goto B9468 end;
  B9468:
    v1 := D.Check(D.Frame^+9);
    v2 := D.ExternalWord(D.Target(2),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(2),3);
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (2));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Pool()+57;
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 9493;
    D.Invoke(D.Target(1),1);
    Exit;
  B9493:
    PC := 9495;
    D.Enter(73,D.Frame^);
    Exit;
  B9495:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(9539); goto B9539 end else begin D.Step(9498); goto B9498 end;
  B9498:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 9502;
    D.Invoke(D.Target(1),18);
    Exit;
  B9502:
    v1 := D.Argument();
    v2 := Ord(v1 > 16777215);
    if v2=0 then begin D.Step(9514); goto B9514 end else begin D.Step(9510); goto B9510 end;
  B9510:
    D.ResultWord(132);
    PC := 9514;
    D.Enter(72,D.Frame^);
    Exit;
  B9514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    PC := 9522;
    D.Invoke(D.Target(1),18);
    Exit;
  B9522:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(0);
    PC := 9526;
    D.Enter(35,D.Frame^);
    Exit;
  B9526:
    PC := 9528;
    D.Enter(72,D.Frame^);
    Exit;
  B9528:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 9532;
    D.Invoke(D.Target(1),18);
    Exit;
  B9532:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9539); goto B9539 end else begin D.Step(9535); goto B9535 end;
  B9535:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(9539); goto B9539 end;
  B9539:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 9543;
    D.Invoke(D.Target(1),18);
    Exit;
  B9543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(9587); goto B9587 end else begin D.Step(9550); goto B9550 end;
  B9550:
    D.ResultWord(132);
    PC := 9554;
    D.Enter(72,D.Frame^);
    Exit;
  B9554:
    begin D.Step(9587); goto B9587 end;
  B9556:
    v1 := D.Check(D.Frame^+9);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(2),3);
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (2));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Pool()+58;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 9583;
    D.Invoke(D.Target(1),2);
    Exit;
  B9583:
    D.Release(1);
    PC := 9587;
    D.Enter(73,D.Frame^);
    Exit;
  B9587:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(9589); goto B9589 end;
  B9589:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(9670); goto B9670 end else begin D.Step(9597); goto B9597 end;
  B9597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4 > 4096);
    if v5=0 then begin D.Step(9615); goto B9615 end else begin D.Step(9611); goto B9611 end;
  B9611:
    D.Words[D.Check(D.Frame^+12)] := 4096;
    begin D.Step(9615); goto B9615 end;
  B9615:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(9638); goto B9638 end else begin D.Step(9618); goto B9618 end;
  B9618:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9624;
    D.Invoke(D.Target(1),30);
    Exit;
  B9624:
    PC := 9626;
    D.Enter(73,D.Frame^);
    Exit;
  B9626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 9634;
    D.Enter(42,D.Frame^);
    Exit;
  B9634:
    PC := 9636;
    D.Enter(72,D.Frame^);
    Exit;
  B9636:
    begin D.Step(9656); goto B9656 end;
  B9638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 9646;
    D.Enter(46,D.Frame^);
    Exit;
  B9646:
    PC := 9648;
    D.Enter(72,D.Frame^);
    Exit;
  B9648:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9654;
    D.Invoke(D.Target(1),31);
    Exit;
  B9654:
    PC := 9656;
    D.Enter(73,D.Frame^);
    Exit;
  B9656:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9664); goto B9664 end else begin D.Step(9660); goto B9660 end;
  B9660:
    D.ResultWord(163);
    PC := 9664;
    D.Enter(72,D.Frame^);
    Exit;
  B9664:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(9589); goto B9589 end;
  B9670:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 9675;
    D.Invoke(D.Target(1),3);
    Exit;
  B9675:
    PC := 9677;
    D.Enter(73,D.Frame^);
    Exit;
  B9677:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(9690); goto B9690 end else begin D.Step(9680); goto B9680 end;
  B9680:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 9688;
    D.Enter(47,D.Frame^);
    Exit;
  B9688:
    PC := 9690;
    D.Enter(72,D.Frame^);
    Exit;
  B9690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9693;
    D.Enter(27,D.Frame^);
    Exit;
  B9693:
    PC := 9695;
    D.Enter(72,D.Frame^);
    Exit;
  B9695:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(9705); goto B9705 end else begin D.Step(9700); goto B9700 end;
  B9700:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 9703;
    D.Enter(27,D.Frame^);
    Exit;
  B9703:
    PC := 9705;
    D.Enter(72,D.Frame^);
    Exit;
  B9705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9709;
    D.Enter(68,D.Frame^);
    Exit;
  B9709:
    PC := 9711;
    D.Enter(72,D.Frame^);
    Exit;
  B9711:
    v1 := D.Global(8);
    D.ResultWord(v1);
    PC := 9716;
    D.Invoke(D.Target(1),3);
    Exit;
  B9716:
    PC := 9718;
    D.Enter(73,D.Frame^);
    Exit;
  B9718:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9724); goto B9724 end end else begin D.Step(9722); goto B9722 end;
  B9722:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    begin D.Step(9724); goto B9724 end;
  B9724:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9737); goto B9737 end else begin D.Step(9726); goto B9726 end;
  B9726:
    v1 := D.Pool()+59;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 9736;
    D.Invoke(D.Target(14),5);
    Exit;
  B9736:
    D.ReturnFrame();
    Exit;
  B9737:
    v1 := D.Pool()+62;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9749;
    D.Invoke(D.Target(14),5);
    Exit;
  B9749:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B9752, B9772, B9781, B9783, B9786, B9788, B9791, B9794, B9799;
  var v1, v2: LongInt;
  begin
    case PC of
      9752: goto B9752;
      9772: goto B9772;
      9781: goto B9781;
      9783: goto B9783;
      9786: goto B9786;
      9788: goto B9788;
      9791: goto B9791;
      9794: goto B9794;
      9799: goto B9799;
    else D.Trap('invalid continuation') end;
  B9752:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(2)] := -1790162618;
    D.Words[D.Global(6)] := 2147483520;
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 9772;
    D.Invoke(D.Target(4),11);
    Exit;
  B9772:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := Ord(v1 >= 0);
    D.Words[D.Global(9)] := v2;
    if v2=0 then begin D.Step(9786); goto B9786 end else begin D.Step(9781); goto B9781 end;
  B9781:
    PC := 9783;
    D.Enter(71,D.Frame^);
    Exit;
  B9783:
    D.Finished^ := True;
    Exit;
  B9786:
    PC := 9788;
    D.Enter(70,D.Frame^);
    Exit;
  B9788:
    PC := 9791;
    D.Invoke(D.Target(11),8);
    Exit;
  B9791:
    PC := 9794;
    D.Invoke(D.Target(4),1);
    Exit;
  B9794:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 9799;
    D.Invoke(D.Target(4),9);
    Exit;
  B9799:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    296..378: Routine1;
    379..537: Routine2;
    539..629: Routine3;
    630..726: Routine4;
    727..773: Routine5;
    784..784: Routine6;
    795..795: Routine7;
    803..803: Routine8;
    809..833: Routine9;
    835..843: Routine10;
    844..903: Routine11;
    905..964: Routine12;
    966..1030: Routine13;
    1031..1106: Routine14;
    1108..1187: Routine15;
    1223..1399: Routine16;
    1439..1501: Routine17;
    1502..1676: Routine18;
    1678..1704: Routine19;
    1710..1796: Routine20;
    1798..1959: Routine21;
    1960..2011: Routine22;
    2116..2166: Routine23;
    2168..2336: Routine24;
    2338..2409: Routine25;
    2411..2477: Routine26;
    2479..2592: Routine27;
    2594..2941: Routine28;
    2981..3242: Routine29;
    3244..3453: Routine30;
    3461..3613: Routine31;
    3615..3720: Routine32;
    3721..3868: Routine33;
    3870..3932: Routine34;
    3935..4089: Routine35;
    4091..4107: Routine36;
    4114..4130: Routine37;
    4132..4244: Routine38;
    4246..4253: Routine39;
    4254..4763: Routine40;
    4766..4830: Routine41;
    4831..5104: Routine42;
    5106..5212: Routine43;
    5214..5214: Routine44;
    5239..5588: Routine45;
    5590..5820: Routine46;
    5822..5858: Routine48;
    5859..6249: Routine47;
    6251..6334: Routine49;
    6336..6509: Routine50;
    6511..6550: Routine51;
    6572..6572: Routine52;
    6578..6643: Routine53;
    6645..6679: Routine55;
    6680..6680: Routine56;
    6694..6694: Routine57;
    6721..7222: Routine54;
    7224..7224: Routine58;
    7232..7232: Routine59;
    7239..7239: Routine60;
    7281..7353: Routine61;
    7355..7440: Routine63;
    7441..7441: Routine64;
    7451..7451: Routine65;
    7474..8229: Routine62;
    8232..8305: Routine62_1;
    8307..8411: Routine66;
    8413..8413: Routine67;
    8421..8554: Routine68;
    8556..8556: Routine69;
    8563..8756: Routine70;
    8757..8779: Routine72;
    8780..8792: Routine73;
    8793..9423: Routine71;
    9425..9749: Routine71_1;
    9752..9799: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

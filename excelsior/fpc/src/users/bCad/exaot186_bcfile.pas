unit ExAot186_bcFile;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bCad/bcFile.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init186(var Image: TCodeModule);
procedure Run186(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init186(var Image: TCodeModule);
  const DataBytes: array[0..1035] of Byte = (
    98,99,70,105,108,101,0,0,119,0,0,0,207,219,201,194,203,193,32,208,210,201,32,218,193,208,201,211,201,32,37,115,
    0,0,0,0,119,0,0,0,207,219,201,194,203,193,32,208,210,201,32,218,193,208,201,211,201,32,37,115,0,0,0,0,
    66,97,100,32,102,105,108,101,32,118,101,114,115,105,111,110,0,0,0,0,238,197,208,210,193,215,201,204,216,206,193,209,
    32,215,197,210,211,201,209,32,198,193,202,204,193,0,0,0,114,0,0,0,198,193,202,204,32,37,115,32,206,197,32,206,
    193,202,196,197,206,0,0,0,66,97,115,101,32,112,111,105,110,116,58,0,226,193,218,207,215,193,209,32,212,207,222,203,
    193,58,0,0,114,0,0,0,198,193,202,204,32,37,115,32,206,197,32,206,193,202,196,197,206,0,0,0,42,37,115,0,
    46,0,0,0,37,115,37,115,0,0,0,0,37,115,37,115,0,0,0,0,46,0,0,0,42,46,109,99,114,0,0,0,
    46,109,99,114,0,0,0,0,37,115,46,109,99,114,0,0,46,98,100,102,0,0,0,0,46,98,100,102,0,0,0,0,
    66,97,115,101,32,112,111,105,110,116,58,0,226,193,218,207,215,193,209,32,212,207,222,203,193,58,0,0,81,117,105,116,
    32,119,105,116,104,111,117,116,32,119,114,105,116,105,110,103,63,0,0,0,89,101,115,0,78,111,0,0,247,217,200,207,
    196,32,194,197,218,32,218,193,208,201,211,201,63,0,0,0,228,193,0,0,238,197,212,0,46,98,100,102,0,0,0,0,
    87,114,105,116,101,32,37,115,63,0,0,0,89,101,115,0,78,111,0,0,250,193,208,201,211,193,212,216,32,37,115,63,
    0,0,0,0,228,193,0,0,238,197,212,0,46,98,100,102,0,0,0,0,37,115,46,98,100,102,0,0,87,114,105,116,
    101,32,97,108,108,32,109,111,100,101,108,115,63,0,0,0,89,101,115,0,78,111,0,0,250,193,208,201,211,193,212,216,
    32,215,211,197,32,205,207,196,197,204,201,63,0,0,0,0,228,193,0,0,238,197,212,0,78,97,109,101,32,109,111,100,
    101,108,58,0,233,205,209,32,205,207,196,197,204,201,58,0,46,98,100,102,0,0,0,0,37,115,0,0,37,115,46,98,
    100,102,0,0,82,101,109,111,118,101,32,109,111,100,101,108,32,37,115,63,0,0,0,0,89,101,115,0,78,111,0,0,
    245,196,193,204,201,212,216,32,201,218,32,208,193,205,209,212,201,32,205,207,196,197,204,216,32,37,115,63,0,0,0,0,
    228,193,0,0,238,197,212,0,87,114,105,116,101,32,97,108,108,32,109,111,100,101,108,115,32,97,110,100,32,101,120,105,
    116,63,0,0,89,101,115,0,78,111,0,0,250,193,208,201,211,193,212,216,32,215,211,197,32,205,207,196,197,204,201,32,
    201,32,215,217,202,212,201,63,0,0,0,0,228,193,0,0,238,197,212,0,119,0,0,0,207,219,201,194,203,193,32,208,
    210,201,32,218,193,208,201,211,201,32,37,115,0,0,0,0,46,112,108,116,0,0,0,0,98,99,97,100,46,98,100,102,
    0,0,0,0,132,35,0,0,233,24,0,0,21,25,0,0,71,25,0,0,143,25,0,0,114,29,0,0,169,25,0,0,
    20,26,0,0,25,26,0,0,40,35,0,0,31,26,0,0,25,27,0,0,176,27,0,0,26,28,0,0,83,29,0,0,
    64,1,0,0,87,1,0,0,106,1,0,0,159,1,0,0,227,1,0,0,2,2,0,0,41,2,0,0,80,2,0,0,
    131,2,0,0,214,2,0,0,216,2,0,0,206,3,0,0,231,5,0,0,110,6,0,0,27,8,0,0,77,8,0,0,
    116,8,0,0,175,8,0,0,225,8,0,0,244,8,0,0,2,9,0,0,26,9,0,0,40,9,0,0,77,9,0,0,
    93,9,0,0,95,9,0,0,39,10,0,0,62,10,0,0,80,10,0,0,148,10,0,0,240,10,0,0,30,11,0,0,
    61,11,0,0,104,11,0,0,145,11,0,0,207,11,0,0,63,12,0,0,65,12,0,0,146,13,0,0,108,15,0,0,
    3,18,0,0,51,18,0,0,123,18,0,0,106,18,0,0,211,19,0,0,61,20,0,0,44,20,0,0,129,23,0,0,
    181,23,0,0,118,24,0,0,126,26,0,0,78,27,0,0,182,28,0,0,229,29,0,0,26,30,0,0,94,30,0,0,
    125,30,0,0,164,30,0,0,203,30,0,0,254,30,0,0,81,31,0,0,83,31,0,0,73,32,0,0,93,34,0,0,
    85,35,0,0,6,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'bcFile'; Path := Name+'.pas';
    Pool := 177; Procs := 80; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 32; SetLength(Imports,16);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 37;
    Imports[2].Target := 190;
    Imports[3].Target := 191;
    Imports[4].Target := 182;
    Imports[5].Target := 192;
    Imports[6].Target := 188;
    Imports[7].Target := 74;
    Imports[8].Target := 187;
    Imports[9].Target := 183;
    Imports[10].Target := 67;
    Imports[11].Target := 68;
    Imports[12].Target := 134;
    Imports[13].Target := 189;
    Imports[14].Target := 34;
    Imports[15].Target := 36;
  end end;

procedure Run186(var PC: Integer; const D: TDirectContext);
  procedure Routine15;
  label B320, B332, B338, B342;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      320: goto B320;
      332: goto B332;
      338: goto B338;
      342: goto B342;
    else D.Trap('invalid continuation') end;
  B320:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 332;
    D.Invoke(D.Target(1),35);
    Exit;
  B332:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(342); goto B342 end else begin D.Step(338); goto B338 end;
  B338:
    v1 := D.ExternalWord(D.Target(1),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B343, B351, B357, B361;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      343: goto B343;
      351: goto B351;
      357: goto B357;
      361: goto B361;
    else D.Trap('invalid continuation') end;
  B343:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 351;
    D.Invoke(D.Target(1),31);
    Exit;
  B351:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(361); goto B361 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.ExternalWord(D.Target(1),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B361:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B362, B375, B381, B387, B406, B410, B414;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      362: goto B362;
      375: goto B375;
      381: goto B381;
      387: goto B387;
      406: goto B406;
      410: goto B410;
      414: goto B414;
    else D.Trap('invalid continuation') end;
  B362:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 9+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 375;
    D.Enter(15,D.Frame^);
    Exit;
  B375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 381;
    D.Enter(15,D.Frame^);
    Exit;
  B381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 387;
    D.Enter(16,D.Frame^);
    Exit;
  B387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) * (6));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (24));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 406;
    D.Enter(15,D.Frame^);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 410;
    D.Enter(16,D.Frame^);
    Exit;
  B410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 414;
    D.Enter(16,D.Frame^);
    Exit;
  B414:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B415, B424, B434, B445, B473, B482;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      415: goto B415;
      424: goto B424;
      434: goto B434;
      445: goto B445;
      473: goto B473;
      482: goto B482;
    else D.Trap('invalid continuation') end;
  B415:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 424;
    D.Enter(16,D.Frame^);
    Exit;
  B424:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(482); goto B482 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    PC := 445;
    D.Enter(16,D.Frame^);
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (3));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Check(v12);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := LongInt(Int64(v13) + (v13));
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v18) + (1));
    v20 := LongInt(Int64(v19) * (12));
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v20);
    PC := 473;
    D.Enter(15,D.Frame^);
    Exit;
  B473:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(434); goto B434 end else begin D.Step(482); goto B482 end;
  B482:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B483, B496, B500, B505, B509, B513;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      483: goto B483;
      496: goto B496;
      500: goto B500;
      505: goto B505;
      509: goto B509;
      513: goto B513;
    else D.Trap('invalid continuation') end;
  B483:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 7+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 496;
    D.Enter(15,D.Frame^);
    Exit;
  B496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 500;
    D.Enter(16,D.Frame^);
    Exit;
  B500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 505;
    D.Enter(18,D.Frame^);
    Exit;
  B505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 509;
    D.Enter(16,D.Frame^);
    Exit;
  B509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 513;
    D.Enter(16,D.Frame^);
    Exit;
  B513:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B514, B527, B533, B539, B544, B548, B552;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      514: goto B514;
      527: goto B527;
      533: goto B533;
      539: goto B539;
      544: goto B544;
      548: goto B548;
      552: goto B552;
    else D.Trap('invalid continuation') end;
  B514:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 12+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 527;
    D.Enter(15,D.Frame^);
    Exit;
  B527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 533;
    D.Enter(15,D.Frame^);
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 539;
    D.Enter(15,D.Frame^);
    Exit;
  B539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 544;
    D.Enter(18,D.Frame^);
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 548;
    D.Enter(16,D.Frame^);
    Exit;
  B548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(v2);
    PC := 552;
    D.Enter(16,D.Frame^);
    Exit;
  B552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B553, B566, B570, B574, B578, B583, B587, B591;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      553: goto B553;
      566: goto B566;
      570: goto B570;
      574: goto B574;
      578: goto B578;
      583: goto B583;
      587: goto B587;
      591: goto B591;
    else D.Trap('invalid continuation') end;
  B553:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 9+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 566;
    D.Enter(15,D.Frame^);
    Exit;
  B566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 570;
    D.Enter(16,D.Frame^);
    Exit;
  B570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 574;
    D.Enter(16,D.Frame^);
    Exit;
  B574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 578;
    D.Enter(16,D.Frame^);
    Exit;
  B578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 583;
    D.Enter(18,D.Frame^);
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 587;
    D.Enter(16,D.Frame^);
    Exit;
  B587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 591;
    D.Enter(16,D.Frame^);
    Exit;
  B591:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B592, B607, B625, B630, B634, B638, B642;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      592: goto B592;
      607: goto B607;
      625: goto B625;
      630: goto B630;
      634: goto B634;
      638: goto B638;
      642: goto B642;
    else D.Trap('invalid continuation') end;
  B592:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 6+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    PC := 607;
    D.Enter(16,D.Frame^);
    Exit;
  B607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (12));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 625;
    D.Enter(15,D.Frame^);
    Exit;
  B625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 630;
    D.Enter(18,D.Frame^);
    Exit;
  B630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 634;
    D.Enter(16,D.Frame^);
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 638;
    D.Enter(16,D.Frame^);
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 642;
    D.Enter(16,D.Frame^);
    Exit;
  B642:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B643, B658, B674, B680, B699, B705, B709, B713, B717, B721, B725;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      643: goto B643;
      658: goto B658;
      674: goto B674;
      680: goto B680;
      699: goto B699;
      705: goto B705;
      709: goto B709;
      713: goto B713;
      717: goto B717;
      721: goto B721;
      725: goto B725;
    else D.Trap('invalid continuation') end;
  B643:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 11+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    PC := 658;
    D.Enter(16,D.Frame^);
    Exit;
  B658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 674;
    D.Enter(15,D.Frame^);
    Exit;
  B674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 680;
    D.Enter(16,D.Frame^);
    Exit;
  B680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) * (6));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (24));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 699;
    D.Enter(15,D.Frame^);
    Exit;
  B699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 705;
    D.Enter(15,D.Frame^);
    Exit;
  B705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 709;
    D.Enter(16,D.Frame^);
    Exit;
  B709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 713;
    D.Enter(16,D.Frame^);
    Exit;
  B713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 717;
    D.Enter(16,D.Frame^);
    Exit;
  B717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 721;
    D.Enter(16,D.Frame^);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 725;
    D.Enter(16,D.Frame^);
    Exit;
  B725:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B726;
  var v1: LongInt;
  begin
    case PC of
      726: goto B726;
    else D.Trap('invalid continuation') end;
  B726:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B728, B743, B753, B760, B769, B775, B785, B795, B804, B810, B820, B829, B838, B844, B854, B863, B872, B878, B888, B897, B906, B912, B922, B931, B940, B946, B956, B964, B973;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      728: goto B728;
      743: goto B743;
      753: goto B753;
      760: goto B760;
      769: goto B769;
      775: goto B775;
      785: goto B785;
      795: goto B795;
      804: goto B804;
      810: goto B810;
      820: goto B820;
      829: goto B829;
      838: goto B838;
      844: goto B844;
      854: goto B854;
      863: goto B863;
      872: goto B872;
      878: goto B878;
      888: goto B888;
      897: goto B897;
      906: goto B906;
      912: goto B912;
      922: goto B922;
      931: goto B931;
      940: goto B940;
      946: goto B946;
      956: goto B956;
      964: goto B964;
      973: goto B973;
    else D.Trap('invalid continuation') end;
  B728:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 13+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    PC := 743;
    D.Enter(16,D.Frame^);
    Exit;
  B743:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(769); goto B769 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*10);
    D.ResultWord(v5);
    PC := 760;
    D.Enter(17,D.Frame^);
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(753); goto B753 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 775;
    D.Enter(16,D.Frame^);
    Exit;
  B775:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(804); goto B804 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (3 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v7);
    PC := 795;
    D.Enter(19,D.Frame^);
    Exit;
  B795:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(785); goto B785 end else begin D.Step(804); goto B804 end;
  B804:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 810;
    D.Enter(16,D.Frame^);
    Exit;
  B810:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(838); goto B838 end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v6);
    PC := 829;
    D.Enter(20,D.Frame^);
    Exit;
  B829:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(820); goto B820 end else begin D.Step(838); goto B838 end;
  B838:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 844;
    D.Enter(16,D.Frame^);
    Exit;
  B844:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(872); goto B872 end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*10);
    D.ResultWord(v6);
    PC := 863;
    D.Enter(21,D.Frame^);
    Exit;
  B863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(854); goto B854 end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 878;
    D.Enter(16,D.Frame^);
    Exit;
  B878:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(906); goto B906 end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*7);
    D.ResultWord(v6);
    PC := 897;
    D.Enter(22,D.Frame^);
    Exit;
  B897:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(888); goto B888 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 912;
    D.Enter(16,D.Frame^);
    Exit;
  B912:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(940); goto B940 end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*12);
    D.ResultWord(v6);
    PC := 931;
    D.Enter(23,D.Frame^);
    Exit;
  B931:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(922); goto B922 end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 946;
    D.Enter(16,D.Frame^);
    Exit;
  B946:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(973); goto B973 end else begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 964;
    D.Enter(24,D.Frame^);
    Exit;
  B964:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(956); goto B956 end else begin D.Step(973); goto B973 end;
  B973:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B974, B1000, B1011, B1014, B1016, B1028, B1031, B1046, B1051, B1064, B1075, B1078, B1080, B1092, B1095, B1110, B1115, B1128, B1139, B1142, B1144, B1156, B1159, B1174, B1179, B1192, B1203, B1206, B1208, B1220, B1223, B1238, B1243, B1256, B1267, B1270, B1272, B1284, B1287, B1302, B1307, B1320, B1331, B1334, B1336, B1348, B1351, B1366, B1371, B1384, B1395, B1398, B1400, B1412, B1415, B1430, B1434, B1447, B1458, B1461, B1462, B1474, B1477, B1492, B1497, B1510;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      974: goto B974;
      1000: goto B1000;
      1011: goto B1011;
      1014: goto B1014;
      1016: goto B1016;
      1028: goto B1028;
      1031: goto B1031;
      1046: goto B1046;
      1051: goto B1051;
      1064: goto B1064;
      1075: goto B1075;
      1078: goto B1078;
      1080: goto B1080;
      1092: goto B1092;
      1095: goto B1095;
      1110: goto B1110;
      1115: goto B1115;
      1128: goto B1128;
      1139: goto B1139;
      1142: goto B1142;
      1144: goto B1144;
      1156: goto B1156;
      1159: goto B1159;
      1174: goto B1174;
      1179: goto B1179;
      1192: goto B1192;
      1203: goto B1203;
      1206: goto B1206;
      1208: goto B1208;
      1220: goto B1220;
      1223: goto B1223;
      1238: goto B1238;
      1243: goto B1243;
      1256: goto B1256;
      1267: goto B1267;
      1270: goto B1270;
      1272: goto B1272;
      1284: goto B1284;
      1287: goto B1287;
      1302: goto B1302;
      1307: goto B1307;
      1320: goto B1320;
      1331: goto B1331;
      1334: goto B1334;
      1336: goto B1336;
      1348: goto B1348;
      1351: goto B1351;
      1366: goto B1366;
      1371: goto B1371;
      1384: goto B1384;
      1395: goto B1395;
      1398: goto B1398;
      1400: goto B1400;
      1412: goto B1412;
      1415: goto B1415;
      1430: goto B1430;
      1434: goto B1434;
      1447: goto B1447;
      1458: goto B1458;
      1461: goto B1461;
      1462: goto B1462;
      1474: goto B1474;
      1477: goto B1477;
      1492: goto B1492;
      1497: goto B1497;
      1510: goto B1510;
    else D.Trap('invalid continuation') end;
  B974:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1000;
    D.Enter(15,D.Frame^);
    Exit;
  B1000:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1011); goto B1011 end;
  B1011:
    D.ResultWord(0);
    PC := 1014;
    D.Enter(16,D.Frame^);
    Exit;
  B1014:
    begin D.Step(1064); goto B1064 end;
  B1016:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1031;
    D.Enter(16,D.Frame^);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1064); goto B1064 end else begin D.Step(1046); goto B1046 end;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1051;
    D.Enter(17,D.Frame^);
    Exit;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1064); goto B1064 end;
  B1064:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1075); goto B1075 end;
  B1075:
    D.ResultWord(0);
    PC := 1078;
    D.Enter(16,D.Frame^);
    Exit;
  B1078:
    begin D.Step(1128); goto B1128 end;
  B1080:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1095;
    D.Enter(16,D.Frame^);
    Exit;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1115;
    D.Enter(19,D.Frame^);
    Exit;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1128); goto B1128 end;
  B1128:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1139); goto B1139 end;
  B1139:
    D.ResultWord(0);
    PC := 1142;
    D.Enter(16,D.Frame^);
    Exit;
  B1142:
    begin D.Step(1192); goto B1192 end;
  B1144:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1159;
    D.Enter(16,D.Frame^);
    Exit;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1179;
    D.Enter(20,D.Frame^);
    Exit;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1174); goto B1174 end else begin D.Step(1192); goto B1192 end;
  B1192:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1208); goto B1208 end else begin D.Step(1203); goto B1203 end;
  B1203:
    D.ResultWord(0);
    PC := 1206;
    D.Enter(16,D.Frame^);
    Exit;
  B1206:
    begin D.Step(1256); goto B1256 end;
  B1208:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1208); goto B1208 end else begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1223;
    D.Enter(16,D.Frame^);
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1243;
    D.Enter(21,D.Frame^);
    Exit;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1256); goto B1256 end;
  B1256:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1267); goto B1267 end;
  B1267:
    D.ResultWord(0);
    PC := 1270;
    D.Enter(16,D.Frame^);
    Exit;
  B1270:
    begin D.Step(1320); goto B1320 end;
  B1272:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1287;
    D.Enter(16,D.Frame^);
    Exit;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1320); goto B1320 end else begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1307;
    D.Enter(22,D.Frame^);
    Exit;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1302); goto B1302 end else begin D.Step(1320); goto B1320 end;
  B1320:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1331); goto B1331 end;
  B1331:
    D.ResultWord(0);
    PC := 1334;
    D.Enter(16,D.Frame^);
    Exit;
  B1334:
    begin D.Step(1384); goto B1384 end;
  B1336:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1348); goto B1348 end;
  B1348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1351;
    D.Enter(16,D.Frame^);
    Exit;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1371;
    D.Enter(23,D.Frame^);
    Exit;
  B1371:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1384); goto B1384 end;
  B1384:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1395); goto B1395 end;
  B1395:
    D.ResultWord(0);
    PC := 1398;
    D.Enter(16,D.Frame^);
    Exit;
  B1398:
    begin D.Step(1447); goto B1447 end;
  B1400:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1412); goto B1412 end;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1415;
    D.Enter(16,D.Frame^);
    Exit;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1434;
    D.Enter(24,D.Frame^);
    Exit;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1447); goto B1447 end;
  B1447:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1462); goto B1462 end else begin D.Step(1458); goto B1458 end;
  B1458:
    D.ResultWord(0);
    PC := 1461;
    D.Enter(16,D.Frame^);
    Exit;
  B1461:
    D.ReturnFrame();
    Exit;
  B1462:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1462); goto B1462 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1477;
    D.Enter(16,D.Frame^);
    Exit;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1510); goto B1510 end else begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1497;
    D.Enter(25,D.Frame^);
    Exit;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1492); goto B1492 end else begin D.Step(1510); goto B1510 end;
  B1510:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1511, B1532, B1540, B1570, B1573, B1578, B1586, B1588, B1600, B1605, B1608, B1619, B1631, B1640, B1645;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1511: goto B1511;
      1532: goto B1532;
      1540: goto B1540;
      1570: goto B1570;
      1573: goto B1573;
      1578: goto B1578;
      1586: goto B1586;
      1588: goto B1588;
      1600: goto B1600;
      1605: goto B1605;
      1608: goto B1608;
      1619: goto B1619;
      1631: goto B1631;
      1640: goto B1640;
      1645: goto B1645;
    else D.Trap('invalid continuation') end;
  B1511:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    if D.Bytes[D.ByteIndex(D.Words[D.Check(D.Frame^+5)],0)]=0 then begin D.ResultWord(200); D.ResultWord(220); PC := 1645; D.Enter(1,D.Frame^); Exit end;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Global(7);
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Pool()+2;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1532;
    D.Invoke(D.Target(1),2);
    Exit;
  B1532:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 240;
    v4 := D.Pool()+3;
    D.ResultWord(180);
    D.ResultWord(v4);
    D.ResultWord(20);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1570;
    D.Invoke(D.Target(3),16);
    Exit;
  B1570:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1573:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1578;
    D.Enter(16,D.Frame^);
    Exit;
  B1578:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1586;
    D.Enter(15,D.Frame^);
    Exit;
  B1586:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1588); goto B1588 end;
  B1588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(12),14);
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := D.Words[D.Check(Int64(v3)+72)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(1605); goto B1605 end else begin D.Step(1600); goto B1600 end;
  B1600:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1588); goto B1588 end;
  B1605:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1608;
    D.Enter(16,D.Frame^);
    Exit;
  B1608:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1619); goto B1619 end;
  B1619:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.ResultWord(v7);
    PC := 1631;
    D.Enter(26,D.Frame^);
    Exit;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1619); goto B1619 end else begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 1645;
    D.Invoke(D.Target(1),3);
    Exit;
  B1645:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1646, B1672, B1680, B1710, B1713, B1718, B1726, B1731, B1736, B1741, B1746, B1750, B1757, B1768, B1781, B1790, B1797, B1808, B1821, B1830, B1837, B1848, B1861, B1870, B1877, B1888, B1901, B1910, B1917, B1928, B1941, B1950, B1957, B1968, B1981, B1990, B1997, B2008, B2020, B2029, B2036, B2047, B2060, B2069, B2074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1646: goto B1646;
      1672: goto B1672;
      1680: goto B1680;
      1710: goto B1710;
      1713: goto B1713;
      1718: goto B1718;
      1726: goto B1726;
      1731: goto B1731;
      1736: goto B1736;
      1741: goto B1741;
      1746: goto B1746;
      1750: goto B1750;
      1757: goto B1757;
      1768: goto B1768;
      1781: goto B1781;
      1790: goto B1790;
      1797: goto B1797;
      1808: goto B1808;
      1821: goto B1821;
      1830: goto B1830;
      1837: goto B1837;
      1848: goto B1848;
      1861: goto B1861;
      1870: goto B1870;
      1877: goto B1877;
      1888: goto B1888;
      1901: goto B1901;
      1910: goto B1910;
      1917: goto B1917;
      1928: goto B1928;
      1941: goto B1941;
      1950: goto B1950;
      1957: goto B1957;
      1968: goto B1968;
      1981: goto B1981;
      1990: goto B1990;
      1997: goto B1997;
      2008: goto B2008;
      2020: goto B2020;
      2029: goto B2029;
      2036: goto B2036;
      2047: goto B2047;
      2060: goto B2060;
      2069: goto B2069;
      2074: goto B2074;
    else D.Trap('invalid continuation') end;
  B1646:
    D.Reserve(5);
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
    v9 := 2+1;
    v10 := D.Reserve(v9);
    D.Words[D.Check(D.Frame^+4)] := v10;
    D.CopyWords(v10,v8,v9);
    v11 := D.Global(7);
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Pool()+9;
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1672;
    D.Invoke(D.Target(1),2);
    Exit;
  B1672:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 240;
    v4 := D.Pool()+10;
    D.ResultWord(180);
    D.ResultWord(v4);
    D.ResultWord(20);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1710;
    D.Invoke(D.Target(3),16);
    Exit;
  B1710:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1713:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1718;
    D.Enter(16,D.Frame^);
    Exit;
  B1718:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1726;
    D.Enter(15,D.Frame^);
    Exit;
  B1726:
    v1 := D.ExternalWord(D.Target(12),9);
    D.ResultWord(v1);
    PC := 1731;
    D.Enter(16,D.Frame^);
    Exit;
  B1731:
    v1 := D.ExternalWord(D.Target(12),10);
    D.ResultWord(v1);
    PC := 1736;
    D.Enter(16,D.Frame^);
    Exit;
  B1736:
    v1 := D.ExternalWord(D.Target(12),11);
    D.ResultWord(v1);
    PC := 1741;
    D.Enter(16,D.Frame^);
    Exit;
  B1741:
    v1 := D.ExternalWord(D.Target(12),12);
    D.ResultWord(v1);
    PC := 1746;
    D.Enter(16,D.Frame^);
    Exit;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 1750;
    D.Enter(15,D.Frame^);
    Exit;
  B1750:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1757;
    D.Enter(16,D.Frame^);
    Exit;
  B1757:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(10),3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1790); goto B1790 end else begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(10),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 1781;
    D.Enter(17,D.Frame^);
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1768); goto B1768 end else begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1797;
    D.Enter(16,D.Frame^);
    Exit;
  B1797:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(10),7);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1808); goto B1808 end;
  B1808:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(10),7);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 1821;
    D.Enter(19,D.Frame^);
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1808); goto B1808 end else begin D.Step(1830); goto B1830 end;
  B1830:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1837;
    D.Enter(16,D.Frame^);
    Exit;
  B1837:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(10),11);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.ExternalWord(D.Target(10),10);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(10),11);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 1861;
    D.Enter(20,D.Frame^);
    Exit;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.ExternalWord(D.Target(10),15);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1877;
    D.Enter(16,D.Frame^);
    Exit;
  B1877:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(10),15);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1910); goto B1910 end else begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.ExternalWord(D.Target(10),14);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(10),15);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 1901;
    D.Enter(21,D.Frame^);
    Exit;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1888); goto B1888 end else begin D.Step(1910); goto B1910 end;
  B1910:
    v1 := D.ExternalWord(D.Target(10),19);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1917;
    D.Enter(16,D.Frame^);
    Exit;
  B1917:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(10),19);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1950); goto B1950 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.ExternalWord(D.Target(10),18);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(10),19);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 1941;
    D.Enter(22,D.Frame^);
    Exit;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1950); goto B1950 end;
  B1950:
    v1 := D.ExternalWord(D.Target(10),27);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1957;
    D.Enter(16,D.Frame^);
    Exit;
  B1957:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(10),27);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1990); goto B1990 end else begin D.Step(1968); goto B1968 end;
  B1968:
    v1 := D.ExternalWord(D.Target(10),26);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(10),27);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 1981;
    D.Enter(23,D.Frame^);
    Exit;
  B1981:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1968); goto B1968 end else begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.ExternalWord(D.Target(10),31);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1997;
    D.Enter(16,D.Frame^);
    Exit;
  B1997:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(10),31);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2029); goto B2029 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.ExternalWord(D.Target(10),30);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(10),31);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    PC := 2020;
    D.Enter(24,D.Frame^);
    Exit;
  B2020:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2008); goto B2008 end else begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.ExternalWord(D.Target(10),23);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2036;
    D.Enter(16,D.Frame^);
    Exit;
  B2036:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(10),23);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2069); goto B2069 end else begin D.Step(2047); goto B2047 end;
  B2047:
    v1 := D.ExternalWord(D.Target(10),22);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(10),23);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 2060;
    D.Enter(25,D.Frame^);
    Exit;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 2074;
    D.Invoke(D.Target(1),3);
    Exit;
  B2074:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2075;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      2075: goto B2075;
    else D.Trap('invalid continuation') end;
  B2075:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(12),14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := D.Words[D.Global(8)];
    v11 := RealBits(RealValue(v9) + RealValue(v10));
    D.Words[D.Check(Int64(v3)+(v5))] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    if (v14<0) or (v14>2) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    if (v17<0) or (v17>2) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    v19 := D.Words[D.Global(9)];
    v20 := RealBits(RealValue(v18) + RealValue(v19));
    D.Words[D.Check(Int64(v12)+(v14))] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    if (v23<0) or (v23>2) then D.Trap('range');
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    if (v26<0) or (v26>2) then D.Trap('range');
    v27 := D.Words[D.Check(Int64(v24)+(v26))];
    v28 := D.Words[D.Global(10)];
    v29 := RealBits(RealValue(v27) + RealValue(v28));
    D.Words[D.Check(Int64(v21)+(v23))] := v29;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2125, B2138, B2145, B2154, B2163;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2125: goto B2125;
      2138: goto B2138;
      2145: goto B2145;
      2154: goto B2154;
      2163: goto B2163;
    else D.Trap('invalid continuation') end;
  B2125:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2163); goto B2163 end else begin D.Step(2138); goto B2138 end;
  B2138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*6);
    D.ResultWord(v5);
    PC := 2145;
    D.Enter(29,D.Frame^);
    Exit;
  B2145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*6);
    v6 := LongInt(Int64(v5) + (3));
    D.ResultWord(v6);
    PC := 2154;
    D.Enter(29,D.Frame^);
    Exit;
  B2154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2138); goto B2138 end else begin D.Step(2163); goto B2163 end;
  B2163:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2164, B2177, B2192, B2204, B2213, B2222;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2164: goto B2164;
      2177: goto B2177;
      2192: goto B2192;
      2204: goto B2204;
      2213: goto B2213;
      2222: goto B2222;
    else D.Trap('invalid continuation') end;
  B2164:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2222); goto B2222 end else begin D.Step(2177); goto B2177 end;
  B2177:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(2213); goto B2213 end else begin D.Step(2192); goto B2192 end;
  B2192:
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
    v10 := D.Check(Int64(v9)+Int64(v7)*3);
    D.ResultWord(v10);
    PC := 2204;
    D.Enter(29,D.Frame^);
    Exit;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2213); goto B2213 end;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2177); goto B2177 end else begin D.Step(2222); goto B2222 end;
  B2222:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2223, B2236, B2247, B2258, B2269;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2223: goto B2223;
      2236: goto B2236;
      2247: goto B2247;
      2258: goto B2258;
      2269: goto B2269;
    else D.Trap('invalid continuation') end;
  B2223:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v4);
    PC := 2236;
    D.Invoke(D.Target(9),14);
    Exit;
  B2236:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Global(9)];
    D.ResultWord(v8);
    PC := 2247;
    D.Invoke(D.Target(9),14);
    Exit;
  B2247:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+1)] := v4;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Global(8)];
    D.ResultWord(v8);
    PC := 2258;
    D.Invoke(D.Target(9),14);
    Exit;
  B2258:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+2)] := v4;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Global(9)];
    D.ResultWord(v8);
    PC := 2269;
    D.Invoke(D.Target(9),14);
    Exit;
  B2269:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+3)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2273, B2281, B2286, B2291;
  var v1, v2: LongInt;
  begin
    case PC of
      2273: goto B2273;
      2281: goto B2281;
      2286: goto B2286;
      2291: goto B2291;
    else D.Trap('invalid continuation') end;
  B2273:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(v2);
    PC := 2281;
    D.Enter(29,D.Frame^);
    Exit;
  B2281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 2286;
    D.Enter(29,D.Frame^);
    Exit;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2291;
    D.Enter(30,D.Frame^);
    Exit;
  B2291:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2292, B2300, B2305;
  var v1, v2: LongInt;
  begin
    case PC of
      2292: goto B2292;
      2300: goto B2300;
      2305: goto B2305;
    else D.Trap('invalid continuation') end;
  B2292:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(v2);
    PC := 2300;
    D.Enter(29,D.Frame^);
    Exit;
  B2300:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2305;
    D.Enter(31,D.Frame^);
    Exit;
  B2305:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2306, B2314, B2319, B2324, B2329;
  var v1, v2: LongInt;
  begin
    case PC of
      2306: goto B2306;
      2314: goto B2314;
      2319: goto B2319;
      2324: goto B2324;
      2329: goto B2329;
    else D.Trap('invalid continuation') end;
  B2306:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(v2);
    PC := 2314;
    D.Enter(29,D.Frame^);
    Exit;
  B2314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 2319;
    D.Enter(29,D.Frame^);
    Exit;
  B2319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2324;
    D.Enter(29,D.Frame^);
    Exit;
  B2324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 2329;
    D.Enter(31,D.Frame^);
    Exit;
  B2329:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2330, B2338, B2343;
  var v1, v2: LongInt;
  begin
    case PC of
      2330: goto B2330;
      2338: goto B2338;
      2343: goto B2343;
    else D.Trap('invalid continuation') end;
  B2330:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(v2);
    PC := 2338;
    D.Enter(29,D.Frame^);
    Exit;
  B2338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2343;
    D.Enter(31,D.Frame^);
    Exit;
  B2343:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2344, B2359, B2366, B2375, B2380;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2344: goto B2344;
      2359: goto B2359;
      2366: goto B2366;
      2375: goto B2375;
      2380: goto B2380;
    else D.Trap('invalid continuation') end;
  B2344:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2375); goto B2375 end else begin D.Step(2359); goto B2359 end;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*3);
    D.ResultWord(v5);
    PC := 2366;
    D.Enter(29,D.Frame^);
    Exit;
  B2366:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2359); goto B2359 end else begin D.Step(2375); goto B2375 end;
  B2375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2380;
    D.Enter(31,D.Frame^);
    Exit;
  B2380:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2381, B2391, B2396;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2381: goto B2381;
      2391: goto B2391;
      2396: goto B2396;
    else D.Trap('invalid continuation') end;
  B2381:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 2391;
    D.Enter(29,D.Frame^);
    Exit;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2396;
    D.Enter(30,D.Frame^);
    Exit;
  B2396:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2397;
  var v1: LongInt;
  begin
    case PC of
      2397: goto B2397;
    else D.Trap('invalid continuation') end;
  B2397:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2399, B2414, B2421, B2430, B2440, B2450, B2459, B2469, B2478, B2487, B2497, B2506, B2515, B2525, B2534, B2543, B2553, B2562, B2571, B2581, B2589, B2598;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2399: goto B2399;
      2414: goto B2414;
      2421: goto B2421;
      2430: goto B2430;
      2440: goto B2440;
      2450: goto B2450;
      2459: goto B2459;
      2469: goto B2469;
      2478: goto B2478;
      2487: goto B2487;
      2497: goto B2497;
      2506: goto B2506;
      2515: goto B2515;
      2525: goto B2525;
      2534: goto B2534;
      2543: goto B2543;
      2553: goto B2553;
      2562: goto B2562;
      2571: goto B2571;
      2581: goto B2581;
      2589: goto B2589;
      2598: goto B2598;
    else D.Trap('invalid continuation') end;
  B2399:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2414); goto B2414 end;
  B2414:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*10);
    D.ResultWord(v5);
    PC := 2421;
    D.Enter(33,D.Frame^);
    Exit;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2414); goto B2414 end else begin D.Step(2430); goto B2430 end;
  B2430:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2459); goto B2459 end else begin D.Step(2440); goto B2440 end;
  B2440:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (3 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v7);
    PC := 2450;
    D.Enter(34,D.Frame^);
    Exit;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2440); goto B2440 end else begin D.Step(2459); goto B2459 end;
  B2459:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2487); goto B2487 end else begin D.Step(2469); goto B2469 end;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v6);
    PC := 2478;
    D.Enter(35,D.Frame^);
    Exit;
  B2478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2469); goto B2469 end else begin D.Step(2487); goto B2487 end;
  B2487:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2497); goto B2497 end;
  B2497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*10);
    D.ResultWord(v6);
    PC := 2506;
    D.Enter(36,D.Frame^);
    Exit;
  B2506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2497); goto B2497 end else begin D.Step(2515); goto B2515 end;
  B2515:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2543); goto B2543 end else begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*7);
    D.ResultWord(v6);
    PC := 2534;
    D.Enter(37,D.Frame^);
    Exit;
  B2534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2525); goto B2525 end else begin D.Step(2543); goto B2543 end;
  B2543:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2571); goto B2571 end else begin D.Step(2553); goto B2553 end;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*12);
    D.ResultWord(v6);
    PC := 2562;
    D.Enter(38,D.Frame^);
    Exit;
  B2562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2553); goto B2553 end else begin D.Step(2571); goto B2571 end;
  B2571:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2598); goto B2598 end else begin D.Step(2581); goto B2581 end;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    D.ResultWord(v6);
    PC := 2589;
    D.Enter(39,D.Frame^);
    Exit;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2598); goto B2598 end;
  B2598:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2599, B2611, B2617, B2621;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2599: goto B2599;
      2611: goto B2611;
      2617: goto B2617;
      2621: goto B2621;
    else D.Trap('invalid continuation') end;
  B2599:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2611;
    D.Invoke(D.Target(1),34);
    Exit;
  B2611:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2621); goto B2621 end else begin D.Step(2617); goto B2617 end;
  B2617:
    v1 := D.ExternalWord(D.Target(1),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B2621:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2622, B2629, B2635, B2639;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2622: goto B2622;
      2629: goto B2629;
      2635: goto B2635;
      2639: goto B2639;
    else D.Trap('invalid continuation') end;
  B2622:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2629;
    D.Invoke(D.Target(1),30);
    Exit;
  B2629:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2635); goto B2635 end;
  B2635:
    v1 := D.ExternalWord(D.Target(1),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B2639:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2640, B2650, B2657, B2661, B2677, B2697, B2702, B2707;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2640: goto B2640;
      2650: goto B2650;
      2657: goto B2657;
      2661: goto B2661;
      2677: goto B2677;
      2697: goto B2697;
      2702: goto B2702;
      2707: goto B2707;
    else D.Trap('invalid continuation') end;
  B2640:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 2650;
    D.Enter(41,D.Frame^);
    Exit;
  B2650:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 2657;
    D.Enter(41,D.Frame^);
    Exit;
  B2657:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2661;
    D.Enter(42,D.Frame^);
    Exit;
  B2661:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(24);
    PC := 2677;
    D.Invoke(D.Target(15),6);
    Exit;
  B2677:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) * (6));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (24));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 2697;
    D.Enter(41,D.Frame^);
    Exit;
  B2697:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 2702;
    D.Enter(42,D.Frame^);
    Exit;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 2707;
    D.Enter(42,D.Frame^);
    Exit;
  B2707:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2708, B2715, B2728, B2739, B2743, B2761, B2790, B2799;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2708: goto B2708;
      2715: goto B2715;
      2728: goto B2728;
      2739: goto B2739;
      2743: goto B2743;
      2761: goto B2761;
      2790: goto B2790;
      2799: goto B2799;
    else D.Trap('invalid continuation') end;
  B2708:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 2715;
    D.Enter(42,D.Frame^);
    Exit;
  B2715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 2728;
    D.Invoke(D.Target(15),6);
    Exit;
  B2728:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2799); goto B2799 end else begin D.Step(2739); goto B2739 end;
  B2739:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 2743;
    D.Enter(42,D.Frame^);
    Exit;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(12);
    PC := 2761;
    D.Invoke(D.Target(15),6);
    Exit;
  B2761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (3));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Check(v12);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := LongInt(Int64(v13) + (v13));
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v18) + (1));
    v20 := LongInt(Int64(v19) * (12));
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v20);
    PC := 2790;
    D.Enter(41,D.Frame^);
    Exit;
  B2790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2739); goto B2739 end else begin D.Step(2799); goto B2799 end;
  B2799:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2800, B2813, B2827, B2836, B2845;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2800: goto B2800;
      2813: goto B2813;
      2827: goto B2827;
      2836: goto B2836;
      2845: goto B2845;
    else D.Trap('invalid continuation') end;
  B2800:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2836); goto B2836 end else begin D.Step(2813); goto B2813 end;
  B2813:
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
    D.ResultWord(12);
    PC := 2827;
    D.Invoke(D.Target(15),6);
    Exit;
  B2827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2813); goto B2813 end else begin D.Step(2836); goto B2836 end;
  B2836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 2845;
    D.Invoke(D.Target(15),6);
    Exit;
  B2845:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B2846, B2856, B2861, B2866, B2871, B2876;
  var v1, v2: LongInt;
  begin
    case PC of
      2846: goto B2846;
      2856: goto B2856;
      2861: goto B2861;
      2866: goto B2866;
      2871: goto B2871;
      2876: goto B2876;
    else D.Trap('invalid continuation') end;
  B2846:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 2856;
    D.Enter(41,D.Frame^);
    Exit;
  B2856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 2861;
    D.Enter(42,D.Frame^);
    Exit;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2866;
    D.Enter(44,D.Frame^);
    Exit;
  B2866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2871;
    D.Enter(42,D.Frame^);
    Exit;
  B2871:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 2876;
    D.Enter(42,D.Frame^);
    Exit;
  B2876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B2877, B2890, B2897, B2904, B2909, B2914, B2919;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2877: goto B2877;
      2890: goto B2890;
      2897: goto B2897;
      2904: goto B2904;
      2909: goto B2909;
      2914: goto B2914;
      2919: goto B2919;
    else D.Trap('invalid continuation') end;
  B2877:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 2890;
    D.Enter(41,D.Frame^);
    Exit;
  B2890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 2897;
    D.Enter(41,D.Frame^);
    Exit;
  B2897:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 2904;
    D.Enter(41,D.Frame^);
    Exit;
  B2904:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 2909;
    D.Enter(44,D.Frame^);
    Exit;
  B2909:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    PC := 2914;
    D.Enter(42,D.Frame^);
    Exit;
  B2914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    PC := 2919;
    D.Enter(42,D.Frame^);
    Exit;
  B2919:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B2920, B2930, B2935, B2940, B2945, B2950, B2955, B2960;
  var v1, v2: LongInt;
  begin
    case PC of
      2920: goto B2920;
      2930: goto B2930;
      2935: goto B2935;
      2940: goto B2940;
      2945: goto B2945;
      2950: goto B2950;
      2955: goto B2955;
      2960: goto B2960;
    else D.Trap('invalid continuation') end;
  B2920:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 2930;
    D.Enter(41,D.Frame^);
    Exit;
  B2930:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 2935;
    D.Enter(42,D.Frame^);
    Exit;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2940;
    D.Enter(42,D.Frame^);
    Exit;
  B2940:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 2945;
    D.Enter(42,D.Frame^);
    Exit;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2950;
    D.Enter(44,D.Frame^);
    Exit;
  B2950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 2955;
    D.Enter(42,D.Frame^);
    Exit;
  B2955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 2960;
    D.Enter(42,D.Frame^);
    Exit;
  B2960:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B2961, B2970, B2983, B3002, B3007, B3012, B3017, B3022;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2961: goto B2961;
      2970: goto B2970;
      2983: goto B2983;
      3002: goto B3002;
      3007: goto B3007;
      3012: goto B3012;
      3017: goto B3017;
      3022: goto B3022;
    else D.Trap('invalid continuation') end;
  B2961:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 2970;
    D.Enter(42,D.Frame^);
    Exit;
  B2970:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 2983;
    D.Invoke(D.Target(15),6);
    Exit;
  B2983:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (12));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 3002;
    D.Enter(41,D.Frame^);
    Exit;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 3007;
    D.Enter(44,D.Frame^);
    Exit;
  B3007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 3012;
    D.Enter(42,D.Frame^);
    Exit;
  B3012:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 3017;
    D.Enter(42,D.Frame^);
    Exit;
  B3017:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3022;
    D.Enter(42,D.Frame^);
    Exit;
  B3022:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B3023, B3032, B3045, B3062, B3066, B3082, B3102, B3109, B3114, B3119, B3124, B3129, B3134;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3023: goto B3023;
      3032: goto B3032;
      3045: goto B3045;
      3062: goto B3062;
      3066: goto B3066;
      3082: goto B3082;
      3102: goto B3102;
      3109: goto B3109;
      3114: goto B3114;
      3119: goto B3119;
      3124: goto B3124;
      3129: goto B3129;
      3134: goto B3134;
    else D.Trap('invalid continuation') end;
  B3023:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 3032;
    D.Enter(42,D.Frame^);
    Exit;
  B3032:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 3045;
    D.Invoke(D.Target(15),6);
    Exit;
  B3045:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 3062;
    D.Enter(41,D.Frame^);
    Exit;
  B3062:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3066;
    D.Enter(42,D.Frame^);
    Exit;
  B3066:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(24);
    PC := 3082;
    D.Invoke(D.Target(15),6);
    Exit;
  B3082:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) * (6));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (24));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 3102;
    D.Enter(41,D.Frame^);
    Exit;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 3109;
    D.Enter(41,D.Frame^);
    Exit;
  B3109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 3114;
    D.Enter(42,D.Frame^);
    Exit;
  B3114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 3119;
    D.Enter(42,D.Frame^);
    Exit;
  B3119:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 3124;
    D.Enter(42,D.Frame^);
    Exit;
  B3124:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 3129;
    D.Enter(42,D.Frame^);
    Exit;
  B3129:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    PC := 3134;
    D.Enter(42,D.Frame^);
    Exit;
  B3134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B3135;
  var v1: LongInt;
  begin
    case PC of
      3135: goto B3135;
    else D.Trap('invalid continuation') end;
  B3135:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B3137, B3146, B3160, B3170, B3177, B3186, B3190, B3206, B3216, B3226, B3235, B3239, B3255, B3265, B3274, B3283, B3287, B3303, B3313, B3322, B3331, B3335, B3351, B3361, B3370, B3379, B3383, B3399, B3409, B3418, B3427, B3431, B3446, B3456, B3464, B3473;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3137: goto B3137;
      3146: goto B3146;
      3160: goto B3160;
      3170: goto B3170;
      3177: goto B3177;
      3186: goto B3186;
      3190: goto B3190;
      3206: goto B3206;
      3216: goto B3216;
      3226: goto B3226;
      3235: goto B3235;
      3239: goto B3239;
      3255: goto B3255;
      3265: goto B3265;
      3274: goto B3274;
      3283: goto B3283;
      3287: goto B3287;
      3303: goto B3303;
      3313: goto B3313;
      3322: goto B3322;
      3331: goto B3331;
      3335: goto B3335;
      3351: goto B3351;
      3361: goto B3361;
      3370: goto B3370;
      3379: goto B3379;
      3383: goto B3383;
      3399: goto B3399;
      3409: goto B3409;
      3418: goto B3418;
      3427: goto B3427;
      3431: goto B3431;
      3446: goto B3446;
      3456: goto B3456;
      3464: goto B3464;
      3473: goto B3473;
    else D.Trap('invalid continuation') end;
  B3137:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 3146;
    D.Enter(42,D.Frame^);
    Exit;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(40);
    PC := 3160;
    D.Invoke(D.Target(15),6);
    Exit;
  B3160:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3186); goto B3186 end else begin D.Step(3170); goto B3170 end;
  B3170:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*10);
    D.ResultWord(v5);
    PC := 3177;
    D.Enter(43,D.Frame^);
    Exit;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3170); goto B3170 end else begin D.Step(3186); goto B3186 end;
  B3186:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3190;
    D.Enter(42,D.Frame^);
    Exit;
  B3190:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 3206;
    D.Invoke(D.Target(15),6);
    Exit;
  B3206:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3235); goto B3235 end else begin D.Step(3216); goto B3216 end;
  B3216:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (3 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v7);
    PC := 3226;
    D.Enter(46,D.Frame^);
    Exit;
  B3226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3216); goto B3216 end else begin D.Step(3235); goto B3235 end;
  B3235:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3239;
    D.Enter(42,D.Frame^);
    Exit;
  B3239:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(52);
    PC := 3255;
    D.Invoke(D.Target(15),6);
    Exit;
  B3255:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3283); goto B3283 end else begin D.Step(3265); goto B3265 end;
  B3265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v6);
    PC := 3274;
    D.Enter(47,D.Frame^);
    Exit;
  B3274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3265); goto B3265 end else begin D.Step(3283); goto B3283 end;
  B3283:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3287;
    D.Enter(42,D.Frame^);
    Exit;
  B3287:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(40);
    PC := 3303;
    D.Invoke(D.Target(15),6);
    Exit;
  B3303:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3331); goto B3331 end else begin D.Step(3313); goto B3313 end;
  B3313:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*10);
    D.ResultWord(v6);
    PC := 3322;
    D.Enter(48,D.Frame^);
    Exit;
  B3322:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3313); goto B3313 end else begin D.Step(3331); goto B3331 end;
  B3331:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3335;
    D.Enter(42,D.Frame^);
    Exit;
  B3335:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(28);
    PC := 3351;
    D.Invoke(D.Target(15),6);
    Exit;
  B3351:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3379); goto B3379 end else begin D.Step(3361); goto B3361 end;
  B3361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*7);
    D.ResultWord(v6);
    PC := 3370;
    D.Enter(49,D.Frame^);
    Exit;
  B3370:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3361); goto B3361 end else begin D.Step(3379); goto B3379 end;
  B3379:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3383;
    D.Enter(42,D.Frame^);
    Exit;
  B3383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(48);
    PC := 3399;
    D.Invoke(D.Target(15),6);
    Exit;
  B3399:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3427); goto B3427 end else begin D.Step(3409); goto B3409 end;
  B3409:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*12);
    D.ResultWord(v6);
    PC := 3418;
    D.Enter(50,D.Frame^);
    Exit;
  B3418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3409); goto B3409 end else begin D.Step(3427); goto B3427 end;
  B3427:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3431;
    D.Enter(42,D.Frame^);
    Exit;
  B3431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 3446;
    D.Invoke(D.Target(15),6);
    Exit;
  B3446:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3473); goto B3473 end else begin D.Step(3456); goto B3456 end;
  B3456:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    D.ResultWord(v6);
    PC := 3464;
    D.Enter(51,D.Frame^);
    Exit;
  B3464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3456); goto B3456 end else begin D.Step(3473); goto B3473 end;
  B3473:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B3474, B3517, B3530, B3533, B3542, B3551, B3555, B3567, B3571, B3584, B3587, B3596, B3605, B3609, B3621, B3625, B3638, B3641, B3650, B3659, B3663, B3675, B3679, B3692, B3695, B3704, B3713, B3717, B3729, B3733, B3746, B3749, B3758, B3767, B3771, B3783, B3787, B3800, B3803, B3812, B3821, B3825, B3837, B3841, B3854, B3858, B3867, B3876, B3881, B3893, B3897, B3910, B3913, B3922, B3931, B3935, B3947;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3474: goto B3474;
      3517: goto B3517;
      3530: goto B3530;
      3533: goto B3533;
      3542: goto B3542;
      3551: goto B3551;
      3555: goto B3555;
      3567: goto B3567;
      3571: goto B3571;
      3584: goto B3584;
      3587: goto B3587;
      3596: goto B3596;
      3605: goto B3605;
      3609: goto B3609;
      3621: goto B3621;
      3625: goto B3625;
      3638: goto B3638;
      3641: goto B3641;
      3650: goto B3650;
      3659: goto B3659;
      3663: goto B3663;
      3675: goto B3675;
      3679: goto B3679;
      3692: goto B3692;
      3695: goto B3695;
      3704: goto B3704;
      3713: goto B3713;
      3717: goto B3717;
      3729: goto B3729;
      3733: goto B3733;
      3746: goto B3746;
      3749: goto B3749;
      3758: goto B3758;
      3767: goto B3767;
      3771: goto B3771;
      3783: goto B3783;
      3787: goto B3787;
      3800: goto B3800;
      3803: goto B3803;
      3812: goto B3812;
      3821: goto B3821;
      3825: goto B3825;
      3837: goto B3837;
      3841: goto B3841;
      3854: goto B3854;
      3858: goto B3858;
      3867: goto B3867;
      3876: goto B3876;
      3881: goto B3881;
      3893: goto B3893;
      3897: goto B3897;
      3910: goto B3910;
      3913: goto B3913;
      3922: goto B3922;
      3931: goto B3931;
      3935: goto B3935;
      3947: goto B3947;
    else D.Trap('invalid continuation') end;
  B3474:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+11)] := v8;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v9 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+14)] := v10;
    v11 := D.ExternalWord(D.Target(12),14);
    v12 := D.Words[D.Check(Int64(v11)+16)];
    D.Words[D.Check(D.Frame^+18)] := v12;
    v13 := D.Check(D.Frame^+15);
    D.ResultWord(v13);
    PC := 3517;
    D.Enter(42,D.Frame^);
    Exit;
  B3517:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3567); goto B3567 end else begin D.Step(3530); goto B3530 end;
  B3530:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3533;
    D.Enter(43,D.Frame^);
    Exit;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3542;
    D.Invoke(D.Target(10),3);
    Exit;
  B3542:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3551;
    D.Invoke(D.Target(12),16);
    Exit;
  B3551:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3555;
    D.Invoke(D.Target(10),14);
    Exit;
  B3555:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3567); goto B3567 end;
  B3567:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 3571;
    D.Enter(42,D.Frame^);
    Exit;
  B3571:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3621); goto B3621 end else begin D.Step(3584); goto B3584 end;
  B3584:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3587;
    D.Enter(46,D.Frame^);
    Exit;
  B3587:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3596;
    D.Invoke(D.Target(10),4);
    Exit;
  B3596:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3605;
    D.Invoke(D.Target(12),18);
    Exit;
  B3605:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3609;
    D.Invoke(D.Target(10),15);
    Exit;
  B3609:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3584); goto B3584 end else begin D.Step(3621); goto B3621 end;
  B3621:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 3625;
    D.Enter(42,D.Frame^);
    Exit;
  B3625:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3675); goto B3675 end else begin D.Step(3638); goto B3638 end;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3641;
    D.Enter(47,D.Frame^);
    Exit;
  B3641:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3650;
    D.Invoke(D.Target(10),5);
    Exit;
  B3650:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3659;
    D.Invoke(D.Target(12),19);
    Exit;
  B3659:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3663;
    D.Invoke(D.Target(10),16);
    Exit;
  B3663:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3638); goto B3638 end else begin D.Step(3675); goto B3675 end;
  B3675:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 3679;
    D.Enter(42,D.Frame^);
    Exit;
  B3679:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3729); goto B3729 end else begin D.Step(3692); goto B3692 end;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3695;
    D.Enter(48,D.Frame^);
    Exit;
  B3695:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3704;
    D.Invoke(D.Target(10),7);
    Exit;
  B3704:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3713;
    D.Invoke(D.Target(12),20);
    Exit;
  B3713:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3717;
    D.Invoke(D.Target(10),17);
    Exit;
  B3717:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3692); goto B3692 end else begin D.Step(3729); goto B3729 end;
  B3729:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 3733;
    D.Enter(42,D.Frame^);
    Exit;
  B3733:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3783); goto B3783 end else begin D.Step(3746); goto B3746 end;
  B3746:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3749;
    D.Enter(49,D.Frame^);
    Exit;
  B3749:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3758;
    D.Invoke(D.Target(10),6);
    Exit;
  B3758:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3767;
    D.Invoke(D.Target(12),17);
    Exit;
  B3767:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3771;
    D.Invoke(D.Target(10),18);
    Exit;
  B3771:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3746); goto B3746 end else begin D.Step(3783); goto B3783 end;
  B3783:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 3787;
    D.Enter(42,D.Frame^);
    Exit;
  B3787:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3837); goto B3837 end else begin D.Step(3800); goto B3800 end;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 3803;
    D.Enter(50,D.Frame^);
    Exit;
  B3803:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3812;
    D.Invoke(D.Target(10),8);
    Exit;
  B3812:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3821;
    D.Invoke(D.Target(12),21);
    Exit;
  B3821:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 3825;
    D.Invoke(D.Target(10),19);
    Exit;
  B3825:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3800); goto B3800 end else begin D.Step(3837); goto B3837 end;
  B3837:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 3841;
    D.Enter(42,D.Frame^);
    Exit;
  B3841:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3893); goto B3893 end else begin D.Step(3854); goto B3854 end;
  B3854:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 3858;
    D.Enter(51,D.Frame^);
    Exit;
  B3858:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3867;
    D.Invoke(D.Target(10),9);
    Exit;
  B3867:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3876;
    D.Invoke(D.Target(12),22);
    Exit;
  B3876:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 3881;
    D.Invoke(D.Target(10),20);
    Exit;
  B3881:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3854); goto B3854 end else begin D.Step(3893); goto B3893 end;
  B3893:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 3897;
    D.Enter(42,D.Frame^);
    Exit;
  B3897:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3947); goto B3947 end else begin D.Step(3910); goto B3910 end;
  B3910:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3913;
    D.Enter(52,D.Frame^);
    Exit;
  B3913:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3922;
    D.Invoke(D.Target(10),10);
    Exit;
  B3922:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3931;
    D.Invoke(D.Target(12),23);
    Exit;
  B3931:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3935;
    D.Invoke(D.Target(10),21);
    Exit;
  B3935:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3910); goto B3910 end else begin D.Step(3947); goto B3947 end;
  B3947:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B3948, B3954, B3969, B3980, B3994, B4009, B4018, B4033, B4037, B4052, B4063, B4076, B4091, B4100, B4115, B4119, B4134, B4145, B4159, B4174, B4183, B4198, B4202, B4217, B4228, B4242, B4257, B4266, B4281, B4285, B4300, B4311, B4324, B4339, B4348, B4363, B4367, B4382, B4393, B4407, B4422, B4431, B4446, B4450, B4465, B4476, B4489, B4504, B4512, B4527, B4531, B4546, B4557, B4571, B4586, B4595, B4610;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3948: goto B3948;
      3954: goto B3954;
      3969: goto B3969;
      3980: goto B3980;
      3994: goto B3994;
      4009: goto B4009;
      4018: goto B4018;
      4033: goto B4033;
      4037: goto B4037;
      4052: goto B4052;
      4063: goto B4063;
      4076: goto B4076;
      4091: goto B4091;
      4100: goto B4100;
      4115: goto B4115;
      4119: goto B4119;
      4134: goto B4134;
      4145: goto B4145;
      4159: goto B4159;
      4174: goto B4174;
      4183: goto B4183;
      4198: goto B4198;
      4202: goto B4202;
      4217: goto B4217;
      4228: goto B4228;
      4242: goto B4242;
      4257: goto B4257;
      4266: goto B4266;
      4281: goto B4281;
      4285: goto B4285;
      4300: goto B4300;
      4311: goto B4311;
      4324: goto B4324;
      4339: goto B4339;
      4348: goto B4348;
      4363: goto B4363;
      4367: goto B4367;
      4382: goto B4382;
      4393: goto B4393;
      4407: goto B4407;
      4422: goto B4422;
      4431: goto B4431;
      4446: goto B4446;
      4450: goto B4450;
      4465: goto B4465;
      4476: goto B4476;
      4489: goto B4489;
      4504: goto B4504;
      4512: goto B4512;
      4527: goto B4527;
      4531: goto B4531;
      4546: goto B4546;
      4557: goto B4557;
      4571: goto B4571;
      4586: goto B4586;
      4595: goto B4595;
      4610: goto B4610;
    else D.Trap('invalid continuation') end;
  B3948:
    D.Reserve(4);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 3954;
    D.Enter(42,D.Frame^);
    Exit;
  B3954:
    v1 := D.ExternalAddress(D.Target(10),2);
    v2 := D.ExternalAddress(D.Target(10),3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3969;
    D.Invoke(D.Target(15),6);
    Exit;
  B3969:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4033); goto B4033 end else begin D.Step(3980); goto B3980 end;
  B3980:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 3994;
    D.Invoke(D.Target(15),4);
    Exit;
  B3994:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 4009;
    D.Enter(43,D.Frame^);
    Exit;
  B4009:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4018;
    D.Invoke(D.Target(10),36);
    Exit;
  B4018:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3980); goto B3980 end else begin D.Step(4033); goto B4033 end;
  B4033:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4037;
    D.Enter(42,D.Frame^);
    Exit;
  B4037:
    v1 := D.ExternalAddress(D.Target(10),6);
    v2 := D.ExternalAddress(D.Target(10),7);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4052;
    D.Invoke(D.Target(15),6);
    Exit;
  B4052:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4115); goto B4115 end else begin D.Step(4063); goto B4063 end;
  B4063:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),7);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.ResultWord(14);
    PC := 4076;
    D.Invoke(D.Target(15),4);
    Exit;
  B4076:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),7);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 4091;
    D.Enter(46,D.Frame^);
    Exit;
  B4091:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4100;
    D.Invoke(D.Target(10),37);
    Exit;
  B4100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4063); goto B4063 end else begin D.Step(4115); goto B4115 end;
  B4115:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4119;
    D.Enter(42,D.Frame^);
    Exit;
  B4119:
    v1 := D.ExternalAddress(D.Target(10),10);
    v2 := D.ExternalAddress(D.Target(10),11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4134;
    D.Invoke(D.Target(15),6);
    Exit;
  B4134:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4198); goto B4198 end else begin D.Step(4145); goto B4145 end;
  B4145:
    v1 := D.ExternalWord(D.Target(10),10);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),11);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.ResultWord(19);
    PC := 4159;
    D.Invoke(D.Target(15),4);
    Exit;
  B4159:
    v1 := D.ExternalWord(D.Target(10),10);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),11);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 4174;
    D.Enter(47,D.Frame^);
    Exit;
  B4174:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (15));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4183;
    D.Invoke(D.Target(10),38);
    Exit;
  B4183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4145); goto B4145 end else begin D.Step(4198); goto B4198 end;
  B4198:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4202;
    D.Enter(42,D.Frame^);
    Exit;
  B4202:
    v1 := D.ExternalAddress(D.Target(10),14);
    v2 := D.ExternalAddress(D.Target(10),15);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4217;
    D.Invoke(D.Target(15),6);
    Exit;
  B4217:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4281); goto B4281 end else begin D.Step(4228); goto B4228 end;
  B4228:
    v1 := D.ExternalWord(D.Target(10),14);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),15);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 4242;
    D.Invoke(D.Target(15),4);
    Exit;
  B4242:
    v1 := D.ExternalWord(D.Target(10),14);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),15);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 4257;
    D.Enter(48,D.Frame^);
    Exit;
  B4257:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4266;
    D.Invoke(D.Target(10),39);
    Exit;
  B4266:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4228); goto B4228 end else begin D.Step(4281); goto B4281 end;
  B4281:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4285;
    D.Enter(42,D.Frame^);
    Exit;
  B4285:
    v1 := D.ExternalAddress(D.Target(10),18);
    v2 := D.ExternalAddress(D.Target(10),19);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4300;
    D.Invoke(D.Target(15),6);
    Exit;
  B4300:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4363); goto B4363 end else begin D.Step(4311); goto B4311 end;
  B4311:
    v1 := D.ExternalWord(D.Target(10),18);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),19);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 4324;
    D.Invoke(D.Target(15),4);
    Exit;
  B4324:
    v1 := D.ExternalWord(D.Target(10),18);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),19);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 4339;
    D.Enter(49,D.Frame^);
    Exit;
  B4339:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4348;
    D.Invoke(D.Target(10),40);
    Exit;
  B4348:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4311); goto B4311 end else begin D.Step(4363); goto B4363 end;
  B4363:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4367;
    D.Enter(42,D.Frame^);
    Exit;
  B4367:
    v1 := D.ExternalAddress(D.Target(10),26);
    v2 := D.ExternalAddress(D.Target(10),27);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4382;
    D.Invoke(D.Target(15),6);
    Exit;
  B4382:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4446); goto B4446 end else begin D.Step(4393); goto B4393 end;
  B4393:
    v1 := D.ExternalWord(D.Target(10),26);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),27);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.ResultWord(18);
    PC := 4407;
    D.Invoke(D.Target(15),4);
    Exit;
  B4407:
    v1 := D.ExternalWord(D.Target(10),26);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),27);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 4422;
    D.Enter(50,D.Frame^);
    Exit;
  B4422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (14));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4431;
    D.Invoke(D.Target(10),41);
    Exit;
  B4431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4393); goto B4393 end else begin D.Step(4446); goto B4446 end;
  B4446:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4450;
    D.Enter(42,D.Frame^);
    Exit;
  B4450:
    v1 := D.ExternalAddress(D.Target(10),30);
    v2 := D.ExternalAddress(D.Target(10),31);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4465;
    D.Invoke(D.Target(15),6);
    Exit;
  B4465:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4527); goto B4527 end else begin D.Step(4476); goto B4476 end;
  B4476:
    v1 := D.ExternalWord(D.Target(10),30);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),31);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 4489;
    D.Invoke(D.Target(15),4);
    Exit;
  B4489:
    v1 := D.ExternalWord(D.Target(10),30);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),31);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 4504;
    D.Enter(51,D.Frame^);
    Exit;
  B4504:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4512;
    D.Invoke(D.Target(10),42);
    Exit;
  B4512:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4476); goto B4476 end else begin D.Step(4527); goto B4527 end;
  B4527:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4531;
    D.Enter(42,D.Frame^);
    Exit;
  B4531:
    v1 := D.ExternalAddress(D.Target(10),22);
    v2 := D.ExternalAddress(D.Target(10),23);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4546;
    D.Invoke(D.Target(15),6);
    Exit;
  B4546:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4610); goto B4610 end else begin D.Step(4557); goto B4557 end;
  B4557:
    v1 := D.ExternalWord(D.Target(10),22);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),23);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.ResultWord(20);
    PC := 4571;
    D.Invoke(D.Target(15),4);
    Exit;
  B4571:
    v1 := D.ExternalWord(D.Target(10),22);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),23);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 4586;
    D.Enter(52,D.Frame^);
    Exit;
  B4586:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(Int64(v3)+16);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4595;
    D.Invoke(D.Target(10),43);
    Exit;
  B4595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4557); goto B4557 end else begin D.Step(4610); goto B4610 end;
  B4610:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B4611, B4631, B4658;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4611: goto B4611;
      4631: goto B4631;
      4658: goto B4658;
    else D.Trap('invalid continuation') end;
  B4611:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(12),14);
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := D.Words[D.Check(Int64(v3)+72)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.ResultWord(v8);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 4631;
    D.Enter(41,D.Frame^);
    Exit;
  B4631:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+7)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+9)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+10)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+11)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 4658;
    D.Enter(53,D.Frame^);
    Exit;
  B4658:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B4659, B4664, B4686, B4689, B4711;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4659: goto B4659;
      4664: goto B4664;
      4686: goto B4686;
      4689: goto B4689;
      4711: goto B4711;
    else D.Trap('invalid continuation') end;
  B4659:
    v1 := D.ExternalWord(D.Target(12),13);
    if v1=0 then begin D.Step(4689); goto B4689 end else begin D.Step(4664); goto B4664 end;
  B4664:
    v1 := D.ExternalWord(D.Target(12),17);
    v2 := SarLongInt(v1,1 and 31);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(12),18);
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Pool()+16;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4686;
    D.Invoke(D.Target(3),15);
    Exit;
  B4686:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4689:
    v1 := D.ExternalWord(D.Target(12),17);
    v2 := SarLongInt(v1,1 and 31);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(12),18);
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Pool()+21;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4711;
    D.Invoke(D.Target(3),15);
    Exit;
  B4711:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B4714, B4725, B4730;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4714: goto B4714;
      4725: goto B4725;
      4730: goto B4730;
    else D.Trap('invalid continuation') end;
  B4714:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4725;
    D.Invoke(D.Target(15),6);
    Exit;
  B4725:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 4730;
    D.Invoke(D.Target(1),3);
    Exit;
  B4730:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B4731, B4758, B4764, B4794, B4798, B4799, B4803, B4816, B4821, B4823, B4825, B4826, B4835, B4845, B4847, B4849, B4850, B4860, B4864, B4904, B4914, B4917, B4926, B4967, B4994, B5006, B5029, B5063, B5072, B5074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      4731: goto B4731;
      4758: goto B4758;
      4764: goto B4764;
      4794: goto B4794;
      4798: goto B4798;
      4799: goto B4799;
      4803: goto B4803;
      4816: goto B4816;
      4821: goto B4821;
      4823: goto B4823;
      4825: goto B4825;
      4826: goto B4826;
      4835: goto B4835;
      4845: goto B4845;
      4847: goto B4847;
      4849: goto B4849;
      4850: goto B4850;
      4860: goto B4860;
      4864: goto B4864;
      4904: goto B4904;
      4914: goto B4914;
      4917: goto B4917;
      4926: goto B4926;
      4967: goto B4967;
      4994: goto B4994;
      5006: goto B5006;
      5029: goto B5029;
      5063: goto B5063;
      5072: goto B5072;
      5074: goto B5074;
    else D.Trap('invalid continuation') end;
  B4731:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v5,v7);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v9 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := D.Global(7);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Pool()+28;
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(1);
    PC := 4758;
    D.Invoke(D.Target(1),1);
    Exit;
  B4758:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4799); goto B4799 end else begin D.Step(4764); goto B4764 end;
  B4764:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 240;
    v4 := D.Pool()+29;
    D.ResultWord(180);
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4794;
    D.Invoke(D.Target(3),16);
    Exit;
  B4794:
    D.Release(3);
    PC := 4798;
    D.Enter(58,D.Frame^);
    Exit;
  B4798:
    D.ReturnFrame();
    Exit;
  B4799:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4803;
    D.Enter(42,D.Frame^);
    Exit;
  B4803:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4816;
    D.Invoke(D.Target(15),6);
    Exit;
  B4816:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4826); goto B4826 end else begin D.Step(4821); goto B4821 end;
  B4821:
    PC := 4823;
    D.Enter(56,D.Frame^);
    Exit;
  B4823:
    PC := 4825;
    D.Enter(58,D.Frame^);
    Exit;
  B4825:
    D.ReturnFrame();
    Exit;
  B4826:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 4835;
    D.Enter(41,D.Frame^);
    Exit;
  B4835:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := Ord(v3 <> 102);
    if v4=0 then begin D.Step(4850); goto B4850 end else begin D.Step(4845); goto B4845 end;
  B4845:
    PC := 4847;
    D.Enter(56,D.Frame^);
    Exit;
  B4847:
    PC := 4849;
    D.Enter(58,D.Frame^);
    Exit;
  B4849:
    D.ReturnFrame();
    Exit;
  B4850:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    D.ResultWord(v3);
    PC := 4860;
    D.Invoke(D.Target(10),32);
    Exit;
  B4860:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4864;
    D.Enter(42,D.Frame^);
    Exit;
  B4864:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.ExternalWord(D.Target(12),14);
    v7 := D.Words[D.Check(Int64(v6)+16)];
    v8 := D.Check(Int64(v7)+75);
    v9 := D.ExternalWord(D.Target(12),22);
    D.ForwardWords(v8,v9,6);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+13)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(4926); goto B4926 end else begin D.Step(4904); goto B4904 end;
  B4904:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    D.ResultWord(v3);
    PC := 4914;
    D.Invoke(D.Target(10),11);
    Exit;
  B4914:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4917;
    D.Enter(55,D.Frame^);
    Exit;
  B4917:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4904); goto B4904 end else begin D.Step(4926); goto B4926 end;
  B4926:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v3,v6);
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v7) + (8));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v9,v12);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(Int64(v13)+74)];
    D.Words[D.Check(D.Frame^+14)] := v14;
    v15 := Ord(v14 >= 0);
    if v15=0 then begin D.Step(5072); goto B5072 end else begin D.Step(4967); goto B4967 end;
  B4967:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Check(Int64(v7)+16);
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+72)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(4);
    PC := 4994;
    D.Invoke(D.Target(15),6);
    Exit;
  B4994:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5029); goto B5029 end else begin D.Step(5006); goto B5006 end;
  B5006:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Check(Int64(v7)+16);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    D.Words[D.Check(Int64(v11)+(v9))] := 1;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(5006); goto B5006 end else begin D.Step(5029); goto B5029 end;
  B5029:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    D.Words[D.Check(Int64(v7)+18)] := 0;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Check(Int64(v8)+73);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Words[D.Check(Int64(v12)+(v10))];
    v14 := D.Words[D.Check(Int64(v13)+17)];
    v15 := D.Check(Int64(v14)+16);
    v16 := D.Check(v15);
    if (0<0) or (0>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    D.Words[D.Check(Int64(v17)+(0))] := 2;
    v18 := D.Words[D.Check(D.Frame^+13)];
    v19 := D.Check(Int64(v18)+73);
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Check(v19);
    if (v20<0) or (v20>D.Words[D.Check(v21+1)]) then D.Trap('dynamic array range');
    v22 := D.Words[v21];
    v23 := D.Words[D.Check(Int64(v22)+(v20))];
    D.ResultWord(v23);
    PC := 5063;
    D.Invoke(D.Target(12),52);
    Exit;
  B5063:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4967); goto B4967 end else begin D.Step(5072); goto B5072 end;
  B5072:
    PC := 5074;
    D.Enter(58,D.Frame^);
    Exit;
  B5074:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B5075, B5105, B5136, B5161;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      5075: goto B5075;
      5105: goto B5105;
      5136: goto B5136;
      5161: goto B5161;
    else D.Trap('invalid continuation') end;
  B5075:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(12),14);
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(12),14);
    v6 := D.Check(Int64(v5)+20);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(13)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(14)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Global(11)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Global(12)];
    v18 := LongInt(Int64(v16) + (v17));
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v15);
    D.ResultWord(v18);
    PC := 5105;
    D.Invoke(D.Target(4),39);
    Exit;
  B5105:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Check(Int64(v1)+24);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(12),14);
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(12),14);
    v6 := D.Check(Int64(v5)+20);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 5136;
    D.Invoke(D.Target(4),34);
    Exit;
  B5136:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(12),14);
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 5161;
    D.Invoke(D.Target(4),34);
    Exit;
  B5161:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B5164, B5175, B5180;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5164: goto B5164;
      5175: goto B5175;
      5180: goto B5180;
    else D.Trap('invalid continuation') end;
  B5164:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 5175;
    D.Invoke(D.Target(15),6);
    Exit;
  B5175:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 5180;
    D.Invoke(D.Target(1),3);
    Exit;
  B5180:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B5181, B5208, B5216, B5222, B5233, B5239, B5269, B5272, B5276, B5289, B5294, B5296, B5298, B5299, B5308, B5318, B5320, B5322, B5323, B5328, B5333, B5338, B5343, B5348, B5350, B5354, B5364, B5436, B5447, B5450, B5453, B5456, B5457, B5514, B5530, B5547, B5557, B5566, B5577, B5593, B5610, B5620, B5629, B5640, B5656, B5673, B5683, B5692, B5703, B5719, B5736, B5746, B5755, B5766, B5782, B5799, B5809, B5818, B5829, B5845, B5862, B5872, B5881, B5892, B5908, B5924, B5933, B5942, B5953, B5969, B5986, B5996, B6005, B6008, B6011, B6016;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42: LongInt;
  begin
    case PC of
      5181: goto B5181;
      5208: goto B5208;
      5216: goto B5216;
      5222: goto B5222;
      5233: goto B5233;
      5239: goto B5239;
      5269: goto B5269;
      5272: goto B5272;
      5276: goto B5276;
      5289: goto B5289;
      5294: goto B5294;
      5296: goto B5296;
      5298: goto B5298;
      5299: goto B5299;
      5308: goto B5308;
      5318: goto B5318;
      5320: goto B5320;
      5322: goto B5322;
      5323: goto B5323;
      5328: goto B5328;
      5333: goto B5333;
      5338: goto B5338;
      5343: goto B5343;
      5348: goto B5348;
      5350: goto B5350;
      5354: goto B5354;
      5364: goto B5364;
      5436: goto B5436;
      5447: goto B5447;
      5450: goto B5450;
      5453: goto B5453;
      5456: goto B5456;
      5457: goto B5457;
      5514: goto B5514;
      5530: goto B5530;
      5547: goto B5547;
      5557: goto B5557;
      5566: goto B5566;
      5577: goto B5577;
      5593: goto B5593;
      5610: goto B5610;
      5620: goto B5620;
      5629: goto B5629;
      5640: goto B5640;
      5656: goto B5656;
      5673: goto B5673;
      5683: goto B5683;
      5692: goto B5692;
      5703: goto B5703;
      5719: goto B5719;
      5736: goto B5736;
      5746: goto B5746;
      5755: goto B5755;
      5766: goto B5766;
      5782: goto B5782;
      5799: goto B5799;
      5809: goto B5809;
      5818: goto B5818;
      5829: goto B5829;
      5845: goto B5845;
      5862: goto B5862;
      5872: goto B5872;
      5881: goto B5881;
      5892: goto B5892;
      5908: goto B5908;
      5924: goto B5924;
      5933: goto B5933;
      5942: goto B5942;
      5953: goto B5953;
      5969: goto B5969;
      5986: goto B5986;
      5996: goto B5996;
      6005: goto B6005;
      6008: goto B6008;
      6011: goto B6011;
      6016: goto B6016;
    else D.Trap('invalid continuation') end;
  B5181:
    D.Reserve(13);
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
    v7 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v9 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.ExternalWord(D.Target(12),13);
    if v11=0 then begin D.Step(5216); goto B5216 end else begin D.Step(5208); goto B5208 end;
  B5208:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Pool()+34;
    D.ForwardWords(v1,v2,3);
    begin D.Step(5222); goto B5222 end;
  B5216:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Pool()+37;
    D.ForwardWords(v1,v2,4);
    begin D.Step(5222); goto B5222 end;
  B5222:
    v1 := D.Global(7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 5233;
    D.Invoke(D.Target(1),1);
    Exit;
  B5233:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5272); goto B5272 end else begin D.Step(5239); goto B5239 end;
  B5239:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 240;
    v4 := D.Pool()+42;
    D.ResultWord(180);
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5269;
    D.Invoke(D.Target(3),16);
    Exit;
  B5269:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B5272:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 5276;
    D.Enter(42,D.Frame^);
    Exit;
  B5276:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 5289;
    D.Invoke(D.Target(15),6);
    Exit;
  B5289:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5299); goto B5299 end else begin D.Step(5294); goto B5294 end;
  B5294:
    PC := 5296;
    D.Enter(56,D.Frame^);
    Exit;
  B5296:
    PC := 5298;
    D.Enter(61,D.Frame^);
    Exit;
  B5298:
    D.ReturnFrame();
    Exit;
  B5299:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 5308;
    D.Enter(41,D.Frame^);
    Exit;
  B5308:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := Ord(v3 <> 102);
    if v4=0 then begin D.Step(5323); goto B5323 end else begin D.Step(5318); goto B5318 end;
  B5318:
    PC := 5320;
    D.Enter(56,D.Frame^);
    Exit;
  B5320:
    PC := 5322;
    D.Enter(61,D.Frame^);
    Exit;
  B5322:
    D.ReturnFrame();
    Exit;
  B5323:
    v1 := D.ExternalAddress(D.Target(12),9);
    D.ResultWord(v1);
    PC := 5328;
    D.Enter(42,D.Frame^);
    Exit;
  B5328:
    v1 := D.ExternalAddress(D.Target(12),10);
    D.ResultWord(v1);
    PC := 5333;
    D.Enter(42,D.Frame^);
    Exit;
  B5333:
    v1 := D.ExternalAddress(D.Target(12),11);
    D.ResultWord(v1);
    PC := 5338;
    D.Enter(42,D.Frame^);
    Exit;
  B5338:
    v1 := D.ExternalAddress(D.Target(12),12);
    D.ResultWord(v1);
    PC := 5343;
    D.Enter(42,D.Frame^);
    Exit;
  B5343:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 5348;
    D.Enter(41,D.Frame^);
    Exit;
  B5348:
    PC := 5350;
    D.Enter(54,D.Frame^);
    Exit;
  B5350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5354;
    D.Invoke(D.Target(12),9);
    Exit;
  B5354:
    v1 := D.Token(12,10);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(12),21);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5436); goto B5436 end else begin D.Step(5364); goto B5364 end;
  B5364:
    v1 := D.ExternalWord(D.Target(12),14);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.ExternalWord(D.Target(12),11);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := RealBits(RealValue(v2) - RealValue(v6));
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := RealBits(RealValue(v7) * RealValue(v9));
    v11 := Trunc(RealValue(v10));
    D.Words[D.Global(11)] := v11;
    v12 := D.ExternalWord(D.Target(12),12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if (v15<0) or (v15>2) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v13)+(v15))];
    v17 := RealBits(RealValue(v12) - RealValue(v16));
    v18 := D.Words[D.Check(D.Frame^+14)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := RealBits(RealValue(v17) * RealValue(v19));
    v21 := Trunc(RealValue(v20));
    D.Words[D.Global(12)] := v21;
    v22 := D.ExternalWord(D.Target(12),9);
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(D.Frame^+14)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    if (v25<0) or (v25>2) then D.Trap('range');
    v26 := D.Words[D.Check(Int64(v23)+(v25))];
    v27 := RealBits(RealValue(v22) - RealValue(v26));
    v28 := D.Words[D.Check(D.Frame^+14)];
    v29 := D.Words[D.Check(Int64(v28)+5)];
    v30 := RealBits(RealValue(v27) * RealValue(v29));
    v31 := Trunc(RealValue(v30));
    D.Words[D.Global(13)] := v31;
    v32 := D.ExternalWord(D.Target(12),10);
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.Words[D.Check(D.Frame^+14)];
    v35 := D.Words[D.Check(Int64(v34)+1)];
    if (v35<0) or (v35>2) then D.Trap('range');
    v36 := D.Words[D.Check(Int64(v33)+(v35))];
    v37 := RealBits(RealValue(v32) - RealValue(v36));
    v38 := D.Words[D.Check(D.Frame^+14)];
    v39 := D.Words[D.Check(Int64(v38)+5)];
    v40 := RealBits(RealValue(v37) * RealValue(v39));
    v41 := Trunc(RealValue(v40));
    D.Words[D.Global(14)] := v41;
    v42 := D.Token(0,59);
    D.Words[D.Check(D.Frame^+8)] := v42;
    begin D.Step(5436); goto B5436 end;
  B5436:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(12),23);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5447;
    D.Invoke(D.Target(12),28);
    Exit;
  B5447:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5457); goto B5457 end else begin D.Step(5450); goto B5450 end;
  B5450:
    PC := 5453;
    D.Invoke(D.Target(10),22);
    Exit;
  B5453:
    PC := 5456;
    D.Invoke(D.Target(12),11);
    Exit;
  B5456:
    D.ReturnFrame();
    Exit;
  B5457:
    v1 := D.ExternalWord(D.Target(12),14);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := RealBits(RealValue(v5) - RealValue(v9));
    D.Words[D.Global(8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    if (v13<0) or (v13>2) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    if (v17<0) or (v17>2) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    v19 := RealBits(RealValue(v14) - RealValue(v18));
    D.Words[D.Global(9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+14)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    if (v22<0) or (v22>2) then D.Trap('range');
    v23 := D.Words[D.Check(Int64(v20)+(v22))];
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(D.Frame^+14)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    if (v26<0) or (v26>2) then D.Trap('range');
    v27 := D.Words[D.Check(Int64(v24)+(v26))];
    v28 := RealBits(RealValue(v23) - RealValue(v27));
    D.Words[D.Global(10)] := v28;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v29 := D.ExternalWord(D.Target(10),3);
    D.Words[D.Check(D.Frame^+15)] := v29;
    v30 := Ord(v29 >= 0);
    if v30=0 then begin D.Step(5566); goto B5566 end else begin D.Step(5514); goto B5514 end;
  B5514:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.ExternalWord(D.Target(10),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 5530;
    D.Enter(33,D.Frame^);
    Exit;
  B5530:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 5547;
    D.Invoke(D.Target(10),3);
    Exit;
  B5547:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5557;
    D.Invoke(D.Target(12),16);
    Exit;
  B5557:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5514); goto B5514 end else begin D.Step(5566); goto B5566 end;
  B5566:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.ExternalWord(D.Target(10),7);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5629); goto B5629 end else begin D.Step(5577); goto B5577 end;
  B5577:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.ExternalWord(D.Target(10),7);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 5593;
    D.Enter(34,D.Frame^);
    Exit;
  B5593:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 5610;
    D.Invoke(D.Target(10),4);
    Exit;
  B5610:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5620;
    D.Invoke(D.Target(12),18);
    Exit;
  B5620:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5577); goto B5577 end else begin D.Step(5629); goto B5629 end;
  B5629:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.ExternalWord(D.Target(10),11);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5692); goto B5692 end else begin D.Step(5640); goto B5640 end;
  B5640:
    v1 := D.ExternalWord(D.Target(10),10);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.ExternalWord(D.Target(10),11);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 5656;
    D.Enter(35,D.Frame^);
    Exit;
  B5656:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 5673;
    D.Invoke(D.Target(10),5);
    Exit;
  B5673:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5683;
    D.Invoke(D.Target(12),19);
    Exit;
  B5683:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5640); goto B5640 end else begin D.Step(5692); goto B5692 end;
  B5692:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.ExternalWord(D.Target(10),15);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5755); goto B5755 end else begin D.Step(5703); goto B5703 end;
  B5703:
    v1 := D.ExternalWord(D.Target(10),14);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.ExternalWord(D.Target(10),15);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 5719;
    D.Enter(36,D.Frame^);
    Exit;
  B5719:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 5736;
    D.Invoke(D.Target(10),7);
    Exit;
  B5736:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5746;
    D.Invoke(D.Target(12),20);
    Exit;
  B5746:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5703); goto B5703 end else begin D.Step(5755); goto B5755 end;
  B5755:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.ExternalWord(D.Target(10),19);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5818); goto B5818 end else begin D.Step(5766); goto B5766 end;
  B5766:
    v1 := D.ExternalWord(D.Target(10),18);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.ExternalWord(D.Target(10),19);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 5782;
    D.Enter(37,D.Frame^);
    Exit;
  B5782:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 5799;
    D.Invoke(D.Target(10),6);
    Exit;
  B5799:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5809;
    D.Invoke(D.Target(12),17);
    Exit;
  B5809:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5766); goto B5766 end else begin D.Step(5818); goto B5818 end;
  B5818:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.ExternalWord(D.Target(10),27);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5881); goto B5881 end else begin D.Step(5829); goto B5829 end;
  B5829:
    v1 := D.ExternalWord(D.Target(10),26);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.ExternalWord(D.Target(10),27);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 5845;
    D.Enter(38,D.Frame^);
    Exit;
  B5845:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 5862;
    D.Invoke(D.Target(10),8);
    Exit;
  B5862:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5872;
    D.Invoke(D.Target(12),21);
    Exit;
  B5872:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5829); goto B5829 end else begin D.Step(5881); goto B5881 end;
  B5881:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.ExternalWord(D.Target(10),31);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5942); goto B5942 end else begin D.Step(5892); goto B5892 end;
  B5892:
    v1 := D.ExternalWord(D.Target(10),30);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.ExternalWord(D.Target(10),31);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 5908;
    D.Enter(39,D.Frame^);
    Exit;
  B5908:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 5924;
    D.Invoke(D.Target(10),9);
    Exit;
  B5924:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5933;
    D.Invoke(D.Target(12),22);
    Exit;
  B5933:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5892); goto B5892 end else begin D.Step(5942); goto B5942 end;
  B5942:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.ExternalWord(D.Target(10),23);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6005); goto B6005 end else begin D.Step(5953); goto B5953 end;
  B5953:
    v1 := D.ExternalWord(D.Target(10),22);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.ExternalWord(D.Target(10),23);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    PC := 5969;
    D.Enter(40,D.Frame^);
    Exit;
  B5969:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 5986;
    D.Invoke(D.Target(10),10);
    Exit;
  B5986:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5996;
    D.Invoke(D.Target(12),23);
    Exit;
  B5996:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5953); goto B5953 end else begin D.Step(6005); goto B6005 end;
  B6005:
    PC := 6008;
    D.Invoke(D.Target(10),22);
    Exit;
  B6008:
    PC := 6011;
    D.Invoke(D.Target(12),11);
    Exit;
  B6011:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 6016;
    D.Invoke(D.Target(1),3);
    Exit;
  B6016:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B6017, B6033, B6039, B6047, B6049, B6065;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6017: goto B6017;
      6033: goto B6033;
      6039: goto B6039;
      6047: goto B6047;
      6049: goto B6049;
      6065: goto B6065;
    else D.Trap('invalid continuation') end;
  B6017:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v5,v7);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 6033;
    D.Invoke(D.Target(2),1);
    Exit;
  B6033:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6039;
    D.Invoke(D.Target(2),1);
    Exit;
  B6039:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(6049); goto B6049 end else begin D.Step(6047); goto B6047 end;
  B6047:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6049:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6065;
    D.Invoke(D.Target(2),14);
    Exit;
  B6065:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B6069, B6101, B6140, B6146, B6152, B6156, B6160, B6162, B6170, B6176, B6184, B6187, B6214, B6246, B6248, B6253, B6255, B6260;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6069: goto B6069;
      6101: goto B6101;
      6140: goto B6140;
      6146: goto B6146;
      6152: goto B6152;
      6156: goto B6156;
      6160: goto B6160;
      6162: goto B6162;
      6170: goto B6170;
      6176: goto B6176;
      6184: goto B6184;
      6187: goto B6187;
      6214: goto B6214;
      6246: goto B6246;
      6248: goto B6248;
      6253: goto B6253;
      6255: goto B6255;
      6260: goto B6260;
    else D.Trap('invalid continuation') end;
  B6069:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 5;
    v5 := D.Pool()+47;
    D.ResultWord(v5);
    D.ResultWord(3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 6101;
    D.Invoke(D.Target(2),4);
    Exit;
  B6101:
    D.Release(3);
    v1 := D.Reserve(6);
    v2 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := LongInt(Int64(v4) - (120));
    D.Words[D.Check(Int64(v1)+2)] := v5;
    D.Words[D.Check(Int64(v1)+3)] := 100;
    D.Words[D.Check(Int64(v1)+4)] := 120;
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v6 := D.Pool()+48;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(5);
    D.ResultWord(3);
    PC := 6140;
    D.Invoke(D.Target(3),32);
    Exit;
  B6140:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6146;
    D.Invoke(D.Target(3),34);
    Exit;
  B6146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 6152;
    D.Invoke(D.Target(3),36);
    Exit;
  B6152:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6156;
    D.Invoke(D.Target(3),37);
    Exit;
  B6156:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6160;
    D.Invoke(D.Target(3),38);
    Exit;
  B6160:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6255); goto B6255 end else begin D.Step(6162); goto B6162 end;
  B6162:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6170;
    D.Invoke(D.Target(3),39);
    Exit;
  B6170:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6176;
    D.Invoke(D.Target(3),40);
    Exit;
  B6176:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6184;
    D.Enter(62,D.Frame^);
    Exit;
  B6184:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6248); goto B6248 end else begin D.Step(6187); goto B6187 end;
  B6187:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+49;
    D.ResultWord(v5);
    D.ResultWord(4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 6214;
    D.Invoke(D.Target(2),4);
    Exit;
  B6214:
    D.Release(4);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+51;
    D.ResultWord(v5);
    D.ResultWord(4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 6246;
    D.Invoke(D.Target(2),4);
    Exit;
  B6246:
    D.Release(4);
    begin D.Step(6248); goto B6248 end;
  B6248:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 6253;
    D.Invoke(D.Target(3),33);
    Exit;
  B6253:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6255:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 6260;
    D.Invoke(D.Target(3),33);
    Exit;
  B6260:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B6262, B6304, B6310, B6314, B6318, B6320, B6326, B6334, B6337, B6361, B6363, B6368, B6370, B6375;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6262: goto B6262;
      6304: goto B6304;
      6310: goto B6310;
      6314: goto B6314;
      6318: goto B6318;
      6320: goto B6320;
      6326: goto B6326;
      6334: goto B6334;
      6337: goto B6337;
      6361: goto B6361;
      6363: goto B6363;
      6368: goto B6368;
      6370: goto B6370;
      6375: goto B6375;
    else D.Trap('invalid continuation') end;
  B6262:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(6);
    v2 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (120));
    D.Words[D.Check(Int64(v1)+2)] := v5;
    D.Words[D.Check(Int64(v1)+3)] := 100;
    D.Words[D.Check(Int64(v1)+4)] := 120;
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v6 := D.Pool()+53;
    v7 := D.Pool()+54;
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(5);
    D.ResultWord(3);
    PC := 6304;
    D.Invoke(D.Target(3),32);
    Exit;
  B6304:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6310;
    D.Invoke(D.Target(3),34);
    Exit;
  B6310:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6314;
    D.Invoke(D.Target(3),37);
    Exit;
  B6314:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6318;
    D.Invoke(D.Target(3),38);
    Exit;
  B6318:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6370); goto B6370 end else begin D.Step(6320); goto B6320 end;
  B6320:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6326;
    D.Invoke(D.Target(3),40);
    Exit;
  B6326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+56;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 6334;
    D.Enter(62,D.Frame^);
    Exit;
  B6334:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6363); goto B6363 end else begin D.Step(6337); goto B6337 end;
  B6337:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+58;
    D.ResultWord(v5);
    D.ResultWord(6);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 6361;
    D.Invoke(D.Target(2),4);
    Exit;
  B6361:
    D.Release(3);
    begin D.Step(6363); goto B6363 end;
  B6363:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 6368;
    D.Invoke(D.Target(3),33);
    Exit;
  B6368:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6370:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 6375;
    D.Invoke(D.Target(3),33);
    Exit;
  B6375:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B6377, B6411, B6415, B6420;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6377: goto B6377;
      6411: goto B6411;
      6415: goto B6415;
      6420: goto B6420;
    else D.Trap('invalid continuation') end;
  B6377:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+3)] := v8;
    D.Words[D.Check(Int64(v5)+2)] := 31;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Pool()+60;
    D.ResultWord(v9);
    D.ResultWord(255);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 6411;
    D.Enter(63,D.Frame^);
    Exit;
  B6411:
    D.Release(4);
    v1 := D.Argument();
    if v1=0 then begin D.Step(6420); goto B6420 end else begin D.Step(6415); goto B6415 end;
  B6415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6416;
    D.Enter(27,D.Frame^);
    Exit;
  B6420:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B6421, B6455, B6459, B6467, B6469;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6421: goto B6421;
      6455: goto B6455;
      6459: goto B6459;
      6467: goto B6467;
      6469: goto B6469;
    else D.Trap('invalid continuation') end;
  B6421:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+3)] := v8;
    D.Words[D.Check(Int64(v5)+2)] := 31;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Pool()+62;
    D.ResultWord(v9);
    D.ResultWord(255);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 6455;
    D.Enter(63,D.Frame^);
    Exit;
  B6455:
    D.Release(4);
    v1 := D.Argument();
    if v1=0 then begin D.Step(6469); goto B6469 end else begin D.Step(6459); goto B6459 end;
  B6459:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 6467;
    D.Enter(57,D.Frame^);
    Exit;
  B6467:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6469:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B6471, B6490, B6498, B6504, B6507, B6509, B6522, B6524, B6531, B6533, B6539, B6542;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6471: goto B6471;
      6490: goto B6490;
      6498: goto B6498;
      6504: goto B6504;
      6507: goto B6507;
      6509: goto B6509;
      6522: goto B6522;
      6524: goto B6524;
      6531: goto B6531;
      6533: goto B6533;
      6539: goto B6539;
      6542: goto B6542;
    else D.Trap('invalid continuation') end;
  B6471:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.ExternalWord(D.Target(12),13);
    if v6=0 then begin D.Step(6498); goto B6498 end else begin D.Step(6490); goto B6490 end;
  B6490:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+64;
    D.ForwardWords(v1,v2,3);
    begin D.Step(6504); goto B6504 end;
  B6498:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+67;
    D.ForwardWords(v1,v2,4);
    begin D.Step(6504); goto B6504 end;
  B6504:
    PC := 6507;
    D.Invoke(D.Target(11),19);
    Exit;
  B6507:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6542); goto B6542 end else begin D.Step(6509); goto B6509 end;
  B6509:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Token(12,1);
    v3 := D.ExternalWord(D.Target(12),23);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6522;
    D.Invoke(D.Target(12),28);
    Exit;
  B6522:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6542); goto B6542 end else begin D.Step(6524); goto B6524 end;
  B6524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 6531;
    D.Enter(64,D.Frame^);
    Exit;
  B6531:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6542); goto B6542 end else begin D.Step(6533); goto B6533 end;
  B6533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    PC := 6539;
    D.Enter(28,D.Frame^);
    Exit;
  B6539:
    PC := 6542;
    D.Invoke(D.Target(11),20);
    Exit;
  B6542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B6543, B6558, B6560, B6565, B6567;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6543: goto B6543;
      6558: goto B6558;
      6560: goto B6560;
      6565: goto B6565;
      6567: goto B6567;
    else D.Trap('invalid continuation') end;
  B6543:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(127);
    PC := 6558;
    D.Enter(64,D.Frame^);
    Exit;
  B6558:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6567); goto B6567 end else begin D.Step(6560); goto B6560 end;
  B6560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 6565;
    D.Enter(60,D.Frame^);
    Exit;
  B6565:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6567:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B6569, B6578, B6619, B6623, B6626, B6627, B6668, B6672, B6675;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6569: goto B6569;
      6578: goto B6578;
      6619: goto B6619;
      6623: goto B6623;
      6626: goto B6626;
      6627: goto B6627;
      6668: goto B6668;
      6672: goto B6672;
      6675: goto B6675;
    else D.Trap('invalid continuation') end;
  B6569:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(12),13);
    if v3=0 then begin D.Step(6627); goto B6627 end else begin D.Step(6578); goto B6578 end;
  B6578:
    v1 := D.Reserve(8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Pool()+71;
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.Words[D.Check(Int64(v1)+2)] := 21;
    v5 := D.Pool()+77;
    D.Words[D.Check(Int64(v1)+5)] := v5;
    D.Words[D.Check(Int64(v1)+4)] := 3;
    v6 := D.Pool()+78;
    D.Words[D.Check(Int64(v1)+7)] := v6;
    D.Words[D.Check(Int64(v1)+6)] := 2;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 6619;
    D.Invoke(D.Target(3),87);
    Exit;
  B6619:
    D.Release(8);
    v1 := D.Argument();
    if v1=0 then begin D.Step(6675); goto B6675 end else begin D.Step(6623); goto B6623 end;
  B6623:
    D.Finished^ := True;
    Exit;
  B6626:
    D.ReturnFrame();
    Exit;
  B6627:
    v1 := D.Reserve(8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Pool()+79;
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.Words[D.Check(Int64(v1)+2)] := 17;
    v5 := D.Pool()+84;
    D.Words[D.Check(Int64(v1)+5)] := v5;
    D.Words[D.Check(Int64(v1)+4)] := 2;
    v6 := D.Pool()+85;
    D.Words[D.Check(Int64(v1)+7)] := v6;
    D.Words[D.Check(Int64(v1)+6)] := 3;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 6668;
    D.Invoke(D.Target(3),87);
    Exit;
  B6668:
    D.Release(8);
    v1 := D.Argument();
    if v1=0 then begin D.Step(6675); goto B6675 end else begin D.Step(6672); goto B6672 end;
  B6672:
    D.Finished^ := True;
    Exit;
  B6675:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B6676;
  var v1, v2: LongInt;
  begin
    case PC of
      6676: goto B6676;
    else D.Trap('invalid continuation') end;
  B6676:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B6681;
  var v1, v2: LongInt;
  begin
    case PC of
      6681: goto B6681;
    else D.Trap('invalid continuation') end;
  B6681:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B6687, B6729, B6733, B6742, B6759, B6772, B6781;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      6687: goto B6687;
      6729: goto B6729;
      6733: goto B6733;
      6742: goto B6742;
      6759: goto B6759;
      6772: goto B6772;
      6781: goto B6781;
    else D.Trap('invalid continuation') end;
  B6687:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (10));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) - (10));
    D.Words[D.Check(Int64(v5)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+3)] := v10;
    D.Words[D.Check(Int64(v5)+2)] := 31;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Pool()+86;
    D.ResultWord(v11);
    D.ResultWord(255);
    D.ResultWord(v12);
    D.ResultWord(4);
    PC := 6729;
    D.Enter(63,D.Frame^);
    Exit;
  B6729:
    D.Release(4);
    v1 := D.Argument();
    if v1=0 then begin D.Step(6781); goto B6781 end else begin D.Step(6733); goto B6733 end;
  B6733:
    v1 := D.ExternalWord(D.Target(12),14);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 6742;
    D.Invoke(D.Target(12),59);
    Exit;
  B6742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(0))];
    D.Words[D.ExternalAddress(D.Target(12),14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 6759;
    D.Enter(57,D.Frame^);
    Exit;
  B6759:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(12),14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v2)+73);
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(0))];
    D.ResultWord(v6);
    PC := 6772;
    D.Invoke(D.Target(12),52);
    Exit;
  B6772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(0))];
    D.ResultWord(v5);
    PC := 6781;
    D.Invoke(D.Target(12),56);
    Exit;
  B6781:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B6782, B6793, B6819, B6862, B6865, B6891, B6934;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6782: goto B6782;
      6793: goto B6793;
      6819: goto B6819;
      6862: goto B6862;
      6865: goto B6865;
      6891: goto B6891;
      6934: goto B6934;
    else D.Trap('invalid continuation') end;
  B6782:
    D.Reserve(2);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(12),13);
    if v2=0 then begin D.Step(6865); goto B6865 end else begin D.Step(6793); goto B6793 end;
  B6793:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+88;
    D.ResultWord(v4);
    D.ResultWord(9);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 6819;
    D.Invoke(D.Target(2),4);
    Exit;
  B6819:
    D.Release(3);
    v1 := D.Reserve(8);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    D.Words[D.Check(Int64(v1)+2)] := 63;
    v7 := D.Pool()+91;
    D.Words[D.Check(Int64(v1)+5)] := v7;
    D.Words[D.Check(Int64(v1)+4)] := 3;
    v8 := D.Pool()+92;
    D.Words[D.Check(Int64(v1)+7)] := v8;
    D.Words[D.Check(Int64(v1)+6)] := 2;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 6862;
    D.Invoke(D.Target(3),87);
    Exit;
  B6862:
    D.Release(8);
    D.ReturnFrame();
    Exit;
  B6865:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+93;
    D.ResultWord(v4);
    D.ResultWord(12);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 6891;
    D.Invoke(D.Target(2),4);
    Exit;
  B6891:
    D.Release(3);
    v1 := D.Reserve(8);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    D.Words[D.Check(Int64(v1)+2)] := 63;
    v7 := D.Pool()+97;
    D.Words[D.Check(Int64(v1)+5)] := v7;
    D.Words[D.Check(Int64(v1)+4)] := 2;
    v8 := D.Pool()+98;
    D.Words[D.Check(Int64(v1)+7)] := v8;
    D.Words[D.Check(Int64(v1)+6)] := 3;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 6934;
    D.Invoke(D.Target(3),87);
    Exit;
  B6934:
    D.Release(8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B6937, B6954, B6959, B6961, B6964, B6965, B6985, B6989;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6937: goto B6937;
      6954: goto B6954;
      6959: goto B6959;
      6961: goto B6961;
      6964: goto B6964;
      6965: goto B6965;
      6985: goto B6985;
      6989: goto B6989;
    else D.Trap('invalid continuation') end;
  B6937:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6954;
    D.Invoke(D.Target(14),7);
    Exit;
  B6954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6989); goto B6989 end else begin D.Step(6959); goto B6959 end;
  B6959:
    PC := 6961;
    D.Enter(65,D.Frame^);
    Exit;
  B6961:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6965); goto B6965 end else begin D.Step(6964); goto B6964 end;
  B6964:
    D.ReturnFrame();
    Exit;
  B6965:
    v1 := D.ExternalWord(D.Target(12),14);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v2)+73);
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(0))];
    D.Words[D.ExternalAddress(D.Target(12),14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (8));
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 6985;
    D.Enter(27,D.Frame^);
    Exit;
  B6985:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(12),14)] := v1;
    begin D.Step(6989); goto B6989 end;
  B6989:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B6990, B7009, B7037, B7040, B7065, B7067, B7074, B7083;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6990: goto B6990;
      7009: goto B7009;
      7037: goto B7037;
      7040: goto B7040;
      7065: goto B7065;
      7067: goto B7067;
      7074: goto B7074;
      7083: goto B7083;
    else D.Trap('invalid continuation') end;
  B6990:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(12),14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.ExternalWord(D.Target(12),16);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7083); goto B7083 end else begin D.Step(7009); goto B7009 end;
  B7009:
    v1 := D.ExternalWord(D.Target(12),15);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(12),16);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Check(Int64(v4)+73);
    v6 := D.Check(v5);
    if (0<0) or (0>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(0))];
    D.Words[D.ExternalAddress(D.Target(12),14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Pool()+99;
    D.ResultWord(v9);
    D.ResultWord(31);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 7037;
    D.Enter(62,D.Frame^);
    Exit;
  B7037:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7067); goto B7067 end else begin D.Step(7040); goto B7040 end;
  B7040:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+101;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7065;
    D.Invoke(D.Target(2),4);
    Exit;
  B7065:
    D.Release(3);
    begin D.Step(7067); goto B7067 end;
  B7067:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 7074;
    D.Enter(27,D.Frame^);
    Exit;
  B7074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7009); goto B7009 end else begin D.Step(7083); goto B7083 end;
  B7083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(12),14)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B7088, B7097, B7138, B7143, B7144, B7185, B7190, B7191, B7193;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7088: goto B7088;
      7097: goto B7097;
      7138: goto B7138;
      7143: goto B7143;
      7144: goto B7144;
      7185: goto B7185;
      7190: goto B7190;
      7191: goto B7191;
      7193: goto B7193;
    else D.Trap('invalid continuation') end;
  B7088:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(12),13);
    if v3=0 then begin D.Step(7144); goto B7144 end else begin D.Step(7097); goto B7097 end;
  B7097:
    v1 := D.Reserve(8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Pool()+103;
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.Words[D.Check(Int64(v1)+2)] := 17;
    v5 := D.Pool()+108;
    D.Words[D.Check(Int64(v1)+5)] := v5;
    D.Words[D.Check(Int64(v1)+4)] := 3;
    v6 := D.Pool()+109;
    D.Words[D.Check(Int64(v1)+7)] := v6;
    D.Words[D.Check(Int64(v1)+6)] := 2;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 7138;
    D.Invoke(D.Target(3),87);
    Exit;
  B7138:
    D.Release(8);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7191); goto B7191 end else begin D.Step(7143); goto B7143 end;
  B7143:
    D.ReturnFrame();
    Exit;
  B7144:
    v1 := D.Reserve(8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Pool()+110;
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.Words[D.Check(Int64(v1)+2)] := 20;
    v5 := D.Pool()+116;
    D.Words[D.Check(Int64(v1)+5)] := v5;
    D.Words[D.Check(Int64(v1)+4)] := 2;
    v6 := D.Pool()+117;
    D.Words[D.Check(Int64(v1)+7)] := v6;
    D.Words[D.Check(Int64(v1)+6)] := 3;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 7185;
    D.Invoke(D.Target(3),87);
    Exit;
  B7185:
    D.Release(8);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7191); goto B7191 end else begin D.Step(7190); goto B7190 end;
  B7190:
    D.ReturnFrame();
    Exit;
  B7191:
    PC := 7193;
    D.Enter(66,D.Frame^);
    Exit;
  B7193:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B7194, B7211, B7219, B7225, B7252, B7260, B7261, B7266, B7272, B7273, B7282, B7284, B7309, B7313, B7338, B7340, B7349;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7194: goto B7194;
      7211: goto B7211;
      7219: goto B7219;
      7225: goto B7225;
      7252: goto B7252;
      7260: goto B7260;
      7261: goto B7261;
      7266: goto B7266;
      7272: goto B7272;
      7273: goto B7273;
      7282: goto B7282;
      7284: goto B7284;
      7309: goto B7309;
      7313: goto B7313;
      7338: goto B7338;
      7340: goto B7340;
      7349: goto B7349;
    else D.Trap('invalid continuation') end;
  B7194:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.ExternalWord(D.Target(12),13);
    if v5=0 then begin D.Step(7219); goto B7219 end else begin D.Step(7211); goto B7211 end;
  B7211:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+118;
    D.ForwardWords(v1,v2,3);
    begin D.Step(7225); goto B7225 end;
  B7219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+121;
    D.ForwardWords(v1,v2,3);
    begin D.Step(7225); goto B7225 end;
  B7225:
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 120;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    D.Words[D.Check(Int64(v1)+3)] := 26;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 7252;
    D.Invoke(D.Target(3),17);
    Exit;
  B7252:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7261); goto B7261 end else begin D.Step(7260); goto B7260 end;
  B7260:
    D.ReturnFrame();
    Exit;
  B7261:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 7266;
    D.Invoke(D.Target(12),59);
    Exit;
  B7266:
    v1 := D.ExternalWord(D.Target(12),21);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7273); goto B7273 end else begin D.Step(7272); goto B7272 end;
  B7272:
    D.ReturnFrame();
    Exit;
  B7273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+124;
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7282;
    D.Enter(62,D.Frame^);
    Exit;
  B7282:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7313); goto B7313 end else begin D.Step(7284); goto B7284 end;
  B7284:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+126;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7309;
    D.Invoke(D.Target(2),4);
    Exit;
  B7309:
    D.Release(3);
    begin D.Step(7340); goto B7340 end;
  B7313:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+127;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7338;
    D.Invoke(D.Target(2),4);
    Exit;
  B7338:
    D.Release(3);
    begin D.Step(7340); goto B7340 end;
  B7340:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1+8,v1,8);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+73);
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(0))];
    D.ResultWord(v6);
    PC := 7349;
    D.Invoke(D.Target(12),52);
    Exit;
  B7349:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B7350, B7361, B7388, B7431, B7434, B7461, B7504;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7350: goto B7350;
      7361: goto B7361;
      7388: goto B7388;
      7431: goto B7431;
      7434: goto B7434;
      7461: goto B7461;
      7504: goto B7504;
    else D.Trap('invalid continuation') end;
  B7350:
    D.Reserve(2);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(12),13);
    if v2=0 then begin D.Step(7434); goto B7434 end else begin D.Step(7361); goto B7361 end;
  B7361:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+129;
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7388;
    D.Invoke(D.Target(2),4);
    Exit;
  B7388:
    D.Release(3);
    v1 := D.Reserve(8);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    D.Words[D.Check(Int64(v1)+2)] := 63;
    v7 := D.Pool()+134;
    D.Words[D.Check(Int64(v1)+5)] := v7;
    D.Words[D.Check(Int64(v1)+4)] := 3;
    v8 := D.Pool()+135;
    D.Words[D.Check(Int64(v1)+7)] := v8;
    D.Words[D.Check(Int64(v1)+6)] := 2;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 7431;
    D.Invoke(D.Target(3),87);
    Exit;
  B7431:
    D.Release(8);
    D.ReturnFrame();
    Exit;
  B7434:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+136;
    D.ResultWord(v4);
    D.ResultWord(28);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7461;
    D.Invoke(D.Target(2),4);
    Exit;
  B7461:
    D.Release(3);
    v1 := D.Reserve(8);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    D.Words[D.Check(Int64(v1)+2)] := 63;
    v7 := D.Pool()+144;
    D.Words[D.Check(Int64(v1)+5)] := v7;
    D.Words[D.Check(Int64(v1)+4)] := 2;
    v8 := D.Pool()+145;
    D.Words[D.Check(Int64(v1)+7)] := v8;
    D.Words[D.Check(Int64(v1)+6)] := 3;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 7504;
    D.Invoke(D.Target(3),87);
    Exit;
  B7504:
    D.Release(8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B7507, B7522, B7527, B7529, B7532, B7533, B7537;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7507: goto B7507;
      7522: goto B7522;
      7527: goto B7527;
      7529: goto B7529;
      7532: goto B7532;
      7533: goto B7533;
      7537: goto B7537;
    else D.Trap('invalid continuation') end;
  B7507:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7522;
    D.Invoke(D.Target(14),7);
    Exit;
  B7522:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7537); goto B7537 end else begin D.Step(7527); goto B7527 end;
  B7527:
    PC := 7529;
    D.Enter(67,D.Frame^);
    Exit;
  B7529:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7533); goto B7533 end else begin D.Step(7532); goto B7532 end;
  B7532:
    D.ReturnFrame();
    Exit;
  B7533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7537;
    D.Invoke(D.Target(12),60);
    Exit;
  B7537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B7538, B7549, B7592, B7597, B7598, B7641, B7646, B7647, B7649, B7652;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7538: goto B7538;
      7549: goto B7549;
      7592: goto B7592;
      7597: goto B7597;
      7598: goto B7598;
      7641: goto B7641;
      7646: goto B7646;
      7647: goto B7647;
      7649: goto B7649;
      7652: goto B7652;
    else D.Trap('invalid continuation') end;
  B7538:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.ExternalWord(D.Target(12),13);
    if v3=0 then begin D.Step(7598); goto B7598 end else begin D.Step(7549); goto B7549 end;
  B7549:
    v1 := D.Reserve(8);
    D.Words[D.Check(Int64(v1)+0)] := 240;
    D.Words[D.Check(Int64(v1)+1)] := 180;
    v2 := D.Pool()+146;
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.Words[D.Check(Int64(v1)+2)] := 26;
    v3 := D.Pool()+153;
    D.Words[D.Check(Int64(v1)+5)] := v3;
    D.Words[D.Check(Int64(v1)+4)] := 3;
    v4 := D.Pool()+154;
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.Words[D.Check(Int64(v1)+6)] := 2;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 7592;
    D.Invoke(D.Target(3),87);
    Exit;
  B7592:
    D.Release(8);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7647); goto B7647 end else begin D.Step(7597); goto B7597 end;
  B7597:
    D.ReturnFrame();
    Exit;
  B7598:
    v1 := D.Reserve(8);
    D.Words[D.Check(Int64(v1)+0)] := 240;
    D.Words[D.Check(Int64(v1)+1)] := 180;
    v2 := D.Pool()+155;
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.Words[D.Check(Int64(v1)+2)] := 28;
    v3 := D.Pool()+163;
    D.Words[D.Check(Int64(v1)+5)] := v3;
    D.Words[D.Check(Int64(v1)+4)] := 2;
    v4 := D.Pool()+164;
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.Words[D.Check(Int64(v1)+6)] := 3;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 7641;
    D.Invoke(D.Target(3),87);
    Exit;
  B7641:
    D.Release(8);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7647); goto B7647 end else begin D.Step(7646); goto B7646 end;
  B7646:
    D.ReturnFrame();
    Exit;
  B7647:
    PC := 7649;
    D.Enter(66,D.Frame^);
    Exit;
  B7649:
    D.Finished^ := True;
    Exit;
  B7652:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B7653, B7666, B7672, B7678, B7697, B7701, B7705;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7653: goto B7653;
      7666: goto B7666;
      7672: goto B7672;
      7678: goto B7678;
      7697: goto B7697;
      7701: goto B7701;
      7705: goto B7705;
    else D.Trap('invalid continuation') end;
  B7653:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 9+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7666;
    D.Enter(15,D.Frame^);
    Exit;
  B7666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7672;
    D.Enter(15,D.Frame^);
    Exit;
  B7672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 7678;
    D.Enter(16,D.Frame^);
    Exit;
  B7678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) * (6));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (24));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 7697;
    D.Enter(15,D.Frame^);
    Exit;
  B7697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 7701;
    D.Enter(16,D.Frame^);
    Exit;
  B7701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 7705;
    D.Enter(16,D.Frame^);
    Exit;
  B7705:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B7706, B7715, B7725, B7736, B7764, B7773;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      7706: goto B7706;
      7715: goto B7715;
      7725: goto B7725;
      7736: goto B7736;
      7764: goto B7764;
      7773: goto B7773;
    else D.Trap('invalid continuation') end;
  B7706:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 7715;
    D.Enter(16,D.Frame^);
    Exit;
  B7715:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7773); goto B7773 end else begin D.Step(7725); goto B7725 end;
  B7725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    PC := 7736;
    D.Enter(16,D.Frame^);
    Exit;
  B7736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (3));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Check(v12);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := LongInt(Int64(v13) + (v13));
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v18) + (1));
    v20 := LongInt(Int64(v19) * (12));
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v20);
    PC := 7764;
    D.Enter(15,D.Frame^);
    Exit;
  B7764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7725); goto B7725 end else begin D.Step(7773); goto B7773 end;
  B7773:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B7774, B7787, B7791, B7796, B7800, B7804;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7774: goto B7774;
      7787: goto B7787;
      7791: goto B7791;
      7796: goto B7796;
      7800: goto B7800;
      7804: goto B7804;
    else D.Trap('invalid continuation') end;
  B7774:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 7+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7787;
    D.Enter(15,D.Frame^);
    Exit;
  B7787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 7791;
    D.Enter(16,D.Frame^);
    Exit;
  B7791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 7796;
    D.Enter(69,D.Frame^);
    Exit;
  B7796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 7800;
    D.Enter(16,D.Frame^);
    Exit;
  B7800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 7804;
    D.Enter(16,D.Frame^);
    Exit;
  B7804:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B7805, B7818, B7824, B7830, B7835, B7839, B7843;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7805: goto B7805;
      7818: goto B7818;
      7824: goto B7824;
      7830: goto B7830;
      7835: goto B7835;
      7839: goto B7839;
      7843: goto B7843;
    else D.Trap('invalid continuation') end;
  B7805:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 12+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7818;
    D.Enter(15,D.Frame^);
    Exit;
  B7818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7824;
    D.Enter(15,D.Frame^);
    Exit;
  B7824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7830;
    D.Enter(15,D.Frame^);
    Exit;
  B7830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 7835;
    D.Enter(69,D.Frame^);
    Exit;
  B7835:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 7839;
    D.Enter(16,D.Frame^);
    Exit;
  B7839:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(v2);
    PC := 7843;
    D.Enter(16,D.Frame^);
    Exit;
  B7843:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B7844, B7857, B7861, B7865, B7869, B7874, B7878, B7882;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7844: goto B7844;
      7857: goto B7857;
      7861: goto B7861;
      7865: goto B7865;
      7869: goto B7869;
      7874: goto B7874;
      7878: goto B7878;
      7882: goto B7882;
    else D.Trap('invalid continuation') end;
  B7844:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 9+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7857;
    D.Enter(15,D.Frame^);
    Exit;
  B7857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 7861;
    D.Enter(16,D.Frame^);
    Exit;
  B7861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7865;
    D.Enter(16,D.Frame^);
    Exit;
  B7865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 7869;
    D.Enter(16,D.Frame^);
    Exit;
  B7869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 7874;
    D.Enter(69,D.Frame^);
    Exit;
  B7874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 7878;
    D.Enter(16,D.Frame^);
    Exit;
  B7878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 7882;
    D.Enter(16,D.Frame^);
    Exit;
  B7882:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B7883, B7898, B7916, B7921, B7925, B7929, B7933;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7883: goto B7883;
      7898: goto B7898;
      7916: goto B7916;
      7921: goto B7921;
      7925: goto B7925;
      7929: goto B7929;
      7933: goto B7933;
    else D.Trap('invalid continuation') end;
  B7883:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 6+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    PC := 7898;
    D.Enter(16,D.Frame^);
    Exit;
  B7898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (12));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 7916;
    D.Enter(15,D.Frame^);
    Exit;
  B7916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 7921;
    D.Enter(69,D.Frame^);
    Exit;
  B7921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7925;
    D.Enter(16,D.Frame^);
    Exit;
  B7925:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 7929;
    D.Enter(16,D.Frame^);
    Exit;
  B7929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 7933;
    D.Enter(16,D.Frame^);
    Exit;
  B7933:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B7934, B7949, B7965, B7971, B7990, B7996, B8000, B8004, B8008, B8012, B8016;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7934: goto B7934;
      7949: goto B7949;
      7965: goto B7965;
      7971: goto B7971;
      7990: goto B7990;
      7996: goto B7996;
      8000: goto B8000;
      8004: goto B8004;
      8008: goto B8008;
      8012: goto B8012;
      8016: goto B8016;
    else D.Trap('invalid continuation') end;
  B7934:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 11+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    PC := 7949;
    D.Enter(16,D.Frame^);
    Exit;
  B7949:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 7965;
    D.Enter(15,D.Frame^);
    Exit;
  B7965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 7971;
    D.Enter(16,D.Frame^);
    Exit;
  B7971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) * (6));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) * (24));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 7990;
    D.Enter(15,D.Frame^);
    Exit;
  B7990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7996;
    D.Enter(15,D.Frame^);
    Exit;
  B7996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 8000;
    D.Enter(16,D.Frame^);
    Exit;
  B8000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 8004;
    D.Enter(16,D.Frame^);
    Exit;
  B8004:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 8008;
    D.Enter(16,D.Frame^);
    Exit;
  B8008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 8012;
    D.Enter(16,D.Frame^);
    Exit;
  B8012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 8016;
    D.Enter(16,D.Frame^);
    Exit;
  B8016:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B8017;
  var v1: LongInt;
  begin
    case PC of
      8017: goto B8017;
    else D.Trap('invalid continuation') end;
  B8017:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B8019, B8034, B8044, B8051, B8060, B8066, B8076, B8086, B8095, B8101, B8111, B8120, B8129, B8135, B8145, B8154, B8163, B8169, B8179, B8188, B8197, B8203, B8213, B8222, B8231, B8237, B8247, B8255, B8264;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8019: goto B8019;
      8034: goto B8034;
      8044: goto B8044;
      8051: goto B8051;
      8060: goto B8060;
      8066: goto B8066;
      8076: goto B8076;
      8086: goto B8086;
      8095: goto B8095;
      8101: goto B8101;
      8111: goto B8111;
      8120: goto B8120;
      8129: goto B8129;
      8135: goto B8135;
      8145: goto B8145;
      8154: goto B8154;
      8163: goto B8163;
      8169: goto B8169;
      8179: goto B8179;
      8188: goto B8188;
      8197: goto B8197;
      8203: goto B8203;
      8213: goto B8213;
      8222: goto B8222;
      8231: goto B8231;
      8237: goto B8237;
      8247: goto B8247;
      8255: goto B8255;
      8264: goto B8264;
    else D.Trap('invalid continuation') end;
  B8019:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 13+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v8);
    PC := 8034;
    D.Enter(16,D.Frame^);
    Exit;
  B8034:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8060); goto B8060 end else begin D.Step(8044); goto B8044 end;
  B8044:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*10);
    D.ResultWord(v5);
    PC := 8051;
    D.Enter(68,D.Frame^);
    Exit;
  B8051:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8044); goto B8044 end else begin D.Step(8060); goto B8060 end;
  B8060:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 8066;
    D.Enter(16,D.Frame^);
    Exit;
  B8066:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8095); goto B8095 end else begin D.Step(8076); goto B8076 end;
  B8076:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (3 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v7);
    PC := 8086;
    D.Enter(70,D.Frame^);
    Exit;
  B8086:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8076); goto B8076 end else begin D.Step(8095); goto B8095 end;
  B8095:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 8101;
    D.Enter(16,D.Frame^);
    Exit;
  B8101:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8129); goto B8129 end else begin D.Step(8111); goto B8111 end;
  B8111:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v6);
    PC := 8120;
    D.Enter(71,D.Frame^);
    Exit;
  B8120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8111); goto B8111 end else begin D.Step(8129); goto B8129 end;
  B8129:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 8135;
    D.Enter(16,D.Frame^);
    Exit;
  B8135:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8163); goto B8163 end else begin D.Step(8145); goto B8145 end;
  B8145:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*10);
    D.ResultWord(v6);
    PC := 8154;
    D.Enter(72,D.Frame^);
    Exit;
  B8154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8145); goto B8145 end else begin D.Step(8163); goto B8163 end;
  B8163:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 8169;
    D.Enter(16,D.Frame^);
    Exit;
  B8169:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8197); goto B8197 end else begin D.Step(8179); goto B8179 end;
  B8179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*7);
    D.ResultWord(v6);
    PC := 8188;
    D.Enter(73,D.Frame^);
    Exit;
  B8188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8179); goto B8179 end else begin D.Step(8197); goto B8197 end;
  B8197:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 8203;
    D.Enter(16,D.Frame^);
    Exit;
  B8203:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8231); goto B8231 end else begin D.Step(8213); goto B8213 end;
  B8213:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*12);
    D.ResultWord(v6);
    PC := 8222;
    D.Enter(74,D.Frame^);
    Exit;
  B8222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8213); goto B8213 end else begin D.Step(8231); goto B8231 end;
  B8231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 8237;
    D.Enter(16,D.Frame^);
    Exit;
  B8237:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8264); goto B8264 end else begin D.Step(8247); goto B8247 end;
  B8247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 8255;
    D.Enter(75,D.Frame^);
    Exit;
  B8255:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8247); goto B8247 end else begin D.Step(8264); goto B8264 end;
  B8264:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B8265, B8297, B8300, B8302, B8314, B8317, B8332, B8337, B8350, B8361, B8364, B8366, B8378, B8381, B8396, B8401, B8414, B8425, B8428, B8430, B8442, B8445, B8460, B8465, B8478, B8489, B8492, B8494, B8506, B8509, B8524, B8529, B8542, B8553, B8556, B8558, B8570, B8573, B8588, B8593, B8606, B8617, B8620, B8622, B8634, B8637, B8652, B8657, B8670, B8681, B8684, B8686, B8698, B8701, B8716, B8720, B8733, B8744, B8747, B8748, B8760, B8763, B8778, B8783, B8796;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8265: goto B8265;
      8297: goto B8297;
      8300: goto B8300;
      8302: goto B8302;
      8314: goto B8314;
      8317: goto B8317;
      8332: goto B8332;
      8337: goto B8337;
      8350: goto B8350;
      8361: goto B8361;
      8364: goto B8364;
      8366: goto B8366;
      8378: goto B8378;
      8381: goto B8381;
      8396: goto B8396;
      8401: goto B8401;
      8414: goto B8414;
      8425: goto B8425;
      8428: goto B8428;
      8430: goto B8430;
      8442: goto B8442;
      8445: goto B8445;
      8460: goto B8460;
      8465: goto B8465;
      8478: goto B8478;
      8489: goto B8489;
      8492: goto B8492;
      8494: goto B8494;
      8506: goto B8506;
      8509: goto B8509;
      8524: goto B8524;
      8529: goto B8529;
      8542: goto B8542;
      8553: goto B8553;
      8556: goto B8556;
      8558: goto B8558;
      8570: goto B8570;
      8573: goto B8573;
      8588: goto B8588;
      8593: goto B8593;
      8606: goto B8606;
      8617: goto B8617;
      8620: goto B8620;
      8622: goto B8622;
      8634: goto B8634;
      8637: goto B8637;
      8652: goto B8652;
      8657: goto B8657;
      8670: goto B8670;
      8681: goto B8681;
      8684: goto B8684;
      8686: goto B8686;
      8698: goto B8698;
      8701: goto B8701;
      8716: goto B8716;
      8720: goto B8720;
      8733: goto B8733;
      8744: goto B8744;
      8747: goto B8747;
      8748: goto B8748;
      8760: goto B8760;
      8763: goto B8763;
      8778: goto B8778;
      8783: goto B8783;
      8796: goto B8796;
    else D.Trap('invalid continuation') end;
  B8265:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(8302); goto B8302 end else begin D.Step(8297); goto B8297 end;
  B8297:
    D.ResultWord(0);
    PC := 8300;
    D.Enter(16,D.Frame^);
    Exit;
  B8300:
    begin D.Step(8350); goto B8350 end;
  B8302:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(8302); goto B8302 end else begin D.Step(8314); goto B8314 end;
  B8314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8317;
    D.Enter(16,D.Frame^);
    Exit;
  B8317:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8350); goto B8350 end else begin D.Step(8332); goto B8332 end;
  B8332:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8337;
    D.Enter(68,D.Frame^);
    Exit;
  B8337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(8332); goto B8332 end else begin D.Step(8350); goto B8350 end;
  B8350:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8366); goto B8366 end else begin D.Step(8361); goto B8361 end;
  B8361:
    D.ResultWord(0);
    PC := 8364;
    D.Enter(16,D.Frame^);
    Exit;
  B8364:
    begin D.Step(8414); goto B8414 end;
  B8366:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(8366); goto B8366 end else begin D.Step(8378); goto B8378 end;
  B8378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8381;
    D.Enter(16,D.Frame^);
    Exit;
  B8381:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8414); goto B8414 end else begin D.Step(8396); goto B8396 end;
  B8396:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8401;
    D.Enter(70,D.Frame^);
    Exit;
  B8401:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(8396); goto B8396 end else begin D.Step(8414); goto B8414 end;
  B8414:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8430); goto B8430 end else begin D.Step(8425); goto B8425 end;
  B8425:
    D.ResultWord(0);
    PC := 8428;
    D.Enter(16,D.Frame^);
    Exit;
  B8428:
    begin D.Step(8478); goto B8478 end;
  B8430:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(8430); goto B8430 end else begin D.Step(8442); goto B8442 end;
  B8442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8445;
    D.Enter(16,D.Frame^);
    Exit;
  B8445:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8478); goto B8478 end else begin D.Step(8460); goto B8460 end;
  B8460:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8465;
    D.Enter(71,D.Frame^);
    Exit;
  B8465:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(8460); goto B8460 end else begin D.Step(8478); goto B8478 end;
  B8478:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8494); goto B8494 end else begin D.Step(8489); goto B8489 end;
  B8489:
    D.ResultWord(0);
    PC := 8492;
    D.Enter(16,D.Frame^);
    Exit;
  B8492:
    begin D.Step(8542); goto B8542 end;
  B8494:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(8494); goto B8494 end else begin D.Step(8506); goto B8506 end;
  B8506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8509;
    D.Enter(16,D.Frame^);
    Exit;
  B8509:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8542); goto B8542 end else begin D.Step(8524); goto B8524 end;
  B8524:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8529;
    D.Enter(72,D.Frame^);
    Exit;
  B8529:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(8524); goto B8524 end else begin D.Step(8542); goto B8542 end;
  B8542:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8558); goto B8558 end else begin D.Step(8553); goto B8553 end;
  B8553:
    D.ResultWord(0);
    PC := 8556;
    D.Enter(16,D.Frame^);
    Exit;
  B8556:
    begin D.Step(8606); goto B8606 end;
  B8558:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(8558); goto B8558 end else begin D.Step(8570); goto B8570 end;
  B8570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8573;
    D.Enter(16,D.Frame^);
    Exit;
  B8573:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8606); goto B8606 end else begin D.Step(8588); goto B8588 end;
  B8588:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8593;
    D.Enter(73,D.Frame^);
    Exit;
  B8593:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(8588); goto B8588 end else begin D.Step(8606); goto B8606 end;
  B8606:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8622); goto B8622 end else begin D.Step(8617); goto B8617 end;
  B8617:
    D.ResultWord(0);
    PC := 8620;
    D.Enter(16,D.Frame^);
    Exit;
  B8620:
    begin D.Step(8670); goto B8670 end;
  B8622:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(8622); goto B8622 end else begin D.Step(8634); goto B8634 end;
  B8634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8637;
    D.Enter(16,D.Frame^);
    Exit;
  B8637:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8670); goto B8670 end else begin D.Step(8652); goto B8652 end;
  B8652:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8657;
    D.Enter(74,D.Frame^);
    Exit;
  B8657:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(8652); goto B8652 end else begin D.Step(8670); goto B8670 end;
  B8670:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8686); goto B8686 end else begin D.Step(8681); goto B8681 end;
  B8681:
    D.ResultWord(0);
    PC := 8684;
    D.Enter(16,D.Frame^);
    Exit;
  B8684:
    begin D.Step(8733); goto B8733 end;
  B8686:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(8686); goto B8686 end else begin D.Step(8698); goto B8698 end;
  B8698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8701;
    D.Enter(16,D.Frame^);
    Exit;
  B8701:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8733); goto B8733 end else begin D.Step(8716); goto B8716 end;
  B8716:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 8720;
    D.Enter(75,D.Frame^);
    Exit;
  B8720:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(8716); goto B8716 end else begin D.Step(8733); goto B8733 end;
  B8733:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8748); goto B8748 end else begin D.Step(8744); goto B8744 end;
  B8744:
    D.ResultWord(0);
    PC := 8747;
    D.Enter(16,D.Frame^);
    Exit;
  B8747:
    D.ReturnFrame();
    Exit;
  B8748:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(8748); goto B8748 end else begin D.Step(8760); goto B8760 end;
  B8760:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8763;
    D.Enter(16,D.Frame^);
    Exit;
  B8763:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8796); goto B8796 end else begin D.Step(8778); goto B8778 end;
  B8778:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8783;
    D.Enter(76,D.Frame^);
    Exit;
  B8783:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(8778); goto B8778 end else begin D.Step(8796); goto B8796 end;
  B8796:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B8797, B8818, B8826, B8856, B8859, B8864, B8872, B8890, B8902, B8905, B8914, B8917, B8933, B8945, B8957, B8966, B8974, B8978, B8982, B8986, B8990, B8994, B8999;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8797: goto B8797;
      8818: goto B8818;
      8826: goto B8826;
      8856: goto B8856;
      8859: goto B8859;
      8864: goto B8864;
      8872: goto B8872;
      8890: goto B8890;
      8902: goto B8902;
      8905: goto B8905;
      8914: goto B8914;
      8917: goto B8917;
      8933: goto B8933;
      8945: goto B8945;
      8957: goto B8957;
      8966: goto B8966;
      8974: goto B8974;
      8978: goto B8978;
      8982: goto B8982;
      8986: goto B8986;
      8990: goto B8990;
      8994: goto B8994;
      8999: goto B8999;
    else D.Trap('invalid continuation') end;
  B8797:
    D.Reserve(5);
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
    v7 := D.Global(7);
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Pool()+165;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 8818;
    D.Invoke(D.Target(1),2);
    Exit;
  B8818:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8859); goto B8859 end else begin D.Step(8826); goto B8826 end;
  B8826:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 240;
    v4 := D.Pool()+166;
    D.ResultWord(180);
    D.ResultWord(v4);
    D.ResultWord(20);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 8856;
    D.Invoke(D.Target(3),16);
    Exit;
  B8856:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B8859:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 8864;
    D.Enter(16,D.Frame^);
    Exit;
  B8864:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 8872;
    D.Enter(15,D.Frame^);
    Exit;
  B8872:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8914); goto B8914 end else begin D.Step(8890); goto B8890 end;
  B8890:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    if v7=0 then begin D.Step(8905); goto B8905 end else begin D.Step(8902); goto B8902 end;
  B8902:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8905); goto B8905 end;
  B8905:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8890); goto B8890 end else begin D.Step(8914); goto B8914 end;
  B8914:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8917;
    D.Enter(16,D.Frame^);
    Exit;
  B8917:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8966); goto B8966 end else begin D.Step(8933); goto B8933 end;
  B8933:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    if v7=0 then begin D.Step(8957); goto B8957 end else begin D.Step(8945); goto B8945 end;
  B8945:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.ResultWord(v7);
    PC := 8957;
    D.Enter(77,D.Frame^);
    Exit;
  B8957:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8933); goto B8933 end else begin D.Step(8966); goto B8966 end;
  B8966:
    v1 := D.ExternalWord(D.Target(12),14);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 8974;
    D.Enter(16,D.Frame^);
    Exit;
  B8974:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 8978;
    D.Enter(16,D.Frame^);
    Exit;
  B8978:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 8982;
    D.Enter(16,D.Frame^);
    Exit;
  B8982:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 8986;
    D.Enter(16,D.Frame^);
    Exit;
  B8986:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 8990;
    D.Enter(16,D.Frame^);
    Exit;
  B8990:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 8994;
    D.Enter(16,D.Frame^);
    Exit;
  B8994:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 8999;
    D.Invoke(D.Target(1),3);
    Exit;
  B8999:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B9000, B9035, B9039, B9044;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      9000: goto B9000;
      9035: goto B9035;
      9039: goto B9039;
      9044: goto B9044;
    else D.Trap('invalid continuation') end;
  B9000:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(33);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(33);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+3)] := v8;
    D.Words[D.Check(Int64(v5)+2)] := 128;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Pool()+172;
    D.ResultWord(v9);
    D.ResultWord(128);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 9035;
    D.Enter(63,D.Frame^);
    Exit;
  B9035:
    D.Release(4);
    v1 := D.Argument();
    if v1=0 then begin D.Step(9044); goto B9044 end else begin D.Step(9039); goto B9039 end;
  B9039:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(128);
    PC := 9044;
    D.Enter(78,D.Frame^);
    Exit;
  B9044:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B9045, B9064, B9084;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9045: goto B9045;
      9064: goto B9064;
      9084: goto B9084;
    else D.Trap('invalid continuation') end;
  B9045:
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+174;
    D.ForwardWords(v1,v2,3);
    v3 := D.Global(2);
    v4 := D.Global(3);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(4);
    PC := 9064;
    D.Invoke(D.Target(15),6);
    Exit;
  B9064:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(0))] := 102;
    v3 := D.Global(4);
    v4 := D.Global(5);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(4);
    PC := 9084;
    D.Invoke(D.Target(15),6);
    Exit;
  B9084:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(0))] := 102;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B9092, B9106;
  var v1, v2: LongInt;
  begin
    case PC of
      9092: goto B9092;
      9106: goto B9106;
    else D.Trap('invalid continuation') end;
  B9092:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(4)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(5)] := v2;
    D.Words[D.Global(7)] := 2147483520;
    PC := 9106;
    D.Enter(79,D.Frame^);
    Exit;
  B9106:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  if PC=6416 then begin
      if D.ExternalWord(D.Target(1),8)=0 then begin D.ReturnFrame(); Exit end;
      D.ForwardWords(D.Words[D.Check(D.ExternalWord(D.Target(12),14)+16)],D.Words[D.Check(D.Frame^+7)],8);
      D.ForwardWords(D.Words[D.Check(D.ExternalWord(D.Target(12),14)+16)]+8,D.Words[D.Check(D.Frame^+6)],64);
      D.ResultWord(D.ExternalWord(D.Target(12),14));
      PC := 6420;
      D.Invoke(D.Target(12),52);
      Exit;
  end;
  case PC of
    320..342: Routine15;
    343..361: Routine16;
    362..414: Routine17;
    415..482: Routine18;
    483..513: Routine19;
    514..552: Routine20;
    553..591: Routine21;
    592..642: Routine22;
    643..725: Routine23;
    726..726: Routine24;
    728..973: Routine25;
    974..1510: Routine26;
    1511..1645: Routine27;
    1646..2074: Routine28;
    2075..2075: Routine29;
    2125..2163: Routine30;
    2164..2222: Routine31;
    2223..2269: Routine32;
    2273..2291: Routine33;
    2292..2305: Routine34;
    2306..2329: Routine35;
    2330..2343: Routine36;
    2344..2380: Routine37;
    2381..2396: Routine38;
    2397..2397: Routine39;
    2399..2598: Routine40;
    2599..2621: Routine41;
    2622..2639: Routine42;
    2640..2707: Routine43;
    2708..2799: Routine44;
    2800..2845: Routine45;
    2846..2876: Routine46;
    2877..2919: Routine47;
    2920..2960: Routine48;
    2961..3022: Routine49;
    3023..3134: Routine50;
    3135..3135: Routine51;
    3137..3473: Routine52;
    3474..3947: Routine53;
    3948..4610: Routine54;
    4611..4658: Routine55;
    4659..4711: Routine56;
    4714..4730: Routine58;
    4731..5074: Routine57;
    5075..5161: Routine59;
    5164..5180: Routine61;
    5181..6016: Routine60;
    6017..6065: Routine62;
    6069..6260: Routine63;
    6262..6375: Routine64;
    6377..6420: Routine1;
    6421..6469: Routine2;
    6471..6542: Routine3;
    6543..6567: Routine4;
    6569..6675: Routine6;
    6676..6676: Routine7;
    6681..6681: Routine8;
    6687..6781: Routine10;
    6782..6934: Routine65;
    6937..6989: Routine11;
    6990..7083: Routine66;
    7088..7193: Routine12;
    7194..7349: Routine13;
    7350..7504: Routine67;
    7507..7537: Routine14;
    7538..7652: Routine5;
    7653..7705: Routine68;
    7706..7773: Routine69;
    7774..7804: Routine70;
    7805..7843: Routine71;
    7844..7882: Routine72;
    7883..7933: Routine73;
    7934..8016: Routine74;
    8017..8017: Routine75;
    8019..8264: Routine76;
    8265..8796: Routine77;
    8797..8999: Routine78;
    9000..9044: Routine9;
    9045..9084: Routine79;
    9092..9106: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot600_nsStat;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ns/nsStat.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init600(var Image: TCodeModule);
procedure Run600(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init600(var Image: TCodeModule);
  const DataBytes: array[0..1167] of Byte = (
    110,115,83,116,97,116,0,0,97,115,115,101,114,116,0,0,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,0,
    109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,227,2,0,0,123,3,0,0,162,4,0,0,
    4,4,0,0,204,4,0,0,114,101,99,111,114,100,32,102,105,101,108,100,32,109,117,115,116,32,104,97,118,101,32,99,
    111,110,115,116,97,110,116,32,115,105,122,101,0,0,0,0,108,101,102,116,32,115,105,122,101,32,108,101,115,115,32,116,
    104,101,110,32,114,105,103,104,116,32,111,110,101,0,0,0,105,108,108,101,103,97,108,32,114,101,115,117,108,116,32,115,
    105,122,101,0,254,18,0,0,254,18,0,0,34,19,0,0,254,18,0,0,99,97,108,108,94,46,108,61,78,73,76,0,
    102,117,110,99,32,99,97,108,108,94,46,100,119,61,78,73,76,0,0,0,109,117,115,116,32,98,101,32,112,114,111,99,
    101,100,117,114,101,0,0,0,70,80,80,32,114,101,103,105,115,116,101,114,115,32,111,118,101,114,102,108,111,119,0,0,
    67,80,85,32,114,101,103,105,115,116,101,114,115,32,111,118,101,114,102,108,111,119,0,0,109,117,115,116,32,98,101,32,
    118,97,114,105,97,98,108,101,0,0,0,0,99,97,115,101,32,119,105,116,104,111,117,116,32,101,108,115,101,0,0,0,
    99,97,115,101,32,108,97,98,101,108,115,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,
    99,97,115,101,32,108,97,98,101,108,115,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,
    108,97,98,101,108,32,97,108,114,101,97,100,121,32,101,120,105,115,116,0,116,111,111,32,108,97,114,103,101,32,108,97,
    98,101,108,115,32,114,97,110,103,101,0,0,139,30,0,0,172,30,0,0,112,114,111,103,114,97,109,95,99,104,101,99,
    107,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,80,82,79,71,82,65,77,32,67,72,69,67,
    75,58,32,115,111,109,101,116,104,105,110,103,32,119,114,111,110,103,0,0,130,32,0,0,121,32,0,0,121,32,0,0,
    169,31,0,0,174,31,0,0,211,31,0,0,237,31,0,0,62,32,0,0,130,32,0,0,130,32,0,0,67,32,0,0,
    72,32,0,0,130,32,0,0,130,32,0,0,77,32,0,0,242,31,0,0,130,32,0,0,121,32,0,0,130,32,0,0,
    252,31,0,0,247,31,0,0,130,32,0,0,130,32,0,0,1,32,0,0,130,32,0,0,6,32,0,0,121,32,0,0,
    121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,
    121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,
    121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,
    121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,
    121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,121,32,0,0,
    121,32,0,0,220,31,0,0,82,32,0,0,90,32,0,0,189,31,0,0,206,31,0,0,11,32,0,0,121,32,0,0,
    18,32,0,0,23,32,0,0,28,32,0,0,33,32,0,0,215,31,0,0,38,32,0,0,44,32,0,0,121,32,0,0,
    121,32,0,0,50,32,0,0,56,32,0,0,184,31,0,0,100,32,0,0,95,32,0,0,105,32,0,0,115,32,0,0,
    110,32,0,0,98,35,0,0,154,34,0,0,220,0,0,0,39,1,0,0,57,1,0,0,127,31,0,0,49,2,0,0,
    136,2,0,0,151,2,0,0,192,2,0,0,166,4,0,0,236,4,0,0,153,6,0,0,108,6,0,0,96,7,0,0,
    175,7,0,0,3,8,0,0,198,9,0,0,202,10,0,0,107,12,0,0,141,11,0,0,16,12,0,0,225,11,0,0,
    120,12,0,0,36,14,0,0,167,13,0,0,122,14,0,0,146,15,0,0,99,16,0,0,149,16,0,0,155,16,0,0,
    10,17,0,0,41,17,0,0,158,19,0,0,165,17,0,0,4,18,0,0,67,21,0,0,139,22,0,0,229,22,0,0,
    76,25,0,0,19,26,0,0,45,28,0,0,71,26,0,0,188,27,0,0,183,29,0,0,75,30,0,0,212,30,0,0,
    4,31,0,0,39,31,0,0,109,31,0,0,115,31,0,0,121,31,0,0,141,32,0,0,176,32,0,0,255,33,0,0,
    14,0,0,0,7,0,0,0,13,0,0,0,7,0,0,0,12,0,0,0,7,0,0,0,11,0,0,0,7,0,0,0,
    10,0,0,0,7,0,0,0,9,0,0,0,7,0,0,0,8,0,0,0,7,0,0,0,7,0,0,0,7,0,0,0,
    6,0,0,0,7,0,0,0,5,0,0,0,7,0,0,0);

  begin with Image do begin
    Name := 'nsStat'; Path := Name+'.pas';
    Pool := 217; Procs := 55; Code := Procs;
    Multi := 10; Extra := 70;
    Globals := 27; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 234;
    Imports[1].Target := 231;
    Imports[2].Target := 226;
    Imports[3].Target := 55;
    Imports[4].Target := 597;
    Imports[5].Target := 369;
    Imports[6].Target := 598;
    Imports[7].Target := 599;
    Imports[8].Target := 227;
  end end;

procedure Run600(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B220, B230, B237, B242, B244, B262, B266, B288, B290, B294;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      220: goto B220;
      230: goto B230;
      237: goto B237;
      242: goto B242;
      244: goto B244;
      262: goto B262;
      266: goto B266;
      288: goto B288;
      290: goto B290;
      294: goto B294;
    else D.Trap('invalid continuation') end;
  B220:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(242); goto B242 end end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(242); goto B242 end end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Argument();
    if v1=0 then begin D.Step(266); goto B266 end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Global(15)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(15)];
    v4 := v3 and (4095);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(1),10);
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 262;
    D.IndirectCall();
    Exit;
  B262:
    D.Release(1);
    begin D.Step(290); goto B290 end;
  B266:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := SarLongInt(v2,12 and 31);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := v5 and (4095);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(1),10);
    D.Store(v11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 288;
    D.IndirectCall();
    Exit;
  B288:
    D.Release(1);
    begin D.Step(290); goto B290 end;
  B290:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B294:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B295, B302, B312;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      295: goto B295;
      302: goto B302;
      312: goto B312;
    else D.Trap('invalid continuation') end;
  B295:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 7);
    if v4=0 then begin D.Step(312); goto B312 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Pool()+8;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 312;
    D.Enter(2,D.Frame^);
    Exit;
  B312:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B313, B322, B325, B330, B333, B336, B343, B346, B377, B383, B414, B420, B423, B492, B559;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      313: goto B313;
      322: goto B322;
      325: goto B325;
      330: goto B330;
      333: goto B333;
      336: goto B336;
      343: goto B343;
      346: goto B346;
      377: goto B377;
      383: goto B383;
      414: goto B414;
      420: goto B420;
      423: goto B423;
      492: goto B492;
      559: goto B559;
    else D.Trap('invalid continuation') end;
  B313:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(325); goto B325 end else begin D.Step(322); goto B322 end;
  B322:
    D.Trap('TRAP 72');
    Exit;
  B325:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(333); goto B333 end else begin D.Step(330); goto B330 end;
  B330:
    D.Trap('TRAP 72');
    Exit;
  B333:
    PC := 336;
    D.Invoke(D.Target(3),1);
    Exit;
  B336:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(3),28);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(420); goto B420 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(383); goto B383 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(3),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    D.Words[D.Check(Int64(v4)+0)] := 6;
    v5 := D.ExternalWord(D.Target(3),9);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(3),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*7);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := SarLongInt(v9,2 and 31);
    D.ResultWord(v10);
    PC := 377;
    D.Invoke(D.Target(3),4);
    Exit;
  B377:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+4)] := v3;
    begin D.Step(559); goto B559 end;
  B383:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(3),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    D.Words[D.Check(Int64(v4)+0)] := 14;
    v5 := D.ExternalWord(D.Target(3),9);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(3),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*7);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := SarLongInt(v9,2 and 31);
    D.ResultWord(v10);
    PC := 414;
    D.Invoke(D.Target(3),4);
    Exit;
  B414:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+5)] := v3;
    begin D.Step(559); goto B559 end;
  B420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(492); goto B492 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(3),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.ExternalWord(D.Target(3),28);
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.ExternalWord(D.Target(3),9);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(3),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v7)*7);
    D.Words[D.Check(Int64(v9)+0)] := 4;
    v10 := D.ExternalWord(D.Target(3),11);
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.ExternalWord(D.Target(3),29);
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := D.ExternalWord(D.Target(3),12);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := LongInt(Cardinal(v13) shl (2 and 31));
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := LongInt(Int64(v16) + (3));
    v18 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v17)],v18);
    v19 := D.ExternalWord(D.Target(3),9);
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.ExternalWord(D.Target(3),10);
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := D.Check(Int64(v19)+Int64(v20)*7);
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    v25 := -(v24);
    D.Words[D.Check(Int64(v22)+4)] := v25;
    begin D.Step(559); goto B559 end;
  B492:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(3),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.ExternalWord(D.Target(3),28);
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.ExternalWord(D.Target(3),9);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(3),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v7)*7);
    D.Words[D.Check(Int64(v9)+0)] := 11;
    v10 := D.ExternalWord(D.Target(3),11);
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.ExternalWord(D.Target(3),29);
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := D.ExternalWord(D.Target(3),12);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := LongInt(Cardinal(v13) shl (2 and 31));
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := LongInt(Int64(v16) + (3));
    v18 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v17)],v18);
    v19 := D.ExternalWord(D.Target(3),9);
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.ExternalWord(D.Target(3),10);
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := D.Check(Int64(v19)+Int64(v20)*7);
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    v25 := -(v24);
    D.Words[D.Check(Int64(v22)+5)] := v25;
    begin D.Step(559); goto B559 end;
  B559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B561, B574, B579, B586, B590, B596, B604, B610, B618, B624, B628, B630, B636, B640, B646;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      561: goto B561;
      574: goto B574;
      579: goto B579;
      586: goto B586;
      590: goto B590;
      596: goto B596;
      604: goto B604;
      610: goto B610;
      618: goto B618;
      624: goto B624;
      628: goto B628;
      630: goto B630;
      636: goto B636;
      640: goto B640;
      646: goto B646;
    else D.Trap('invalid continuation') end;
  B561:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(646); goto B646 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(640); goto B640 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(624); goto B624 end else begin D.Step(596); goto B596 end;
  B596:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(610); goto B610 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(590); goto B590 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(624); goto B624 end else begin D.Step(618); goto B618 end;
  B618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(590); goto B590 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 628;
    D.Invoke(D.Target(3),11);
    Exit;
  B628:
    v1 := D.Argument();
    if v1=0 then begin D.Step(636); goto B636 end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],12);
    begin D.Step(640); goto B640 end;
  B636:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(574); goto B574 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B648, B659, B662;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      648: goto B648;
      659: goto B659;
      662: goto B662;
    else D.Trap('invalid continuation') end;
  B648:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(10)];
    D.ResultWord(14);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 659;
    D.Invoke(D.Target(5),9);
    Exit;
  B659:
    PC := 662;
    D.Invoke(D.Target(5),20);
    Exit;
  B662:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B663, B674, B681, B686, B693, B699, B703;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      663: goto B663;
      674: goto B674;
      681: goto B681;
      686: goto B686;
      693: goto B693;
      699: goto B699;
      703: goto B703;
    else D.Trap('invalid continuation') end;
  B663:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.ResultWord(0); begin D.Step(703); goto B703 end end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(703); goto B703 end end else begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(703); goto B703 end end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(703); goto B703 end end else begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 14);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(703); goto B703 end end else begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 11);
    D.ResultWord(v3);
    begin D.Step(703); goto B703 end;
  B703:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B704, B730, B736, B739, B746, B753, B759, B761, B767, B769, B783, B784, B787, B789, B796, B799, B800, B803, B805, B812, B815, B816, B821, B828, B831, B838, B839, B844, B851, B854, B861, B862, B866, B873, B880, B883, B890, B891, B898, B905, B911, B913, B919, B921, B935, B936, B939, B941, B948, B949, B952, B954, B961, B962, B967, B974, B981, B982, B987, B994, B1001, B1002, B1006, B1013, B1020, B1027, B1028, B1035, B1042, B1047, B1053, B1055, B1061, B1063, B1077, B1078, B1081, B1083, B1090, B1091, B1094, B1096, B1103, B1104, B1110, B1114, B1116, B1123, B1130, B1131, B1137, B1141, B1143, B1150, B1157, B1158;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      704: goto B704;
      730: goto B730;
      736: goto B736;
      739: goto B739;
      746: goto B746;
      753: goto B753;
      759: goto B759;
      761: goto B761;
      767: goto B767;
      769: goto B769;
      783: goto B783;
      784: goto B784;
      787: goto B787;
      789: goto B789;
      796: goto B796;
      799: goto B799;
      800: goto B800;
      803: goto B803;
      805: goto B805;
      812: goto B812;
      815: goto B815;
      816: goto B816;
      821: goto B821;
      828: goto B828;
      831: goto B831;
      838: goto B838;
      839: goto B839;
      844: goto B844;
      851: goto B851;
      854: goto B854;
      861: goto B861;
      862: goto B862;
      866: goto B866;
      873: goto B873;
      880: goto B880;
      883: goto B883;
      890: goto B890;
      891: goto B891;
      898: goto B898;
      905: goto B905;
      911: goto B911;
      913: goto B913;
      919: goto B919;
      921: goto B921;
      935: goto B935;
      936: goto B936;
      939: goto B939;
      941: goto B941;
      948: goto B948;
      949: goto B949;
      952: goto B952;
      954: goto B954;
      961: goto B961;
      962: goto B962;
      967: goto B967;
      974: goto B974;
      981: goto B981;
      982: goto B982;
      987: goto B987;
      994: goto B994;
      1001: goto B1001;
      1002: goto B1002;
      1006: goto B1006;
      1013: goto B1013;
      1020: goto B1020;
      1027: goto B1027;
      1028: goto B1028;
      1035: goto B1035;
      1042: goto B1042;
      1047: goto B1047;
      1053: goto B1053;
      1055: goto B1055;
      1061: goto B1061;
      1063: goto B1063;
      1077: goto B1077;
      1078: goto B1078;
      1081: goto B1081;
      1083: goto B1083;
      1090: goto B1090;
      1091: goto B1091;
      1094: goto B1094;
      1096: goto B1096;
      1103: goto B1103;
      1104: goto B1104;
      1110: goto B1110;
      1114: goto B1114;
      1116: goto B1116;
      1123: goto B1123;
      1130: goto B1130;
      1131: goto B1131;
      1137: goto B1137;
      1141: goto B1141;
      1143: goto B1143;
      1150: goto B1150;
      1157: goto B1157;
      1158: goto B1158;
    else D.Trap('invalid continuation') end;
  B704:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+13;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.ResultWord(v10);
    PC := 730;
    D.Invoke(D.Target(2),6);
    Exit;
  B730:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin PC := 1185; Exit end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B739:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 746;
    D.Invoke(D.Target(2),10);
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 753;
    D.Invoke(D.Target(2),10);
    Exit;
  B753:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 759;
    D.Invoke(D.Target(3),16);
    Exit;
  B759:
    v1 := D.Argument();
    if v1=0 then begin D.Step(784); goto B784 end else begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 767;
    D.Invoke(D.Target(3),16);
    Exit;
  B767:
    v1 := D.Argument();
    if v1=0 then begin D.Step(784); goto B784 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 783;
    D.Invoke(D.Target(5),9);
    Exit;
  B783:
    D.ReturnFrame();
    Exit;
  B784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 787;
    D.Enter(8,D.Frame^);
    Exit;
  B787:
    v1 := D.Argument();
    if v1=0 then begin D.Step(800); goto B800 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 796;
    D.Invoke(D.Target(5),9);
    Exit;
  B796:
    PC := 799;
    D.Invoke(D.Target(5),19);
    Exit;
  B799:
    D.ReturnFrame();
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 803;
    D.Enter(8,D.Frame^);
    Exit;
  B803:
    v1 := D.Argument();
    if v1=0 then begin D.Step(816); goto B816 end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 812;
    D.Invoke(D.Target(5),9);
    Exit;
  B812:
    PC := 815;
    D.Invoke(D.Target(5),19);
    Exit;
  B815:
    D.ReturnFrame();
    Exit;
  B816:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(839); goto B839 end else begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 828;
    D.Invoke(D.Target(5),9);
    Exit;
  B828:
    PC := 831;
    D.Invoke(D.Target(5),19);
    Exit;
  B831:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 838;
    D.Invoke(D.Target(5),9);
    Exit;
  B838:
    D.ReturnFrame();
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(862); goto B862 end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 851;
    D.Invoke(D.Target(5),9);
    Exit;
  B851:
    PC := 854;
    D.Invoke(D.Target(5),19);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 861;
    D.Invoke(D.Target(5),9);
    Exit;
  B861:
    D.ReturnFrame();
    Exit;
  B862:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 866;
    D.Invoke(D.Target(3),21);
    Exit;
  B866:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 873;
    D.Invoke(D.Target(5),9);
    Exit;
  B873:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 880;
    D.Invoke(D.Target(5),9);
    Exit;
  B880:
    PC := 883;
    D.Invoke(D.Target(5),19);
    Exit;
  B883:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 890;
    D.Invoke(D.Target(5),9);
    Exit;
  B890:
    D.ReturnFrame();
    Exit;
  B891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 898;
    D.Invoke(D.Target(2),10);
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 905;
    D.Invoke(D.Target(2),10);
    Exit;
  B905:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 911;
    D.Invoke(D.Target(3),16);
    Exit;
  B911:
    v1 := D.Argument();
    if v1=0 then begin D.Step(936); goto B936 end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 919;
    D.Invoke(D.Target(3),16);
    Exit;
  B919:
    v1 := D.Argument();
    if v1=0 then begin D.Step(936); goto B936 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 935;
    D.Invoke(D.Target(5),9);
    Exit;
  B935:
    D.ReturnFrame();
    Exit;
  B936:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 939;
    D.Enter(8,D.Frame^);
    Exit;
  B939:
    v1 := D.Argument();
    if v1=0 then begin D.Step(949); goto B949 end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 948;
    D.Invoke(D.Target(5),9);
    Exit;
  B948:
    D.ReturnFrame();
    Exit;
  B949:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 952;
    D.Enter(8,D.Frame^);
    Exit;
  B952:
    v1 := D.Argument();
    if v1=0 then begin D.Step(962); goto B962 end else begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 961;
    D.Invoke(D.Target(5),9);
    Exit;
  B961:
    D.ReturnFrame();
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(982); goto B982 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 974;
    D.Invoke(D.Target(5),9);
    Exit;
  B974:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 981;
    D.Invoke(D.Target(5),9);
    Exit;
  B981:
    D.ReturnFrame();
    Exit;
  B982:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1002); goto B1002 end else begin D.Step(987); goto B987 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 994;
    D.Invoke(D.Target(5),9);
    Exit;
  B994:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1001;
    D.Invoke(D.Target(5),9);
    Exit;
  B1001:
    D.ReturnFrame();
    Exit;
  B1002:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1006;
    D.Invoke(D.Target(3),21);
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1013;
    D.Invoke(D.Target(5),9);
    Exit;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1020;
    D.Invoke(D.Target(5),9);
    Exit;
  B1020:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1027;
    D.Invoke(D.Target(5),9);
    Exit;
  B1027:
    D.ReturnFrame();
    Exit;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1035;
    D.Invoke(D.Target(2),10);
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1042;
    D.Invoke(D.Target(2),10);
    Exit;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1053;
    D.Invoke(D.Target(3),16);
    Exit;
  B1053:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1061;
    D.Invoke(D.Target(3),16);
    Exit;
  B1061:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := RealBits(RealValue(v3) + RealValue(v5));
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1077;
    D.Invoke(D.Target(5),9);
    Exit;
  B1077:
    D.ReturnFrame();
    Exit;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1081;
    D.Enter(8,D.Frame^);
    Exit;
  B1081:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1090;
    D.Invoke(D.Target(5),9);
    Exit;
  B1090:
    D.ReturnFrame();
    Exit;
  B1091:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1094;
    D.Enter(8,D.Frame^);
    Exit;
  B1094:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1103;
    D.Invoke(D.Target(5),9);
    Exit;
  B1103:
    D.ReturnFrame();
    Exit;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1114); goto B1114 end end else begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1131); goto B1131 end else begin D.Step(1116); goto B1116 end;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1123;
    D.Invoke(D.Target(5),9);
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1130;
    D.Invoke(D.Target(5),9);
    Exit;
  B1130:
    D.ReturnFrame();
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1141); goto B1141 end end else begin D.Step(1137); goto B1137 end;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1150;
    D.Invoke(D.Target(5),9);
    Exit;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1157;
    D.Invoke(D.Target(5),9);
    Exit;
  B1157:
    D.ReturnFrame();
    Exit;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1163;
    D.Invoke(D.Target(2),1);
    Exit;
  end;
  procedure Routine9_1;
  label B1163, B1170, B1177, B1184, B1185, B1186, B1189;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1163: goto B1163;
      1170: goto B1170;
      1177: goto B1177;
      1184: goto B1184;
      1185: goto B1185;
      1186: goto B1186;
      1189: goto B1189;
    else D.Trap('invalid continuation') end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1170;
    D.Invoke(D.Target(5),9);
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1177;
    D.Invoke(D.Target(5),9);
    Exit;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1184;
    D.Invoke(D.Target(5),9);
    Exit;
  B1184:
    D.ReturnFrame();
    Exit;
  B1185:
    v1 := D.Argument();
    begin D.Step(1186); goto B1186 end;
  B1186:
    D.Trap('TRAP 69');
    Exit;
  B1189:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1190, B1205, B1214, B1225, B1228, B1232, B1233, B1239, B1244, B1251, B1252, B1259;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1190: goto B1190;
      1205: goto B1205;
      1214: goto B1214;
      1225: goto B1225;
      1228: goto B1228;
      1232: goto B1232;
      1233: goto B1233;
      1239: goto B1239;
      1244: goto B1244;
      1251: goto B1251;
      1252: goto B1252;
      1259: goto B1259;
    else D.Trap('invalid continuation') end;
  B1190:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+17;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1214); goto B1214 end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1214;
    D.Enter(2,D.Frame^);
    Exit;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=0));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1233); goto B1233 end else begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1232;
    D.Enter(9,D.Frame^);
    Exit;
  B1232:
    D.ReturnFrame();
    Exit;
  B1233:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1239;
    D.Invoke(D.Target(2),10);
    Exit;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1252); goto B1252 end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1251;
    D.Invoke(D.Target(5),9);
    Exit;
  B1251:
    D.ReturnFrame();
    Exit;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1259;
    D.Invoke(D.Target(5),9);
    Exit;
  B1259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1260, B1273, B1279, B1289, B1292, B1294, B1301, B1305, B1311, B1317, B1323, B1329, B1374, B1380, B1386, B1394, B1397, B1419, B1421, B1428, B1432, B1435, B1443, B1448, B1478, B1480, B1486, B1496, B1501, B1531, B1536, B1546, B1568, B1569, B1579, B1587, B1589, B1615, B1620, B1627, B1636, B1643;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1260: goto B1260;
      1273: goto B1273;
      1279: goto B1279;
      1289: goto B1289;
      1292: goto B1292;
      1294: goto B1294;
      1301: goto B1301;
      1305: goto B1305;
      1311: goto B1311;
      1317: goto B1317;
      1323: goto B1323;
      1329: goto B1329;
      1374: goto B1374;
      1380: goto B1380;
      1386: goto B1386;
      1394: goto B1394;
      1397: goto B1397;
      1419: goto B1419;
      1421: goto B1421;
      1428: goto B1428;
      1432: goto B1432;
      1435: goto B1435;
      1443: goto B1443;
      1448: goto B1448;
      1478: goto B1478;
      1480: goto B1480;
      1486: goto B1486;
      1496: goto B1496;
      1501: goto B1501;
      1531: goto B1531;
      1536: goto B1536;
      1546: goto B1546;
      1568: goto B1568;
      1569: goto B1569;
      1579: goto B1579;
      1587: goto B1587;
      1589: goto B1589;
      1615: goto B1615;
      1620: goto B1620;
      1627: goto B1627;
      1636: goto B1636;
      1643: goto B1643;
    else D.Trap('invalid continuation') end;
  B1260:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1273;
    D.Invoke(D.Target(3),33);
    Exit;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1279); goto B1279 end;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 16777216);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1292); goto B1292 end end else begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.ExternalWord(D.Target(3),28);
    D.ResultWord(v1);
    begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1294); goto B1294 end;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1301;
    D.Enter(4,D.Frame^);
    Exit;
  B1301:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(1531); goto B1531 end;
  B1305:
    v1 := D.ExternalWord(D.Target(3),28);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1374); goto B1374 end else begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1374); goto B1374 end else begin D.Step(1317); goto B1317 end;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 1323;
    D.Enter(4,D.Frame^);
    Exit;
  B1323:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ResultWord(1);
    PC := 1329;
    D.Invoke(D.Target(3),5);
    Exit;
  B1329:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(3),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(3),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.ExternalWord(D.Target(3),9);
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(3),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Check(Int64(v7)+Int64(v9)*7);
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Check(Int64(v6)+0)] := v12;
    v13 := D.ExternalWord(D.Target(3),3);
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.ExternalWord(D.Target(3),4);
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := LongInt(Int64(v14) + (v14));
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    D.Words[D.Check(Int64(v17)+1)] := v19;
    begin D.Step(1531); goto B1531 end;
  B1374:
    v1 := D.ExternalWord(D.Target(3),28);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1480); goto B1480 end else begin D.Step(1380); goto B1380 end;
  B1380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 1386;
    D.Enter(4,D.Frame^);
    Exit;
  B1386:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 7);
    if v6=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1394); goto B1394 end;
  B1394:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 1397;
    D.Enter(4,D.Frame^);
    Exit;
  B1397:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.ExternalWord(D.Target(3),9);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v4)*7);
    D.ForwardWords(v2,v6,7);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(5)];
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 1419;
    D.Invoke(D.Target(5),9);
    Exit;
  B1419:
    begin D.Step(1428); goto B1428 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1428;
    D.Invoke(D.Target(5),9);
    Exit;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1435); goto B1435 end else begin D.Step(1432); goto B1432 end;
  B1432:
    D.Trap('TRAP 72');
    Exit;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(30);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1443;
    D.Invoke(D.Target(5),9);
    Exit;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1448;
    D.Invoke(D.Target(5),49);
    Exit;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.ForwardWords(v1,v6,7);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := 14;
    v10 := D.Words[D.Global(10)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(10);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(4);
    PC := 1478;
    D.Invoke(D.Target(5),9);
    Exit;
  B1478:
    begin D.Step(1531); goto B1531 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 1486;
    D.Enter(4,D.Frame^);
    Exit;
  B1486:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(30);
    D.ResultWord(v4);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1496;
    D.Invoke(D.Target(5),9);
    Exit;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1501;
    D.Invoke(D.Target(5),49);
    Exit;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.ForwardWords(v1,v6,7);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := 11;
    v10 := D.Words[D.Global(10)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(10);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(4);
    PC := 1531;
    D.Invoke(D.Target(5),9);
    Exit;
  B1531:
    v1 := D.ExternalWord(D.Target(1),12);
    if v1=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 25);
    if v4=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(6)];
    v3 := D.ExternalWord(D.Target(3),9);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(3),10);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v5)*7);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1568;
    D.Invoke(D.Target(5),9);
    Exit;
  B1568:
    D.ReturnFrame();
    Exit;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 22);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1587); goto B1587 end end else begin D.Step(1579); goto B1579 end;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 17);
    D.ResultWord(v4);
    begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1589); goto B1589 end;
  B1589:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(3),9);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(3),10);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v5)*7);
    D.ForwardWords(v2,v7,7);
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(14);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 1615;
    D.Invoke(D.Target(5),9);
    Exit;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1620;
    D.Invoke(D.Target(3),20);
    Exit;
  B1620:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1627;
    D.Invoke(D.Target(5),9);
    Exit;
  B1627:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1636;
    D.Invoke(D.Target(3),20);
    Exit;
  B1636:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1643;
    D.Invoke(D.Target(5),9);
    Exit;
  B1643:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1644, B1653, B1659, B1661, B1667, B1673, B1675, B1679, B1685, B1687;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1644: goto B1644;
      1653: goto B1653;
      1659: goto B1659;
      1661: goto B1661;
      1667: goto B1667;
      1673: goto B1673;
      1675: goto B1675;
      1679: goto B1679;
      1685: goto B1685;
      1687: goto B1687;
    else D.Trap('invalid continuation') end;
  B1644:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1661); goto B1661 end else begin D.Step(1653); goto B1653 end;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1661); goto B1661 end else begin D.Step(1659); goto B1659 end;
  B1659:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1673); goto B1673 end;
  B1673:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1679); goto B1679 end;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1685); goto B1685 end;
  B1685:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1687:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1689, B1726, B1742, B1748, B1754, B1757, B1763, B1766, B1769, B1771, B1778, B1782, B1785, B1787, B1794, B1798, B1801, B1803, B1810, B1814, B1824, B1833, B1840, B1842, B1849, B1858, B1865, B1867, B1874, B1881, B1887;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1689: goto B1689;
      1726: goto B1726;
      1742: goto B1742;
      1748: goto B1748;
      1754: goto B1754;
      1757: goto B1757;
      1763: goto B1763;
      1766: goto B1766;
      1769: goto B1769;
      1771: goto B1771;
      1778: goto B1778;
      1782: goto B1782;
      1785: goto B1785;
      1787: goto B1787;
      1794: goto B1794;
      1798: goto B1798;
      1801: goto B1801;
      1803: goto B1803;
      1810: goto B1810;
      1814: goto B1814;
      1824: goto B1824;
      1833: goto B1833;
      1840: goto B1840;
      1842: goto B1842;
      1849: goto B1849;
      1858: goto B1858;
      1865: goto B1865;
      1867: goto B1867;
      1874: goto B1874;
      1881: goto B1881;
      1887: goto B1887;
    else D.Trap('invalid continuation') end;
  B1689:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 6+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := 6+1;
    v9 := D.Reserve(v8);
    D.Words[D.Check(D.Frame^+5)] := v9;
    D.CopyWords(v9,v7,v8);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := 6+1;
    v12 := D.Reserve(v11);
    D.Words[D.Check(D.Frame^+4)] := v12;
    D.CopyWords(v12,v10,v11);
    D.Words[D.Check(D.Frame^+7)] := 255;
    v13 := D.ExternalWord(D.Target(3),30);
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := D.ExternalWord(D.Target(3),30);
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v16) - (1));
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := Ord(v14 <= v17);
    if v18=0 then begin D.Step(1742); goto B1742 end else begin D.Step(1726); goto B1726 end;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (7);
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v1 xor (v4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (7);
    D.ResultWord(v2);
    PC := 1748;
    D.Invoke(D.Target(5),13);
    Exit;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1754); goto B1754 end;
  B1754:
    D.Trap('TRAP 72');
    Exit;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1763); goto B1763 end;
  B1763:
    D.Trap('TRAP 72');
    Exit;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1769;
    D.Enter(13,D.Frame^);
    Exit;
  B1769:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1771); goto B1771 end;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1778;
    D.Invoke(D.Target(5),9);
    Exit;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1785;
    D.Enter(13,D.Frame^);
    Exit;
  B1785:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1798); goto B1798 end else begin D.Step(1787); goto B1787 end;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1794;
    D.Invoke(D.Target(5),9);
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(1798); goto B1798 end;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1801;
    D.Enter(13,D.Frame^);
    Exit;
  B1801:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1814); goto B1814 end else begin D.Step(1803); goto B1803 end;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1810;
    D.Invoke(D.Target(5),9);
    Exit;
  B1810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(10)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(1814); goto B1814 end;
  B1814:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1824;
    D.Invoke(D.Target(5),9);
    Exit;
  B1824:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(1842); goto B1842 end else begin D.Step(1833); goto B1833 end;
  B1833:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1840;
    D.Invoke(D.Target(5),9);
    Exit;
  B1840:
    begin D.Step(1849); goto B1849 end;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1849;
    D.Invoke(D.Target(5),9);
    Exit;
  B1849:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(1867); goto B1867 end else begin D.Step(1858); goto B1858 end;
  B1858:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1865;
    D.Invoke(D.Target(5),9);
    Exit;
  B1865:
    begin D.Step(1874); goto B1874 end;
  B1867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1874;
    D.Invoke(D.Target(5),9);
    Exit;
  B1874:
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1881;
    D.Invoke(D.Target(5),29);
    Exit;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (7);
    D.ResultWord(v2);
    PC := 1887;
    D.Invoke(D.Target(5),12);
    Exit;
  B1887:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1888, B1898, B1899, B1905, B1912, B1913, B1919, B1926, B1927, B1933, B1942, B1943, B1949, B1958, B1959, B1966;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1888: goto B1888;
      1898: goto B1898;
      1899: goto B1899;
      1905: goto B1905;
      1912: goto B1912;
      1913: goto B1913;
      1919: goto B1919;
      1926: goto B1926;
      1927: goto B1927;
      1933: goto B1933;
      1942: goto B1942;
      1943: goto B1943;
      1949: goto B1949;
      1958: goto B1958;
      1959: goto B1959;
      1966: goto B1966;
    else D.Trap('invalid continuation') end;
  B1888:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(1899); goto B1899 end else begin D.Step(1898); goto B1898 end;
  B1898:
    D.ReturnFrame();
    Exit;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(22) shr (v1 and 31)));
    if v2=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1912;
    D.Invoke(D.Target(5),9);
    Exit;
  B1912:
    D.ReturnFrame();
    Exit;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 16);
    if v2=0 then begin D.Step(1927); goto B1927 end else begin D.Step(1919); goto B1919 end;
  B1919:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1926;
    D.Enter(12,D.Frame^);
    Exit;
  B1926:
    D.ReturnFrame();
    Exit;
  B1927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (3);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1933); goto B1933 end;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 1942;
    D.Invoke(D.Target(5),27);
    Exit;
  B1942:
    D.ReturnFrame();
    Exit;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1949); goto B1949 end;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 1958;
    D.Invoke(D.Target(5),27);
    Exit;
  B1958:
    D.ReturnFrame();
    Exit;
  B1959:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 1966;
    D.Invoke(D.Target(5),27);
    Exit;
  B1966:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1967, B1979, B1983, B1987, B1995, B2023, B2026, B2036, B2040, B2050;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1967: goto B1967;
      1979: goto B1979;
      1983: goto B1983;
      1987: goto B1987;
      1995: goto B1995;
      2023: goto B2023;
      2026: goto B2026;
      2036: goto B2036;
      2040: goto B2040;
      2050: goto B2050;
    else D.Trap('invalid continuation') end;
  B1967:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    PC := 1979;
    D.Invoke(D.Target(2),3);
    Exit;
  B1979:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 1983;
    D.Invoke(D.Target(2),3);
    Exit;
  B1983:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 1987;
    D.Invoke(D.Target(2),3);
    Exit;
  B1987:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1995;
    D.Invoke(D.Target(5),9);
    Exit;
  B1995:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.ExternalWord(D.Target(2),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+3)] := 12;
    v3 := D.ExternalWord(D.Target(2),3);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.ExternalWord(D.Target(2),3);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    PC := 2023;
    D.Invoke(D.Target(2),5);
    Exit;
  B2023:
    D.ResultWord(74);
    PC := 2026;
    D.Enter(7,D.Frame^);
    Exit;
  B2026:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    PC := 2036;
    D.Invoke(D.Target(2),5);
    Exit;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2040;
    D.Enter(12,D.Frame^);
    Exit;
  B2040:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    PC := 2050;
    D.Invoke(D.Target(2),5);
    Exit;
  B2050:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2051, B2070, B2079, B2085, B2091, B2100, B2103, B2108, B2114, B2136, B2143, B2149, B2153, B2155, B2161, B2180, B2189, B2192, B2194, B2200, B2218, B2219, B2225, B2231, B2289, B2290, B2296, B2302, B2310, B2313, B2335, B2337, B2344, B2348, B2351, B2359, B2364, B2394, B2401, B2418, B2419, B2425, B2431, B2434, B2442, B2447, B2477, B2484, B2501;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      2051: goto B2051;
      2070: goto B2070;
      2079: goto B2079;
      2085: goto B2085;
      2091: goto B2091;
      2100: goto B2100;
      2103: goto B2103;
      2108: goto B2108;
      2114: goto B2114;
      2136: goto B2136;
      2143: goto B2143;
      2149: goto B2149;
      2153: goto B2153;
      2155: goto B2155;
      2161: goto B2161;
      2180: goto B2180;
      2189: goto B2189;
      2192: goto B2192;
      2194: goto B2194;
      2200: goto B2200;
      2218: goto B2218;
      2219: goto B2219;
      2225: goto B2225;
      2231: goto B2231;
      2289: goto B2289;
      2290: goto B2290;
      2296: goto B2296;
      2302: goto B2302;
      2310: goto B2310;
      2313: goto B2313;
      2335: goto B2335;
      2337: goto B2337;
      2344: goto B2344;
      2348: goto B2348;
      2351: goto B2351;
      2359: goto B2359;
      2364: goto B2364;
      2394: goto B2394;
      2401: goto B2401;
      2418: goto B2418;
      2419: goto B2419;
      2425: goto B2425;
      2431: goto B2431;
      2434: goto B2434;
      2442: goto B2442;
      2447: goto B2447;
      2477: goto B2477;
      2484: goto B2484;
      2501: goto B2501;
    else D.Trap('invalid continuation') end;
  B2051:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2070;
    D.Invoke(D.Target(3),33);
    Exit;
  B2070:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2079;
    D.Invoke(D.Target(3),34);
    Exit;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2290); goto B2290 end else begin D.Step(2085); goto B2085 end;
  B2085:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2290); goto B2290 end else begin D.Step(2091); goto B2091 end;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(2103); goto B2103 end else begin D.Step(2100); goto B2100 end;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2103); goto B2103 end;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2136); goto B2136 end else begin D.Step(2108); goto B2108 end;
  B2108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2114;
    D.Invoke(D.Target(3),1);
    Exit;
  B2114:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.ExternalWord(D.Target(3),9);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.ExternalWord(D.Target(3),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v5)+Int64(v7)*7);
    v10 := D.Words[D.Global(6)];
    D.ForwardWords(v9,v10,7);
    D.ReturnFrame();
    Exit;
  B2136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2143;
    D.Invoke(D.Target(2),10);
    Exit;
  B2143:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2153); goto B2153 end end else begin D.Step(2149); goto B2149 end;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 15);
    D.ResultWord(v3);
    begin D.Step(2153); goto B2153 end;
  B2153:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2180); goto B2180 end else begin D.Step(2155); goto B2155 end;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2161;
    D.Invoke(D.Target(3),1);
    Exit;
  B2161:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(3),9);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(3),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v8,v9,7);
    D.ReturnFrame();
    Exit;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 16777216);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2192); goto B2192 end end else begin D.Step(2189); goto B2189 end;
  B2189:
    v1 := D.ExternalWord(D.Target(3),28);
    D.ResultWord(v1);
    begin D.Step(2192); goto B2192 end;
  B2192:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2219); goto B2219 end else begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2200;
    D.Enter(4,D.Frame^);
    Exit;
  B2200:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(3),9);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.ExternalWord(D.Target(3),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v5)+Int64(v7)*7);
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2218;
    D.Enter(14,D.Frame^);
    Exit;
  B2218:
    D.ReturnFrame();
    Exit;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 2225;
    D.Enter(4,D.Frame^);
    Exit;
  B2225:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ResultWord(1);
    PC := 2231;
    D.Invoke(D.Target(3),5);
    Exit;
  B2231:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(3),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(3),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.ExternalWord(D.Target(3),9);
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(3),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Check(Int64(v7)+Int64(v9)*7);
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Check(Int64(v6)+0)] := v12;
    v13 := D.ExternalWord(D.Target(3),3);
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.ExternalWord(D.Target(3),4);
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := LongInt(Int64(v14) + (v14));
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v17)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.ExternalWord(D.Target(3),9);
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(D.Frame^+4)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := D.ExternalWord(D.Target(3),10);
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := D.Check(Int64(v20)+Int64(v22)*7);
    v25 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v19);
    D.ResultWord(v24);
    D.ResultWord(v25);
    PC := 2289;
    D.Enter(14,D.Frame^);
    Exit;
  B2289:
    D.ReturnFrame();
    Exit;
  B2290:
    v1 := D.ExternalWord(D.Target(3),28);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2419); goto B2419 end else begin D.Step(2296); goto B2296 end;
  B2296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 2302;
    D.Enter(4,D.Frame^);
    Exit;
  B2302:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 7);
    if v6=0 then begin D.Step(2337); goto B2337 end else begin D.Step(2310); goto B2310 end;
  B2310:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 2313;
    D.Enter(4,D.Frame^);
    Exit;
  B2313:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.ExternalWord(D.Target(3),9);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v4)*7);
    D.ForwardWords(v2,v6,7);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Global(5)];
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 2335;
    D.Invoke(D.Target(5),9);
    Exit;
  B2335:
    begin D.Step(2344); goto B2344 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2344;
    D.Invoke(D.Target(5),9);
    Exit;
  B2344:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2348); goto B2348 end;
  B2348:
    D.Trap('TRAP 72');
    Exit;
  B2351:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(30);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2359;
    D.Invoke(D.Target(5),9);
    Exit;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2364;
    D.Invoke(D.Target(5),49);
    Exit;
  B2364:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.ForwardWords(v1,v6,7);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+0)] := 14;
    v10 := D.Words[D.Global(10)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(10);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(4);
    PC := 2394;
    D.Invoke(D.Target(5),9);
    Exit;
  B2394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2401;
    D.Invoke(D.Target(2),10);
    Exit;
  B2401:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2418;
    D.Enter(15,D.Frame^);
    Exit;
  B2418:
    D.ReturnFrame();
    Exit;
  B2419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 2425;
    D.Enter(4,D.Frame^);
    Exit;
  B2425:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(2434); goto B2434 end else begin D.Step(2431); goto B2431 end;
  B2431:
    D.Trap('TRAP 72');
    Exit;
  B2434:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(30);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2442;
    D.Invoke(D.Target(5),9);
    Exit;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2447;
    D.Invoke(D.Target(5),49);
    Exit;
  B2447:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.ForwardWords(v1,v6,7);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+0)] := 11;
    v10 := D.Words[D.Global(10)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(10);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(4);
    PC := 2477;
    D.Invoke(D.Target(5),9);
    Exit;
  B2477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2484;
    D.Invoke(D.Target(2),10);
    Exit;
  B2484:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2501;
    D.Enter(15,D.Frame^);
    Exit;
  B2501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2502, B2524, B2530, B2534, B2536, B2548, B2564, B2584, B2594, B2600, B2620, B2632, B2634, B2693, B2707, B2709, B2719, B2725, B2741, B2743, B2755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      2502: goto B2502;
      2524: goto B2524;
      2530: goto B2530;
      2534: goto B2534;
      2536: goto B2536;
      2548: goto B2548;
      2564: goto B2564;
      2584: goto B2584;
      2594: goto B2594;
      2600: goto B2600;
      2620: goto B2620;
      2632: goto B2632;
      2634: goto B2634;
      2693: goto B2693;
      2707: goto B2707;
      2709: goto B2709;
      2719: goto B2719;
      2725: goto B2725;
      2741: goto B2741;
      2743: goto B2743;
      2755: goto B2755;
    else D.Trap('invalid continuation') end;
  B2502:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(3),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(3),18);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.ExternalWord(D.Target(3),28);
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2534); goto B2534 end end else begin D.Step(2524); goto B2524 end;
  B2524:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2634); goto B2634 end else begin D.Step(2530); goto B2530 end;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    D.ResultWord(v3);
    begin D.Step(2534); goto B2534 end;
  B2534:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2634); goto B2634 end else begin D.Step(2536); goto B2536 end;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(2) * (v2));
    v4 := LongInt(Int64(v3) + (3));
    v5 := SarLongInt(v4,2 and 31);
    D.ResultWord(v5);
    PC := 2548;
    D.Invoke(D.Target(3),4);
    Exit;
  B2548:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+12)] := v3;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10 = 7);
    if v11=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2564); goto B2564 end;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.ExternalWord(D.Target(3),6);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v9);
    D.BitTransfer(False);
    begin D.Step(2594); goto B2594 end;
  B2584:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 14;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2594;
    D.Invoke(D.Target(5),9);
    Exit;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2620); goto B2620 end else begin D.Step(2600); goto B2600 end;
  B2600:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+7)] := 15;
    v2 := D.ExternalWord(D.Target(3),6);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v9);
    D.BitTransfer(False);
    begin D.Step(2755); goto B2755 end;
  B2620:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+7)] := 14;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2632;
    D.Invoke(D.Target(5),9);
    Exit;
  B2632:
    begin D.Step(2755); goto B2755 end;
  B2634:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(3),28);
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.ExternalWord(D.Target(3),28);
    D.Words[D.Check(Int64(v3)+13)] := v4;
    v5 := D.ExternalWord(D.Target(3),11);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.ExternalWord(D.Target(3),29);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.ExternalWord(D.Target(3),12);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (2 and 31));
    v11 := LongInt(Int64(v5) + (v10));
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := LongInt(Int64(v11) + (3));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(2) * (v13));
    v15 := LongInt(Int64(v14) + (3));
    v16 := SarLongInt(v15,2 and 31);
    v17 := LongInt(Cardinal(v16) shl (2 and 31));
    Inc(D.Words[D.Check(v12)],v17);
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := -(v20);
    D.Words[D.Check(Int64(v18)+12)] := v21;
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Words[D.Check(Int64(v22)+12)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := LongInt(Int64(v23) + (v24));
    D.Words[D.Check(Int64(v22)+5)] := v25;
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := Ord(v27 = 7);
    if v28=0 then begin D.Step(2709); goto B2709 end else begin D.Step(2693); goto B2693 end;
  B2693:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2707;
    D.Invoke(D.Target(5),9);
    Exit;
  B2707:
    begin D.Step(2719); goto B2719 end;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2719;
    D.Invoke(D.Target(5),9);
    Exit;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2743); goto B2743 end else begin D.Step(2725); goto B2725 end;
  B2725:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+7)] := 12;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2741;
    D.Invoke(D.Target(5),9);
    Exit;
  B2741:
    begin D.Step(2755); goto B2755 end;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+7)] := 11;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2755;
    D.Invoke(D.Target(5),9);
    Exit;
  B2755:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+15)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2762, B2780, B2799, B2808, B2817, B2836, B2845, B2854, B2873, B2882, B2888, B2897, B2904, B2910, B2917, B2924, B2930, B2936, B2943, B2945, B2946, B2956;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2762: goto B2762;
      2780: goto B2780;
      2799: goto B2799;
      2808: goto B2808;
      2817: goto B2817;
      2836: goto B2836;
      2845: goto B2845;
      2854: goto B2854;
      2873: goto B2873;
      2882: goto B2882;
      2888: goto B2888;
      2897: goto B2897;
      2904: goto B2904;
      2910: goto B2910;
      2917: goto B2917;
      2924: goto B2924;
      2930: goto B2930;
      2936: goto B2936;
      2943: goto B2943;
      2945: goto B2945;
      2946: goto B2946;
      2956: goto B2956;
    else D.Trap('invalid continuation') end;
  B2762:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 = 11);
    if v7=0 then begin D.Step(2808); goto B2808 end else begin D.Step(2780); goto B2780 end;
  B2780:
    v1 := D.ExternalWord(D.Target(3),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (4 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+14)];
    if v8=0 then begin D.Step(2808); goto B2808 end else begin D.Step(2799); goto B2799 end;
  B2799:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.ReturnFrame();
    Exit;
  B2808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(2845); goto B2845 end else begin D.Step(2817); goto B2817 end;
  B2817:
    v1 := D.ExternalWord(D.Target(3),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (4 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+14)];
    if v8=0 then begin D.Step(2845); goto B2845 end else begin D.Step(2836); goto B2836 end;
  B2836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.ReturnFrame();
    Exit;
  B2845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(2882); goto B2882 end else begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.ExternalWord(D.Target(3),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (4 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+14)];
    if v8=0 then begin D.Step(2882); goto B2882 end else begin D.Step(2873); goto B2873 end;
  B2873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.ReturnFrame();
    Exit;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2888;
    D.Invoke(D.Target(3),6);
    Exit;
  B2888:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2897;
    D.Invoke(D.Target(3),26);
    Exit;
  B2897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2904;
    D.Invoke(D.Target(3),27);
    Exit;
  B2904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2910;
    D.Invoke(D.Target(3),14);
    Exit;
  B2910:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 2917;
    D.Invoke(D.Target(2),7);
    Exit;
  B2917:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2924;
    D.Invoke(D.Target(3),18);
    Exit;
  B2924:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2930;
    D.Invoke(D.Target(3),18);
    Exit;
  B2930:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2936;
    D.Invoke(D.Target(3),16);
    Exit;
  B2936:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2943;
    D.Invoke(D.Target(3),16);
    Exit;
  B2943:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2946); goto B2946 end end else begin D.Step(2945); goto B2945 end;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(2946); goto B2946 end;
  B2946:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 2956;
    D.Enter(17,D.Frame^);
    Exit;
  B2956:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2957, B2971, B2974, B2980, B3020, B3026, B3036;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2957: goto B2957;
      2971: goto B2971;
      2974: goto B2974;
      2980: goto B2980;
      3020: goto B3020;
      3026: goto B3026;
      3036: goto B3036;
    else D.Trap('invalid continuation') end;
  B2957:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 6);
    if v6=0 then begin D.Step(2974); goto B2974 end else begin D.Step(2971); goto B2971 end;
  B2971:
    D.Trap('TRAP 72');
    Exit;
  B2974:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2980;
    D.Invoke(D.Target(3),1);
    Exit;
  B2980:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(3),9);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(3),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    D.Words[D.Check(Int64(v8)+0)] := 8;
    v9 := D.ExternalWord(D.Target(3),9);
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.ExternalWord(D.Target(3),10);
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v9)+Int64(v11)*7);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 3020;
    D.Invoke(D.Target(3),31);
    Exit;
  B3020:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(3036); goto B3036 end else begin D.Step(3026); goto B3026 end;
  B3026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+18;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(36);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3036;
    D.Enter(2,D.Frame^);
    Exit;
  B3036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Inc(D.Words[D.Check(v1)],v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3041, B3045, B3050, B3057, B3062, B3064, B3072, B3077, B3079, B3081, B3087;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3041: goto B3041;
      3045: goto B3045;
      3050: goto B3050;
      3057: goto B3057;
      3062: goto B3062;
      3064: goto B3064;
      3072: goto B3072;
      3077: goto B3077;
      3079: goto B3079;
      3081: goto B3081;
      3087: goto B3087;
    else D.Trap('invalid continuation') end;
  B3041:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3045); goto B3045 end;
  B3045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3087); goto B3087 end else begin D.Step(3050); goto B3050 end;
  B3050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(3064); goto B3064 end else begin D.Step(3057); goto B3057 end;
  B3057:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3062;
    D.Enter(20,v3);
    Exit;
  B3062:
    begin D.Step(3081); goto B3081 end;
  B3064:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(3079); goto B3079 end else begin D.Step(3072); goto B3072 end;
  B3072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3077;
    D.Enter(21,v3);
    Exit;
  B3077:
    begin D.Step(3081); goto B3081 end;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3081;
    D.Enter(5,D.Frame^);
    Exit;
  B3081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3045); goto B3045 end;
  B3087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3088, B3103, B3110, B3120, B3125, B3133, B3140, B3142, B3144, B3150, B3153, B3162, B3169, B3175, B3178;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3088: goto B3088;
      3103: goto B3103;
      3110: goto B3110;
      3120: goto B3120;
      3125: goto B3125;
      3133: goto B3133;
      3140: goto B3140;
      3142: goto B3142;
      3144: goto B3144;
      3150: goto B3150;
      3153: goto B3153;
      3162: goto B3162;
      3169: goto B3169;
      3175: goto B3175;
      3178: goto B3178;
    else D.Trap('invalid continuation') end;
  B3088:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(3110); goto B3110 end else begin D.Step(3103); goto B3103 end;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3110;
    D.Enter(20,v4);
    Exit;
  B3110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3120); goto B3120 end;
  B3120:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3162); goto B3162 end else begin D.Step(3125); goto B3125 end;
  B3125:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(3142); goto B3142 end else begin D.Step(3133); goto B3133 end;
  B3133:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3140;
    D.Enter(22,v4);
    Exit;
  B3140:
    begin D.Step(3144); goto B3144 end;
  B3142:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3144;
    D.Enter(5,D.Frame^);
    Exit;
  B3144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3153); goto B3153 end else begin D.Step(3150); goto B3150 end;
  B3150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3153); goto B3153 end;
  B3153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(3120); goto B3120 end;
  B3162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3169;
    D.Enter(22,v4);
    Exit;
  B3169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3178); goto B3178 end else begin D.Step(3175); goto B3175 end;
  B3175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(3178); goto B3178 end;
  B3178:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B3179, B3191;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3179: goto B3179;
      3191: goto B3191;
    else D.Trap('invalid continuation') end;
  B3179:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3191;
    D.Enter(22,D.Frame^);
    Exit;
  B3191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3192, B3213, B3218, B3225, B3231, B3237, B3239, B3244, B3250, B3258, B3264, B3272, B3280, B3288, B3294, B3298, B3300, B3336, B3339, B3356, B3360, B3367, B3371, B3377, B3383, B3400, B3415, B3433, B3450, B3465, B3469, B3494;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3192: goto B3192;
      3213: goto B3213;
      3218: goto B3218;
      3225: goto B3225;
      3231: goto B3231;
      3237: goto B3237;
      3239: goto B3239;
      3244: goto B3244;
      3250: goto B3250;
      3258: goto B3258;
      3264: goto B3264;
      3272: goto B3272;
      3280: goto B3280;
      3288: goto B3288;
      3294: goto B3294;
      3298: goto B3298;
      3300: goto B3300;
      3336: goto B3336;
      3339: goto B3339;
      3356: goto B3356;
      3360: goto B3360;
      3367: goto B3367;
      3371: goto B3371;
      3377: goto B3377;
      3383: goto B3383;
      3400: goto B3400;
      3415: goto B3415;
      3433: goto B3433;
      3450: goto B3450;
      3465: goto B3465;
      3469: goto B3469;
      3494: goto B3494;
    else D.Trap('invalid continuation') end;
  B3192:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(3213); goto B3213 end;
  B3213:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3237); goto B3237 end else begin D.Step(3218); goto B3218 end;
  B3218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(3231); goto B3231 end else begin D.Step(3225); goto B3225 end;
  B3225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(3231); goto B3231 end;
  B3231:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3213); goto B3213 end;
  B3237:
    D.Words[D.Check(D.Frame^+8)] := 12;
    begin D.Step(3239); goto B3239 end;
  B3239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3494); goto B3494 end else begin D.Step(3244); goto B3244 end;
  B3244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3250;
    D.Invoke(D.Target(3),1);
    Exit;
  B3250:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3258); goto B3258 end;
  B3258:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3294); goto B3294 end else begin D.Step(3264); goto B3264 end;
  B3264:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(3280); goto B3280 end else begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(3258); goto B3258 end;
  B3280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(3294); goto B3294 end else begin D.Step(3288); goto B3288 end;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3258); goto B3258 end;
  B3294:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3298;
    D.Invoke(D.Target(3),11);
    Exit;
  B3298:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3336); goto B3336 end else begin D.Step(3300); goto B3300 end;
  B3300:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(Int64(v5)+0)] := 11;
    v6 := D.ExternalWord(D.Target(3),9);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.ExternalWord(D.Target(3),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v6)+Int64(v8)*7);
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+5)] := v11;
    v12 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v12)],12);
    begin D.Step(3469); goto B3469 end;
  B3336:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(3356); goto B3356 end else begin D.Step(3339); goto B3339 end;
  B3339:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(Int64(v5)+0)] := 4;
    begin D.Step(3415); goto B3415 end;
  B3356:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 3360;
    D.Invoke(D.Target(3),24);
    Exit;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3367;
    D.Invoke(D.Target(3),33);
    Exit;
  B3367:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 3371;
    D.Invoke(D.Target(3),25);
    Exit;
  B3371:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3400); goto B3400 end else begin D.Step(3377); goto B3377 end;
  B3377:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(3400); goto B3400 end else begin D.Step(3383); goto B3383 end;
  B3383:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(Int64(v5)+0)] := 11;
    begin D.Step(3415); goto B3415 end;
  B3400:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(Int64(v5)+0)] := 4;
    begin D.Step(3415); goto B3415 end;
  B3415:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 = 11);
    if v7=0 then begin D.Step(3450); goto B3450 end else begin D.Step(3433); goto B3433 end;
  B3433:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+5)] := v6;
    begin D.Step(3465); goto B3465 end;
  B3450:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    begin D.Step(3465); goto B3465 end;
  B3465:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(3469); goto B3469 end;
  B3469:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.ExternalWord(D.Target(3),28);
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(D.Frame^+5)] := v9;
    begin D.Step(3239); goto B3239 end;
  B3494:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3495, B3505, B3509, B3511, B3512, B3519, B3526, B3534, B3541, B3548, B3554, B3561, B3568, B3577, B3585, B3592, B3598, B3606, B3613;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3495: goto B3495;
      3505: goto B3505;
      3509: goto B3509;
      3511: goto B3511;
      3512: goto B3512;
      3519: goto B3519;
      3526: goto B3526;
      3534: goto B3534;
      3541: goto B3541;
      3548: goto B3548;
      3554: goto B3554;
      3561: goto B3561;
      3568: goto B3568;
      3577: goto B3577;
      3585: goto B3585;
      3592: goto B3592;
      3598: goto B3598;
      3606: goto B3606;
      3613: goto B3613;
    else D.Trap('invalid continuation') end;
  B3495:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 7);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3509); goto B3509 end end else begin D.Step(3505); goto B3505 end;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    D.ResultWord(v3);
    begin D.Step(3509); goto B3509 end;
  B3509:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3512); goto B3512 end else begin D.Step(3511); goto B3511 end;
  B3511:
    D.ReturnFrame();
    Exit;
  B3512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(3526); goto B3526 end else begin D.Step(3519); goto B3519 end;
  B3519:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B3526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(128);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3548); goto B3548 end else begin D.Step(3534); goto B3534 end;
  B3534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 127);
    if v3=0 then begin D.Step(3548); goto B3548 end else begin D.Step(3541); goto B3541 end;
  B3541:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B3548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3568); goto B3568 end else begin D.Step(3554); goto B3554 end;
  B3554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 255);
    if v3=0 then begin D.Step(3568); goto B3568 end else begin D.Step(3561); goto B3561 end;
  B3561:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B3568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(32768);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3592); goto B3592 end else begin D.Step(3577); goto B3577 end;
  B3577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 32767);
    if v3=0 then begin D.Step(3592); goto B3592 end else begin D.Step(3585); goto B3585 end;
  B3585:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 2;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B3592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3613); goto B3613 end else begin D.Step(3598); goto B3598 end;
  B3598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 65535);
    if v3=0 then begin D.Step(3613); goto B3613 end else begin D.Step(3606); goto B3606 end;
  B3606:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 2;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B3613:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 4;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3620, B3635, B3643, B3650, B3658, B3665, B3671, B3678, B3680, B3681, B3685, B3692, B3696, B3705;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3620: goto B3620;
      3635: goto B3635;
      3643: goto B3643;
      3650: goto B3650;
      3658: goto B3658;
      3665: goto B3665;
      3671: goto B3671;
      3678: goto B3678;
      3680: goto B3680;
      3681: goto B3681;
      3685: goto B3685;
      3692: goto B3692;
      3696: goto B3696;
      3705: goto B3705;
    else D.Trap('invalid continuation') end;
  B3620:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.SaveValues();
    PC := 3635;
    D.Invoke(D.Target(3),6);
    Exit;
  B3635:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 3643;
    D.Invoke(D.Target(3),14);
    Exit;
  B3643:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3650;
    D.Invoke(D.Target(2),7);
    Exit;
  B3650:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3658;
    D.Invoke(D.Target(2),10);
    Exit;
  B3658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3665;
    D.Invoke(D.Target(2),10);
    Exit;
  B3665:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3671;
    D.Invoke(D.Target(3),16);
    Exit;
  B3671:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3678;
    D.Invoke(D.Target(3),16);
    Exit;
  B3678:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3681); goto B3681 end end else begin D.Step(3680); goto B3680 end;
  B3680:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(3681); goto B3681 end;
  B3681:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(3696); goto B3696 end else begin D.Step(3685); goto B3685 end;
  B3685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(3696); goto B3696 end else begin D.Step(3692); goto B3692 end;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3696;
    D.Enter(25,D.Frame^);
    Exit;
  B3696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3705;
    D.Enter(17,D.Frame^);
    Exit;
  B3705:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3706, B3723, B3734, B3741, B3748, B3755, B3762, B3771, B3780, B3786, B3793, B3795, B3810, B3816, B3819, B3828, B3834, B3837, B3846, B3853, B3864, B3872, B3879, B3883, B3892, B3900, B3904, B3906, B3933;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      3706: goto B3706;
      3723: goto B3723;
      3734: goto B3734;
      3741: goto B3741;
      3748: goto B3748;
      3755: goto B3755;
      3762: goto B3762;
      3771: goto B3771;
      3780: goto B3780;
      3786: goto B3786;
      3793: goto B3793;
      3795: goto B3795;
      3810: goto B3810;
      3816: goto B3816;
      3819: goto B3819;
      3828: goto B3828;
      3834: goto B3834;
      3837: goto B3837;
      3846: goto B3846;
      3853: goto B3853;
      3864: goto B3864;
      3872: goto B3872;
      3879: goto B3879;
      3883: goto B3883;
      3892: goto B3892;
      3900: goto B3900;
      3904: goto B3904;
      3906: goto B3906;
      3933: goto B3933;
    else D.Trap('invalid continuation') end;
  B3706:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.SaveValues();
    PC := 3723;
    D.Invoke(D.Target(3),6);
    Exit;
  B3723:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(3795); goto B3795 end else begin D.Step(3734); goto B3734 end;
  B3734:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3795); goto B3795 end else begin D.Step(3741); goto B3741 end;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3795); goto B3795 end else begin D.Step(3748); goto B3748 end;
  B3748:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3755;
    D.Invoke(D.Target(2),10);
    Exit;
  B3755:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3786); goto B3786 end else begin D.Step(3762); goto B3762 end;
  B3762:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 7);
    if v4=0 then begin D.Step(3786); goto B3786 end else begin D.Step(3771); goto B3771 end;
  B3771:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3786); goto B3786 end else begin D.Step(3780); goto B3780 end;
  B3780:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3755); goto B3755 end;
  B3786:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3793;
    D.Invoke(D.Target(2),10);
    Exit;
  B3793:
    begin D.Step(3810); goto B3810 end;
  B3795:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(6)];
    D.ForwardWords(v3,v4,7);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+4)] := v7;
    begin D.Step(3810); goto B3810 end;
  B3810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 3816;
    D.Invoke(D.Target(3),16);
    Exit;
  B3816:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3828); goto B3828 end else begin D.Step(3819); goto B3819 end;
  B3819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3828;
    D.Enter(2,D.Frame^);
    Exit;
  B3828:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 3834;
    D.Invoke(D.Target(3),16);
    Exit;
  B3834:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3846); goto B3846 end else begin D.Step(3837); goto B3837 end;
  B3837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3846;
    D.Enter(2,D.Frame^);
    Exit;
  B3846:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(3864); goto B3864 end else begin D.Step(3853); goto B3853 end;
  B3853:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    begin D.Step(3906); goto B3906 end;
  B3864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(128);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3883); goto B3883 end else begin D.Step(3872); goto B3872 end;
  B3872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 127);
    if v3=0 then begin D.Step(3883); goto B3883 end else begin D.Step(3879); goto B3879 end;
  B3879:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(3906); goto B3906 end;
  B3883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(32768);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3892); goto B3892 end;
  B3892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 32767);
    if v3=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3900); goto B3900 end;
  B3900:
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(3906); goto B3906 end;
  B3904:
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(3906); goto B3906 end;
  B3906:
    v1 := D.ExternalWord(D.Target(3),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(2) * (v7));
    v9 := LongInt(Int64(v8) + (3));
    v10 := SarLongInt(v9,2 and 31);
    D.ResultWord(v10);
    PC := 3933;
    D.Invoke(D.Target(3),4);
    Exit;
  B3933:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+12)] := v3;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+0)] := 15;
    v10 := D.ExternalWord(D.Target(3),6);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v14) + (4));
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Cardinal(v16) shl (3 and 31));
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v17);
    D.BitTransfer(False);
    v18 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v18)+7)] := 15;
    v19 := D.ExternalWord(D.Target(3),6);
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+12)];
    v22 := LongInt(Cardinal(v21) shl (3 and 31));
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := LongInt(Int64(v23) + (4));
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := LongInt(Cardinal(v25) shl (3 and 31));
    D.ResultWord(v19);
    D.ResultWord(v22);
    D.ResultWord(v24);
    D.ResultWord(0);
    D.ResultWord(v26);
    D.BitTransfer(False);
    v27 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v27)+14)] := 1;
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v28)+15)] := v29;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3986, B4002, B4011, B4012, B4021, B4040, B4049, B4058, B4077, B4086, B4095, B4114, B4123, B4129, B4138, B4145, B4151, B4158, B4165, B4171, B4177, B4184, B4194;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3986: goto B3986;
      4002: goto B4002;
      4011: goto B4011;
      4012: goto B4012;
      4021: goto B4021;
      4040: goto B4040;
      4049: goto B4049;
      4058: goto B4058;
      4077: goto B4077;
      4086: goto B4086;
      4095: goto B4095;
      4114: goto B4114;
      4123: goto B4123;
      4129: goto B4129;
      4138: goto B4138;
      4145: goto B4145;
      4151: goto B4151;
      4158: goto B4158;
      4165: goto B4165;
      4171: goto B4171;
      4177: goto B4177;
      4184: goto B4184;
      4194: goto B4194;
    else D.Trap('invalid continuation') end;
  B3986:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(4012); goto B4012 end else begin D.Step(4002); goto B4002 end;
  B4002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4011;
    D.Enter(2,D.Frame^);
    Exit;
  B4011:
    D.ReturnFrame();
    Exit;
  B4012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 11);
    if v4=0 then begin D.Step(4049); goto B4049 end else begin D.Step(4021); goto B4021 end;
  B4021:
    v1 := D.ExternalWord(D.Target(3),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (4 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+14)];
    if v8=0 then begin D.Step(4049); goto B4049 end else begin D.Step(4040); goto B4040 end;
  B4040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.ReturnFrame();
    Exit;
  B4049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(4086); goto B4086 end else begin D.Step(4058); goto B4058 end;
  B4058:
    v1 := D.ExternalWord(D.Target(3),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (4 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+14)];
    if v8=0 then begin D.Step(4086); goto B4086 end else begin D.Step(4077); goto B4077 end;
  B4077:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.ReturnFrame();
    Exit;
  B4086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(4123); goto B4123 end else begin D.Step(4095); goto B4095 end;
  B4095:
    v1 := D.ExternalWord(D.Target(3),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (4 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+14)];
    if v8=0 then begin D.Step(4123); goto B4123 end else begin D.Step(4114); goto B4114 end;
  B4114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.ReturnFrame();
    Exit;
  B4123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 4129;
    D.Invoke(D.Target(3),6);
    Exit;
  B4129:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4138;
    D.Invoke(D.Target(3),26);
    Exit;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4145;
    D.Invoke(D.Target(3),27);
    Exit;
  B4145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 4151;
    D.Invoke(D.Target(3),14);
    Exit;
  B4151:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4158;
    D.Invoke(D.Target(2),7);
    Exit;
  B4158:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4165;
    D.Invoke(D.Target(3),18);
    Exit;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4171;
    D.Invoke(D.Target(3),18);
    Exit;
  B4171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4177;
    D.Invoke(D.Target(3),16);
    Exit;
  B4177:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4184;
    D.Invoke(D.Target(3),16);
    Exit;
  B4184:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 4194;
    D.Enter(17,D.Frame^);
    Exit;
  B4194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B4195, B4204;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      4195: goto B4195;
      4204: goto B4204;
    else D.Trap('invalid continuation') end;
  B4195:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.SaveValues();
    PC := 4204;
    D.Invoke(D.Target(3),2);
    Exit;
  B4204:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(3),11);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(3),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    D.Words[D.Check(Int64(v9)+0)] := 0;
    v10 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.ExternalWord(D.Target(3),28);
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v15)+1)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v18)+3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4245, B4250;
  var v1: LongInt;
  begin
    case PC of
      4245: goto B4245;
      4250: goto B4250;
    else D.Trap('invalid continuation') end;
  B4245:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4250:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4251, B4278, B4286, B4296, B4298, B4300, B4305, B4310, B4316, B4322, B4329, B4339, B4344, B4346, B4351;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4251: goto B4251;
      4278: goto B4278;
      4286: goto B4286;
      4296: goto B4296;
      4298: goto B4298;
      4300: goto B4300;
      4305: goto B4305;
      4310: goto B4310;
      4316: goto B4316;
      4322: goto B4322;
      4329: goto B4329;
      4339: goto B4339;
      4344: goto B4344;
      4346: goto B4346;
      4351: goto B4351;
    else D.Trap('invalid continuation') end;
  B4251:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.ExternalWord(D.Target(3),30);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.ExternalWord(D.Target(2),2);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v11);
    PC := 4278;
    D.Invoke(D.Target(2),6);
    Exit;
  B4278:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(11) shr (v1 and 31)));
    if v2=0 then begin D.Step(4300); goto B4300 end else begin D.Step(4286); goto B4286 end;
  B4286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 4296;
    D.Invoke(D.Target(2),7);
    Exit;
  B4296:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4298;
    D.Enter(10,D.Frame^);
    Exit;
  B4298:
    begin D.Step(4351); goto B4351 end;
  B4300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4305;
    D.Invoke(D.Target(2),10);
    Exit;
  B4305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4310;
    D.Invoke(D.Target(3),34);
    Exit;
  B4310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(4346); goto B4346 end else begin D.Step(4316); goto B4316 end;
  B4316:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(4346); goto B4346 end else begin D.Step(4322); goto B4322 end;
  B4322:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(4339); goto B4339 end else begin D.Step(4329); goto B4329 end;
  B4329:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+28;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4339;
    D.Enter(2,D.Frame^);
    Exit;
  B4339:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4344;
    D.Enter(14,D.Frame^);
    Exit;
  B4344:
    begin D.Step(4351); goto B4351 end;
  B4346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4351;
    D.Enter(15,D.Frame^);
    Exit;
  B4351:
    v1 := D.ExternalWord(D.Target(3),30);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4362, B4378, B4385, B4392;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4362: goto B4362;
      4378: goto B4378;
      4385: goto B4385;
      4392: goto B4392;
    else D.Trap('invalid continuation') end;
  B4362:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4378;
    D.Invoke(D.Target(3),40);
    Exit;
  B4378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4385;
    D.Invoke(D.Target(3),34);
    Exit;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4392;
    D.Enter(30,D.Frame^);
    Exit;
  B4392:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4393, B4410, B4424, B4437, B4443, B4449, B4451, B4461, B4468, B4472, B4474, B4476, B4487, B4491, B4498, B4502, B4504, B4510, B4513, B4516;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4393: goto B4393;
      4410: goto B4410;
      4424: goto B4424;
      4437: goto B4437;
      4443: goto B4443;
      4449: goto B4449;
      4451: goto B4451;
      4461: goto B4461;
      4468: goto B4468;
      4472: goto B4472;
      4474: goto B4474;
      4476: goto B4476;
      4487: goto B4487;
      4491: goto B4491;
      4498: goto B4498;
      4502: goto B4502;
      4504: goto B4504;
      4510: goto B4510;
      4513: goto B4513;
      4516: goto B4516;
    else D.Trap('invalid continuation') end;
  B4393:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(3),29);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v6);
    PC := 4410;
    D.Enter(6,D.Frame^);
    Exit;
  B4410:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(3),29);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(4487); goto B4487 end else begin D.Step(4424); goto B4424 end;
  B4424:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4437;
    D.Invoke(D.Target(3),31);
    Exit;
  B4437:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4449); goto B4449 end end else begin D.Step(4443); goto B4443 end;
  B4443:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(4449); goto B4449 end;
  B4449:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4461); goto B4461 end else begin D.Step(4451); goto B4451 end;
  B4451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+36;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4461;
    D.Enter(2,D.Frame^);
    Exit;
  B4461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4468;
    D.Invoke(D.Target(2),10);
    Exit;
  B4468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4474); goto B4474 end end else begin D.Step(4472); goto B4472 end;
  B4472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    begin D.Step(4474); goto B4474 end;
  B4474:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4487); goto B4487 end else begin D.Step(4476); goto B4476 end;
  B4476:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4487;
    D.Invoke(D.Target(5),9);
    Exit;
  B4487:
    D.ResultWord(0);
    PC := 4491;
    D.Invoke(D.Target(5),11);
    Exit;
  B4491:
    v1 := D.ExternalWord(D.Target(3),28);
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4504); goto B4504 end else begin D.Step(4498); goto B4498 end;
  B4498:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4502;
    D.Invoke(D.Target(5),15);
    Exit;
  B4502:
    begin D.Step(4510); goto B4510 end;
  B4504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 4510;
    D.Invoke(D.Target(5),14);
    Exit;
  B4510:
    PC := 4513;
    D.Invoke(D.Target(2),3);
    Exit;
  B4513:
    PC := 4516;
    D.Invoke(D.Target(2),5);
    Exit;
  B4516:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4517, B4528, B4534, B4548, B4553, B4561, B4572, B4577, B4581, B4588, B4596, B4607;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4517: goto B4517;
      4528: goto B4528;
      4534: goto B4534;
      4548: goto B4548;
      4553: goto B4553;
      4561: goto B4561;
      4572: goto B4572;
      4577: goto B4577;
      4581: goto B4581;
      4588: goto B4588;
      4596: goto B4596;
      4607: goto B4607;
    else D.Trap('invalid continuation') end;
  B4517:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 7);
    if v6=0 then begin D.Step(4548); goto B4548 end else begin D.Step(4528); goto B4528 end;
  B4528:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(4548); goto B4548 end else begin D.Step(4534); goto B4534 end;
  B4534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(Int64(v3)+4)] := v9;
    D.ReturnFrame();
    Exit;
  B4548:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4577); goto B4577 end else begin D.Step(4553); goto B4553 end;
  B4553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(35);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4561;
    D.Invoke(D.Target(5),9);
    Exit;
  B4561:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4572;
    D.Invoke(D.Target(5),9);
    Exit;
  B4572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B4577:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4581;
    D.Invoke(D.Target(3),21);
    Exit;
  B4581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4588;
    D.Invoke(D.Target(5),9);
    Exit;
  B4588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(35);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4596;
    D.Invoke(D.Target(5),9);
    Exit;
  B4596:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4607;
    D.Invoke(D.Target(5),9);
    Exit;
  B4607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4612, B4643, B4650, B4660, B4666, B4675, B4690, B4700, B4704, B4709, B4719, B4721, B4729, B4735, B4743, B4749, B4753, B4755, B4760, B4765, B4772, B4778, B4803, B4815, B4830, B4832, B4850, B4854, B4859, B4862, B4887, B4893, B4895, B4897, B4898, B4903, B4905, B4928, B4933, B4935, B4953, B4959, B4961, B4966, B4968, B4973, B4998, B5000, B5009, B5014, B5021;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4612: goto B4612;
      4643: goto B4643;
      4650: goto B4650;
      4660: goto B4660;
      4666: goto B4666;
      4675: goto B4675;
      4690: goto B4690;
      4700: goto B4700;
      4704: goto B4704;
      4709: goto B4709;
      4719: goto B4719;
      4721: goto B4721;
      4729: goto B4729;
      4735: goto B4735;
      4743: goto B4743;
      4749: goto B4749;
      4753: goto B4753;
      4755: goto B4755;
      4760: goto B4760;
      4765: goto B4765;
      4772: goto B4772;
      4778: goto B4778;
      4803: goto B4803;
      4815: goto B4815;
      4830: goto B4830;
      4832: goto B4832;
      4850: goto B4850;
      4854: goto B4854;
      4859: goto B4859;
      4862: goto B4862;
      4887: goto B4887;
      4893: goto B4893;
      4895: goto B4895;
      4897: goto B4897;
      4898: goto B4898;
      4903: goto B4903;
      4905: goto B4905;
      4928: goto B4928;
      4933: goto B4933;
      4935: goto B4935;
      4953: goto B4953;
      4959: goto B4959;
      4961: goto B4961;
      4966: goto B4966;
      4968: goto B4968;
      4973: goto B4973;
      4998: goto B4998;
      5000: goto B5000;
      5009: goto B5009;
      5014: goto B5014;
      5021: goto B5021;
    else D.Trap('invalid continuation') end;
  B4612:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+41;
    D.Words[D.Check(D.Frame^+14)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Global(6)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    PC := 4643;
    D.Enter(6,D.Frame^);
    Exit;
  B4643:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4650;
    D.Invoke(D.Target(5),49);
    Exit;
  B4650:
    v1 := D.ExternalWord(D.Target(3),30);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(4660); goto B4660 end;
  B4660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5021); goto B5021 end else begin D.Step(4666); goto B4666 end;
  B4666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 73);
    if v3=0 then begin D.Step(5014); goto B5014 end else begin D.Step(4675); goto B4675 end;
  B4675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 6);
    if v7=0 then begin D.Step(4700); goto B4700 end else begin D.Step(4690); goto B4690 end;
  B4690:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4700;
    D.Enter(2,D.Frame^);
    Exit;
  B4700:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(4704); goto B4704 end;
  B4704:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4721); goto B4721 end else begin D.Step(4709); goto B4709 end;
  B4709:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4719;
    D.Enter(2,D.Frame^);
    Exit;
  B4719:
    begin D.Step(4704); goto B4704 end;
  B4721:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(4735); goto B4735 end else begin D.Step(4729); goto B4729 end;
  B4729:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(4704); goto B4704 end;
  B4735:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(4749); goto B4749 end else begin D.Step(4743); goto B4743 end;
  B4743:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(4704); goto B4704 end;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4753;
    D.Invoke(D.Target(3),11);
    Exit;
  B4753:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4832); goto B4832 end else begin D.Step(4755); goto B4755 end;
  B4755:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4760;
    D.Invoke(D.Target(3),36);
    Exit;
  B4760:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4765;
    D.Invoke(D.Target(3),34);
    Exit;
  B4765:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4772;
    D.Invoke(D.Target(3),31);
    Exit;
  B4772:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4778;
    D.Enter(34,v4);
    Exit;
  B4778:
    v1 := D.Words[D.Global(11)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) - (12));
    D.Words[D.Check(Int64(v1)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Global(11)];
    D.ResultWord(14);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 4803;
    D.Invoke(D.Target(5),9);
    Exit;
  B4803:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],4);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(11)];
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4815;
    D.Invoke(D.Target(5),9);
    Exit;
  B4815:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],4);
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(11)];
    D.ResultWord(14);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4830;
    D.Invoke(D.Target(5),9);
    Exit;
  B4830:
    begin D.Step(5009); goto B5009 end;
  B4832:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 = 11);
    if v7=0 then begin D.Step(4935); goto B4935 end else begin D.Step(4850); goto B4850 end;
  B4850:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4854;
    D.Invoke(D.Target(2),6);
    Exit;
  B4854:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4897); goto B4897 end else begin D.Step(4859); goto B4859 end;
  B4859:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4862:
    v1 := D.Words[D.Global(11)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) - (12));
    D.Words[D.Check(Int64(v1)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(11)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    PC := 4887;
    D.Invoke(D.Target(2),6);
    Exit;
  B4887:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 4893;
    D.Invoke(D.Target(2),7);
    Exit;
  B4893:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4895;
    D.Enter(10,D.Frame^);
    Exit;
  B4895:
    begin D.Step(5009); goto B5009 end;
  B4897:
    v1 := D.Argument();
    begin D.Step(4898); goto B4898 end;
  B4898:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4903;
    D.Invoke(D.Target(3),31);
    Exit;
  B4903:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 4905;
    D.Enter(3,D.Frame^);
    Exit;
  B4905:
    v1 := D.Words[D.Global(11)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) - (12));
    D.Words[D.Check(Int64(v1)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4928;
    D.Invoke(D.Target(2),10);
    Exit;
  B4928:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4933;
    D.Enter(14,D.Frame^);
    Exit;
  B4933:
    begin D.Step(5009); goto B5009 end;
  B4935:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 = 4);
    if v7=0 then begin D.Step(5000); goto B5000 end else begin D.Step(4953); goto B4953 end;
  B4953:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4959;
    D.Invoke(D.Target(3),11);
    Exit;
  B4959:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4968); goto B4968 end else begin D.Step(4961); goto B4961 end;
  B4961:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4966;
    D.Invoke(D.Target(3),39);
    Exit;
  B4966:
    begin D.Step(4973); goto B4973 end;
  B4968:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4973;
    D.Invoke(D.Target(3),35);
    Exit;
  B4973:
    v1 := D.Words[D.Global(11)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v7) - (12));
    D.Words[D.Check(Int64(v1)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Global(11)];
    D.ResultWord(14);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 4998;
    D.Invoke(D.Target(5),9);
    Exit;
  B4998:
    begin D.Step(5009); goto B5009 end;
  B5000:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5009;
    D.Enter(2,D.Frame^);
    Exit;
  B5009:
    v1 := D.ExternalWord(D.Target(3),30);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5014); goto B5014 end;
  B5014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(4660); goto B4660 end;
  B5021:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B5022, B5044, B5047, B5054, B5063, B5064, B5067, B5074, B5084, B5085, B5095, B5105, B5116, B5125, B5128, B5139, B5146, B5167, B5176, B5179, B5188, B5194, B5196, B5203, B5213, B5215, B5224, B5237, B5239, B5261, B5274, B5281, B5290, B5297, B5300, B5325, B5326, B5333, B5356, B5376, B5385, B5386, B5396, B5397, B5404, B5410, B5413, B5415, B5420, B5427, B5431, B5438, B5442;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5022: goto B5022;
      5044: goto B5044;
      5047: goto B5047;
      5054: goto B5054;
      5063: goto B5063;
      5064: goto B5064;
      5067: goto B5067;
      5074: goto B5074;
      5084: goto B5084;
      5085: goto B5085;
      5095: goto B5095;
      5105: goto B5105;
      5116: goto B5116;
      5125: goto B5125;
      5128: goto B5128;
      5139: goto B5139;
      5146: goto B5146;
      5167: goto B5167;
      5176: goto B5176;
      5179: goto B5179;
      5188: goto B5188;
      5194: goto B5194;
      5196: goto B5196;
      5203: goto B5203;
      5213: goto B5213;
      5215: goto B5215;
      5224: goto B5224;
      5237: goto B5237;
      5239: goto B5239;
      5261: goto B5261;
      5274: goto B5274;
      5281: goto B5281;
      5290: goto B5290;
      5297: goto B5297;
      5300: goto B5300;
      5325: goto B5325;
      5326: goto B5326;
      5333: goto B5333;
      5356: goto B5356;
      5376: goto B5376;
      5385: goto B5385;
      5386: goto B5386;
      5396: goto B5396;
      5397: goto B5397;
      5404: goto B5404;
      5410: goto B5410;
      5413: goto B5413;
      5415: goto B5415;
      5420: goto B5420;
      5427: goto B5427;
      5431: goto B5431;
      5438: goto B5438;
      5442: goto B5442;
    else D.Trap('invalid continuation') end;
  B5022:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 74);
    if v7=0 then begin D.Step(5047); goto B5047 end else begin D.Step(5044); goto B5044 end;
  B5044:
    D.Trap('TRAP 72');
    Exit;
  B5047:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5064); goto B5064 end else begin D.Step(5054); goto B5054 end;
  B5054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+45;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5063;
    D.Enter(2,D.Frame^);
    Exit;
  B5063:
    D.ReturnFrame();
    Exit;
  B5064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5085); goto B5085 end else begin D.Step(5067); goto B5067 end;
  B5067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5085); goto B5085 end else begin D.Step(5074); goto B5074 end;
  B5074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+48;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5084;
    D.Enter(2,D.Frame^);
    Exit;
  B5084:
    D.ReturnFrame();
    Exit;
  B5085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(5397); goto B5397 end else begin D.Step(5095); goto B5095 end;
  B5095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5397); goto B5397 end else begin D.Step(5105); goto B5105 end;
  B5105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5125); goto B5125 end end else begin D.Step(5116); goto B5116 end;
  B5116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 5);
    D.ResultWord(v5);
    begin D.Step(5125); goto B5125 end;
  B5125:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5397); goto B5397 end else begin D.Step(5128); goto B5128 end;
  B5128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    PC := 5139;
    D.Enter(35,D.Frame^);
    Exit;
  B5139:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(5326); goto B5326 end else begin D.Step(5146); goto B5146 end;
  B5146:
    v1 := D.ExternalWord(D.Target(3),11);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := Ord(v7 > 1);
    if v8=0 then begin D.Step(5297); goto B5297 end else begin D.Step(5167); goto B5167 end;
  B5167:
    v1 := D.ExternalWord(D.Target(3),28);
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5179); goto B5179 end else begin D.Step(5176); goto B5176 end;
  B5176:
    D.Trap('TRAP 72');
    Exit;
  B5179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),28);
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(5196); goto B5196 end else begin D.Step(5188); goto B5188 end;
  B5188:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(4);
    PC := 5194;
    D.Invoke(D.Target(5),44);
    Exit;
  B5194:
    begin D.Step(5297); goto B5297 end;
  B5196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),28);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5215); goto B5215 end else begin D.Step(5203); goto B5203 end;
  B5203:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+5)] := 8;
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(10)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 5213;
    D.Invoke(D.Target(5),9);
    Exit;
  B5213:
    begin D.Step(5297); goto B5297 end;
  B5215:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),28);
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(5239); goto B5239 end else begin D.Step(5224); goto B5224 end;
  B5224:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+5)] := 8;
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+4)] := 8;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(10)];
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 5237;
    D.Invoke(D.Target(5),9);
    Exit;
  B5237:
    begin D.Step(5297); goto B5297 end;
  B5239:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v2)+5)] := 8;
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+5)] := 8;
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v5)+4)] := 8;
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 5261;
    D.Invoke(D.Target(5),9);
    Exit;
  B5261:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.ExternalWord(D.Target(3),28);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5290); goto B5290 end else begin D.Step(5274); goto B5274 end;
  B5274:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5281;
    D.Invoke(D.Target(5),9);
    Exit;
  B5281:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5274); goto B5274 end else begin D.Step(5290); goto B5290 end;
  B5290:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5297;
    D.Invoke(D.Target(5),9);
    Exit;
  B5297:
    PC := 5300;
    D.Invoke(D.Target(2),3);
    Exit;
  B5300:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.ExternalWord(D.Target(2),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.ExternalWord(D.Target(2),3);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.ExternalWord(D.Target(2),3);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v8);
    PC := 5325;
    D.Invoke(D.Target(2),5);
    Exit;
  B5325:
    D.ReturnFrame();
    Exit;
  B5326:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5386); goto B5386 end else begin D.Step(5333); goto B5333 end;
  B5333:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(3),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(5442); goto B5442 end else begin D.Step(5356); goto B5356 end;
  B5356:
    v1 := D.ExternalWord(D.Target(3),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Bytes[D.ByteIndex(v9,v7)];
    D.ResultWord(v10);
    PC := 5376;
    D.Invoke(D.Target(5),2);
    Exit;
  B5376:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5356); goto B5356 end else begin D.Step(5385); goto B5385 end;
  B5385:
    D.ReturnFrame();
    Exit;
  B5386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+53;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5396;
    D.Enter(2,D.Frame^);
    Exit;
  B5396:
    D.ReturnFrame();
    Exit;
  B5397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5404;
    D.Invoke(D.Target(2),10);
    Exit;
  B5404:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5413); goto B5413 end end else begin D.Step(5410); goto B5410 end;
  B5410:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(5413); goto B5413 end;
  B5413:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5431); goto B5431 end else begin D.Step(5415); goto B5415 end;
  B5415:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5420;
    D.Invoke(D.Target(3),23);
    Exit;
  B5420:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5427;
    D.Invoke(D.Target(5),9);
    Exit;
  B5427:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(5431); goto B5431 end;
  B5431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5438;
    D.Enter(35,D.Frame^);
    Exit;
  B5438:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5442;
    D.Invoke(D.Target(5),51);
    Exit;
  B5442:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B5443, B5485, B5503, B5518, B5536, B5543, B5548, B5558, B5567, B5571, B5615, B5626, B5636, B5647, B5657, B5672, B5678, B5685, B5689, B5694, B5708, B5715, B5717, B5721, B5728, B5735, B5739, B5746, B5751, B5761, B5770;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      5443: goto B5443;
      5485: goto B5485;
      5503: goto B5503;
      5518: goto B5518;
      5536: goto B5536;
      5543: goto B5543;
      5548: goto B5548;
      5558: goto B5558;
      5567: goto B5567;
      5571: goto B5571;
      5615: goto B5615;
      5626: goto B5626;
      5636: goto B5636;
      5647: goto B5647;
      5657: goto B5657;
      5672: goto B5672;
      5678: goto B5678;
      5685: goto B5685;
      5689: goto B5689;
      5694: goto B5694;
      5708: goto B5708;
      5715: goto B5715;
      5717: goto B5717;
      5721: goto B5721;
      5728: goto B5728;
      5735: goto B5735;
      5739: goto B5739;
      5746: goto B5746;
      5751: goto B5751;
      5761: goto B5761;
      5770: goto B5770;
    else D.Trap('invalid continuation') end;
  B5443:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.ExternalWord(D.Target(3),30);
    D.ForwardWords(v6,v7,4);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.ExternalWord(D.Target(2),2);
    D.ForwardWords(v8,v9,4);
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) + (8));
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(D.Frame^+14)] := v15;
    v16 := Ord(v11 <= v15);
    if v16=0 then begin D.Step(5503); goto B5503 end else begin D.Step(5485); goto B5485 end;
  B5485:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := v2 and (7);
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(5485); goto B5485 end else begin D.Step(5503); goto B5503 end;
  B5503:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := Ord(v2 <= v6);
    if v7=0 then begin D.Step(5536); goto B5536 end else begin D.Step(5518); goto B5518 end;
  B5518:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := v2 and (7);
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(5518); goto B5518 end else begin D.Step(5536); goto B5536 end;
  B5536:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 7;
    begin D.Step(5543); goto B5543 end;
  B5543:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(5558); goto B5558 end else begin D.Step(5548); goto B5548 end;
  B5548:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(10)];
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 5558;
    D.Invoke(D.Target(5),9);
    Exit;
  B5558:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5543); goto B5543 end else begin D.Step(5567); goto B5567 end;
  B5567:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5571;
    D.Invoke(D.Target(5),13);
    Exit;
  B5571:
    v1 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v2)+1)] := 8;
    v3 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v3)+2)] := 8;
    v4 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v6)+1)] := 8;
    v7 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v7)+2)] := 8;
    v8 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v8)+3)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 5615;
    D.Enter(33,D.Frame^);
    Exit;
  B5615:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(5636); goto B5636 end else begin D.Step(5626); goto B5626 end;
  B5626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+58;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5636;
    D.Enter(2,D.Frame^);
    Exit;
  B5636:
    v1 := D.ExternalWord(D.Target(3),30);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(3),30);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(5657); goto B5657 end else begin D.Step(5647); goto B5647 end;
  B5647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+64;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5657;
    D.Enter(2,D.Frame^);
    Exit;
  B5657:
    v1 := D.ExternalWord(D.Target(3),30);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,4);
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=0 then begin D.Step(5735); goto B5735 end else begin D.Step(5672); goto B5672 end;
  B5672:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5678;
    D.Invoke(D.Target(2),7);
    Exit;
  B5678:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5685;
    D.Invoke(D.Target(2),6);
    Exit;
  B5685:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(5717); goto B5717 end else begin D.Step(5689); goto B5689 end;
  B5689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5694;
    D.Invoke(D.Target(2),1);
    Exit;
  B5694:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>16) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    if v6=0 then begin D.Step(5735); goto B5735 end else begin D.Step(5708); goto B5708 end;
  B5708:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5715;
    D.Invoke(D.Target(5),9);
    Exit;
  B5715:
    begin D.Step(5735); goto B5735 end;
  B5717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5721;
    D.Invoke(D.Target(3),21);
    Exit;
  B5721:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if v3=0 then begin D.Step(5735); goto B5735 end else begin D.Step(5728); goto B5728 end;
  B5728:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5735;
    D.Invoke(D.Target(5),9);
    Exit;
  B5735:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5739;
    D.Invoke(D.Target(5),12);
    Exit;
  B5739:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 7;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(5746); goto B5746 end;
  B5746:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(5761); goto B5761 end else begin D.Step(5751); goto B5751 end;
  B5751:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(8)];
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 5761;
    D.Invoke(D.Target(5),9);
    Exit;
  B5761:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5746); goto B5746 end else begin D.Step(5770); goto B5770 end;
  B5770:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5771, B5785, B5789, B5793, B5802, B5806, B5810, B5815, B5817, B5823, B5833, B5837, B5842, B5844, B5850, B5860;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5771: goto B5771;
      5785: goto B5785;
      5789: goto B5789;
      5793: goto B5793;
      5802: goto B5802;
      5806: goto B5806;
      5810: goto B5810;
      5815: goto B5815;
      5817: goto B5817;
      5823: goto B5823;
      5833: goto B5833;
      5837: goto B5837;
      5842: goto B5842;
      5844: goto B5844;
      5850: goto B5850;
      5860: goto B5860;
    else D.Trap('invalid continuation') end;
  B5771:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 5785;
    D.Invoke(D.Target(2),3);
    Exit;
  B5785:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 5789;
    D.Invoke(D.Target(2),3);
    Exit;
  B5789:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 5793;
    D.Invoke(D.Target(2),3);
    Exit;
  B5793:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5802;
    D.Invoke(D.Target(2),11);
    Exit;
  B5802:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5806;
    D.Invoke(D.Target(2),5);
    Exit;
  B5806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5810); goto B5810 end;
  B5810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5823); goto B5823 end else begin D.Step(5815); goto B5815 end;
  B5815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5817;
    D.Enter(5,D.Frame^);
    Exit;
  B5817:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5810); goto B5810 end;
  B5823:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 5833;
    D.Invoke(D.Target(2),5);
    Exit;
  B5833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5837); goto B5837 end;
  B5837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5850); goto B5850 end else begin D.Step(5842); goto B5842 end;
  B5842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5844;
    D.Enter(5,D.Frame^);
    Exit;
  B5844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5837); goto B5837 end;
  B5850:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 5860;
    D.Invoke(D.Target(2),5);
    Exit;
  B5860:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5861, B5901, B5915, B5925, B5931, B5936, B5945, B5955, B5966, B5972, B5974, B5976, B5985, B5994, B6002, B6012, B6017, B6025, B6029, B6037, B6041, B6050, B6056, B6061, B6068, B6076, B6079, B6083, B6104, B6119, B6124, B6131, B6139, B6142, B6151, B6153, B6160, B6170, B6176, B6182, B6188, B6194, B6201, B6202, B6209, B6210, B6213, B6228, B6233, B6239, B6243, B6245, B6253, B6257, B6263, B6271, B6279, B6285, B6293, B6299, B6313, B6329, B6333, B6338, B6340, B6346, B6351, B6357, B6363, B6367, B6375, B6383, B6387, B6393, B6401, B6409, B6415, B6423, B6429, B6449, B6457, B6465, B6471, B6475;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5861: goto B5861;
      5901: goto B5901;
      5915: goto B5915;
      5925: goto B5925;
      5931: goto B5931;
      5936: goto B5936;
      5945: goto B5945;
      5955: goto B5955;
      5966: goto B5966;
      5972: goto B5972;
      5974: goto B5974;
      5976: goto B5976;
      5985: goto B5985;
      5994: goto B5994;
      6002: goto B6002;
      6012: goto B6012;
      6017: goto B6017;
      6025: goto B6025;
      6029: goto B6029;
      6037: goto B6037;
      6041: goto B6041;
      6050: goto B6050;
      6056: goto B6056;
      6061: goto B6061;
      6068: goto B6068;
      6076: goto B6076;
      6079: goto B6079;
      6083: goto B6083;
      6104: goto B6104;
      6119: goto B6119;
      6124: goto B6124;
      6131: goto B6131;
      6139: goto B6139;
      6142: goto B6142;
      6151: goto B6151;
      6153: goto B6153;
      6160: goto B6160;
      6170: goto B6170;
      6176: goto B6176;
      6182: goto B6182;
      6188: goto B6188;
      6194: goto B6194;
      6201: goto B6201;
      6202: goto B6202;
      6209: goto B6209;
      6210: goto B6210;
      6213: goto B6213;
      6228: goto B6228;
      6233: goto B6233;
      6239: goto B6239;
      6243: goto B6243;
      6245: goto B6245;
      6253: goto B6253;
      6257: goto B6257;
      6263: goto B6263;
      6271: goto B6271;
      6279: goto B6279;
      6285: goto B6285;
      6293: goto B6293;
      6299: goto B6299;
      6313: goto B6313;
      6329: goto B6329;
      6333: goto B6333;
      6338: goto B6338;
      6340: goto B6340;
      6346: goto B6346;
      6351: goto B6351;
      6357: goto B6357;
      6363: goto B6363;
      6367: goto B6367;
      6375: goto B6375;
      6383: goto B6383;
      6387: goto B6387;
      6393: goto B6393;
      6401: goto B6401;
      6409: goto B6409;
      6415: goto B6415;
      6423: goto B6423;
      6429: goto B6429;
      6449: goto B6449;
      6457: goto B6457;
      6465: goto B6465;
      6471: goto B6471;
      6475: goto B6475;
    else D.Trap('invalid continuation') end;
  B5861:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v7 := D.ExternalWord(D.Target(3),30);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := Ord(v12 <> 3);
    if v13=0 then begin D.Step(5915); goto B5915 end else begin D.Step(5901); goto B5901 end;
  B5901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Pool()+70;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 5915;
    D.Enter(2,D.Frame^);
    Exit;
  B5915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5925;
    D.Invoke(D.Target(2),6);
    Exit;
  B5925:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+15)] := v1;
    if v1=0 then begin D.Step(5945); goto B5945 end else begin D.Step(5931); goto B5931 end;
  B5931:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(5945); goto B5945 end else begin D.Step(5936); goto B5936 end;
  B5936:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5945;
    D.Enter(2,D.Frame^);
    Exit;
  B5945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5955;
    D.Invoke(D.Target(2),7);
    Exit;
  B5955:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5966;
    D.Invoke(D.Target(3),39);
    Exit;
  B5966:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5974); goto B5974 end end else begin D.Step(5972); goto B5972 end;
  B5972:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    begin D.Step(5974); goto B5974 end;
  B5974:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5985); goto B5985 end else begin D.Step(5976); goto B5976 end;
  B5976:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5985;
    D.Enter(2,D.Frame^);
    Exit;
  B5985:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5994;
    D.Invoke(D.Target(2),10);
    Exit;
  B5994:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6002;
    D.Invoke(D.Target(5),9);
    Exit;
  B6002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    begin D.Step(6012); goto B6012 end;
  B6012:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6056); goto B6056 end else begin D.Step(6017); goto B6017 end;
  B6017:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 79);
    if v3=0 then begin D.Step(6029); goto B6029 end else begin D.Step(6025); goto B6025 end;
  B6025:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(6050); goto B6050 end;
  B6029:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(6041); goto B6041 end else begin D.Step(6037); goto B6037 end;
  B6037:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(6050); goto B6050 end;
  B6041:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6050;
    D.Enter(2,D.Frame^);
    Exit;
  B6050:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(6012); goto B6012 end;
  B6056:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6119); goto B6119 end else begin D.Step(6061); goto B6061 end;
  B6061:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6068;
    D.Invoke(D.Target(2),10);
    Exit;
  B6068:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v2=0);
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6076;
    D.Invoke(D.Target(3),16);
    Exit;
  B6076:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6119); goto B6119 end else begin D.Step(6079); goto B6079 end;
  B6079:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6083;
    D.Enter(4,D.Frame^);
    Exit;
  B6083:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(3),9);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v4)*7);
    v7 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6104;
    D.Invoke(D.Target(5),9);
    Exit;
  B6104:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*7);
    D.ForwardWords(v1,v5,7);
    begin D.Step(6119); goto B6119 end;
  B6119:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6153); goto B6153 end else begin D.Step(6124); goto B6124 end;
  B6124:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6131;
    D.Invoke(D.Target(2),10);
    Exit;
  B6131:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v2=0);
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6139;
    D.Invoke(D.Target(3),16);
    Exit;
  B6139:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6160); goto B6160 end else begin D.Step(6142); goto B6142 end;
  B6142:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6151;
    D.Enter(2,D.Frame^);
    Exit;
  B6151:
    begin D.Step(6160); goto B6160 end;
  B6153:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+4)] := 1;
    begin D.Step(6160); goto B6160 end;
  B6160:
    v1 := D.ExternalWord(D.Target(3),30);
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6170); goto B6170 end;
  B6170:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6176); goto B6176 end;
  B6176:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6182); goto B6182 end;
  B6182:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6188); goto B6188 end;
  B6188:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6202); goto B6202 end else begin D.Step(6194); goto B6194 end;
  B6194:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6201); goto B6201 end;
  B6201:
    D.ReturnFrame();
    Exit;
  B6202:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6209); goto B6209 end;
  B6209:
    D.ReturnFrame();
    Exit;
  B6210:
    PC := 6213;
    D.Invoke(D.Target(2),3);
    Exit;
  B6213:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.ExternalWord(D.Target(2),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(2),3);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 6228;
    D.Invoke(D.Target(2),5);
    Exit;
  B6228:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6329); goto B6329 end else begin D.Step(6233); goto B6233 end;
  B6233:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6243); goto B6243 end end else begin D.Step(6239); goto B6239 end;
  B6239:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    D.ResultWord(v3);
    begin D.Step(6243); goto B6243 end;
  B6243:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6329); goto B6329 end else begin D.Step(6245); goto B6245 end;
  B6245:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6253;
    D.Invoke(D.Target(5),9);
    Exit;
  B6253:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6279); goto B6279 end else begin D.Step(6257); goto B6257 end;
  B6257:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6271); goto B6271 end else begin D.Step(6263); goto B6263 end;
  B6263:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 7;
    begin D.Step(6299); goto B6299 end;
  B6271:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 13;
    begin D.Step(6299); goto B6299 end;
  B6279:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6293); goto B6293 end else begin D.Step(6285); goto B6285 end;
  B6285:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 5;
    begin D.Step(6299); goto B6299 end;
  B6293:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 11;
    begin D.Step(6299); goto B6299 end;
  B6299:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.ExternalWord(D.Target(2),3);
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.SaveValues();
    PC := 6313;
    D.Invoke(D.Target(2),3);
    Exit;
  B6313:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(2),3);
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.ExternalWord(D.Target(2),3);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 6329;
    D.Invoke(D.Target(2),5);
    Exit;
  B6329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(6333); goto B6333 end;
  B6333:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6346); goto B6346 end else begin D.Step(6338); goto B6338 end;
  B6338:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 6340;
    D.Enter(5,D.Frame^);
    Exit;
  B6340:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(6333); goto B6333 end;
  B6346:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6457); goto B6457 end else begin D.Step(6351); goto B6351 end;
  B6351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(6457); goto B6457 end else begin D.Step(6357); goto B6357 end;
  B6357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(6457); goto B6457 end else begin D.Step(6363); goto B6363 end;
  B6363:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(6449); goto B6449 end else begin D.Step(6367); goto B6367 end;
  B6367:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6375;
    D.Invoke(D.Target(5),9);
    Exit;
  B6375:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6383;
    D.Invoke(D.Target(5),9);
    Exit;
  B6383:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6409); goto B6409 end else begin D.Step(6387); goto B6387 end;
  B6387:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6401); goto B6401 end else begin D.Step(6393); goto B6393 end;
  B6393:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 7;
    begin D.Step(6429); goto B6429 end;
  B6401:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 13;
    begin D.Step(6429); goto B6429 end;
  B6409:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6423); goto B6423 end else begin D.Step(6415); goto B6415 end;
  B6415:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 5;
    begin D.Step(6429); goto B6429 end;
  B6423:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 11;
    begin D.Step(6429); goto B6429 end;
  B6429:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.ExternalWord(D.Target(2),3);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.ExternalWord(D.Target(2),3);
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+2)] := 2;
    begin D.Step(6471); goto B6471 end;
  B6449:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(6471); goto B6471 end;
  B6457:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6465;
    D.Invoke(D.Target(5),9);
    Exit;
  B6465:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(6471); goto B6471 end;
  B6471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6475;
    D.Invoke(D.Target(2),5);
    Exit;
  B6475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B6476, B6490, B6502, B6512, B6516, B6518, B6521, B6525, B6536, B6544, B6548, B6552, B6557, B6559, B6565, B6575, B6577, B6584, B6587, B6598, B6602, B6607, B6609, B6615, B6623, B6627, B6629, B6632, B6643, B6647, B6652, B6654, B6660, B6670;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6476: goto B6476;
      6490: goto B6490;
      6502: goto B6502;
      6512: goto B6512;
      6516: goto B6516;
      6518: goto B6518;
      6521: goto B6521;
      6525: goto B6525;
      6536: goto B6536;
      6544: goto B6544;
      6548: goto B6548;
      6552: goto B6552;
      6557: goto B6557;
      6559: goto B6559;
      6565: goto B6565;
      6575: goto B6575;
      6577: goto B6577;
      6584: goto B6584;
      6587: goto B6587;
      6598: goto B6598;
      6602: goto B6602;
      6607: goto B6607;
      6609: goto B6609;
      6615: goto B6615;
      6623: goto B6623;
      6627: goto B6627;
      6629: goto B6629;
      6632: goto B6632;
      6643: goto B6643;
      6647: goto B6647;
      6652: goto B6652;
      6654: goto B6654;
      6660: goto B6660;
      6670: goto B6670;
    else D.Trap('invalid continuation') end;
  B6476:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 6490;
    D.Invoke(D.Target(2),3);
    Exit;
  B6490:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(6577); goto B6577 end else begin D.Step(6502); goto B6502 end;
  B6502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 73);
    if v4=0 then begin D.Step(6518); goto B6518 end else begin D.Step(6512); goto B6512 end;
  B6512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6516;
    D.Enter(38,D.Frame^);
    Exit;
  B6516:
    begin D.Step(6670); goto B6670 end;
  B6518:
    PC := 6521;
    D.Invoke(D.Target(2),3);
    Exit;
  B6521:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 6525;
    D.Invoke(D.Target(2),3);
    Exit;
  B6525:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(2),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 6536;
    D.Invoke(D.Target(2),5);
    Exit;
  B6536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6544;
    D.Invoke(D.Target(2),11);
    Exit;
  B6544:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6548;
    D.Invoke(D.Target(2),5);
    Exit;
  B6548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6552); goto B6552 end;
  B6552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6565); goto B6565 end else begin D.Step(6557); goto B6557 end;
  B6557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6559;
    D.Enter(5,D.Frame^);
    Exit;
  B6559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6552); goto B6552 end;
  B6565:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 6575;
    D.Invoke(D.Target(2),5);
    Exit;
  B6575:
    begin D.Step(6670); goto B6670 end;
  B6577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6629); goto B6629 end else begin D.Step(6584); goto B6584 end;
  B6584:
    PC := 6587;
    D.Invoke(D.Target(2),3);
    Exit;
  B6587:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(2),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 6598;
    D.Invoke(D.Target(2),5);
    Exit;
  B6598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6602); goto B6602 end;
  B6602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6615); goto B6615 end else begin D.Step(6607); goto B6607 end;
  B6607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6609;
    D.Enter(5,D.Frame^);
    Exit;
  B6609:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6602); goto B6602 end;
  B6615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6623;
    D.Invoke(D.Target(2),11);
    Exit;
  B6623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6627;
    D.Invoke(D.Target(2),5);
    Exit;
  B6627:
    begin D.Step(6670); goto B6670 end;
  B6629:
    PC := 6632;
    D.Invoke(D.Target(2),3);
    Exit;
  B6632:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(2),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 6643;
    D.Invoke(D.Target(2),5);
    Exit;
  B6643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6647); goto B6647 end;
  B6647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6660); goto B6660 end else begin D.Step(6652); goto B6652 end;
  B6652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6654;
    D.Enter(5,D.Frame^);
    Exit;
  B6654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6647); goto B6647 end;
  B6660:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 6670;
    D.Invoke(D.Target(2),5);
    Exit;
  B6670:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+7)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B6675, B6683, B6693, B6699, B6701, B6710, B6723, B6726;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6675: goto B6675;
      6683: goto B6683;
      6693: goto B6693;
      6699: goto B6699;
      6701: goto B6701;
      6710: goto B6710;
      6723: goto B6723;
      6726: goto B6726;
    else D.Trap('invalid continuation') end;
  B6675:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6699); goto B6699 end end else begin D.Step(6683); goto B6683 end;
  B6683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 78);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6699); goto B6699 end end else begin D.Step(6693); goto B6693 end;
  B6693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(6699); goto B6699 end;
  B6699:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6710); goto B6710 end else begin D.Step(6701); goto B6701 end;
  B6701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6710;
    D.Enter(2,D.Frame^);
    Exit;
  B6710:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    PC := 6723;
    D.Invoke(D.Target(2),3);
    Exit;
  B6723:
    PC := 6726;
    D.Invoke(D.Target(2),5);
    Exit;
  B6726:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B6727, B6745, B6749, B6755, B6764, B6767, B6778, B6843, B6850, B6854, B6864, B6890, B6900, B6947, B6987, B6995, B7000, B7011, B7024, B7032, B7037, B7039, B7045, B7057, B7061, B7071, B7074, B7076, B7081, B7083, B7089, B7099;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      6727: goto B6727;
      6745: goto B6745;
      6749: goto B6749;
      6755: goto B6755;
      6764: goto B6764;
      6767: goto B6767;
      6778: goto B6778;
      6843: goto B6843;
      6850: goto B6850;
      6854: goto B6854;
      6864: goto B6864;
      6890: goto B6890;
      6900: goto B6900;
      6947: goto B6947;
      6987: goto B6987;
      6995: goto B6995;
      7000: goto B7000;
      7011: goto B7011;
      7024: goto B7024;
      7032: goto B7032;
      7037: goto B7037;
      7039: goto B7039;
      7045: goto B7045;
      7057: goto B7057;
      7061: goto B7061;
      7071: goto B7071;
      7074: goto B7074;
      7076: goto B7076;
      7081: goto B7081;
      7083: goto B7083;
      7089: goto B7089;
      7099: goto B7099;
    else D.Trap('invalid continuation') end;
  B6727:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 6745;
    D.Invoke(D.Target(2),3);
    Exit;
  B6745:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 6749;
    D.Invoke(D.Target(2),3);
    Exit;
  B6749:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6767); goto B6767 end else begin D.Step(6755); goto B6755 end;
  B6755:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6764;
    D.Invoke(D.Target(3),17);
    Exit;
  B6764:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+15)] := 4;
    begin D.Step(6767); goto B6767 end;
  B6767:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v3) + (3));
    v5 := SarLongInt(v4,2 and 31);
    D.ResultWord(v5);
    PC := 6778;
    D.Invoke(D.Target(3),4);
    Exit;
  B6778:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(3),6);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.ExternalWord(D.Target(3),7);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v3));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := LongInt(Cardinal(v9) shl (3 and 31));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.BitTransfer(False);
    v11 := D.ExternalWord(D.Target(3),6);
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.ExternalWord(D.Target(3),7);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Int64(v11) + (v12));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+15)];
    v17 := LongInt(Cardinal(v16) shl (3 and 31));
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) + (7));
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+15)];
    v22 := LongInt(Cardinal(v21) shl (3 and 31));
    D.ResultWord(v14);
    D.ResultWord(v17);
    D.ResultWord(v19);
    D.ResultWord(0);
    D.ResultWord(v22);
    D.BitTransfer(False);
    v23 := D.Words[D.Check(D.Frame^+10)];
    v24 := D.Words[D.Global(7)];
    D.ForwardWords(v23,v24,7);
    v25 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v25)+0)] := 14;
    v26 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v26)+2)] := 0;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := LongInt(Cardinal(v28) shl (2 and 31));
    D.Words[D.Check(Int64(v27)+5)] := v29;
    v30 := D.Words[D.Check(D.Frame^)];
    v31 := D.Words[D.Check(Int64(v30)+13)];
    v32 := D.Words[D.Check(Int64(v31)+0)];
    v33 := Ord(v32=0);
    if v33=0 then begin D.Step(6850); goto B6850 end else begin D.Step(6843); goto B6843 end;
  B6843:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    begin D.Step(6854); goto B6854 end;
  B6850:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 6854;
    D.Invoke(D.Target(3),21);
    Exit;
  B6854:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+15)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 6864;
    D.Invoke(D.Target(5),18);
    Exit;
  B6864:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.ExternalWord(D.Target(2),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+3)] := 9;
    v3 := D.ExternalWord(D.Target(2),3);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.ExternalWord(D.Target(2),3);
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    PC := 6890;
    D.Invoke(D.Target(2),3);
    Exit;
  B6890:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(2),3);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 6900;
    D.Invoke(D.Target(2),5);
    Exit;
  B6900:
    v1 := D.ExternalWord(D.Target(3),30);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    D.ForwardWords(v1,v3,4);
    v4 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Global(7)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(Int64(v7)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (7));
    v12 := LongInt(Int64(v11) + (1));
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := LongInt(Int64(v15) - (v17));
    v19 := LongInt(Int64(v18) + (1));
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v19);
    D.ResultWord(4);
    PC := 6947;
    D.Invoke(D.Target(7),10);
    Exit;
  B6947:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) - (v8));
    if (v9<0) or (v9>999) then D.Trap('range');
    v10 := LongInt(Int64(v4) + (v9));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := LongInt(Int64(v15) + (1));
    D.ForwardWords(v2,v10,v16);
    v17 := D.Words[D.Check(D.Frame^+6)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := LongInt(Int64(v17) + (5));
    v19 := LongInt(Int64(v18) + (1));
    v20 := -(1);
    D.Words[D.Check(Int64(v19)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+12)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v22);
    D.ResultWord(4);
    PC := 6987;
    D.Invoke(D.Target(7),10);
    Exit;
  B6987:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+12)] := 0;
    begin D.Step(6995); goto B6995 end;
  B6995:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7057); goto B7057 end else begin D.Step(7000); goto B7000 end;
  B7000:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.ResultWord(v6);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 7011;
    D.Invoke(D.Target(2),3);
    Exit;
  B7011:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := D.Check(v6);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(Int64(v10)+(v8))];
    D.ResultWord(v11);
    PC := 7024;
    D.Invoke(D.Target(2),5);
    Exit;
  B7024:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(7032); goto B7032 end;
  B7032:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7045); goto B7045 end else begin D.Step(7037); goto B7037 end;
  B7037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7039;
    D.Enter(5,D.Frame^);
    Exit;
  B7039:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(7032); goto B7032 end;
  B7045:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(6995); goto B6995 end;
  B7057:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7061;
    D.Invoke(D.Target(2),5);
    Exit;
  B7061:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7076); goto B7076 end else begin D.Step(7071); goto B7071 end;
  B7071:
    D.ResultWord(69);
    PC := 7074;
    D.Enter(7,D.Frame^);
    Exit;
  B7074:
    begin D.Step(7089); goto B7089 end;
  B7076:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7089); goto B7089 end else begin D.Step(7081); goto B7081 end;
  B7081:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7083;
    D.Enter(5,D.Frame^);
    Exit;
  B7083:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(7076); goto B7076 end;
  B7089:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 7099;
    D.Invoke(D.Target(2),5);
    Exit;
  B7099:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B7100, B7111, B7115, B7117, B7122, B7134, B7139, B7145, B7148, B7156, B7162, B7172, B7178, B7188, B7199, B7204, B7206, B7212;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7100: goto B7100;
      7111: goto B7111;
      7115: goto B7115;
      7117: goto B7117;
      7122: goto B7122;
      7134: goto B7134;
      7139: goto B7139;
      7145: goto B7145;
      7148: goto B7148;
      7156: goto B7156;
      7162: goto B7162;
      7172: goto B7172;
      7178: goto B7178;
      7188: goto B7188;
      7199: goto B7199;
      7204: goto B7204;
      7206: goto B7206;
      7212: goto B7212;
    else D.Trap('invalid continuation') end;
  B7100:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(7115); goto B7115 end end else begin D.Step(7111); goto B7111 end;
  B7111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(7115); goto B7115 end;
  B7115:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7122); goto B7122 end else begin D.Step(7117); goto B7117 end;
  B7117:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(7134); goto B7134 end;
  B7122:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) - (v5));
    if (v6<0) or (v6>999) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v6))];
    D.Words[D.Check(D.Frame^+4)] := v7;
    begin D.Step(7134); goto B7134 end;
  B7134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(7178); goto B7178 end else begin D.Step(7139); goto B7139 end;
  B7139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(7148); goto B7148 end else begin D.Step(7145); goto B7145 end;
  B7145:
    D.Trap('TRAP 72');
    Exit;
  B7148:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+12)] := 0;
    begin D.Step(7156); goto B7156 end;
  B7156:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7172); goto B7172 end else begin D.Step(7162); goto B7162 end;
  B7162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (12));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(7156); goto B7156 end;
  B7172:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(7199); goto B7199 end;
  B7178:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7199); goto B7199 end else begin D.Step(7188); goto B7188 end;
  B7188:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Pool()+75;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7199;
    D.Enter(2,D.Frame^);
    Exit;
  B7199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7212); goto B7212 end else begin D.Step(7204); goto B7204 end;
  B7204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7206;
    D.Enter(5,D.Frame^);
    Exit;
  B7206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(7199); goto B7199 end;
  B7212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B7213, B7248, B7257, B7258, B7263, B7279, B7298, B7310, B7317, B7320, B7321, B7327, B7336, B7342, B7348, B7356, B7364, B7370, B7373, B7384, B7398, B7406, B7412, B7415, B7426, B7429, B7434, B7439, B7441, B7446, B7448, B7453, B7462, B7467, B7480, B7491, B7506, B7509, B7517, B7522, B7525, B7533, B7538, B7543, B7553, B7562, B7572, B7577, B7591, B7597, B7599, B7603, B7604, B7606;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7213: goto B7213;
      7248: goto B7248;
      7257: goto B7257;
      7258: goto B7258;
      7263: goto B7263;
      7279: goto B7279;
      7298: goto B7298;
      7310: goto B7310;
      7317: goto B7317;
      7320: goto B7320;
      7321: goto B7321;
      7327: goto B7327;
      7336: goto B7336;
      7342: goto B7342;
      7348: goto B7348;
      7356: goto B7356;
      7364: goto B7364;
      7370: goto B7370;
      7373: goto B7373;
      7384: goto B7384;
      7398: goto B7398;
      7406: goto B7406;
      7412: goto B7412;
      7415: goto B7415;
      7426: goto B7426;
      7429: goto B7429;
      7434: goto B7434;
      7439: goto B7439;
      7441: goto B7441;
      7446: goto B7446;
      7448: goto B7448;
      7453: goto B7453;
      7462: goto B7462;
      7467: goto B7467;
      7480: goto B7480;
      7491: goto B7491;
      7506: goto B7506;
      7509: goto B7509;
      7517: goto B7517;
      7522: goto B7522;
      7525: goto B7525;
      7533: goto B7533;
      7538: goto B7538;
      7543: goto B7543;
      7553: goto B7553;
      7562: goto B7562;
      7572: goto B7572;
      7577: goto B7577;
      7591: goto B7591;
      7597: goto B7597;
      7599: goto B7599;
      7603: goto B7603;
      7604: goto B7604;
      7606: goto B7606;
    else D.Trap('invalid continuation') end;
  B7213:
    D.Reserve(17);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1000);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+16)] := v4;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    v5 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+19)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    PC := 7248;
    D.Invoke(D.Target(3),14);
    Exit;
  B7248:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 7257;
    D.Invoke(D.Target(2),7);
    Exit;
  B7257:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    begin D.Step(7258); goto B7258 end;
  B7258:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 7263;
    D.Invoke(D.Target(3),24);
    Exit;
  B7263:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+20)] := 999;
    begin D.Step(7279); goto B7279 end;
  B7279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>999) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(7279); goto B7279 end else begin D.Step(7298); goto B7298 end;
  B7298:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7321); goto B7321 end else begin D.Step(7310); goto B7310 end;
  B7310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7317;
    D.Invoke(D.Target(2),10);
    Exit;
  B7317:
    D.ResultWord(0);
    PC := 7320;
    D.Enter(43,D.Frame^);
    Exit;
  B7320:
    D.ReturnFrame();
    Exit;
  B7321:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7533); goto B7533 end else begin D.Step(7327); goto B7327 end;
  B7327:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(7522); goto B7522 end else begin D.Step(7336); goto B7336 end;
  B7336:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(7342); goto B7342 end;
  B7342:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7517); goto B7517 end else begin D.Step(7348); goto B7348 end;
  B7348:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(7506); goto B7506 end else begin D.Step(7356); goto B7356 end;
  B7356:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7364;
    D.Invoke(D.Target(2),10);
    Exit;
  B7364:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7370;
    D.Invoke(D.Target(3),16);
    Exit;
  B7370:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7384); goto B7384 end else begin D.Step(7373); goto B7373 end;
  B7373:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Pool()+80;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7384;
    D.Enter(2,D.Frame^);
    Exit;
  B7384:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(7429); goto B7429 end else begin D.Step(7398); goto B7398 end;
  B7398:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7406;
    D.Invoke(D.Target(2),10);
    Exit;
  B7406:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7412;
    D.Invoke(D.Target(3),16);
    Exit;
  B7412:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7426); goto B7426 end else begin D.Step(7415); goto B7415 end;
  B7415:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Pool()+88;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7426;
    D.Enter(2,D.Frame^);
    Exit;
  B7426:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(7429); goto B7429 end;
  B7429:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7434); goto B7434 end;
  B7434:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7441); goto B7441 end else begin D.Step(7439); goto B7439 end;
  B7439:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(7441); goto B7441 end;
  B7441:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(7448); goto B7448 end else begin D.Step(7446); goto B7446 end;
  B7446:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(7448); goto B7448 end;
  B7448:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7453); goto B7453 end;
  B7453:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (999));
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7462); goto B7462 end;
  B7462:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7467); goto B7467 end;
  B7467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    if (v4<0) or (v4>999) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(7491); goto B7491 end else begin D.Step(7480); goto B7480 end;
  B7480:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Pool()+96;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7491;
    D.Enter(2,D.Frame^);
    Exit;
  B7491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    if (v4<0) or (v4>999) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+(v4))] := v5;
    v6 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(7462); goto B7462 end;
  B7506:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 7509;
    D.Enter(5,D.Frame^);
    Exit;
  B7509:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(7342); goto B7342 end;
  B7517:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7525); goto B7525 end;
  B7522:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 7525;
    D.Enter(5,D.Frame^);
    Exit;
  B7525:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    begin D.Step(7321); goto B7321 end;
  B7533:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 7538;
    D.Invoke(D.Target(3),25);
    Exit;
  B7538:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(7553); goto B7553 end else begin D.Step(7543); goto B7543 end;
  B7543:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (999));
    v4 := Ord(v1 <= v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(7577); goto B7577 end else begin D.Step(7553); goto B7553 end;
  B7553:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 999);
    if v4=0 then begin D.Step(7572); goto B7572 end else begin D.Step(7562); goto B7562 end;
  B7562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+101;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7572;
    D.Enter(2,D.Frame^);
    Exit;
  B7572:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7258); goto B7258 end;
  B7577:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.ExternalWord(D.Target(3),30);
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7591;
    D.Invoke(D.Target(2),10);
    Exit;
  B7591:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7597;
    D.Invoke(D.Target(3),16);
    Exit;
  B7597:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7604); goto B7604 end else begin D.Step(7599); goto B7599 end;
  B7599:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7603;
    D.Enter(43,D.Frame^);
    Exit;
  B7603:
    D.ReturnFrame();
    Exit;
  B7604:
    PC := 7606;
    D.Enter(42,D.Frame^);
    Exit;
  B7606:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B7607, B7628, B7632, B7643, B7650, B7657, B7665, B7674, B7681, B7708, B7713, B7719, B7723, B7731, B7734, B7737, B7745, B7746, B7754;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7607: goto B7607;
      7628: goto B7628;
      7632: goto B7632;
      7643: goto B7643;
      7650: goto B7650;
      7657: goto B7657;
      7665: goto B7665;
      7674: goto B7674;
      7681: goto B7681;
      7708: goto B7708;
      7713: goto B7713;
      7719: goto B7719;
      7723: goto B7723;
      7731: goto B7731;
      7734: goto B7734;
      7737: goto B7737;
      7745: goto B7745;
      7746: goto B7746;
      7754: goto B7754;
    else D.Trap('invalid continuation') end;
  B7607:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    PC := 7628;
    D.Invoke(D.Target(2),6);
    Exit;
  B7628:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(7643); goto B7643 end else begin D.Step(7632); goto B7632 end;
  B7632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7643;
    D.Enter(2,D.Frame^);
    Exit;
  B7643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7650;
    D.Invoke(D.Target(3),39);
    Exit;
  B7650:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7657;
    D.Invoke(D.Target(2),10);
    Exit;
  B7657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 7665;
    D.Invoke(D.Target(2),7);
    Exit;
  B7665:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 7674;
    D.Invoke(D.Target(3),14);
    Exit;
  B7674:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7681;
    D.Invoke(D.Target(3),18);
    Exit;
  B7681:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(3),17);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(3),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (4 and 31));
    v9 := LongInt(Int64(v2) + (v8));
    v10 := LongInt(Int64(v9) + (7));
    D.ForwardWords(v1,v10,7);
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    PC := 7708;
    D.Invoke(D.Target(3),19);
    Exit;
  B7708:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7719); goto B7719 end else begin D.Step(7713); goto B7713 end;
  B7713:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(7723); goto B7723 end;
  B7719:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 7723;
    D.Invoke(D.Target(3),21);
    Exit;
  B7723:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7731;
    D.Invoke(D.Target(5),18);
    Exit;
  B7731:
    PC := 7734;
    D.Invoke(D.Target(5),19);
    Exit;
  B7734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(7746); goto B7746 end else begin D.Step(7737); goto B7737 end;
  B7737:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(23);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7745;
    D.Invoke(D.Target(5),9);
    Exit;
  B7745:
    D.ReturnFrame();
    Exit;
  B7746:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(25);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7754;
    D.Invoke(D.Target(5),9);
    Exit;
  B7754:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B7755, B7777, B7787, B7794, B7803, B7810, B7816, B7819, B7827, B7831, B7839, B7841, B7848, B7851, B7852, B7860, B7864, B7872, B7873, B7880, B7881, B7891;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7755: goto B7755;
      7777: goto B7777;
      7787: goto B7787;
      7794: goto B7794;
      7803: goto B7803;
      7810: goto B7810;
      7816: goto B7816;
      7819: goto B7819;
      7827: goto B7827;
      7831: goto B7831;
      7839: goto B7839;
      7841: goto B7841;
      7848: goto B7848;
      7851: goto B7851;
      7852: goto B7852;
      7860: goto B7860;
      7864: goto B7864;
      7872: goto B7872;
      7873: goto B7873;
      7880: goto B7880;
      7881: goto B7881;
      7891: goto B7891;
    else D.Trap('invalid continuation') end;
  B7755:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+107;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    PC := 7777;
    D.Invoke(D.Target(2),6);
    Exit;
  B7777:
    v1 := D.Argument();
    if (v1<0) or (v1>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7787;
    D.Invoke(D.Target(3),39);
    Exit;
  B7787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7803); goto B7803 end else begin D.Step(7794); goto B7794 end;
  B7794:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+4)] := 1;
    begin D.Step(7810); goto B7810 end;
  B7803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7810;
    D.Invoke(D.Target(2),10);
    Exit;
  B7810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(7881); goto B7881 end else begin D.Step(7816); goto B7816 end;
  B7816:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 7827;
    D.Invoke(D.Target(2),7);
    Exit;
  B7827:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then begin D.Step(7841); goto B7841 end else begin D.Step(7831); goto B7831 end;
  B7831:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7839;
    D.Invoke(D.Target(5),9);
    Exit;
  B7839:
    begin D.Step(7848); goto B7848 end;
  B7841:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7848;
    D.Invoke(D.Target(5),9);
    Exit;
  B7848:
    PC := 7851;
    D.Invoke(D.Target(5),19);
    Exit;
  B7851:
    D.ReturnFrame();
    Exit;
  B7852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 7860;
    D.Invoke(D.Target(2),7);
    Exit;
  B7860:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then begin D.Step(7873); goto B7873 end else begin D.Step(7864); goto B7864 end;
  B7864:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7872;
    D.Invoke(D.Target(5),9);
    Exit;
  B7872:
    D.ReturnFrame();
    Exit;
  B7873:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7880;
    D.Invoke(D.Target(5),9);
    Exit;
  B7880:
    D.ReturnFrame();
    Exit;
  B7881:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7891;
    D.Enter(2,D.Frame^);
    Exit;
  B7891:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B7892, B7905, B7911, B7914, B7924, B7929, B7939;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7892: goto B7892;
      7905: goto B7905;
      7911: goto B7911;
      7914: goto B7914;
      7924: goto B7924;
      7929: goto B7929;
      7939: goto B7939;
    else D.Trap('invalid continuation') end;
  B7892:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7905;
    D.Invoke(D.Target(2),10);
    Exit;
  B7905:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7911;
    D.Invoke(D.Target(3),16);
    Exit;
  B7911:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7924); goto B7924 end else begin D.Step(7914); goto B7914 end;
  B7914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+109;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7924;
    D.Enter(2,D.Frame^);
    Exit;
  B7924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7939); goto B7939 end else begin D.Step(7929); goto B7929 end;
  B7929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+117;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7939;
    D.Enter(2,D.Frame^);
    Exit;
  B7939:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B7940, B7953, B7960, B7967, B7970, B7971, B7974;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7940: goto B7940;
      7953: goto B7953;
      7960: goto B7960;
      7967: goto B7967;
      7970: goto B7970;
      7971: goto B7971;
      7974: goto B7974;
    else D.Trap('invalid continuation') end;
  B7940:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(7971); goto B7971 end else begin D.Step(7953); goto B7953 end;
  B7953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7960;
    D.Invoke(D.Target(2),10);
    Exit;
  B7960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7967;
    D.Invoke(D.Target(5),9);
    Exit;
  B7967:
    PC := 7970;
    D.Invoke(D.Target(5),20);
    Exit;
  B7970:
    D.ReturnFrame();
    Exit;
  B7971:
    D.ResultWord(71);
    PC := 7974;
    D.Enter(7,D.Frame^);
    Exit;
  B7974:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B7975, B7988, B7992, B8001, B8005, B8012, B8019, B8026, B8029, B8031, B8034, B8044;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7975: goto B7975;
      7988: goto B7988;
      7992: goto B7992;
      8001: goto B8001;
      8005: goto B8005;
      8012: goto B8012;
      8019: goto B8019;
      8026: goto B8026;
      8029: goto B8029;
      8031: goto B8031;
      8034: goto B8034;
      8044: goto B8044;
    else D.Trap('invalid continuation') end;
  B7975:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v2;
    PC := 7988;
    D.Invoke(D.Target(2),3);
    Exit;
  B7988:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 7992;
    D.Invoke(D.Target(2),3);
    Exit;
  B7992:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8001;
    D.Invoke(D.Target(2),11);
    Exit;
  B8001:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8005;
    D.Invoke(D.Target(2),5);
    Exit;
  B8005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(8031); goto B8031 end else begin D.Step(8012); goto B8012 end;
  B8012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8019;
    D.Invoke(D.Target(2),10);
    Exit;
  B8019:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 8026;
    D.Invoke(D.Target(5),9);
    Exit;
  B8026:
    PC := 8029;
    D.Invoke(D.Target(5),20);
    Exit;
  B8029:
    begin D.Step(8034); goto B8034 end;
  B8031:
    D.ResultWord(72);
    PC := 8034;
    D.Enter(7,D.Frame^);
    Exit;
  B8034:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 8044;
    D.Invoke(D.Target(2),5);
    Exit;
  B8044:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B8045, B8050;
  var v1: LongInt;
  begin
    case PC of
      8045: goto B8045;
      8050: goto B8050;
    else D.Trap('invalid continuation') end;
  B8045:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B8050:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B8051, B8056;
  var v1: LongInt;
  begin
    case PC of
      8051: goto B8051;
      8056: goto B8056;
    else D.Trap('invalid continuation') end;
  B8051:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B8056:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B8057, B8062;
  var v1: LongInt;
  begin
    case PC of
      8057: goto B8057;
      8062: goto B8062;
    else D.Trap('invalid continuation') end;
  B8057:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B8062:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B8063, B8087, B8091, B8102, B8105, B8108, B8110, B8116, B8120, B8123, B8125, B8129, B8134, B8136, B8142, B8145, B8147, B8149, B8151, B8154, B8156, B8160, B8165, B8167, B8173, B8176, B8178, B8181, B8183, B8186, B8188, B8191, B8193, B8196, B8198, B8201, B8203, B8208, B8210, B8213, B8215, B8218, B8220, B8223, B8225, B8228, B8230, B8234, B8236, B8240, B8242, B8246, B8248, B8252, B8254, B8257, B8259, B8262, B8264, B8267, B8269, B8272, B8274, B8282, B8285, B8287, B8290, B8292, B8295, B8297, B8300, B8302, B8305, B8307, B8310, B8312, B8313, B8322;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8063: goto B8063;
      8087: goto B8087;
      8091: goto B8091;
      8102: goto B8102;
      8105: goto B8105;
      8108: goto B8108;
      8110: goto B8110;
      8116: goto B8116;
      8120: goto B8120;
      8123: goto B8123;
      8125: goto B8125;
      8129: goto B8129;
      8134: goto B8134;
      8136: goto B8136;
      8142: goto B8142;
      8145: goto B8145;
      8147: goto B8147;
      8149: goto B8149;
      8151: goto B8151;
      8154: goto B8154;
      8156: goto B8156;
      8160: goto B8160;
      8165: goto B8165;
      8167: goto B8167;
      8173: goto B8173;
      8176: goto B8176;
      8178: goto B8178;
      8181: goto B8181;
      8183: goto B8183;
      8186: goto B8186;
      8188: goto B8188;
      8191: goto B8191;
      8193: goto B8193;
      8196: goto B8196;
      8198: goto B8198;
      8201: goto B8201;
      8203: goto B8203;
      8208: goto B8208;
      8210: goto B8210;
      8213: goto B8213;
      8215: goto B8215;
      8218: goto B8218;
      8220: goto B8220;
      8223: goto B8223;
      8225: goto B8225;
      8228: goto B8228;
      8230: goto B8230;
      8234: goto B8234;
      8236: goto B8236;
      8240: goto B8240;
      8242: goto B8242;
      8246: goto B8246;
      8248: goto B8248;
      8252: goto B8252;
      8254: goto B8254;
      8257: goto B8257;
      8259: goto B8259;
      8262: goto B8262;
      8264: goto B8264;
      8267: goto B8267;
      8269: goto B8269;
      8272: goto B8272;
      8274: goto B8274;
      8282: goto B8282;
      8285: goto B8285;
      8287: goto B8287;
      8290: goto B8290;
      8292: goto B8292;
      8295: goto B8295;
      8297: goto B8297;
      8300: goto B8300;
      8302: goto B8302;
      8305: goto B8305;
      8307: goto B8307;
      8310: goto B8310;
      8312: goto B8312;
      8313: goto B8313;
      8322: goto B8322;
    else D.Trap('invalid continuation') end;
  B8063:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+125;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.ExternalWord(D.Target(3),30);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.ExternalWord(D.Target(2),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v8 <> 1);
    if v9=0 then begin D.Step(8091); goto B8091 end else begin D.Step(8087); goto B8087 end;
  B8087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(15)] := v2;
    begin D.Step(8091); goto B8091 end;
  B8091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=91));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(8312); goto B8312 end else begin D.Step(8102); goto B8102 end;
  B8102:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8108;
    D.Enter(28,D.Frame^);
    Exit;
  B8108:
    begin D.Step(8322); goto B8322 end;
  B8110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 8116;
    D.Invoke(D.Target(3),7);
    Exit;
  B8116:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(8322); goto B8322 end;
  B8120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8123;
    D.Enter(46,D.Frame^);
    Exit;
  B8123:
    begin D.Step(8322); goto B8322 end;
  B8125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8129); goto B8129 end;
  B8129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8322); goto B8322 end else begin D.Step(8134); goto B8134 end;
  B8134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8136;
    D.Enter(5,D.Frame^);
    Exit;
  B8136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8129); goto B8129 end;
  B8142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8145;
    D.Enter(31,D.Frame^);
    Exit;
  B8145:
    begin D.Step(8322); goto B8322 end;
  B8147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8149;
    D.Enter(11,D.Frame^);
    Exit;
  B8149:
    begin D.Step(8322); goto B8322 end;
  B8151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8154;
    D.Enter(32,D.Frame^);
    Exit;
  B8154:
    begin D.Step(8322); goto B8322 end;
  B8156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8160); goto B8160 end;
  B8160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8322); goto B8322 end else begin D.Step(8165); goto B8165 end;
  B8165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8167;
    D.Enter(5,D.Frame^);
    Exit;
  B8167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8160); goto B8160 end;
  B8173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8176;
    D.Enter(16,D.Frame^);
    Exit;
  B8176:
    begin D.Step(8322); goto B8322 end;
  B8178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8181;
    D.Enter(18,D.Frame^);
    Exit;
  B8181:
    begin D.Step(8322); goto B8322 end;
  B8183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8186;
    D.Enter(18,D.Frame^);
    Exit;
  B8186:
    begin D.Step(8322); goto B8322 end;
  B8188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8191;
    D.Enter(19,D.Frame^);
    Exit;
  B8191:
    begin D.Step(8322); goto B8322 end;
  B8193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8196;
    D.Enter(19,D.Frame^);
    Exit;
  B8196:
    begin D.Step(8322); goto B8322 end;
  B8198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8201;
    D.Enter(23,D.Frame^);
    Exit;
  B8201:
    begin D.Step(8322); goto B8322 end;
  B8203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 8208;
    D.Enter(36,D.Frame^);
    Exit;
  B8208:
    begin D.Step(8322); goto B8322 end;
  B8210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8213;
    D.Enter(37,D.Frame^);
    Exit;
  B8213:
    begin D.Step(8322); goto B8322 end;
  B8215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8218;
    D.Enter(41,D.Frame^);
    Exit;
  B8218:
    begin D.Step(8322); goto B8322 end;
  B8220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8223;
    D.Enter(39,D.Frame^);
    Exit;
  B8223:
    begin D.Step(8322); goto B8322 end;
  B8225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8228;
    D.Enter(40,D.Frame^);
    Exit;
  B8228:
    begin D.Step(8322); goto B8322 end;
  B8230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 8234;
    D.Enter(44,D.Frame^);
    Exit;
  B8234:
    begin D.Step(8322); goto B8322 end;
  B8236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 8240;
    D.Enter(44,D.Frame^);
    Exit;
  B8240:
    begin D.Step(8322); goto B8322 end;
  B8242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 8246;
    D.Enter(45,D.Frame^);
    Exit;
  B8246:
    begin D.Step(8322); goto B8322 end;
  B8248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 8252;
    D.Enter(45,D.Frame^);
    Exit;
  B8252:
    begin D.Step(8322); goto B8322 end;
  B8254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8257;
    D.Enter(26,D.Frame^);
    Exit;
  B8257:
    begin D.Step(8322); goto B8322 end;
  B8259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8262;
    D.Enter(24,D.Frame^);
    Exit;
  B8262:
    begin D.Step(8322); goto B8322 end;
  B8264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8267;
    D.Enter(24,D.Frame^);
    Exit;
  B8267:
    begin D.Step(8322); goto B8322 end;
  B8269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8272;
    D.Enter(27,D.Frame^);
    Exit;
  B8272:
    begin D.Step(8322); goto B8322 end;
  B8274:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v3;
    begin D.Step(8322); goto B8322 end;
  B8282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8285;
    D.Enter(29,D.Frame^);
    Exit;
  B8285:
    begin D.Step(8322); goto B8322 end;
  B8287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8290;
    D.Enter(47,D.Frame^);
    Exit;
  B8290:
    begin D.Step(8322); goto B8322 end;
  B8292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8295;
    D.Enter(48,D.Frame^);
    Exit;
  B8295:
    begin D.Step(8322); goto B8322 end;
  B8297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8300;
    D.Enter(49,D.Frame^);
    Exit;
  B8300:
    begin D.Step(8322); goto B8322 end;
  B8302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8305;
    D.Enter(50,D.Frame^);
    Exit;
  B8305:
    begin D.Step(8322); goto B8322 end;
  B8307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8310;
    D.Enter(51,D.Frame^);
    Exit;
  B8310:
    begin D.Step(8322); goto B8322 end;
  B8312:
    v1 := D.Argument();
    begin D.Step(8313); goto B8313 end;
  B8313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 8322;
    D.Enter(2,D.Frame^);
    Exit;
  B8322:
    v1 := D.ExternalWord(D.Target(3),30);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B8333, B8341, B8342, B8367;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8333: goto B8333;
      8341: goto B8341;
      8342: goto B8342;
      8367: goto B8367;
    else D.Trap('invalid continuation') end;
  B8333:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(3),28);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8342); goto B8342 end else begin D.Step(8341); goto B8341 end;
  B8341:
    D.ReturnFrame();
    Exit;
  B8342:
    v1 := D.ExternalWord(D.Target(3),11);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(3),29);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 8367;
    D.Invoke(D.Target(5),10);
    Exit;
  B8367:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B8368, B8389, B8390, B8400, B8406, B8413, B8415, B8418, B8427, B8436, B8438, B8447, B8456, B8460, B8462, B8503, B8513, B8520, B8528, B8533, B8543, B8553, B8560, B8567, B8569, B8587, B8618, B8625, B8627, B8629, B8636, B8641, B8651, B8661, B8668, B8675, B8695, B8702;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      8368: goto B8368;
      8389: goto B8389;
      8390: goto B8390;
      8400: goto B8400;
      8406: goto B8406;
      8413: goto B8413;
      8415: goto B8415;
      8418: goto B8418;
      8427: goto B8427;
      8436: goto B8436;
      8438: goto B8438;
      8447: goto B8447;
      8456: goto B8456;
      8460: goto B8460;
      8462: goto B8462;
      8503: goto B8503;
      8513: goto B8513;
      8520: goto B8520;
      8528: goto B8528;
      8533: goto B8533;
      8543: goto B8543;
      8553: goto B8553;
      8560: goto B8560;
      8567: goto B8567;
      8569: goto B8569;
      8587: goto B8587;
      8618: goto B8618;
      8625: goto B8625;
      8627: goto B8627;
      8629: goto B8629;
      8636: goto B8636;
      8641: goto B8641;
      8651: goto B8651;
      8661: goto B8661;
      8668: goto B8668;
      8675: goto B8675;
      8695: goto B8695;
      8702: goto B8702;
    else D.Trap('invalid continuation') end;
  B8368:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.ExternalWord(D.Target(3),28);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(8390); goto B8390 end else begin D.Step(8389); goto B8389 end;
  B8389:
    D.ReturnFrame();
    Exit;
  B8390:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(8400); goto B8400 end;
  B8400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8702); goto B8702 end else begin D.Step(8406); goto B8406 end;
  B8406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(8418); goto B8418 end else begin D.Step(8413); goto B8413 end;
  B8413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8415;
    D.Enter(5,D.Frame^);
    Exit;
  B8415:
    begin D.Step(8695); goto B8695 end;
  B8418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8438); goto B8438 end else begin D.Step(8427); goto B8427 end;
  B8427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 8436;
    D.Enter(2,D.Frame^);
    Exit;
  B8436:
    begin D.Step(8675); goto B8675 end;
  B8438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8675); goto B8675 end else begin D.Step(8447); goto B8447 end;
  B8447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8675); goto B8675 end else begin D.Step(8456); goto B8456 end;
  B8456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8460;
    D.Invoke(D.Target(3),11);
    Exit;
  B8460:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8569); goto B8569 end else begin D.Step(8462); goto B8462 end;
  B8462:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.ForwardWords(v1,v6,7);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v7,v8,7);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := LongInt(Int64(v11) + (8));
    D.Words[D.Check(Int64(v9)+5)] := v12;
    v13 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v13)+2)] := 0;
    v14 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v14)+0)] := 1;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(4);
    PC := 8503;
    D.Invoke(D.Target(5),9);
    Exit;
  B8503:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 8513;
    D.Invoke(D.Target(5),9);
    Exit;
  B8513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8520;
    D.Invoke(D.Target(3),31);
    Exit;
  B8520:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 8528;
    D.Invoke(D.Target(5),9);
    Exit;
  B8528:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 8533;
    D.Invoke(D.Target(5),49);
    Exit;
  B8533:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 8543;
    D.Invoke(D.Target(5),9);
    Exit;
  B8543:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 8553;
    D.Invoke(D.Target(5),9);
    Exit;
  B8553:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 8560;
    D.Invoke(D.Target(5),9);
    Exit;
  B8560:
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8567;
    D.Invoke(D.Target(5),29);
    Exit;
  B8567:
    begin D.Step(8675); goto B8675 end;
  B8569:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(3),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 = 4);
    if v7=0 then begin D.Step(8675); goto B8675 end else begin D.Step(8587); goto B8587 end;
  B8587:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := 11;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.ExternalWord(D.Target(3),9);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.ExternalWord(D.Target(3),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v6)+Int64(v8)*7);
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v5)+5)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 8618;
    D.Invoke(D.Target(3),33);
    Exit;
  B8618:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8627); goto B8627 end end else begin D.Step(8625); goto B8625 end;
  B8625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    begin D.Step(8627); goto B8627 end;
  B8627:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8636); goto B8636 end else begin D.Step(8629); goto B8629 end;
  B8629:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 8636;
    D.Invoke(D.Target(5),9);
    Exit;
  B8636:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 8641;
    D.Invoke(D.Target(5),49);
    Exit;
  B8641:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 8651;
    D.Invoke(D.Target(5),9);
    Exit;
  B8651:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 8661;
    D.Invoke(D.Target(5),9);
    Exit;
  B8661:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 8668;
    D.Invoke(D.Target(5),9);
    Exit;
  B8668:
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8675;
    D.Invoke(D.Target(5),29);
    Exit;
  B8675:
    v1 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v2)+1)] := 8;
    v3 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v3)+2)] := 8;
    v4 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v4)+3)] := 0;
    begin D.Step(8695); goto B8695 end;
  B8695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8400); goto B8400 end;
  B8702:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B8703, B8717, B8720, B8726, B8731, B8733, B8739, B8743, B8744, B8750, B8760, B8764, B8765, B8774, B8777, B8788, B8791, B8814, B8822, B8836, B8839, B8846, B8850, B8851, B8857;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8703: goto B8703;
      8717: goto B8717;
      8720: goto B8720;
      8726: goto B8726;
      8731: goto B8731;
      8733: goto B8733;
      8739: goto B8739;
      8743: goto B8743;
      8744: goto B8744;
      8750: goto B8750;
      8760: goto B8760;
      8764: goto B8764;
      8765: goto B8765;
      8774: goto B8774;
      8777: goto B8777;
      8788: goto B8788;
      8791: goto B8791;
      8814: goto B8814;
      8822: goto B8822;
      8836: goto B8836;
      8839: goto B8839;
      8846: goto B8846;
      8850: goto B8850;
      8851: goto B8851;
      8857: goto B8857;
    else D.Trap('invalid continuation') end;
  B8703:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 70);
    if v3=0 then begin D.Step(8720); goto B8720 end else begin D.Step(8717); goto B8717 end;
  B8717:
    D.Trap('TRAP 72');
    Exit;
  B8720:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8726); goto B8726 end;
  B8726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8739); goto B8739 end else begin D.Step(8731); goto B8731 end;
  B8731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8733;
    D.Enter(5,D.Frame^);
    Exit;
  B8733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8726); goto B8726 end;
  B8739:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8744); goto B8744 end else begin D.Step(8743); goto B8743 end;
  B8743:
    D.ReturnFrame();
    Exit;
  B8744:
    v1 := D.ExternalWord(D.Target(3),28);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8765); goto B8765 end else begin D.Step(8750); goto B8750 end;
  B8750:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 8760;
    D.Invoke(D.Target(5),9);
    Exit;
  B8760:
    D.ResultWord(0);
    PC := 8764;
    D.Invoke(D.Target(5),15);
    Exit;
  B8764:
    D.ReturnFrame();
    Exit;
  B8765:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8777); goto B8777 end else begin D.Step(8774); goto B8774 end;
  B8774:
    D.Trap('TRAP 72');
    Exit;
  B8777:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(8791); goto B8791 end else begin D.Step(8788); goto B8788 end;
  B8788:
    D.Trap('TRAP 72');
    Exit;
  B8791:
    v1 := D.ExternalWord(D.Target(3),11);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(3),29);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.ResultWord(0);
    PC := 8814;
    D.Invoke(D.Target(5),11);
    Exit;
  B8814:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 8822;
    D.Enter(6,D.Frame^);
    Exit;
  B8822:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(3),29);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(8839); goto B8839 end else begin D.Step(8836); goto B8836 end;
  B8836:
    D.ResultWord(70);
    PC := 8839;
    D.Enter(7,D.Frame^);
    Exit;
  B8839:
    v1 := D.ExternalWord(D.Target(3),28);
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8851); goto B8851 end else begin D.Step(8846); goto B8846 end;
  B8846:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8850;
    D.Invoke(D.Target(5),15);
    Exit;
  B8850:
    D.ReturnFrame();
    Exit;
  B8851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 8857;
    D.Invoke(D.Target(5),14);
    Exit;
  B8857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B8858, B8871, B8874, B8884, B8887, B8899, B8905, B8916, B8919, B8930, B8933, B8947, B8950, B8972, B9028, B9033, B9035, B9038, B9043, B9045, B9047, B9056;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8858: goto B8858;
      8871: goto B8871;
      8874: goto B8874;
      8884: goto B8884;
      8887: goto B8887;
      8899: goto B8899;
      8905: goto B8905;
      8916: goto B8916;
      8919: goto B8919;
      8930: goto B8930;
      8933: goto B8933;
      8947: goto B8947;
      8950: goto B8950;
      8972: goto B8972;
      9028: goto B9028;
      9033: goto B9033;
      9035: goto B9035;
      9038: goto B9038;
      9043: goto B9043;
      9045: goto B9045;
      9047: goto B9047;
      9056: goto B9056;
    else D.Trap('invalid continuation') end;
  B8858:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),29);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8874); goto B8874 end else begin D.Step(8871); goto B8871 end;
  B8871:
    D.Trap('TRAP 72');
    Exit;
  B8874:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 70);
    if v3=0 then begin D.Step(8887); goto B8887 end else begin D.Step(8884); goto B8884 end;
  B8884:
    D.Trap('TRAP 72');
    Exit;
  B8887:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 69);
    if v4=0 then begin D.Step(8905); goto B8905 end else begin D.Step(8899); goto B8899 end;
  B8899:
    D.Words[D.ExternalAddress(D.Target(3),28)] := 0;
    begin D.Step(8972); goto B8972 end;
  B8905:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(8919); goto B8919 end else begin D.Step(8916); goto B8916 end;
  B8916:
    D.Trap('TRAP 72');
    Exit;
  B8919:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(8933); goto B8933 end else begin D.Step(8930); goto B8930 end;
  B8930:
    D.Trap('TRAP 72');
    Exit;
  B8933:
    v1 := D.ExternalWord(D.Target(3),29);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 26);
    if v5=0 then begin D.Step(8950); goto B8950 end else begin D.Step(8947); goto B8947 end;
  B8947:
    D.Trap('TRAP 72');
    Exit;
  B8950:
    v1 := D.ExternalWord(D.Target(3),11);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(3),29);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(3),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.ExternalAddress(D.Target(3),28)] := v8;
    begin D.Step(8972); goto B8972 end;
  B8972:
    D.Words[D.Global(15)] := 0;
    v1 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v2)+1)] := 8;
    v3 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v3)+2)] := 8;
    v4 := D.ExternalWord(D.Target(3),30);
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v6)+1)] := 8;
    v7 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v7)+2)] := 8;
    v8 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v8)+3)] := 0;
    D.Words[D.ExternalAddress(D.Target(2),3)] := 2147483520;
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Global(6)];
    D.ForwardWords(v9,v10,7);
    v11 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v11)+4)] := 0;
    PC := 9028;
    D.Invoke(D.Target(2),3);
    Exit;
  B9028:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 9033;
    D.Invoke(D.Target(2),5);
    Exit;
  B9033:
    PC := 9035;
    D.Enter(54,D.Frame^);
    Exit;
  B9035:
    PC := 9038;
    D.Invoke(D.Target(2),3);
    Exit;
  B9038:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 9043;
    D.Invoke(D.Target(2),5);
    Exit;
  B9043:
    PC := 9045;
    D.Enter(52,D.Frame^);
    Exit;
  B9045:
    PC := 9047;
    D.Enter(53,D.Frame^);
    Exit;
  B9047:
    v1 := D.ExternalWord(D.Target(2),3);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 9056;
    D.Invoke(D.Target(2),4);
    Exit;
  B9056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B9058;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58: LongInt;
  begin
    case PC of
      9058: goto B9058;
    else D.Trap('invalid continuation') end;
  B9058:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(16)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Global(7)];
    D.Words[D.Global(16)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v9)+1)] := 0;
    v10 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v12)+4)] := 0;
    v13 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v13)+5)] := 0;
    v14 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v14)+6)] := 0;
    v15 := D.Words[D.Global(8)];
    D.Words[D.Global(16)] := v15;
    D.Words[D.Check(Int64(v15)+0)] := 1;
    v16 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v16)+1)] := 0;
    v17 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v17)+2)] := 0;
    v18 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v18)+3)] := 0;
    v19 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v19)+4)] := 0;
    v20 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v20)+5)] := 0;
    v21 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v21)+6)] := 0;
    v22 := D.Words[D.Global(9)];
    D.Words[D.Global(16)] := v22;
    D.Words[D.Check(Int64(v22)+0)] := 3;
    v23 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v23)+1)] := 0;
    v24 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v24)+2)] := 0;
    v25 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v25)+3)] := 0;
    v26 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v26)+4)] := 0;
    v27 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v27)+5)] := 0;
    v28 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v28)+6)] := 0;
    v29 := D.Words[D.Global(10)];
    D.Words[D.Global(16)] := v29;
    D.Words[D.Check(Int64(v29)+0)] := 10;
    v30 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v30)+1)] := 0;
    v31 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v31)+2)] := 0;
    v32 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v32)+3)] := 0;
    v33 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v33)+4)] := 0;
    v34 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v34)+5)] := 0;
    v35 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v35)+6)] := 0;
    v36 := D.Words[D.Global(11)];
    D.Words[D.Global(16)] := v36;
    D.Words[D.Check(Int64(v36)+0)] := 13;
    v37 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v37)+1)] := 0;
    v38 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v38)+2)] := 0;
    v39 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v39)+3)] := 0;
    v40 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v40)+4)] := 0;
    v41 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v41)+5)] := 0;
    v42 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v42)+6)] := 0;
    v43 := D.Words[D.Global(12)];
    D.Words[D.Global(16)] := v43;
    D.Words[D.Check(Int64(v43)+0)] := 11;
    v44 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v44)+1)] := 0;
    v45 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v45)+2)] := 0;
    v46 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v46)+3)] := 0;
    v47 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v47)+4)] := 0;
    v48 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v48)+5)] := 0;
    v49 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v49)+6)] := 0;
    v50 := D.Words[D.Global(13)];
    D.Words[D.Global(16)] := v50;
    D.Words[D.Check(Int64(v50)+0)] := 4;
    v51 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v51)+1)] := 0;
    v52 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v52)+2)] := 0;
    v53 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v53)+3)] := 0;
    v54 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v54)+4)] := 0;
    v55 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v55)+5)] := 0;
    v56 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v56)+6)] := 0;
    v57 := D.Token(0,36);
    D.Words[D.ExternalAddress(D.Target(2),4)] := v57;
    v58 := D.Token(0,30);
    D.Words[D.ExternalAddress(D.Target(3),27)] := v58;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    220..294: Routine2;
    295..312: Routine3;
    313..559: Routine4;
    561..646: Routine6;
    648..662: Routine7;
    663..703: Routine8;
    704..1158: Routine9;
    1163..1189: Routine9_1;
    1190..1259: Routine10;
    1260..1643: Routine11;
    1644..1687: Routine13;
    1689..1887: Routine12;
    1888..1966: Routine14;
    1967..2050: Routine15;
    2051..2501: Routine16;
    2502..2755: Routine17;
    2762..2956: Routine18;
    2957..3036: Routine20;
    3041..3087: Routine22;
    3088..3178: Routine21;
    3179..3191: Routine19;
    3192..3494: Routine23;
    3495..3613: Routine25;
    3620..3705: Routine24;
    3706..3933: Routine26;
    3986..4194: Routine27;
    4195..4204: Routine28;
    4245..4250: Routine29;
    4251..4351: Routine30;
    4362..4392: Routine31;
    4393..4516: Routine32;
    4517..4607: Routine34;
    4612..5021: Routine35;
    5022..5442: Routine33;
    5443..5770: Routine36;
    5771..5860: Routine37;
    5861..6475: Routine38;
    6476..6670: Routine39;
    6675..6726: Routine40;
    6727..7099: Routine42;
    7100..7212: Routine43;
    7213..7606: Routine41;
    7607..7754: Routine44;
    7755..7891: Routine45;
    7892..7939: Routine46;
    7940..7974: Routine47;
    7975..8044: Routine48;
    8045..8050: Routine49;
    8051..8056: Routine50;
    8057..8062: Routine51;
    8063..8322: Routine5;
    8333..8367: Routine52;
    8368..8702: Routine53;
    8703..8857: Routine54;
    8858..9056: Routine1;
    9058..9058: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

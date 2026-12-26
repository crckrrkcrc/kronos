unit ExAot255_CGA88;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3/CGA88.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init255(var Image: TCodeModule);
procedure Run255(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init255(var Image: TCodeModule);
  const DataBytes: array[0..219] of Byte = (
    67,71,65,56,56,0,0,0,50,0,0,0,67,0,0,0,54,0,0,0,58,0,0,0,62,0,0,0,0,0,0,0,
    1,0,0,0,2,0,0,0,6,0,0,0,4,0,0,0,7,0,0,0,3,0,0,0,5,0,0,0,172,2,0,0,
    172,2,0,0,172,2,0,0,179,2,0,0,196,2,0,0,213,2,0,0,160,2,0,0,30,1,0,0,78,1,0,0,
    165,1,0,0,251,1,0,0,30,1,0,0,165,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,
    91,2,0,0,91,2,0,0,91,2,0,0,99,2,0,0,117,2,0,0,135,2,0,0,134,3,0,0,74,0,0,0,
    28,0,0,0,79,0,0,0,115,0,0,0,232,2,0,0,18,3,0,0,12,0,0,0,16,0,0,0,10,0,0,0,
    16,0,0,0,8,0,0,0,16,0,0,0,6,0,0,0,16,0,0,0,4,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'CGA88'; Path := Name+'.pas';
    Pool := 38; Procs := 7; Code := Procs;
    Multi := 5; Extra := 74;
    Globals := 26; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 35;
    Imports[2].Target := 55;
    Imports[3].Target := 130;
    Imports[4].Target := 67;
    Imports[5].Target := 68;
    Imports[6].Target := 128;
    Imports[7].Target := 66;
  end end;

procedure Run255(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B28, B47, B50, B54, B56, B58, B62, B66, B67;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      28: goto B28;
      47: goto B47;
      50: goto B50;
      54: goto B54;
      56: goto B56;
      58: goto B58;
      62: goto B62;
      66: goto B66;
      67: goto B67;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (7);
    D.Words[D.Global(2)] := v4;
    v5 := LongInt(Int64(v4) - (3));
    v6 := Ord((v5>=0) and (v5<=4));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(66); goto B66 end else begin D.Step(47); goto B47 end;
  B47:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B50:
    D.Words[D.Global(2)] := 6;
    begin D.Step(67); goto B67 end;
  B54:
    D.Words[D.Global(2)] := 7;
    begin D.Step(56); goto B56 end;
  B56:
    begin D.Step(67); goto B67 end;
  B58:
    D.Words[D.Global(2)] := 3;
    begin D.Step(67); goto B67 end;
  B62:
    D.Words[D.Global(2)] := 5;
    begin D.Step(67); goto B67 end;
  B66:
    v1 := D.Argument();
    begin D.Step(67); goto B67 end;
  B67:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B74, B78;
  var v1: LongInt;
  begin
    case PC of
      74: goto B74;
      78: goto B78;
    else D.Trap('invalid continuation') end;
  B74:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 78;
    D.Invoke(D.Target(2),3);
    Exit;
  B78:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B79, B112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      79: goto B79;
      112: goto B112;
    else D.Trap('invalid continuation') end;
  B79:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 15;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Global(3)];
    D.Store(v4);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(359) - (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(359) - (v14));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v15);
    PC := 112;
    D.Invoke(D.Target(2),8);
    Exit;
  B112:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B115, B169, B174, B176, B177, B182, B188, B193, B195, B202, B206, B279, B283, B286, B291, B297, B302, B308, B313, B319, B325, B334, B339, B355, B360, B376, B381, B397, B403, B421, B426, B442, B447, B463, B468, B484, B489, B507, B512, B528, B533, B549, B554, B570, B575, B591, B599, B603, B611, B629, B647, B665, B668, B672, B680, B684, B691, B708, B725, B742;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      115: goto B115;
      169: goto B169;
      174: goto B174;
      176: goto B176;
      177: goto B177;
      182: goto B182;
      188: goto B188;
      193: goto B193;
      195: goto B195;
      202: goto B202;
      206: goto B206;
      279: goto B279;
      283: goto B283;
      286: goto B286;
      291: goto B291;
      297: goto B297;
      302: goto B302;
      308: goto B308;
      313: goto B313;
      319: goto B319;
      325: goto B325;
      334: goto B334;
      339: goto B339;
      355: goto B355;
      360: goto B360;
      376: goto B376;
      381: goto B381;
      397: goto B397;
      403: goto B403;
      421: goto B421;
      426: goto B426;
      442: goto B442;
      447: goto B447;
      463: goto B463;
      468: goto B468;
      484: goto B484;
      489: goto B489;
      507: goto B507;
      512: goto B512;
      528: goto B528;
      533: goto B533;
      549: goto B549;
      554: goto B554;
      570: goto B570;
      575: goto B575;
      591: goto B591;
      599: goto B599;
      603: goto B603;
      611: goto B611;
      629: goto B629;
      647: goto B647;
      665: goto B665;
      668: goto B668;
      672: goto B672;
      680: goto B680;
      684: goto B684;
      691: goto B691;
      708: goto B708;
      725: goto B725;
      742: goto B742;
    else D.Trap('invalid continuation') end;
  B115:
    D.SaveValues();
    D.Reserve(10);
    v1 := D.Pool()+15;
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Pool()+21;
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Pool()+32;
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Pool()+7;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := v5 and (7);
    if (v6<0) or (v6>7) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (v10));
    D.Words[D.Check(D.Frame^+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(359) - (v13));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Global(4)];
    v16 := LongInt(Int64(v15) + (4));
    D.Words[D.Check(D.Frame^+16)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := Ord(v17 < 0);
    if v18<>0 then begin D.ResultWord(1); begin D.Step(174); goto B174 end end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 358);
    D.ResultWord(v2);
    begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Argument();
    if v1=0 then begin D.Step(177); goto B177 end else begin D.Step(176); goto B176 end;
  B176:
    D.ReturnFrame();
    Exit;
  B177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(188); goto B188 end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(195); goto B195 end else begin D.Step(193); goto B193 end;
  B193:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 480);
    if v2=0 then begin D.Step(206); goto B206 end else begin D.Step(202); goto B202 end;
  B202:
    D.Words[D.Check(D.Frame^+4)] := 479;
    begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := LongInt(Int64(v15) + (2));
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+15)] := v17;
    v18 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+16)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+16)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(Int64(v19) * (v21));
    D.Words[D.Check(D.Frame^+5)] := v22;
    v23 := D.Words[D.Check(D.Frame^+16)];
    v24 := LongInt(Int64(v23) + (6));
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := LongInt(Int64(v25) + (v26));
    D.Words[D.Check(D.Frame^+9)] := v27;
    v28 := D.Words[D.Check(D.Frame^+16)];
    v29 := LongInt(Int64(v28) + (6));
    v30 := D.Words[D.Check(Int64(v29)+1)];
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := LongInt(Int64(v30) + (v31));
    D.Words[D.Check(D.Frame^+10)] := v32;
    v33 := D.Words[D.Check(D.Frame^+16)];
    v34 := LongInt(Int64(v33) + (6));
    v35 := D.Words[D.Check(Int64(v34)+2)];
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := LongInt(Int64(v35) + (v36));
    D.Words[D.Check(D.Frame^+11)] := v37;
    v38 := D.Words[D.Check(D.Frame^+16)];
    v39 := LongInt(Int64(v38) + (6));
    v40 := D.Words[D.Check(Int64(v39)+3)];
    v41 := D.Words[D.Check(D.Frame^+5)];
    v42 := LongInt(Int64(v40) + (v41));
    D.Words[D.Check(D.Frame^+12)] := v42;
    v43 := D.Words[D.Check(D.Frame^+7)];
    v44 := Ord((v43>=0) and (v43<=10));
    D.ResultWord(v43);
    if v44=0 then begin D.Step(668); goto B668 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B283:
    begin D.Step(672); goto B672 end;
  B286:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(297); goto B297 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(308); goto B308 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(319); goto B319 end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(325); goto B325 end;
  B325:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    begin D.Step(672); goto B672 end;
  B334:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(355); goto B355 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(376); goto B376 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(397); goto B397 end else begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(672); goto B672 end;
  B421:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(442); goto B442 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(463); goto B463 end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(484); goto B484 end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(672); goto B672 end;
  B507:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(528); goto B528 end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(549); goto B549 end else begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(570); goto B570 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(591); goto B591 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(665); goto B665 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B603:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    begin D.Step(672); goto B672 end;
  B611:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(672); goto B672 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(672); goto B672 end;
  B647:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(672); goto B672 end;
  B665:
    v1 := D.Argument();
    begin D.Step(672); goto B672 end;
  B668:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B672:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(742); goto B742 end else begin D.Step(680); goto B680 end;
  B680:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B684:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    D.ReturnFrame();
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    D.ReturnFrame();
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    D.ReturnFrame();
    Exit;
  B725:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    D.ReturnFrame();
    Exit;
  B742:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B744, B756, B768, B776, B785;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      744: goto B744;
      756: goto B756;
      768: goto B768;
      776: goto B776;
      785: goto B785;
    else D.Trap('invalid continuation') end;
  B744:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(1431655765);
    PC := 756;
    D.Invoke(D.Target(7),6);
    Exit;
  B756:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(-1431655766);
    PC := 768;
    D.Invoke(D.Target(7),6);
    Exit;
  B768:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(0);
    PC := 776;
    D.Invoke(D.Target(7),6);
    Exit;
  B776:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    PC := 785;
    D.Invoke(D.Target(7),6);
    Exit;
  B785:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B786, B796, B809, B813, B815, B820, B825, B828, B833, B838, B841, B846, B851, B854, B863, B891, B897, B901;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      786: goto B786;
      796: goto B796;
      809: goto B809;
      813: goto B813;
      815: goto B815;
      820: goto B820;
      825: goto B825;
      828: goto B828;
      833: goto B833;
      838: goto B838;
      841: goto B841;
      846: goto B846;
      851: goto B851;
      854: goto B854;
      863: goto B863;
      891: goto B891;
      897: goto B897;
      901: goto B901;
    else D.Trap('invalid continuation') end;
  B786:
    D.Reserve(6);
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord((Cardinal(3)<32) and Odd(Cardinal(v7) shr (3 and 31)));
    if v8=0 then begin D.Step(813); goto B813 end else begin D.Step(809); goto B809 end;
  B809:
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(815); goto B815 end;
  B813:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(825); goto B825 end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(828); goto B828 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(838); goto B838 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(841); goto B841 end;
  B838:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(851); goto B851 end else begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(854); goto B854 end;
  B851:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(796); goto B796 end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    if (15<0) or (15>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(15)*3);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 3;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := 3;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+2)] := 3;
    v8 := D.ExternalWord(D.Target(5),4);
    v9 := LongInt(Int64(v8) + (12));
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 891;
    D.Invoke(D.Target(5),4);
    Exit;
  B891:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(901); goto B901 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.ExternalWord(D.Target(5),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B901:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B902, B914, B920, B924, B928, B934, B938, B942, B948, B952, B953, B1012, B1024, B1032, B1041, B1042;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      902: goto B902;
      914: goto B914;
      920: goto B920;
      924: goto B924;
      928: goto B928;
      934: goto B934;
      938: goto B938;
      942: goto B942;
      948: goto B948;
      952: goto B952;
      953: goto B953;
      1012: goto B1012;
      1024: goto B1024;
      1032: goto B1032;
      1041: goto B1041;
      1042: goto B1042;
    else D.Trap('invalid continuation') end;
  B902:
    D.Words[D.Global(3)] := 2147483520;
    v1 := D.Global(3);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 914;
    D.Invoke(D.Target(5),8);
    Exit;
  B914:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(924); goto B924 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.ExternalWord(D.Target(5),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B924:
    D.ResultWord(0);
    PC := 928;
    D.Invoke(D.Target(5),3);
    Exit;
  B928:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(938); goto B938 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.ExternalWord(D.Target(5),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B938:
    D.ResultWord(0);
    PC := 942;
    D.Invoke(D.Target(5),2);
    Exit;
  B942:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(952); goto B952 end else begin D.Step(948); goto B948 end;
  B948:
    v1 := D.ExternalWord(D.Target(5),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B952:
    PC := 953;
    D.Enter(6,D.Frame^);
    Exit;
  B953:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(16)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+6)] := 480;
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v5)+3)] := 0;
    v6 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v6)+9)] := 0;
    v7 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v7)+5)] := 0;
    v8 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v8)+7)] := 360;
    v9 := D.Words[D.Global(16)];
    v10 := D.Words[D.Global(3)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v12)+2)] := 15;
    v13 := D.Words[D.Global(8)];
    D.Words[D.Global(7)] := v13;
    v14 := D.Words[D.Global(8)];
    D.ResultWord(v14);
    D.ResultWord(15);
    D.ResultWord(1431655765);
    PC := 1012;
    D.Invoke(D.Target(7),6);
    Exit;
  B1012:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(-1431655766);
    PC := 1024;
    D.Invoke(D.Target(7),6);
    Exit;
  B1024:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(0);
    PC := 1032;
    D.Invoke(D.Target(7),6);
    Exit;
  B1032:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    PC := 1041;
    D.Invoke(D.Target(7),6);
    Exit;
  B1041:
    PC := 1042;
    D.Enter(1,D.Frame^);
    Exit;
  B1042:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..67: Routine2;
    74..78: Routine1;
    79..112: Routine3;
    115..742: Routine4;
    744..785: Routine5;
    786..901: Routine6;
    902..1042: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

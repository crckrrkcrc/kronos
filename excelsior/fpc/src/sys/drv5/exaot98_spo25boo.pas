unit ExAot98_spo25boo;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv5/spo25boo.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init98(var Image: TCodeModule);
procedure Run98(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init98(var Image: TCodeModule);
  const DataBytes: array[0..295] of Byte = (
    115,112,111,50,53,98,111,111,0,0,0,0,48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70,0,0,0,0,
    37,99,91,51,49,109,92,110,46,46,46,114,101,97,100,32,98,111,111,116,101,114,32,102,114,111,109,32,68,75,37,99,
    91,51,51,109,0,0,0,0,37,100,37,99,91,51,49,109,46,46,46,37,99,91,51,50,109,92,110,0,92,110,37,99,
    37,104,61,37,104,32,0,0,47,0,0,0,92,110,0,0,92,114,37,99,37,104,61,37,104,32,0,0,37,99,0,0,
    92,114,37,99,37,104,61,37,104,32,0,0,27,91,74,0,14,12,0,0,128,0,0,0,40,1,0,0,147,1,0,0,
    3,2,0,0,30,2,0,0,48,2,0,0,64,2,0,0,136,2,0,0,114,2,0,0,148,2,0,0,174,2,0,0,
    206,3,0,0,212,3,0,0,224,3,0,0,243,3,0,0,4,4,0,0,12,4,0,0,29,4,0,0,91,4,0,0,
    233,4,0,0,234,5,0,0,91,6,0,0,32,7,0,0,90,7,0,0,118,8,0,0,34,8,0,0,101,9,0,0,
    4,10,0,0,64,10,0,0,129,10,0,0,142,10,0,0,9,0,0,0,30,0,0,0,7,0,0,0,32,0,0,0,
    5,0,0,0,12,0,0,0);

  begin with Image do begin
    Name := 'spo25boo'; Path := Name+'.pas';
    Pool := 36; Procs := 32; Code := Procs;
    Multi := 3; Extra := 74;
    Globals := 18; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run98(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B128, B169, B172, B184, B187;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53: LongInt;
  begin
    case PC of
      128: goto B128;
      169: goto B169;
      172: goto B172;
      184: goto B184;
      187: goto B187;
    else D.Trap('invalid continuation') end;
  B128:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 9;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := LongInt(Int64(1015824) + (v5));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(524288) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := SarLongInt(v9,16 and 31);
    v11 := v10 and (255);
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := Ord((Cardinal(v11)<32) and Odd(Cardinal(6) shr (v11 and 31)));
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(172); goto B172 end else begin D.Step(169); goto B169 end;
  B169:
    D.Trap('TRAP 79');
    Exit;
  B172:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65535);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := v4 and (3);
    if v5=0 then begin D.Step(187); goto B187 end else begin D.Step(184); goto B184 end;
  B184:
    D.Trap('TRAP 75');
    Exit;
  B187:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.Words[D.Check(Int64(v6)+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    v11 := LongInt(Int64(v10) + (12));
    D.Words[D.Check(Int64(v8)+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+11)];
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    D.Words[D.Check(Int64(v12)+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+10)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(RorDWord(Cardinal(v17),16 and 31));
    v19 := v18 and (65535);
    D.Words[D.Check(Int64(v15)+0)] := v19;
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(Int64(v20)+10)];
    v22 := D.Words[D.Check(Int64(v21)+5)];
    v23 := LongInt(RorDWord(Cardinal(v22),16 and 31));
    v24 := v23 and (65535);
    D.Words[D.Check(Int64(v20)+2)] := v24;
    v25 := D.Words[D.Check(D.Frame^+10)];
    v26 := D.Words[D.Check(Int64(v25)+10)];
    v27 := D.Words[D.Check(Int64(v26)+5)];
    v28 := v27 and (65535);
    D.Words[D.Check(Int64(v25)+4)] := v28;
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    v31 := D.Words[D.Check(D.Frame^+10)];
    v32 := D.Words[D.Check(Int64(v31)+4)];
    v33 := LongInt(Int64(v30) - (v32));
    v34 := LongInt(Int64(v33) + (1));
    D.Words[D.Check(Int64(v29)+6)] := v34;
    v35 := D.Words[D.Check(D.Frame^+10)];
    v36 := D.Words[D.Check(Int64(v35)+10)];
    v37 := D.Words[D.Check(Int64(v36)+1)];
    v38 := v37 and (65535);
    D.Words[D.Check(Int64(v35)+5)] := v38;
    v39 := D.Words[D.Check(D.Frame^+10)];
    v40 := D.Words[D.Check(Int64(v39)+10)];
    v41 := D.Words[D.Check(Int64(v40)+2)];
    v42 := LongInt(RorDWord(Cardinal(v41),16 and 31));
    v43 := v42 and (65535);
    D.Words[D.Check(Int64(v39)+1)] := v43;
    v44 := D.Words[D.Check(D.Frame^+10)];
    v45 := D.Words[D.Check(Int64(v44)+10)];
    v46 := D.Words[D.Check(Int64(v45)+2)];
    v47 := v46 and (65535);
    D.Words[D.Check(Int64(v44)+3)] := v47;
    v48 := D.Words[D.Check(D.Frame^+10)];
    v49 := D.Words[D.Check(Int64(v48)+1)];
    v50 := D.Words[D.Check(D.Frame^+10)];
    v51 := D.Words[D.Check(Int64(v50)+3)];
    v52 := LongInt(Int64(v49) - (v51));
    v53 := LongInt(Int64(v52) + (1));
    D.Words[D.Check(Int64(v48)+7)] := v53;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B296, B311, B315, B327, B332, B339, B344, B349, B355, B373, B381, B385;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      296: goto B296;
      311: goto B311;
      315: goto B315;
      327: goto B327;
      332: goto B332;
      339: goto B339;
      344: goto B344;
      349: goto B349;
      355: goto B355;
      373: goto B373;
      381: goto B381;
      385: goto B385;
    else D.Trap('invalid continuation') end;
  B296:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.ResultWord(v7);
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(311); goto B311 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Global(3)];
    v6 := v4 and (v5);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    D.Bytes[D.ByteIndex(v8,12)] := Byte(1);
    begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(373); goto B373 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(344); goto B344 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(349); goto B349 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(373); goto B373 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v10)],1);
    begin D.Step(327); goto B327 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(381); goto B381 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Global(2)];
    v8 := v6 and not (v7);
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(RolDWord(Cardinal(v10),16 and 31));
    v12 := v8 or (v11);
    v13 := v12 or (1);
    D.Words[D.Check(Int64(v3)+3)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B403, B418, B422, B443, B444, B449, B469, B475, B479, B485, B493, B497;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      403: goto B403;
      418: goto B418;
      422: goto B422;
      443: goto B443;
      444: goto B444;
      449: goto B449;
      469: goto B469;
      475: goto B475;
      479: goto B479;
      485: goto B485;
      493: goto B493;
      497: goto B497;
    else D.Trap('invalid continuation') end;
  B403:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.ResultWord(v7);
    begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(418); goto B418 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(RorDWord(Cardinal(v4),16 and 31));
    v6 := D.Words[D.Global(3)];
    v7 := v5 and (v6);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    D.Bytes[D.ByteIndex(v9,0)] := Byte(1);
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := Ord(v10 = v12);
    if v13=0 then begin D.Step(444); goto B444 end else begin D.Step(443); goto B443 end;
  B443:
    D.ReturnFrame();
    Exit;
  B444:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(485); goto B485 end else begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := Ord(v10 = v12);
    if v13=0 then begin D.Step(475); goto B475 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(479); goto B479 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(444); goto B444 end else begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(v6);
    begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(493); goto B493 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Global(3)];
    v8 := v6 and not (v7);
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := v8 or (v10);
    D.Words[D.Check(Int64(v3)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(Int64(v12)+11)];
    D.Bytes[D.ByteIndex(v13,0)] := Byte(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B515, B532, B536, B540;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      515: goto B515;
      532: goto B532;
      536: goto B536;
      540: goto B540;
    else D.Trap('invalid continuation') end;
  B515:
    D.Reserve(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 532;
    D.Enter(3,D.Frame^);
    Exit;
  B532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(540); goto B540 end else begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B540:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B542, B546, B555, B559;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      542: goto B542;
      546: goto B546;
      555: goto B555;
      559: goto B559;
    else D.Trap('invalid continuation') end;
  B542:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Check(D.Frame^+4);
    v4 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 555;
    D.Enter(2,D.Frame^);
    Exit;
  B555:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(546); goto B546 end else begin D.Step(559); goto B559 end;
  B559:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B560, B567, B568;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      560: goto B560;
      567: goto B567;
      568: goto B568;
    else D.Trap('invalid continuation') end;
  B560:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v2 = 127);
    if v3=0 then begin D.Step(568); goto B568 end else begin D.Step(567); goto B567 end;
  B567:
    PC := 568;
    D.Enter(5,D.Frame^);
    Exit;
  B568:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(6);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B576, B586, B587, B589, B595, B600, B605, B610, B612, B621, B625;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      576: goto B576;
      586: goto B586;
      587: goto B587;
      589: goto B589;
      595: goto B595;
      600: goto B600;
      605: goto B605;
      610: goto B610;
      612: goto B612;
      621: goto B621;
      625: goto B625;
    else D.Trap('invalid continuation') end;
  B576:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(587); goto B587 end else begin D.Step(586); goto B586 end;
  B586:
    PC := 587;
    D.Enter(5,D.Frame^);
    Exit;
  B587:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(589); goto B589 end;
  B589:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(605); goto B605 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(605); goto B605 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(589); goto B589 end;
  B605:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(625); goto B625 end else begin D.Step(610); goto B610 end;
  B610:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 621;
    D.Enter(2,D.Frame^);
    Exit;
  B621:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(612); goto B612 end else begin D.Step(625); goto B625 end;
  B625:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B626, B632, B639, B647;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      626: goto B626;
      632: goto B632;
      639: goto B639;
      647: goto B647;
    else D.Trap('invalid continuation') end;
  B626:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 10);
    if v3=0 then begin D.Step(639); goto B639 end else begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdDiv);
    v3 := Abs(v2);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 639;
    D.Enter(9,v4);
    Exit;
  B639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdMod);
    v3 := Abs(v2);
    v4 := LongInt(Int64(48) + (v3));
    D.ResultWord(v4);
    PC := 647;
    D.Enter(6,D.Frame^);
    Exit;
  B647:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B648, B654, B657, B659;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      648: goto B648;
      654: goto B654;
      657: goto B657;
      659: goto B659;
    else D.Trap('invalid continuation') end;
  B648:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(657); goto B657 end else begin D.Step(654); goto B654 end;
  B654:
    D.ResultWord(45);
    PC := 657;
    D.Enter(6,D.Frame^);
    Exit;
  B657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 659;
    D.Enter(9,D.Frame^);
    Exit;
  B659:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B660, B665, B677, B685;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      660: goto B660;
      665: goto B665;
      677: goto B677;
      685: goto B685;
    else D.Trap('invalid continuation') end;
  B660:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 8;
    begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Pool()+3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (15);
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.ResultWord(v6);
    PC := 677;
    D.Enter(6,D.Frame^);
    Exit;
  B677:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(665); goto B665 end else begin D.Step(685); goto B685 end;
  B685:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B686, B694, B695, B699, B705, B710, B713, B719, B725, B734, B743, B748, B749, B757, B761, B768, B770, B773, B782, B792, B798, B800, B802, B808, B810, B812, B814, B820, B822, B824, B830, B832, B834, B840, B842, B844, B846, B848, B850, B855, B857, B859, B861, B874, B876, B878, B884, B886, B888, B894, B896, B898, B904, B906, B908, B910, B912, B921, B927, B932, B933, B935, B940, B943, B952, B961, B969, B973;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      686: goto B686;
      694: goto B694;
      695: goto B695;
      699: goto B699;
      705: goto B705;
      710: goto B710;
      713: goto B713;
      719: goto B719;
      725: goto B725;
      734: goto B734;
      743: goto B743;
      748: goto B748;
      749: goto B749;
      757: goto B757;
      761: goto B761;
      768: goto B768;
      770: goto B770;
      773: goto B773;
      782: goto B782;
      792: goto B792;
      798: goto B798;
      800: goto B800;
      802: goto B802;
      808: goto B808;
      810: goto B810;
      812: goto B812;
      814: goto B814;
      820: goto B820;
      822: goto B822;
      824: goto B824;
      830: goto B830;
      832: goto B832;
      834: goto B834;
      840: goto B840;
      842: goto B842;
      844: goto B844;
      846: goto B846;
      848: goto B848;
      850: goto B850;
      855: goto B855;
      857: goto B857;
      859: goto B859;
      861: goto B861;
      874: goto B874;
      876: goto B876;
      878: goto B878;
      884: goto B884;
      886: goto B886;
      888: goto B888;
      894: goto B894;
      896: goto B896;
      898: goto B898;
      904: goto B904;
      906: goto B906;
      908: goto B908;
      910: goto B910;
      912: goto B912;
      921: goto B921;
      927: goto B927;
      932: goto B932;
      933: goto B933;
      935: goto B935;
      940: goto B940;
      943: goto B943;
      952: goto B952;
      961: goto B961;
      969: goto B969;
      973: goto B973;
    else D.Trap('invalid continuation') end;
  B686:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(695); goto B695 end else begin D.Step(694); goto B694 end;
  B694:
    D.ReturnFrame();
    Exit;
  B695:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(734); goto B734 end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(734); goto B734 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 37);
    if v2=0 then begin D.Step(734); goto B734 end else begin D.Step(719); goto B719 end;
  B719:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 92);
    if v2=0 then begin D.Step(734); goto B734 end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(705); goto B705 end;
  B734:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(761); goto B761 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(749); goto B749 end else begin D.Step(748); goto B748 end;
  B748:
    PC := 749;
    D.Enter(5,D.Frame^);
    Exit;
  B749:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 757;
    D.Enter(2,D.Frame^);
    Exit;
  B757:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(749); goto B749 end else begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(770); goto B770 end end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(927); goto B927 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(927); goto B927 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v4 = 92);
    if v5=0 then begin D.Step(850); goto B850 end else begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 92);
    if v2=0 then begin D.Step(802); goto B802 end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 800;
    D.Enter(6,D.Frame^);
    Exit;
  B800:
    begin D.Step(912); goto B912 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(814); goto B814 end else begin D.Step(808); goto B808 end;
  B808:
    D.ResultWord(13);
    PC := 810;
    D.Enter(6,D.Frame^);
    Exit;
  B810:
    D.ResultWord(10);
    PC := 812;
    D.Enter(6,D.Frame^);
    Exit;
  B812:
    begin D.Step(912); goto B912 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 103);
    if v2=0 then begin D.Step(824); goto B824 end else begin D.Step(820); goto B820 end;
  B820:
    D.ResultWord(7);
    PC := 822;
    D.Enter(6,D.Frame^);
    Exit;
  B822:
    begin D.Step(912); goto B912 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 114);
    if v2=0 then begin D.Step(834); goto B834 end else begin D.Step(830); goto B830 end;
  B830:
    D.ResultWord(13);
    PC := 832;
    D.Enter(6,D.Frame^);
    Exit;
  B832:
    begin D.Step(912); goto B912 end;
  B834:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 108);
    if v2=0 then begin D.Step(844); goto B844 end else begin D.Step(840); goto B840 end;
  B840:
    D.ResultWord(10);
    PC := 842;
    D.Enter(6,D.Frame^);
    Exit;
  B842:
    begin D.Step(912); goto B912 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 846;
    D.Enter(6,D.Frame^);
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 848;
    D.Enter(6,D.Frame^);
    Exit;
  B848:
    begin D.Step(912); goto B912 end;
  B850:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(861); goto B861 end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 857;
    D.Enter(6,D.Frame^);
    Exit;
  B857:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 859;
    D.Enter(6,D.Frame^);
    Exit;
  B859:
    begin D.Step(927); goto B927 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v5 = 100);
    if v6=0 then begin D.Step(878); goto B878 end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 876;
    D.Enter(8,D.Frame^);
    Exit;
  B876:
    begin D.Step(912); goto B912 end;
  B878:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 115);
    if v2=0 then begin D.Step(888); goto B888 end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 886;
    D.Enter(7,D.Frame^);
    Exit;
  B886:
    begin D.Step(912); goto B912 end;
  B888:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 104);
    if v2=0 then begin D.Step(898); goto B898 end else begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 896;
    D.Enter(10,D.Frame^);
    Exit;
  B896:
    begin D.Step(912); goto B912 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 99);
    if v2=0 then begin D.Step(908); goto B908 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 906;
    D.Enter(6,D.Frame^);
    Exit;
  B906:
    begin D.Step(912); goto B912 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 910;
    D.Enter(6,D.Frame^);
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 912;
    D.Enter(6,D.Frame^);
    Exit;
  B912:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(927); goto B927 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(699); goto B699 end;
  B927:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(933); goto B933 end else begin D.Step(932); goto B932 end;
  B932:
    PC := 933;
    D.Enter(5,D.Frame^);
    Exit;
  B933:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(935); goto B935 end;
  B935:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(952); goto B952 end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(952); goto B952 end else begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(935); goto B935 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(973); goto B973 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 969;
    D.Enter(2,D.Frame^);
    Exit;
  B969:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(961); goto B961 end else begin D.Step(973); goto B973 end;
  B973:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B974, B977;
  var v1: LongInt;
  begin
    case PC of
      974: goto B974;
      977: goto B977;
    else D.Trap('invalid continuation') end;
  B974:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 977;
    D.Enter(1,D.Frame^);
    Exit;
  B977:
    D.Words[D.Global(6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B980, B991;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      980: goto B980;
      991: goto B991;
    else D.Trap('invalid continuation') end;
  B980:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (255);
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := v3 or (v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(980); goto B980 end else begin D.Step(991); goto B991 end;
  B991:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B992, B1001, B1010;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      992: goto B992;
      1001: goto B1001;
      1010: goto B1010;
    else D.Trap('invalid continuation') end;
  B992:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := 767;
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+0)] := 5;
    PC := 1001;
    D.Enter(13,D.Frame^);
    Exit;
  B1001:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(992); goto B992 end else begin D.Step(1010); goto B1010 end;
  B1010:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1011;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1011: goto B1011;
    else D.Trap('invalid continuation') end;
  B1011:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    v5 := D.Words[D.Global(11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    v8 := v7 and (65280);
    v9 := v4 or (v8);
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1028;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1028: goto B1028;
    else D.Trap('invalid continuation') end;
  B1028:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1036, B1048, B1050, B1051, B1052;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1036: goto B1036;
      1048: goto B1048;
      1050: goto B1050;
      1051: goto B1051;
      1052: goto B1052;
    else D.Trap('invalid continuation') end;
  B1036:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (255);
    v5 := Ord(v4 < 4);
    if v5=0 then begin D.Step(1051); goto B1051 end else begin D.Step(1048); goto B1048 end;
  B1048:
    PC := 1050;
    D.Enter(16,D.Frame^);
    Exit;
  B1050:
    D.ReturnFrame();
    Exit;
  B1051:
    PC := 1052;
    D.Enter(15,D.Frame^);
    Exit;
  B1052:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1053, B1058, B1072, B1079, B1088, B1089, B1094, B1100, B1105, B1110, B1113, B1114;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1053: goto B1053;
      1058: goto B1058;
      1072: goto B1072;
      1079: goto B1079;
      1088: goto B1088;
      1089: goto B1089;
      1094: goto B1094;
      1100: goto B1100;
      1105: goto B1105;
      1110: goto B1110;
      1113: goto B1113;
      1114: goto B1114;
    else D.Trap('invalid continuation') end;
  B1053:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1058;
    D.Enter(13,D.Frame^);
    Exit;
  B1058:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (255);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1079); goto B1079 end else begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(2);
    v4 := v2 or (v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(1079); goto B1079 end;
  B1079:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1088); goto B1088 end;
  B1088:
    D.ReturnFrame();
    Exit;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1100;
    D.Enter(16,D.Frame^);
    Exit;
  B1100:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(1113); goto B1113 end;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1110;
    D.Enter(15,D.Frame^);
    Exit;
  B1110:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(1113); goto B1113 end;
  B1113:
    PC := 1114;
    D.Enter(14,D.Frame^);
    Exit;
  B1114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1115, B1158, B1162, B1163, B1177, B1183, B1193, B1198, B1203, B1209, B1215, B1219;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1115: goto B1115;
      1158: goto B1158;
      1162: goto B1162;
      1163: goto B1163;
      1177: goto B1177;
      1183: goto B1183;
      1193: goto B1193;
      1198: goto B1198;
      1203: goto B1203;
      1209: goto B1209;
      1215: goto B1215;
      1219: goto B1219;
    else D.Trap('invalid continuation') end;
  B1115:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(Int64(v4)+Int64(v5)*6);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Global(14)];
    v8 := D.Words[D.Global(15)];
    v9 := LongInt(Int64(v8) - (524288));
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Global(10)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := 2815 or (v14);
    D.Words[D.Check(Int64(v12)+0)] := v15;
    v16 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v16)+0)] := 5;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 1158;
    D.Enter(18,D.Frame^);
    Exit;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1162); goto B1162 end;
  B1162:
    D.ReturnFrame();
    Exit;
  B1163:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 >= 4);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 77;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 and (64);
    if v3=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    begin D.Step(1219); goto B1219 end;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(1219); goto B1219 end;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 40;
    begin D.Step(1219); goto B1219 end;
  B1215:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 80;
    begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    v5 := v4 and (255);
    v6 := LongInt(Int64(v5) + (7));
    D.Words[D.Check(Int64(v1)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(12)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := v9 and (255);
    v11 := D.Words[D.Global(12)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(RorDWord(Cardinal(v12),8 and 31));
    v14 := v13 and (255);
    v15 := LongInt(Int64(v10) - (v14));
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(Int64(v7)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := LongInt(RolDWord(Cardinal(1),v19 and 31));
    D.Words[D.Check(Int64(v17)+4)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1257, B1300, B1304, B1305, B1318, B1343, B1347, B1355, B1360, B1365, B1377, B1384, B1389, B1402, B1407, B1409, B1416, B1421, B1423, B1425, B1438, B1441, B1446, B1461, B1474, B1513;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1257: goto B1257;
      1300: goto B1300;
      1304: goto B1304;
      1305: goto B1305;
      1318: goto B1318;
      1343: goto B1343;
      1347: goto B1347;
      1355: goto B1355;
      1360: goto B1360;
      1365: goto B1365;
      1377: goto B1377;
      1384: goto B1384;
      1389: goto B1389;
      1402: goto B1402;
      1407: goto B1407;
      1409: goto B1409;
      1416: goto B1416;
      1421: goto B1421;
      1423: goto B1423;
      1425: goto B1425;
      1438: goto B1438;
      1441: goto B1441;
      1446: goto B1446;
      1461: goto B1461;
      1474: goto B1474;
      1513: goto B1513;
    else D.Trap('invalid continuation') end;
  B1257:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(Int64(v4)+Int64(v5)*6);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Global(14)];
    v8 := D.Words[D.Global(15)];
    v9 := LongInt(Int64(v8) - (524288));
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Global(10)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := 2815 or (v14);
    D.Words[D.Check(Int64(v12)+0)] := v15;
    v16 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v16)+0)] := 5;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 1300;
    D.Enter(18,D.Frame^);
    Exit;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1304); goto B1304 end;
  B1304:
    D.ReturnFrame();
    Exit;
  B1305:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 >= 4);
    if v6=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1318); goto B1318 end;
  B1318:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := 16;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+3)] := 9;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(RolDWord(Cardinal(1),v5 and 31));
    D.Words[D.Check(Int64(v3)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 = 697);
    if v9=0 then begin D.Step(1347); goto B1347 end else begin D.Step(1343); goto B1343 end;
  B1343:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1425); goto B1425 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 612);
    if v3=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1355); goto B1355 end;
  B1355:
    D.Words[D.Check(D.Frame^+8)] := 32;
    begin D.Step(1425); goto B1425 end;
  B1360:
    D.Words[D.Check(D.Frame^+8)] := 255;
    begin D.Step(1425); goto B1425 end;
  B1365:
    D.Words[D.Check(D.Frame^+7)] := 255;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 40);
    if v3=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 or (32);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1389); goto B1389 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 77);
    if v8=0 then begin D.ResultWord(0); begin D.Step(1407); goto B1407 end end else begin D.Step(1402); goto B1402 end;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 4096);
    D.ResultWord(v2);
    begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1421); goto B1421 end end else begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 77);
    if v3=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 3000);
    D.ResultWord(v2);
    begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1423); goto B1423 end;
  B1423:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1425); goto B1425 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) * (v9));
    v11 := Ord(v2 >= v10);
    if v11=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1438); goto B1438 end;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 4);
    if v2=0 then begin D.Step(1461); goto B1461 end else begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := v4 or (0);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(RolDWord(Cardinal(v6),16 and 31));
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    begin D.Step(1474); goto B1474 end;
  B1461:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 or (256);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(RolDWord(Cardinal(v5),16 and 31));
    v7 := v4 or (v6);
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    v5 := v2 or (v4);
    v6 := v5 or (0);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) - (7));
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    v11 := v6 or (v10);
    D.Words[D.Check(Int64(v1)+0)] := v11;
    v12 := D.Words[D.Global(10)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := 3071 or (v14);
    v16 := v15 or (-16777216);
    D.Words[D.Check(Int64(v12)+0)] := v16;
    v17 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v17)+0)] := 5;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 1513;
    D.Enter(18,D.Frame^);
    Exit;
  B1513:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1514, B1525, B1532, B1554, B1563, B1568, B1573, B1583, B1588, B1597, B1605, B1608, B1621, B1626;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1514: goto B1514;
      1525: goto B1525;
      1532: goto B1532;
      1554: goto B1554;
      1563: goto B1563;
      1568: goto B1568;
      1573: goto B1573;
      1583: goto B1583;
      1588: goto B1588;
      1597: goto B1597;
      1605: goto B1605;
      1608: goto B1608;
      1621: goto B1621;
      1626: goto B1626;
    else D.Trap('invalid continuation') end;
  B1514:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 4;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (65280);
    if v2=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and not (65535);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (255);
    v6 := v2 or (v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(RorDWord(Cardinal(v7),8 and 31));
    v9 := v8 and (64);
    if v9=0 then begin D.Step(1568); goto B1568 end else begin D.Step(1554); goto B1554 end;
  B1554:
    D.Words[D.Check(D.Frame^+9)] := 767;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1563;
    D.Enter(15,D.Frame^);
    Exit;
  B1563:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(1608); goto B1608 end;
  B1568:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1583); goto B1583 end else begin D.Step(1573); goto B1573 end;
  B1573:
    D.Words[D.Check(D.Frame^+9)] := 511;
    D.Words[D.Check(D.Frame^+5)] := 4;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1608); goto B1608 end;
  B1583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1597); goto B1597 end else begin D.Step(1588); goto B1588 end;
  B1588:
    D.Words[D.Check(D.Frame^+9)] := 511;
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1608); goto B1608 end;
  B1597:
    D.Words[D.Check(D.Frame^+9)] := 255;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1605;
    D.Enter(15,D.Frame^);
    Exit;
  B1605:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(1608); goto B1608 end;
  B1608:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := v3 and not (65535);
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v6)+0)] := 5;
    PC := 1621;
    D.Enter(13,D.Frame^);
    Exit;
  B1621:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1525); goto B1525 end;
  B1626:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1627, B1644, B1645, B1672, B1681, B1685, B1687, B1697, B1702, B1757, B1765, B1770, B1779, B1783, B1791, B1792, B1806, B1817;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      1627: goto B1627;
      1644: goto B1644;
      1645: goto B1645;
      1672: goto B1672;
      1681: goto B1681;
      1685: goto B1685;
      1687: goto B1687;
      1697: goto B1697;
      1702: goto B1702;
      1757: goto B1757;
      1765: goto B1765;
      1770: goto B1770;
      1779: goto B1779;
      1783: goto B1783;
      1791: goto B1791;
      1792: goto B1792;
      1806: goto B1806;
      1817: goto B1817;
    else D.Trap('invalid continuation') end;
  B1627:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(Int64(v2)+Int64(v4)*6);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(1645); goto B1645 end else begin D.Step(1644); goto B1644 end;
  B1644:
    D.ReturnFrame();
    Exit;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := SarLongInt(v7,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := v12 and (15);
    D.Words[D.Check(D.Frame^+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v14,v16,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v17;
    begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 524288);
    if v2=0 then begin D.Step(1685); goto B1685 end else begin D.Step(1681); goto B1681 end;
  B1681:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1687); goto B1687 end;
  B1685:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1687); goto B1687 end;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 16);
    if v5=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1697); goto B1697 end;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(16) - (v1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(1702); goto B1702 end;
  B1702:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Cardinal(v1) shl (7 and 31));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (524288));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Cardinal(v10) shl (4 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),8 and 31));
    v15 := v12 or (v14);
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := LongInt(RolDWord(Cardinal(v16),18 and 31));
    v18 := v15 or (v17);
    D.Words[D.Check(Int64(v7)+0)] := v18;
    v19 := D.Words[D.Global(10)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := LongInt(RolDWord(Cardinal(v21),16 and 31));
    v23 := 1535 or (v22);
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := v24 and (255);
    v26 := LongInt(RorDWord(Cardinal(v25),8 and 31));
    v27 := v23 or (v26);
    D.Words[D.Check(Int64(v19)+0)] := v27;
    v28 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v28)+0)] := 5;
    PC := 1757;
    D.Enter(13,D.Frame^);
    Exit;
  B1757:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    if v3=0 then begin D.Step(1770); goto B1770 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1770;
    D.Enter(21,D.Frame^);
    Exit;
  B1770:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 524288);
    if v2=0 then begin D.Step(1783); goto B1783 end else begin D.Step(1779); goto B1779 end;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(1783); goto B1783 end;
  B1783:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1791); goto B1791 end;
  B1791:
    D.ReturnFrame();
    Exit;
  B1792:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 16);
    if v6=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1806); goto B1806 end;
  B1806:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1817); goto B1817 end;
  B1817:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1672); goto B1672 end;
  end;
  procedure Routine23;
  label B1824, B1830, B1837, B1843, B1854, B1860, B1863, B1876, B1881;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1824: goto B1824;
      1830: goto B1830;
      1837: goto B1837;
      1843: goto B1843;
      1854: goto B1854;
      1860: goto B1860;
      1863: goto B1863;
      1876: goto B1876;
      1881: goto B1881;
    else D.Trap('invalid continuation') end;
  B1824:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1830); goto B1830 end;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (65280);
    if v2=0 then begin D.Step(1881); goto B1881 end else begin D.Step(1837); goto B1837 end;
  B1837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1843;
    D.Enter(16,D.Frame^);
    Exit;
  B1843:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    v8 := v7 and (96);
    if v8=0 then begin D.Step(1860); goto B1860 end else begin D.Step(1854); goto B1854 end;
  B1854:
    D.Words[D.Check(D.Frame^+6)] := 767;
    begin D.Step(1863); goto B1863 end;
  B1860:
    D.Words[D.Check(D.Frame^+6)] := 255;
    begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and not (65535);
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v6)+0)] := 5;
    PC := 1876;
    D.Enter(13,D.Frame^);
    Exit;
  B1876:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1830); goto B1830 end;
  B1881:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1882, B1899, B1900, B1929, B1938, B1942, B1944, B1954, B1959, B2015, B2023, B2028, B2037, B2041, B2049, B2050, B2064, B2075;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1882: goto B1882;
      1899: goto B1899;
      1900: goto B1900;
      1929: goto B1929;
      1938: goto B1938;
      1942: goto B1942;
      1944: goto B1944;
      1954: goto B1954;
      1959: goto B1959;
      2015: goto B2015;
      2023: goto B2023;
      2028: goto B2028;
      2037: goto B2037;
      2041: goto B2041;
      2049: goto B2049;
      2050: goto B2050;
      2064: goto B2064;
      2075: goto B2075;
    else D.Trap('invalid continuation') end;
  B1882:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(Int64(v2)+Int64(v4)*6);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(1900); goto B1900 end else begin D.Step(1899); goto B1899 end;
  B1899:
    D.ReturnFrame();
    Exit;
  B1900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v10,v12,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v14,v16,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    if v20=0 then D.Trap('division by zero');
    v21 := KronosDivide(v18,v20,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v21;
    begin D.Step(1929); goto B1929 end;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 524288);
    if v2=0 then begin D.Step(1942); goto B1942 end else begin D.Step(1938); goto B1938 end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1944); goto B1944 end;
  B1942:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(1959); goto B1959 end;
  B1959:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := LongInt(RolDWord(Cardinal(v1),v4 and 31));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) - (524288));
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Global(11)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Cardinal(v11) shl (4 and 31));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := LongInt(RolDWord(Cardinal(v14),8 and 31));
    v16 := v12 or (v15);
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := LongInt(RolDWord(Cardinal(v17),18 and 31));
    v19 := v16 or (v18);
    D.Words[D.Check(Int64(v10)+0)] := v19;
    v20 := D.Words[D.Global(10)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(RolDWord(Cardinal(v22),16 and 31));
    v24 := 1535 or (v23);
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := v25 and (255);
    v27 := LongInt(RorDWord(Cardinal(v26),8 and 31));
    v28 := v24 or (v27);
    D.Words[D.Check(Int64(v20)+0)] := v28;
    v29 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v29)+0)] := 5;
    PC := 2015;
    D.Enter(13,D.Frame^);
    Exit;
  B2015:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    if v3=0 then begin D.Step(2028); goto B2028 end else begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2028;
    D.Enter(23,D.Frame^);
    Exit;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 524288);
    if v2=0 then begin D.Step(2041); goto B2041 end else begin D.Step(2037); goto B2037 end;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2049); goto B2049 end;
  B2049:
    D.ReturnFrame();
    Exit;
  B2050:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(1929); goto B1929 end else begin D.Step(2064); goto B2064 end;
  B2064:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1929); goto B1929 end else begin D.Step(2075); goto B2075 end;
  B2075:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1929); goto B1929 end;
  end;
  procedure Routine26;
  label B2082, B2100, B2110, B2116, B2127, B2133, B2139, B2152, B2155, B2164;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2082: goto B2082;
      2100: goto B2100;
      2110: goto B2110;
      2116: goto B2116;
      2127: goto B2127;
      2133: goto B2133;
      2139: goto B2139;
      2152: goto B2152;
      2155: goto B2155;
      2164: goto B2164;
    else D.Trap('invalid continuation') end;
  B2082:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2100); goto B2100 end;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(48 <= v4);
    if v5=0 then begin D.Step(2127); goto B2127 end else begin D.Step(2110); goto B2110 end;
  B2110:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(2127); goto B2127 end else begin D.Step(2116); goto B2116 end;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(2155); goto B2155 end;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(65 <= v1);
    if v2=0 then begin D.Step(2152); goto B2152 end else begin D.Step(2133); goto B2133 end;
  B2133:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(2152); goto B2152 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (65));
    v5 := LongInt(Int64(v4) + (10));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(2155); goto B2155 end;
  B2152:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2164); goto B2164 end;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2166, B2222, B2226, B2227, B2237, B2245, B2253, B2290, B2299, B2308, B2327, B2339, B2351, B2363, B2375, B2380, B2392, B2393, B2394, B2404;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2166: goto B2166;
      2222: goto B2222;
      2226: goto B2226;
      2227: goto B2227;
      2237: goto B2237;
      2245: goto B2245;
      2253: goto B2253;
      2290: goto B2290;
      2299: goto B2299;
      2308: goto B2308;
      2327: goto B2327;
      2339: goto B2339;
      2351: goto B2351;
      2363: goto B2363;
      2375: goto B2375;
      2380: goto B2380;
      2392: goto B2392;
      2393: goto B2393;
      2394: goto B2394;
      2404: goto B2404;
    else D.Trap('invalid continuation') end;
  B2166:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(Int64(v5)+Int64(v6)*6);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Global(14)];
    v9 := D.Words[D.Global(15)];
    v10 := LongInt(Int64(v9) - (524288));
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    D.Words[D.Check(Int64(v8)+0)] := v11;
    v12 := D.Words[D.Global(11)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := Ord(v13 < 4);
    v15 := LongInt(RolDWord(Cardinal(v14),8 and 31));
    v16 := v15 or (4194304);
    D.Words[D.Check(Int64(v12)+0)] := v16;
    v17 := D.Words[D.Global(10)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(RolDWord(Cardinal(v18),16 and 31));
    v20 := 1535 or (v19);
    D.Words[D.Check(Int64(v17)+0)] := v20;
    v21 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v21)+0)] := 5;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 2222;
    D.Enter(18,D.Frame^);
    Exit;
  B2222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2227); goto B2227 end else begin D.Step(2226); goto B2226 end;
  B2226:
    D.ReturnFrame();
    Exit;
  B2227:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := Ord(v2 = 120);
    if v3=0 then begin D.Step(2290); goto B2290 end else begin D.Step(2237); goto B2237 end;
  B2237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,9)];
    v3 := Ord(v2 = 50);
    if v3=0 then begin D.Step(2290); goto B2290 end else begin D.Step(2245); goto B2245 end;
  B2245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,10)];
    v3 := Ord(v2 = 100);
    if v3=0 then begin D.Step(2290); goto B2290 end else begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v2,11)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Bytes[D.ByteIndex(v5,12)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Bytes[D.ByteIndex(v7,13)];
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v4)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Bytes[D.ByteIndex(v12,14)];
    v14 := v13 and (15);
    D.Words[D.Check(Int64(v11)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Bytes[D.ByteIndex(v16,14)];
    v18 := SarLongInt(v17,4 and 31);
    D.Words[D.Check(Int64(v15)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Bytes[D.ByteIndex(v20,15)];
    D.Words[D.Check(Int64(v19)+5)] := v21;
    begin D.Step(2394); goto B2394 end;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,53)];
    v3 := Ord(v2 = 120);
    if v3=0 then begin D.Step(2393); goto B2393 end else begin D.Step(2299); goto B2299 end;
  B2299:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,54)];
    v3 := Ord(v2 = 100);
    if v3=0 then begin D.Step(2393); goto B2393 end else begin D.Step(2308); goto B2308 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v2)+Int64(v3)*6);
    D.ForwardWords(v1,v4,6);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(63);
    D.ResultWord(55);
    D.ResultWord(3);
    PC := 2327;
    D.Enter(26,D.Frame^);
    Exit;
  B2327:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(58);
    D.ResultWord(2);
    PC := 2339;
    D.Enter(26,D.Frame^);
    Exit;
  B2339:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(60);
    D.ResultWord(1);
    PC := 2351;
    D.Enter(26,D.Frame^);
    Exit;
  B2351:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(61);
    D.ResultWord(1);
    PC := 2363;
    D.Enter(26,D.Frame^);
    Exit;
  B2363:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(62);
    D.ResultWord(2);
    PC := 2375;
    D.Enter(26,D.Frame^);
    Exit;
  B2375:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=0 then begin D.Step(2394); goto B2394 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v3,v4,6);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2392;
    D.Enter(20,D.Frame^);
    Exit;
  B2392:
    D.ReturnFrame();
    Exit;
  B2393:
    D.ReturnFrame();
    Exit;
  B2394:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(RolDWord(Cardinal(1),v3 and 31));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2404;
    D.Enter(20,D.Frame^);
    Exit;
  B2404:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2405, B2457, B2462, B2463, B2476, B2492, B2497, B2504, B2509, B2546, B2551, B2555, B2556, B2563;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2405: goto B2405;
      2457: goto B2457;
      2462: goto B2462;
      2463: goto B2463;
      2476: goto B2476;
      2492: goto B2492;
      2497: goto B2497;
      2504: goto B2504;
      2509: goto B2509;
      2546: goto B2546;
      2551: goto B2551;
      2555: goto B2555;
      2556: goto B2556;
      2563: goto B2563;
    else D.Trap('invalid continuation') end;
  B2405:
    D.Reserve(3);
    D.Words[D.Global(15)] := 741376;
    D.Words[D.Global(13)] := 737280;
    D.Words[D.Check(D.Frame^+5)] := 778245;
    v1 := D.Words[D.Check(Int64(778245)+0)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Global(10)] := v6;
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(11)] := v7;
    v8 := D.Words[D.Global(10)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Global(12)] := v9;
    D.Words[D.Global(14)] := v9;
    v10 := D.Words[D.Global(10)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(RorDWord(Cardinal(v11),16 and 31));
    v13 := v12 and (255);
    D.Words[D.Global(8)] := v13;
    begin D.Step(2457); goto B2457 end;
  B2457:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2457); goto B2457 end else begin D.Step(2462); goto B2462 end;
  B2462:
    PC := 2463;
    D.Enter(14,D.Frame^);
    Exit;
  B2463:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := 10;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2476;
    D.Enter(19,D.Frame^);
    Exit;
  B2476:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 10;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(RolDWord(Cardinal(1),v4 and 31));
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 77);
    if v8=0 then begin D.Step(2497); goto B2497 end else begin D.Step(2492); goto B2492 end;
  B2492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 8;
    begin D.Step(2504); goto B2504 end;
  B2497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 80;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+2)] := 5;
    begin D.Step(2504); goto B2504 end;
  B2504:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2509;
    D.Enter(20,D.Frame^);
    Exit;
  B2509:
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(Int64(v1)+24);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(Int64(v2)+2)] := 16;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := 4;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 306;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Check(Int64(v5)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+3)] := 9;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(RolDWord(Cardinal(1),v13 and 31));
    D.Words[D.Check(Int64(v11)+4)] := v14;
    v15 := D.Check(D.Frame^+4);
    D.ResultWord(4);
    D.ResultWord(v15);
    PC := 2546;
    D.Enter(20,D.Frame^);
    Exit;
  B2546:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2551;
    D.Enter(25,D.Frame^);
    Exit;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2555); goto B2555 end;
  B2555:
    D.ReturnFrame();
    Exit;
  B2556:
    D.Words[D.Global(8)] := 4;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 2563;
    D.Enter(25,D.Frame^);
    Exit;
  B2563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2564, B2588, B2591, B2593, B2596, B2605, B2606, B2611, B2614, B2616, B2619;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2564: goto B2564;
      2588: goto B2588;
      2591: goto B2591;
      2593: goto B2593;
      2596: goto B2596;
      2605: goto B2605;
      2606: goto B2606;
      2611: goto B2611;
      2614: goto B2614;
      2616: goto B2616;
      2619: goto B2619;
    else D.Trap('invalid continuation') end;
  B2564:
    D.SaveValues();
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+1)] := 0;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v10 < 4);
    if v11=0 then begin D.Step(2593); goto B2593 end else begin D.Step(2588); goto B2588 end;
  B2588:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2591;
    D.Enter(24,D.Frame^);
    Exit;
  B2591:
    begin D.Step(2596); goto B2596 end;
  B2593:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2596;
    D.Enter(22,D.Frame^);
    Exit;
  B2596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2606); goto B2606 end else begin D.Step(2605); goto B2605 end;
  B2605:
    D.ReturnFrame();
    Exit;
  B2606:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(2616); goto B2616 end else begin D.Step(2611); goto B2611 end;
  B2611:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2614;
    D.Enter(24,D.Frame^);
    Exit;
  B2614:
    begin D.Step(2619); goto B2619 end;
  B2616:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2619;
    D.Enter(22,D.Frame^);
    Exit;
  B2619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2624, B2626, B2641, B2660, B2678, B2682, B2683;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2624: goto B2624;
      2626: goto B2626;
      2641: goto B2641;
      2660: goto B2660;
      2678: goto B2678;
      2682: goto B2682;
      2683: goto B2683;
    else D.Trap('invalid continuation') end;
  B2624:
    D.Reserve(1);
    begin D.Step(2626); goto B2626 end;
  B2626:
    v1 := D.Pool()+8;
    v2 := D.Reserve(0);
    D.Store(27);
    D.Store(27);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2641;
    D.Enter(11,D.Frame^);
    Exit;
  B2641:
    D.Release(2);
    v1 := D.Pool()+18;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    D.Store(27);
    D.Store(27);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2660;
    D.Enter(11,D.Frame^);
    Exit;
  B2660:
    D.Release(3);
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Check(Int64(v2)+Int64(v3)*6);
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(RorDWord(Cardinal(4096),v5 and 31));
    v7 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2678;
    D.Enter(28,D.Frame^);
    Exit;
  B2678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2683); goto B2683 end else begin D.Step(2682); goto B2682 end;
  B2682:
    D.ReturnFrame();
    Exit;
  B2683:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(4) - (v1));
    D.Words[D.Global(8)] := v2;
    begin D.Step(2626); goto B2626 end;
  end;
  procedure Routine30;
  label B2689, B2701;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2689: goto B2689;
      2701: goto B2701;
    else D.Trap('invalid continuation') end;
  B2689:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Check(Int64(1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2701;
    D.TransferProcess();
    Exit;
  B2701:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2702, B2708, B2713, B2719, B2721, B2723, B2728, B2730, B2732, B2737, B2756, B2760, B2761, B2768, B2774, B2779, B2785, B2787, B2793, B2795, B2803, B2809, B2823, B2829, B2835, B2851, B2856, B2861, B2872, B2877, B2882, B2885, B2893, B2900, B2905, B2908, B2916, B2922, B2926, B2928, B2936, B2947, B2953, B2961, B2963, B2964, B2970, B2972, B2974, B2980, B2982, B2984, B2986, B2988, B2991, B2996, B2998, B3001, B3015, B3027, B3032, B3052, B3059, B3073, B3075, B3083;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2702: goto B2702;
      2708: goto B2708;
      2713: goto B2713;
      2719: goto B2719;
      2721: goto B2721;
      2723: goto B2723;
      2728: goto B2728;
      2730: goto B2730;
      2732: goto B2732;
      2737: goto B2737;
      2756: goto B2756;
      2760: goto B2760;
      2761: goto B2761;
      2768: goto B2768;
      2774: goto B2774;
      2779: goto B2779;
      2785: goto B2785;
      2787: goto B2787;
      2793: goto B2793;
      2795: goto B2795;
      2803: goto B2803;
      2809: goto B2809;
      2823: goto B2823;
      2829: goto B2829;
      2835: goto B2835;
      2851: goto B2851;
      2856: goto B2856;
      2861: goto B2861;
      2872: goto B2872;
      2877: goto B2877;
      2882: goto B2882;
      2885: goto B2885;
      2893: goto B2893;
      2900: goto B2900;
      2905: goto B2905;
      2908: goto B2908;
      2916: goto B2916;
      2922: goto B2922;
      2926: goto B2926;
      2928: goto B2928;
      2936: goto B2936;
      2947: goto B2947;
      2953: goto B2953;
      2961: goto B2961;
      2963: goto B2963;
      2964: goto B2964;
      2970: goto B2970;
      2972: goto B2972;
      2974: goto B2974;
      2980: goto B2980;
      2982: goto B2982;
      2984: goto B2984;
      2986: goto B2986;
      2988: goto B2988;
      2991: goto B2991;
      2996: goto B2996;
      2998: goto B2998;
      3001: goto B3001;
      3015: goto B3015;
      3027: goto B3027;
      3032: goto B3032;
      3052: goto B3052;
      3059: goto B3059;
      3073: goto B3073;
      3075: goto B3075;
      3083: goto B3083;
    else D.Trap('invalid continuation') end;
  B2702:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+10)] := 2000;
    begin D.Step(2708); goto B2708 end;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    PC := 2713;
    D.Enter(4,D.Frame^);
    Exit;
  B2713:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 3);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2721); goto B2721 end end else begin D.Step(2719); goto B2719 end;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2721); goto B2721 end;
  B2721:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2708); goto B2708 end else begin D.Step(2723); goto B2723 end;
  B2723:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(2732); goto B2732 end else begin D.Step(2728); goto B2728 end;
  B2728:
    PC := 2730;
    D.Enter(29,D.Frame^);
    Exit;
  B2730:
    PC := 2732;
    D.Enter(30,D.Frame^);
    Exit;
  B2732:
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(2737); goto B2737 end;
  B2737:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Pool()+23;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v7);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 2756;
    D.Enter(11,D.Frame^);
    Exit;
  B2756:
    D.Release(3);
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(2760); goto B2760 end;
  B2760:
    PC := 2761;
    D.Enter(4,D.Frame^);
    Exit;
  B2761:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.Step(2779); goto B2779 end else begin D.Step(2768); goto B2768 end;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 122);
    if v2=0 then begin D.Step(2779); goto B2779 end else begin D.Step(2774); goto B2774 end;
  B2774:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2779); goto B2779 end;
  B2779:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 129);
    if v2=0 then begin D.Step(2787); goto B2787 end else begin D.Step(2785); goto B2785 end;
  B2785:
    D.Words[D.Check(D.Frame^+7)] := 13;
    begin D.Step(2787); goto B2787 end;
  B2787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 130);
    if v2=0 then begin D.Step(2795); goto B2795 end else begin D.Step(2793); goto B2793 end;
  B2793:
    D.Words[D.Check(D.Frame^+7)] := 10;
    begin D.Step(2795); goto B2795 end;
  B2795:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(48 <= v1);
    if v2=0 then begin D.Step(2823); goto B2823 end else begin D.Step(2803); goto B2803 end;
  B2803:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(2823); goto B2823 end else begin D.Step(2809); goto B2809 end;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (48));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(2988); goto B2988 end;
  B2823:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(65 <= v1);
    if v2=0 then begin D.Step(2851); goto B2851 end else begin D.Step(2829); goto B2829 end;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(2851); goto B2851 end else begin D.Step(2835); goto B2835 end;
  B2835:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (65));
    v6 := LongInt(Int64(v5) + (10));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(2988); goto B2988 end;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2872); goto B2872 end else begin D.Step(2856); goto B2856 end;
  B2856:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2988); goto B2988 end else begin D.Step(2861); goto B2861 end;
  B2861:
    v1 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 and not (15);
    v4 := LongInt(RorDWord(Cardinal(v3),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(2988); goto B2988 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(2893); goto B2893 end else begin D.Step(2877); goto B2877 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2885); goto B2885 end else begin D.Step(2882); goto B2882 end;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(2885); goto B2885 end;
  B2885:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(2737); goto B2737 end;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(10240) shr (v1 and 31)));
    if v2=0 then begin D.Step(2916); goto B2916 end else begin D.Step(2900); goto B2900 end;
  B2900:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2908); goto B2908 end else begin D.Step(2905); goto B2905 end;
  B2905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(2908); goto B2908 end;
  B2908:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(2737); goto B2737 end;
  B2916:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(2947); goto B2947 end else begin D.Step(2922); goto B2922 end;
  B2922:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2928); goto B2928 end else begin D.Step(2926); goto B2926 end;
  B2926:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2928); goto B2928 end;
  B2928:
    v1 := D.Pool()+26;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2936;
    D.Enter(11,D.Frame^);
    Exit;
  B2936:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and not (v2);
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(2737); goto B2737 end;
  B2947:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 71);
    if v2=0 then begin D.Step(2964); goto B2964 end else begin D.Step(2953); goto B2953 end;
  B2953:
    v1 := D.Pool()+27;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2961;
    D.Enter(11,D.Frame^);
    Exit;
  B2961:
    PC := 2963;
    D.Enter(30,D.Frame^);
    Exit;
  B2963:
    D.ReturnFrame();
    Exit;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 76);
    if v2=0 then begin D.Step(2974); goto B2974 end else begin D.Step(2970); goto B2970 end;
  B2970:
    PC := 2972;
    D.Enter(29,D.Frame^);
    Exit;
  B2972:
    begin D.Step(2737); goto B2737 end;
  B2974:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 81);
    if v2=0 then begin D.Step(2986); goto B2986 end else begin D.Step(2980); goto B2980 end;
  B2980:
    PC := 2982;
    D.Enter(29,D.Frame^);
    Exit;
  B2982:
    PC := 2984;
    D.Enter(30,D.Frame^);
    Exit;
  B2984:
    begin D.Step(2988); goto B2988 end;
  B2986:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2988); goto B2988 end;
  B2988:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2760); goto B2760 end else begin D.Step(2991); goto B2991 end;
  B2991:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(2998); goto B2998 end else begin D.Step(2996); goto B2996 end;
  B2996:
    D.Words[D.Check(D.Frame^+12)] := 8;
    begin D.Step(2998); goto B2998 end;
  B2998:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(3059); goto B3059 end else begin D.Step(3001); goto B3001 end;
  B3001:
    v1 := D.Pool()+28;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3015;
    D.Enter(11,D.Frame^);
    Exit;
  B3015:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(8) - (v3));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := LongInt(RolDWord(Cardinal(v2),v5 and 31));
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(3027); goto B3027 end;
  B3027:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3075); goto B3075 end else begin D.Step(3032); goto B3032 end;
  B3032:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Pool()+31;
    v4 := D.Reserve(0);
    v5 := D.Pool()+3;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := v6 and (15);
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    D.Store(v8);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3052;
    D.Enter(11,D.Frame^);
    Exit;
  B3052:
    D.Release(1);
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(3027); goto B3027 end;
  B3059:
    v1 := D.Pool()+32;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3073;
    D.Enter(11,D.Frame^);
    Exit;
  B3073:
    D.Release(3);
    begin D.Step(3075); goto B3075 end;
  B3075:
    v1 := D.Pool()+35;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3083;
    D.Enter(11,D.Frame^);
    Exit;
  B3083:
    begin D.Step(2760); goto B2760 end;
  end;
  procedure Routine0;
  label B3086, B3107, B3109, B3111;
  var v1, v2: LongInt;
  begin
    case PC of
      3086: goto B3086;
      3107: goto B3107;
      3109: goto B3109;
      3111: goto B3111;
    else D.Trap('invalid continuation') end;
  B3086:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Global(2)] := -65536;
    D.Words[D.Global(3)] := 65535;
    D.Words[D.Global(4)] := 770048;
    PC := 3107;
    D.Enter(12,D.Frame^);
    Exit;
  B3107:
    PC := 3109;
    D.Enter(27,D.Frame^);
    Exit;
  B3109:
    PC := 3111;
    D.Enter(31,D.Frame^);
    Exit;
  B3111:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    128..187: Routine1;
    296..385: Routine2;
    403..497: Routine3;
    515..540: Routine4;
    542..559: Routine5;
    560..568: Routine6;
    576..625: Routine7;
    626..647: Routine9;
    648..659: Routine8;
    660..685: Routine10;
    686..973: Routine11;
    974..977: Routine12;
    980..991: Routine13;
    992..1010: Routine14;
    1011..1011: Routine15;
    1028..1028: Routine16;
    1036..1052: Routine17;
    1053..1114: Routine18;
    1115..1219: Routine19;
    1257..1513: Routine20;
    1514..1626: Routine21;
    1627..1817: Routine22;
    1824..1881: Routine23;
    1882..2075: Routine24;
    2082..2164: Routine26;
    2166..2404: Routine25;
    2405..2563: Routine27;
    2564..2619: Routine28;
    2624..2683: Routine29;
    2689..2701: Routine30;
    2702..3083: Routine31;
    3086..3111: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

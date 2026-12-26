unit ExAot421_pedMacro;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/pedMacro.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init421(var Image: TCodeModule);
procedure Run421(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init421(var Image: TCodeModule);
  const DataBytes: array[0..55] of Byte = (
    112,101,100,77,97,99,114,111,0,0,0,0,159,5,0,0,126,3,0,0,83,4,0,0,197,4,0,0,170,3,0,0,
    28,0,0,0,123,0,0,0,9,0,0,0,11,0,0,0,2,0,0,0,80,70,0,0);

  begin with Image do begin
    Name := 'pedMacro'; Path := Name+'.pas';
    Pool := 3; Procs := 7; Code := Procs;
    Multi := 2; Extra := 18011;
    Globals := 13; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 623;
    Imports[1].Target := 620;
  end end;

procedure Run421(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B28;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64: LongInt;
  begin
    case PC of
      28: goto B28;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.ExternalWord(D.Target(2),4);
    v7 := D.ExternalWord(D.Target(2),2);
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v5) * (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.ExternalWord(D.Target(2),3);
    v11 := D.ExternalWord(D.Target(2),5);
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Global(6)];
    v14 := D.Words[D.Global(4)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := LongInt(Int64(v12) * (v15));
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Global(5)];
    v19 := D.ExternalWord(D.Target(2),3);
    v20 := LongInt(Int64(v18) - (v19));
    v21 := D.Words[D.Global(6)];
    v22 := D.Words[D.Global(4)];
    v23 := LongInt(Int64(v21) - (v22));
    v24 := LongInt(Int64(v20) * (v23));
    v25 := D.ExternalWord(D.Target(2),4);
    v26 := D.ExternalWord(D.Target(2),2);
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v24) * (v27));
    v29 := D.ExternalWord(D.Target(2),2);
    v30 := D.Words[D.Check(D.Frame^+7)];
    v31 := LongInt(Int64(v29) * (v30));
    v32 := LongInt(Int64(v28) - (v31));
    v33 := D.Words[D.Global(4)];
    v34 := D.Words[D.Check(D.Frame^+6)];
    v35 := LongInt(Int64(v33) * (v34));
    v36 := LongInt(Int64(v32) + (v35));
    v37 := D.Words[D.Check(D.Frame^+6)];
    v38 := D.Words[D.Check(D.Frame^+7)];
    v39 := LongInt(Int64(v37) - (v38));
    if v39=0 then D.Trap('division by zero');
    v40 := KronosDivide(v36,v39,kdDiv);
    D.Words[D.Check(Int64(v17)+0)] := v40;
    v41 := D.Words[D.Check(D.Frame^+4)];
    v42 := D.Words[D.Global(4)];
    v43 := D.ExternalWord(D.Target(2),2);
    v44 := LongInt(Int64(v42) - (v43));
    v45 := D.Words[D.Global(7)];
    v46 := D.Words[D.Global(5)];
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v44) * (v47));
    v49 := D.ExternalWord(D.Target(2),5);
    v50 := D.ExternalWord(D.Target(2),3);
    v51 := LongInt(Int64(v49) - (v50));
    v52 := LongInt(Int64(v48) * (v51));
    v53 := D.ExternalWord(D.Target(2),3);
    v54 := D.Words[D.Check(D.Frame^+6)];
    v55 := LongInt(Int64(v53) * (v54));
    v56 := LongInt(Int64(v52) - (v55));
    v57 := D.Words[D.Global(5)];
    v58 := D.Words[D.Check(D.Frame^+7)];
    v59 := LongInt(Int64(v57) * (v58));
    v60 := LongInt(Int64(v56) + (v59));
    v61 := D.Words[D.Check(D.Frame^+7)];
    v62 := D.Words[D.Check(D.Frame^+6)];
    v63 := LongInt(Int64(v61) - (v62));
    if v63=0 then D.Trap('division by zero');
    v64 := KronosDivide(v60,v63,kdDiv);
    D.Words[D.Check(Int64(v41)+0)] := v64;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B123, B132, B134, B141, B144, B185, B194, B208, B217, B224, B226, B228, B237, B244, B246, B248, B267, B277, B282, B291, B299, B307, B316, B325, B339, B348, B355, B357, B359, B368, B375, B377, B379, B398, B408, B413, B422, B430, B438, B447, B454, B456, B465, B472, B474, B476, B485, B492, B494, B503, B510, B512, B514, B555, B569, B574, B588, B594, B602, B611, B632, B646, B651, B665, B671, B679, B688, B709, B723, B728, B742, B748, B756, B765, B786, B800, B805, B819, B825, B833, B842, B875, B882, B887, B889;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      123: goto B123;
      132: goto B132;
      134: goto B134;
      141: goto B141;
      144: goto B144;
      185: goto B185;
      194: goto B194;
      208: goto B208;
      217: goto B217;
      224: goto B224;
      226: goto B226;
      228: goto B228;
      237: goto B237;
      244: goto B244;
      246: goto B246;
      248: goto B248;
      267: goto B267;
      277: goto B277;
      282: goto B282;
      291: goto B291;
      299: goto B299;
      307: goto B307;
      316: goto B316;
      325: goto B325;
      339: goto B339;
      348: goto B348;
      355: goto B355;
      357: goto B357;
      359: goto B359;
      368: goto B368;
      375: goto B375;
      377: goto B377;
      379: goto B379;
      398: goto B398;
      408: goto B408;
      413: goto B413;
      422: goto B422;
      430: goto B430;
      438: goto B438;
      447: goto B447;
      454: goto B454;
      456: goto B456;
      465: goto B465;
      472: goto B472;
      474: goto B474;
      476: goto B476;
      485: goto B485;
      492: goto B492;
      494: goto B494;
      503: goto B503;
      510: goto B510;
      512: goto B512;
      514: goto B514;
      555: goto B555;
      569: goto B569;
      574: goto B574;
      588: goto B588;
      594: goto B594;
      602: goto B602;
      611: goto B611;
      632: goto B632;
      646: goto B646;
      651: goto B651;
      665: goto B665;
      671: goto B671;
      679: goto B679;
      688: goto B688;
      709: goto B709;
      723: goto B723;
      728: goto B728;
      742: goto B742;
      748: goto B748;
      756: goto B756;
      765: goto B765;
      786: goto B786;
      800: goto B800;
      805: goto B805;
      819: goto B819;
      825: goto B825;
      833: goto B833;
      842: goto B842;
      875: goto B875;
      882: goto B882;
      887: goto B887;
      889: goto B889;
    else D.Trap('invalid continuation') end;
  B123:
    D.Reserve(3);
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 > 1999);
    if v2=0 then begin D.Step(134); goto B134 end else begin D.Step(132); goto B132 end;
  B132:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B134:
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(144); goto B144 end else begin D.Step(141); goto B141 end;
  B141:
    D.Trap('TRAP 72');
    Exit;
  B144:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(2),8);
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(2),6);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.ExternalWord(D.Target(2),17);
    D.Words[D.Check(Int64(v9)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v11)+7)] := v12;
    v13 := D.ExternalWord(D.Target(2),2);
    v14 := D.ExternalWord(D.Target(2),4);
    v15 := Ord(v13 = v14);
    if v15=0 then begin D.Step(307); goto B307 end else begin D.Step(185); goto B185 end;
  B185:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(208); goto B208 end else begin D.Step(194); goto B194 end;
  B194:
    v1 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(2),5);
    D.Words[D.ExternalAddress(D.Target(2),3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(2),5)] := v3;
    begin D.Step(208); goto B208 end;
  B208:
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(224); goto B224 end end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(224); goto B224 end;
  B224:
    v1 := D.Argument();
    if v1=0 then begin D.Step(228); goto B228 end else begin D.Step(226); goto B226 end;
  B226:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B228:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.ExternalWord(D.Target(2),10);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(244); goto B244 end end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := D.ExternalWord(D.Target(2),12);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Argument();
    if v1=0 then begin D.Step(248); goto B248 end else begin D.Step(246); goto B246 end;
  B246:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(2),4);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.ExternalWord(D.Target(2),3);
    v6 := D.ExternalWord(D.Target(2),10);
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(277); goto B277 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),10);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    begin D.Step(282); goto B282 end;
  B277:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(282); goto B282 end;
  B282:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.ExternalWord(D.Target(2),12);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(299); goto B299 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),12);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(842); goto B842 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),5);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(842); goto B842 end;
  B307:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(438); goto B438 end else begin D.Step(316); goto B316 end;
  B316:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(339); goto B339 end else begin D.Step(325); goto B325 end;
  B325:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(2),4);
    D.Words[D.ExternalAddress(D.Target(2),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(2),4)] := v3;
    begin D.Step(339); goto B339 end;
  B339:
    v1 := D.ExternalWord(D.Target(2),10);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(355); goto B355 end end else begin D.Step(348); goto B348 end;
  B348:
    v1 := D.ExternalWord(D.Target(2),12);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Argument();
    if v1=0 then begin D.Step(359); goto B359 end else begin D.Step(357); goto B357 end;
  B357:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B359:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.ExternalWord(D.Target(2),9);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(375); goto B375 end end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Argument();
    if v1=0 then begin D.Step(379); goto B379 end else begin D.Step(377); goto B377 end;
  B377:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B379:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(2),5);
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.ExternalWord(D.Target(2),2);
    v6 := D.ExternalWord(D.Target(2),9);
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(408); goto B408 end else begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    begin D.Step(413); goto B413 end;
  B408:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(413); goto B413 end;
  B413:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(430); goto B430 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),11);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(842); goto B842 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),4);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(842); goto B842 end;
  B438:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),9);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(454); goto B454 end end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.ExternalWord(D.Target(2),9);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(472); goto B472 end end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(476); goto B476 end else begin D.Step(465); goto B465 end;
  B465:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Argument();
    if v1=0 then begin D.Step(476); goto B476 end else begin D.Step(474); goto B474 end;
  B474:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B476:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := D.ExternalWord(D.Target(2),10);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(492); goto B492 end end else begin D.Step(485); goto B485 end;
  B485:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.ExternalWord(D.Target(2),10);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(510); goto B510 end end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := D.ExternalWord(D.Target(2),12);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(514); goto B514 end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.ExternalWord(D.Target(2),12);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Argument();
    if v1=0 then begin D.Step(514); goto B514 end else begin D.Step(512); goto B512 end;
  B512:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(2),4);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(2),5);
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.ExternalWord(D.Target(2),9);
    D.Words[D.Global(4)] := v9;
    v10 := D.ExternalWord(D.Target(2),10);
    D.Words[D.Global(5)] := v10;
    v11 := D.ExternalWord(D.Target(2),11);
    D.Words[D.Global(6)] := v11;
    v12 := D.ExternalWord(D.Target(2),10);
    D.Words[D.Global(7)] := v12;
    v13 := D.Check(D.Frame^+4);
    v14 := D.Check(D.Frame^+5);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 555;
    D.Enter(5,D.Frame^);
    Exit;
  B555:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 569;
    D.Invoke(D.Target(2),7);
    Exit;
  B569:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(611); goto B611 end else begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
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
    PC := 588;
    D.Invoke(D.Target(2),7);
    Exit;
  B588:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(602); goto B602 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(611); goto B611 end;
  B602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(611); goto B611 end;
  B611:
    v1 := D.ExternalWord(D.Target(2),11);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(2),12);
    D.Words[D.Global(5)] := v2;
    v3 := D.ExternalWord(D.Target(2),11);
    D.Words[D.Global(6)] := v3;
    v4 := D.ExternalWord(D.Target(2),10);
    D.Words[D.Global(7)] := v4;
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 632;
    D.Enter(5,D.Frame^);
    Exit;
  B632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 646;
    D.Invoke(D.Target(2),7);
    Exit;
  B646:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(688); goto B688 end else begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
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
    PC := 665;
    D.Invoke(D.Target(2),7);
    Exit;
  B665:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(679); goto B679 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(688); goto B688 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(688); goto B688 end;
  B688:
    v1 := D.ExternalWord(D.Target(2),11);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(2),12);
    D.Words[D.Global(5)] := v2;
    v3 := D.ExternalWord(D.Target(2),9);
    D.Words[D.Global(6)] := v3;
    v4 := D.ExternalWord(D.Target(2),12);
    D.Words[D.Global(7)] := v4;
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 709;
    D.Enter(5,D.Frame^);
    Exit;
  B709:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 723;
    D.Invoke(D.Target(2),7);
    Exit;
  B723:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(765); goto B765 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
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
    PC := 742;
    D.Invoke(D.Target(2),7);
    Exit;
  B742:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(756); goto B756 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(765); goto B765 end;
  B756:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(765); goto B765 end;
  B765:
    v1 := D.ExternalWord(D.Target(2),9);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(2),10);
    D.Words[D.Global(5)] := v2;
    v3 := D.ExternalWord(D.Target(2),9);
    D.Words[D.Global(6)] := v3;
    v4 := D.ExternalWord(D.Target(2),12);
    D.Words[D.Global(7)] := v4;
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 786;
    D.Enter(5,D.Frame^);
    Exit;
  B786:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 800;
    D.Invoke(D.Target(2),7);
    Exit;
  B800:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(842); goto B842 end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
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
    PC := 819;
    D.Invoke(D.Target(2),7);
    Exit;
  B819:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(833); goto B833 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(842); goto B842 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),9);
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.ExternalWord(D.Target(2),9);
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.ExternalWord(D.Target(2),10);
    Dec(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.ExternalWord(D.Target(2),10);
    Dec(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := Ord(v13 = v15);
    if v16=0 then begin D.Step(889); goto B889 end else begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(889); goto B889 end else begin D.Step(882); goto B882 end;
  B882:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(889); goto B889 end else begin D.Step(887); goto B887 end;
  B887:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B889:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B894, B902, B903, B908, B911, B913, B914, B937;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      894: goto B894;
      902: goto B902;
      903: goto B903;
      908: goto B908;
      911: goto B911;
      913: goto B913;
      914: goto B914;
      937: goto B937;
    else D.Trap('invalid continuation') end;
  B894:
    D.SaveValues();
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(903); goto B903 end else begin D.Step(902); goto B902 end;
  B902:
    D.ReturnFrame();
    Exit;
  B903:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(911); goto B911 end end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Argument();
    if v1=0 then begin D.Step(914); goto B914 end else begin D.Step(913); goto B913 end;
  B913:
    D.ReturnFrame();
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(2),9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(2),11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(2),10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(2),12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Token(0,6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 937;
    D.Invoke(D.Target(2),15);
    Exit;
  B937:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B938, B941, B948, B949, B954, B957, B959, B960, B983, B994, B1009, B1034, B1041, B1046, B1048, B1072, B1078, B1084, B1093, B1102, B1106;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      938: goto B938;
      941: goto B941;
      948: goto B948;
      949: goto B949;
      954: goto B954;
      957: goto B957;
      959: goto B959;
      960: goto B960;
      983: goto B983;
      994: goto B994;
      1009: goto B1009;
      1034: goto B1034;
      1041: goto B1041;
      1046: goto B1046;
      1048: goto B1048;
      1072: goto B1072;
      1078: goto B1078;
      1084: goto B1084;
      1093: goto B1093;
      1102: goto B1102;
      1106: goto B1106;
    else D.Trap('invalid continuation') end;
  B938:
    D.SaveValues();
    D.Reserve(4);
    begin D.Step(941); goto B941 end;
  B941:
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(949); goto B949 end else begin D.Step(948); goto B948 end;
  B948:
    D.ReturnFrame();
    Exit;
  B949:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(957); goto B957 end end else begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Argument();
    if v1=0 then begin D.Step(960); goto B960 end else begin D.Step(959); goto B959 end;
  B959:
    D.ReturnFrame();
    Exit;
  B960:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(2),9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(2),11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(2),10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(2),12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Token(0,6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 983;
    D.Invoke(D.Target(2),15);
    Exit;
  B983:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1102); goto B1102 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(1034); goto B1034 end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(2),9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.ExternalAddress(D.Target(2),11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.ExternalAddress(D.Target(2),10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.ExternalAddress(D.Target(2),12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.ResultWord(v10);
    PC := 1034;
    D.Invoke(D.Target(2),13);
    Exit;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1046); goto B1046 end end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(1046); goto B1046 end;
  B1046:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(2),9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.ExternalAddress(D.Target(2),11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.ExternalAddress(D.Target(2),10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.ExternalAddress(D.Target(2),12)] := v8;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 7;
    begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1078); goto B1078 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1084;
    D.Invoke(D.Target(2),11);
    Exit;
  B1084:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1072); goto B1072 end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(994); goto B994 end else begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(941); goto B941 end else begin D.Step(1106); goto B1106 end;
  B1106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1107, B1123, B1167, B1174, B1185, B1188, B1194, B1198, B1200, B1210, B1211, B1220;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1107: goto B1107;
      1123: goto B1123;
      1167: goto B1167;
      1174: goto B1174;
      1185: goto B1185;
      1188: goto B1188;
      1194: goto B1194;
      1198: goto B1198;
      1200: goto B1200;
      1210: goto B1210;
      1211: goto B1211;
      1220: goto B1220;
    else D.Trap('invalid continuation') end;
  B1107:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1220); goto B1220 end else begin D.Step(1123); goto B1123 end;
  B1123:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.ExternalAddress(D.Target(2),9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.ExternalAddress(D.Target(2),11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.ExternalAddress(D.Target(2),10)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    D.Words[D.ExternalAddress(D.Target(2),12)] := v19;
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := Ord(v21 = v23);
    if v24=0 then begin D.Step(1188); goto B1188 end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1188); goto B1188 end else begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1185;
    D.Invoke(D.Target(2),12);
    Exit;
  B1185:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1211); goto B1211 end;
  B1188:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1194); goto B1194 end;
  B1194:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1200); goto B1200 end;
  B1198:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1210;
    D.Invoke(D.Target(2),10);
    Exit;
  B1210:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1220); goto B1220 end;
  B1220:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1221, B1237, B1256, B1258, B1263, B1276, B1289, B1295, B1301, B1337, B1339, B1379, B1386, B1397, B1400, B1410, B1411, B1414, B1423, B1432, B1437, B1438;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1221: goto B1221;
      1237: goto B1237;
      1256: goto B1256;
      1258: goto B1258;
      1263: goto B1263;
      1276: goto B1276;
      1289: goto B1289;
      1295: goto B1295;
      1301: goto B1301;
      1337: goto B1337;
      1339: goto B1339;
      1379: goto B1379;
      1386: goto B1386;
      1397: goto B1397;
      1400: goto B1400;
      1410: goto B1410;
      1411: goto B1411;
      1414: goto B1414;
      1423: goto B1423;
      1432: goto B1432;
      1437: goto B1437;
      1438: goto B1438;
    else D.Trap('invalid continuation') end;
  B1221:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1237); goto B1237 end else begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1263); goto B1263 end;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1276); goto B1276 end;
  B1276:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1414); goto B1414 end else begin D.Step(1295); goto B1295 end;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1414); goto B1414 end else begin D.Step(1301); goto B1301 end;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.ExternalAddress(D.Target(2),9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.ExternalAddress(D.Target(2),11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.ExternalAddress(D.Target(2),10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.ExternalAddress(D.Target(2),12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Global(8)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 1337;
    D.Invoke(D.Target(2),17);
    Exit;
  B1337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1414); goto B1414 end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(2),18);
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.ExternalAddress(D.Target(2),9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.ExternalAddress(D.Target(2),11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.ExternalAddress(D.Target(2),10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.ExternalAddress(D.Target(2),12)] := v18;
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+13)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := Ord(v20 = v22);
    if v23=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1386); goto B1386 end;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1397;
    D.Invoke(D.Target(2),12);
    Exit;
  B1397:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1411); goto B1411 end;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1410;
    D.Invoke(D.Target(2),10);
    Exit;
  B1410:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1411); goto B1411 end;
  B1411:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1276); goto B1276 end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1258); goto B1258 end else begin D.Step(1437); goto B1437 end;
  B1437:
    D.ReturnFrame();
    Exit;
  B1438:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1439;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1439: goto B1439;
    else D.Trap('invalid continuation') end;
  B1439:
    D.Words[D.Global(8)] := 2147483520;
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    D.Words[D.Global(3)] := 0;
    v3 := D.Words[D.Global(9)];
    D.Words[D.Global(8)] := v3;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..28: Routine5;
    123..889: Routine6;
    894..937: Routine1;
    938..1106: Routine4;
    1107..1220: Routine2;
    1221..1438: Routine3;
    1439..1439: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

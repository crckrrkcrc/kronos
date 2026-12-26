unit ExAot278_tile;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from box/tile.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init278(var Image: TCodeModule);
procedure Run278(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init278(var Image: TCodeModule);
  const DataBytes: array[0..159] of Byte = (
    116,105,108,101,0,0,0,0,102,11,0,0,228,1,0,0,60,3,0,0,209,2,0,0,25,9,0,0,241,10,0,0,
    22,8,0,0,108,8,0,0,66,11,0,0,152,0,0,0,206,0,0,0,230,0,0,0,24,1,0,0,85,1,0,0,
    45,3,0,0,53,3,0,0,128,3,0,0,154,3,0,0,180,3,0,0,208,3,0,0,236,3,0,0,250,3,0,0,
    145,4,0,0,9,5,0,0,126,5,0,0,186,5,0,0,240,5,0,0,98,6,0,0,246,6,0,0,73,7,0,0,
    103,7,0,0,128,7,0,0,212,7,0,0,186,9,0,0,78,10,0,0,89,10,0,0,100,10,0,0,190,10,0,0);

  begin with Image do begin
    Name := 'tile'; Path := Name+'.pas';
    Pool := 2; Procs := 38; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 15; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 56;
  end end;

procedure Run278(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B152, B164, B172, B177, B185, B202;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      152: goto B152;
      164: goto B164;
      172: goto B172;
      177: goto B177;
      185: goto B185;
      202: goto B202;
    else D.Trap('invalid continuation') end;
  B152:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(7168);
    PC := 164;
    D.Invoke(D.Target(2),4);
    Exit;
  B164:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(177); goto B177 end else begin D.Step(172); goto B172 end;
  B172:
    v1 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B177:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 1023;
    begin D.Step(185); goto B185 end;
  B185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (7));
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(185); goto B185 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B206, B217, B222;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      206: goto B206;
      217: goto B217;
      222: goto B222;
    else D.Trap('invalid continuation') end;
  B206:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(222); goto B222 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B230, B236, B237, B241, B245;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      230: goto B230;
      236: goto B236;
      237: goto B237;
      241: goto B241;
      245: goto B245;
    else D.Trap('invalid continuation') end;
  B230:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(245); goto B245 end else begin D.Step(236); goto B236 end;
  B236:
    PC := 237;
    D.Enter(9,D.Frame^);
    Exit;
  B237:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(245); goto B245 end else begin D.Step(241); goto B241 end;
  B241:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v15)+0)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v17)+3)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    D.Words[D.Check(Int64(v19)+2)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    D.Words[D.Check(Int64(v21)+1)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B280, B285, B290, B295, B300, B307, B314, B321, B328, B334, B340;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      280: goto B280;
      285: goto B285;
      290: goto B290;
      295: goto B295;
      300: goto B300;
      307: goto B307;
      314: goto B314;
      321: goto B321;
      328: goto B328;
      334: goto B334;
      340: goto B340;
    else D.Trap('invalid continuation') end;
  B280:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 285;
    D.Enter(10,D.Frame^);
    Exit;
  B285:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 290;
    D.Enter(10,D.Frame^);
    Exit;
  B290:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 295;
    D.Enter(10,D.Frame^);
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 300;
    D.Enter(10,D.Frame^);
    Exit;
  B300:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 307;
    D.Enter(10,D.Frame^);
    Exit;
  B307:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 314;
    D.Enter(10,D.Frame^);
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 321;
    D.Enter(10,D.Frame^);
    Exit;
  B321:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 328;
    D.Enter(10,D.Frame^);
    Exit;
  B328:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 334;
    D.Enter(10,D.Frame^);
    Exit;
  B334:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 340;
    D.Invoke(D.Target(2),5);
    Exit;
  B340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B341, B369, B373, B374, B390, B394, B395, B411, B415, B416, B432, B436, B437;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      341: goto B341;
      369: goto B369;
      373: goto B373;
      374: goto B374;
      390: goto B390;
      394: goto B394;
      395: goto B395;
      411: goto B411;
      415: goto B415;
      416: goto B416;
      432: goto B432;
      436: goto B436;
      437: goto B437;
    else D.Trap('invalid continuation') end;
  B341:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(-1073741793);
    D.ResultWord(1073741783);
    PC := 369;
    D.Enter(11,D.Frame^);
    Exit;
  B369:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(374); goto B374 end else begin D.Step(373); goto B373 end;
  B373:
    D.ReturnFrame();
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(-1073741793);
    D.ResultWord(-1073741793);
    PC := 390;
    D.Enter(11,D.Frame^);
    Exit;
  B390:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(395); goto B395 end else begin D.Step(394); goto B394 end;
  B394:
    D.ReturnFrame();
    Exit;
  B395:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(-1073741793);
    D.ResultWord(-1073741783);
    PC := 411;
    D.Enter(11,D.Frame^);
    Exit;
  B411:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(416); goto B416 end else begin D.Step(415); goto B415 end;
  B415:
    D.ReturnFrame();
    Exit;
  B416:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1073741783);
    D.ResultWord(-1073741783);
    PC := 432;
    D.Enter(11,D.Frame^);
    Exit;
  B432:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(437); goto B437 end else begin D.Step(436); goto B436 end;
  B436:
    D.ReturnFrame();
    Exit;
  B437:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    D.Words[D.Check(Int64(v14)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    D.Words[D.Check(Int64(v18)+1)] := v23;
    v24 := D.Words[D.Check(D.Frame^)];
    v25 := D.Words[D.Check(Int64(v24)+8)];
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+5)];
    D.Words[D.Check(Int64(v25)+0)] := v27;
    v28 := D.Words[D.Check(D.Frame^)];
    v29 := D.Words[D.Check(Int64(v28)+8)];
    v30 := D.Words[D.Check(D.Frame^)];
    v31 := D.Words[D.Check(Int64(v30)+6)];
    D.Words[D.Check(Int64(v29)+3)] := v31;
    v32 := D.Words[D.Check(D.Frame^)];
    v33 := D.Words[D.Check(Int64(v32)+8)];
    v34 := D.Words[D.Check(D.Frame^)];
    v35 := D.Words[D.Check(Int64(v34)+4)];
    v36 := D.Words[D.Check(Int64(v35)+0)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    v38 := D.Words[D.Check(Int64(v37)+3)];
    D.Words[D.Check(Int64(v33)+2)] := v38;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B484, B508, B516, B521, B527, B531, B536, B537, B567, B571, B572, B573, B589, B593, B594, B595, B607, B611, B612, B613, B625, B629, B630, B631, B632, B636, B637, B638;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58: LongInt;
  begin
    case PC of
      484: goto B484;
      508: goto B508;
      516: goto B516;
      521: goto B521;
      527: goto B527;
      531: goto B531;
      536: goto B536;
      537: goto B537;
      567: goto B567;
      571: goto B571;
      572: goto B572;
      573: goto B573;
      589: goto B589;
      593: goto B593;
      594: goto B594;
      595: goto B595;
      607: goto B607;
      611: goto B611;
      612: goto B612;
      613: goto B613;
      625: goto B625;
      629: goto B629;
      630: goto B630;
      631: goto B631;
      632: goto B632;
      636: goto B636;
      637: goto B637;
      638: goto B638;
    else D.Trap('invalid continuation') end;
  B484:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 508;
    D.Invoke(D.Target(2),4);
    Exit;
  B508:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(521); goto B521 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 527;
    D.Enter(11,D.Frame^);
    Exit;
  B527:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(537); goto B537 end else begin D.Step(531); goto B531 end;
  B531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 536;
    D.Invoke(D.Target(2),5);
    Exit;
  B536:
    D.ReturnFrame();
    Exit;
  B537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+1)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := -(1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(-1073741783);
    D.ResultWord(65536);
    PC := 567;
    D.Enter(11,D.Frame^);
    Exit;
  B567:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(573); goto B573 end else begin D.Step(571); goto B571 end;
  B571:
    PC := 572;
    D.Enter(12,D.Frame^);
    Exit;
  B572:
    D.ReturnFrame();
    Exit;
  B573:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(-1073741783);
    D.ResultWord(-1073741783);
    PC := 589;
    D.Enter(11,D.Frame^);
    Exit;
  B589:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(595); goto B595 end else begin D.Step(593); goto B593 end;
  B593:
    PC := 594;
    D.Enter(12,D.Frame^);
    Exit;
  B594:
    D.ReturnFrame();
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(-1073741783);
    D.ResultWord(0);
    PC := 607;
    D.Enter(11,D.Frame^);
    Exit;
  B607:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(613); goto B613 end else begin D.Step(611); goto B611 end;
  B611:
    PC := 612;
    D.Enter(12,D.Frame^);
    Exit;
  B612:
    D.ReturnFrame();
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(65536);
    D.ResultWord(0);
    PC := 625;
    D.Enter(11,D.Frame^);
    Exit;
  B625:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(631); goto B631 end else begin D.Step(629); goto B629 end;
  B629:
    PC := 630;
    D.Enter(12,D.Frame^);
    Exit;
  B630:
    D.ReturnFrame();
    Exit;
  B631:
    PC := 632;
    D.Enter(13,D.Frame^);
    Exit;
  B632:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(638); goto B638 end else begin D.Step(636); goto B636 end;
  B636:
    PC := 637;
    D.Enter(12,D.Frame^);
    Exit;
  B637:
    D.ReturnFrame();
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    D.Words[D.Check(Int64(v8)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v14)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v16)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v18)+1)] := v19;
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    D.Words[D.Check(Int64(v20)+0)] := v24;
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    D.Words[D.Check(D.Frame^+10)] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := D.Words[D.Check(Int64(v29)+3)];
    D.Words[D.Check(Int64(v26)+3)] := v30;
    v31 := D.Words[D.Check(D.Frame^+10)];
    v32 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v31)+2)] := v32;
    v33 := D.Words[D.Check(D.Frame^+10)];
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := D.Words[D.Check(Int64(v34)+0)];
    v36 := D.Words[D.Check(Int64(v35)+0)];
    D.Words[D.Check(Int64(v33)+1)] := v36;
    v37 := D.Words[D.Check(D.Frame^+10)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := D.Words[D.Check(Int64(v38)+0)];
    v40 := D.Words[D.Check(Int64(v39)+0)];
    v41 := D.Words[D.Check(Int64(v40)+0)];
    D.Words[D.Check(Int64(v37)+0)] := v41;
    v42 := D.Words[D.Check(D.Frame^+9)];
    v43 := D.Words[D.Check(Int64(v42)+1)];
    D.Words[D.Check(D.Frame^+10)] := v43;
    v44 := D.Words[D.Check(D.Frame^+4)];
    v45 := D.Words[D.Check(Int64(v44)+0)];
    v46 := D.Words[D.Check(Int64(v45)+0)];
    v47 := D.Words[D.Check(Int64(v46)+3)];
    D.Words[D.Check(Int64(v43)+3)] := v47;
    v48 := D.Words[D.Check(D.Frame^+10)];
    v49 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v48)+1)] := v49;
    v50 := D.Words[D.Check(D.Frame^+10)];
    v51 := D.Words[D.Check(D.Frame^+4)];
    v52 := D.Words[D.Check(Int64(v51)+0)];
    v53 := D.Words[D.Check(Int64(v52)+0)];
    D.Words[D.Check(Int64(v50)+2)] := v53;
    v54 := D.Words[D.Check(D.Frame^+10)];
    v55 := D.Words[D.Check(D.Frame^+4)];
    v56 := D.Words[D.Check(Int64(v55)+0)];
    v57 := D.Words[D.Check(Int64(v56)+0)];
    v58 := D.Words[D.Check(Int64(v57)+0)];
    D.Words[D.Check(Int64(v54)+0)] := v58;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B721, B731, B739, B741, B750, B756, B758, B767, B774, B776, B786, B793, B795, B805, B808;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      721: goto B721;
      731: goto B731;
      739: goto B739;
      741: goto B741;
      750: goto B750;
      756: goto B756;
      758: goto B758;
      767: goto B767;
      774: goto B774;
      776: goto B776;
      786: goto B786;
      793: goto B793;
      795: goto B795;
      805: goto B805;
      808: goto B808;
    else D.Trap('invalid continuation') end;
  B721:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(731); goto B731 end;
  B731:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(750); goto B750 end else begin D.Step(739); goto B739 end;
  B739:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(741); goto B741 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(767); goto B767 end else begin D.Step(756); goto B756 end;
  B756:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(758); goto B758 end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(786); goto B786 end else begin D.Step(774); goto B774 end;
  B774:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(776); goto B776 end else begin D.Step(786); goto B786 end;
  B786:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(805); goto B805 end else begin D.Step(793); goto B793 end;
  B793:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(795); goto B795 end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(731); goto B731 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B813;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      813: goto B813;
    else D.Trap('invalid continuation') end;
  B813:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B821;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      821: goto B821;
    else D.Trap('invalid continuation') end;
  B821:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B828, B840, B860, B865, B868, B873, B878, B882, B885, B888, B890, B895;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      828: goto B828;
      840: goto B840;
      860: goto B860;
      865: goto B865;
      868: goto B868;
      873: goto B873;
      878: goto B878;
      882: goto B882;
      885: goto B885;
      888: goto B888;
      890: goto B890;
      895: goto B895;
    else D.Trap('invalid continuation') end;
  B828:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := -(1);
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 840;
    D.Enter(3,D.Frame^);
    Exit;
  B840:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Token(0,14);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(65536);
    D.ResultWord(65536);
    D.ResultWord(v4);
    PC := 860;
    D.Enter(4,D.Frame^);
    Exit;
  B860:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 865;
    D.Enter(15,D.Frame^);
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 868;
    D.Enter(15,D.Frame^);
    Exit;
  B868:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 873;
    D.Enter(15,D.Frame^);
    Exit;
  B873:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v4);
    PC := 878;
    D.Enter(15,D.Frame^);
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 882;
    D.Enter(15,D.Frame^);
    Exit;
  B882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 885;
    D.Enter(15,D.Frame^);
    Exit;
  B885:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 888;
    D.Enter(15,D.Frame^);
    Exit;
  B888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 890;
    D.Enter(15,D.Frame^);
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 895;
    D.Invoke(D.Target(2),5);
    Exit;
  B895:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B896, B907, B913, B921;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      896: goto B896;
      907: goto B907;
      913: goto B913;
      921: goto B921;
    else D.Trap('invalid continuation') end;
  B896:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(921); goto B921 end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(907); goto B907 end;
  B921:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B922, B933, B939, B947;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      922: goto B922;
      933: goto B933;
      939: goto B939;
      947: goto B947;
    else D.Trap('invalid continuation') end;
  B922:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(933); goto B933 end;
  B933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(947); goto B947 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(933); goto B933 end;
  B947:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B948, B960, B967, B975;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      948: goto B948;
      960: goto B960;
      967: goto B967;
      975: goto B975;
    else D.Trap('invalid continuation') end;
  B948:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(960); goto B960 end;
  B960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(975); goto B975 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(960); goto B960 end;
  B975:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B976, B988, B995, B1003;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      976: goto B976;
      988: goto B988;
      995: goto B995;
      1003: goto B1003;
    else D.Trap('invalid continuation') end;
  B976:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1003); goto B1003 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(988); goto B988 end;
  B1003:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1004, B1008, B1011, B1014, B1017;
  var v1, v2: LongInt;
  begin
    case PC of
      1004: goto B1004;
      1008: goto B1008;
      1011: goto B1011;
      1014: goto B1014;
      1017: goto B1017;
    else D.Trap('invalid continuation') end;
  B1004:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1008;
    D.Enter(17,D.Frame^);
    Exit;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1011;
    D.Enter(18,D.Frame^);
    Exit;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1014;
    D.Enter(16,D.Frame^);
    Exit;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1017;
    D.Enter(19,D.Frame^);
    Exit;
  B1017:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1018, B1033, B1037, B1039, B1040, B1048, B1052, B1053, B1056, B1063, B1068, B1087, B1093, B1098, B1112, B1118, B1126, B1133, B1140, B1148, B1154, B1160, B1168;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1018: goto B1018;
      1033: goto B1033;
      1037: goto B1037;
      1039: goto B1039;
      1040: goto B1040;
      1048: goto B1048;
      1052: goto B1052;
      1053: goto B1053;
      1056: goto B1056;
      1063: goto B1063;
      1068: goto B1068;
      1087: goto B1087;
      1093: goto B1093;
      1098: goto B1098;
      1112: goto B1112;
      1118: goto B1118;
      1126: goto B1126;
      1133: goto B1133;
      1140: goto B1140;
      1148: goto B1148;
      1154: goto B1154;
      1160: goto B1160;
      1168: goto B1168;
    else D.Trap('invalid continuation') end;
  B1018:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v3 >= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1037); goto B1037 end end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 <= v3);
    D.ResultWord(v4);
    begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1039); goto B1039 end;
  B1039:
    D.ReturnFrame();
    Exit;
  B1040:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1048;
    D.Enter(11,D.Frame^);
    Exit;
  B1048:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1052); goto B1052 end;
  B1052:
    D.ReturnFrame();
    Exit;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1068); goto B1068 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1056); goto B1056 end;
  B1068:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+7)] := v12;
    begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1087); goto B1087 end;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(1112); goto B1112 end;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1112); goto B1112 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1148); goto B1148 end else begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1133); goto B1133 end;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1168); goto B1168 end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1154); goto B1154 end;
  B1168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1169, B1185, B1189, B1191, B1194, B1201, B1206, B1225, B1231, B1236, B1250, B1256, B1264, B1270, B1276, B1284, B1287;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1169: goto B1169;
      1185: goto B1185;
      1189: goto B1189;
      1191: goto B1191;
      1194: goto B1194;
      1201: goto B1201;
      1206: goto B1206;
      1225: goto B1225;
      1231: goto B1231;
      1236: goto B1236;
      1250: goto B1250;
      1256: goto B1256;
      1264: goto B1264;
      1270: goto B1270;
      1276: goto B1276;
      1284: goto B1284;
      1287: goto B1287;
    else D.Trap('invalid continuation') end;
  B1169:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1185;
    D.Enter(11,D.Frame^);
    Exit;
  B1185:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1189); goto B1189 end;
  B1189:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1206); goto B1206 end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1194); goto B1194 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(D.Frame^+7)] := v12;
    begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1225); goto B1225 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1264); goto B1264 end else begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1250); goto B1250 end;
  B1264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1270); goto B1270 end;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1276); goto B1276 end;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1270); goto B1270 end;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1287;
    D.Enter(19,D.Frame^);
    Exit;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1289, B1307, B1315, B1325, B1344, B1348, B1350, B1358, B1366, B1376, B1390, B1394, B1396, B1399, B1402, B1405;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1289: goto B1289;
      1307: goto B1307;
      1315: goto B1315;
      1325: goto B1325;
      1344: goto B1344;
      1348: goto B1348;
      1350: goto B1350;
      1358: goto B1358;
      1366: goto B1366;
      1376: goto B1376;
      1390: goto B1390;
      1394: goto B1394;
      1396: goto B1396;
      1399: goto B1399;
      1402: goto B1402;
      1405: goto B1405;
    else D.Trap('invalid continuation') end;
  B1289:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1307); goto B1307 end;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1315); goto B1315 end;
  B1315:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v3 = v7);
    if v8=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    D.Words[D.Check(Int64(v9)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    PC := 1344;
    D.Enter(19,D.Frame^);
    Exit;
  B1344:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1348;
    D.Enter(10,D.Frame^);
    Exit;
  B1348:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v3 = v7);
    if v8=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1376); goto B1376 end;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 1390;
    D.Enter(16,D.Frame^);
    Exit;
  B1390:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1394;
    D.Enter(10,D.Frame^);
    Exit;
  B1394:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1402;
    D.Enter(18,D.Frame^);
    Exit;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1405;
    D.Enter(17,D.Frame^);
    Exit;
  B1405:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1406, B1422, B1430, B1438, B1440, B1441, B1455, B1458, B1461, B1465;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1406: goto B1406;
      1422: goto B1422;
      1430: goto B1430;
      1438: goto B1438;
      1440: goto B1440;
      1441: goto B1441;
      1455: goto B1455;
      1458: goto B1458;
      1461: goto B1461;
      1465: goto B1465;
    else D.Trap('invalid continuation') end;
  B1406:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v4 <> v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1438); goto B1438 end end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v2 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1438); goto B1438 end end else begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v3 <> v7);
    D.ResultWord(v8);
    begin D.Step(1438); goto B1438 end;
  B1438:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1440); goto B1440 end;
  B1440:
    D.ReturnFrame();
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 1455;
    D.Enter(18,D.Frame^);
    Exit;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1458;
    D.Enter(16,D.Frame^);
    Exit;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1461;
    D.Enter(17,D.Frame^);
    Exit;
  B1461:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1465;
    D.Enter(10,D.Frame^);
    Exit;
  B1465:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1466, B1482, B1490, B1498, B1500, B1501, B1515, B1519;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1466: goto B1466;
      1482: goto B1482;
      1490: goto B1490;
      1498: goto B1498;
      1500: goto B1500;
      1501: goto B1501;
      1515: goto B1515;
      1519: goto B1519;
    else D.Trap('invalid continuation') end;
  B1466:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v4 <> v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1498); goto B1498 end end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v2 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1498); goto B1498 end end else begin D.Step(1490); goto B1490 end;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v3 <> v7);
    D.ResultWord(v8);
    begin D.Step(1498); goto B1498 end;
  B1498:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1500); goto B1500 end;
  B1500:
    D.ReturnFrame();
    Exit;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 1515;
    D.Enter(20,D.Frame^);
    Exit;
  B1515:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1519;
    D.Enter(10,D.Frame^);
    Exit;
  B1519:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1520, B1530, B1539, B1544, B1551, B1557, B1561, B1562, B1570, B1577, B1581, B1582, B1585, B1592, B1597, B1604, B1609, B1613, B1614, B1622, B1628, B1632, B1633;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1520: goto B1520;
      1530: goto B1530;
      1539: goto B1539;
      1544: goto B1544;
      1551: goto B1551;
      1557: goto B1557;
      1561: goto B1561;
      1562: goto B1562;
      1570: goto B1570;
      1577: goto B1577;
      1581: goto B1581;
      1582: goto B1582;
      1585: goto B1585;
      1592: goto B1592;
      1597: goto B1597;
      1604: goto B1604;
      1609: goto B1609;
      1613: goto B1613;
      1614: goto B1614;
      1622: goto B1622;
      1628: goto B1628;
      1632: goto B1632;
      1633: goto B1633;
    else D.Trap('invalid continuation') end;
  B1520:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1530); goto B1530 end;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(1544); goto B1544 end else begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1530); goto B1530 end;
  B1544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1562); goto B1562 end else begin D.Step(1551); goto B1551 end;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1557;
    D.Enter(21,D.Frame^);
    Exit;
  B1557:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1562); goto B1562 end else begin D.Step(1561); goto B1561 end;
  B1561:
    D.ReturnFrame();
    Exit;
  B1562:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1570); goto B1570 end;
  B1570:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1577;
    D.Enter(21,D.Frame^);
    Exit;
  B1577:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1581); goto B1581 end;
  B1581:
    D.ReturnFrame();
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1597); goto B1597 end else begin D.Step(1592); goto B1592 end;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1585); goto B1585 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1614); goto B1614 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1609;
    D.Enter(21,D.Frame^);
    Exit;
  B1609:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1614); goto B1614 end else begin D.Step(1613); goto B1613 end;
  B1613:
    D.ReturnFrame();
    Exit;
  B1614:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1633); goto B1633 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1628;
    D.Enter(21,D.Frame^);
    Exit;
  B1628:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1633); goto B1633 end else begin D.Step(1632); goto B1632 end;
  B1632:
    D.ReturnFrame();
    Exit;
  B1633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1634, B1653, B1659, B1667, B1672, B1674, B1681, B1685, B1686, B1694, B1702, B1706, B1707, B1712, B1719, B1724, B1730, B1738, B1743, B1745, B1751, B1755, B1756, B1764, B1771, B1775, B1776, B1781;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1634: goto B1634;
      1653: goto B1653;
      1659: goto B1659;
      1667: goto B1667;
      1672: goto B1672;
      1674: goto B1674;
      1681: goto B1681;
      1685: goto B1685;
      1686: goto B1686;
      1694: goto B1694;
      1702: goto B1702;
      1706: goto B1706;
      1707: goto B1707;
      1712: goto B1712;
      1719: goto B1719;
      1724: goto B1724;
      1730: goto B1730;
      1738: goto B1738;
      1743: goto B1743;
      1745: goto B1745;
      1751: goto B1751;
      1755: goto B1755;
      1756: goto B1756;
      1764: goto B1764;
      1771: goto B1771;
      1775: goto B1775;
      1776: goto B1776;
      1781: goto B1781;
    else D.Trap('invalid continuation') end;
  B1634:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    begin D.Step(1653); goto B1653 end;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1712); goto B1712 end else begin D.Step(1659); goto B1659 end;
  B1659:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1672); goto B1672 end end else begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1707); goto B1707 end else begin D.Step(1674); goto B1674 end;
  B1674:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1681;
    D.Enter(21,D.Frame^);
    Exit;
  B1681:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1686); goto B1686 end else begin D.Step(1685); goto B1685 end;
  B1685:
    D.ReturnFrame();
    Exit;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1707); goto B1707 end else begin D.Step(1694); goto B1694 end;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1702;
    D.Enter(21,D.Frame^);
    Exit;
  B1702:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1707); goto B1707 end else begin D.Step(1706); goto B1706 end;
  B1706:
    D.ReturnFrame();
    Exit;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1653); goto B1653 end;
  B1712:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1724); goto B1724 end else begin D.Step(1719); goto B1719 end;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1712); goto B1712 end;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1730); goto B1730 end;
  B1730:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1743); goto B1743 end end else begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1743); goto B1743 end;
  B1743:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1745); goto B1745 end;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1751;
    D.Enter(21,D.Frame^);
    Exit;
  B1751:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1756); goto B1756 end else begin D.Step(1755); goto B1755 end;
  B1755:
    D.ReturnFrame();
    Exit;
  B1756:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1764); goto B1764 end;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1771;
    D.Enter(21,D.Frame^);
    Exit;
  B1771:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1775); goto B1775 end;
  B1775:
    D.ReturnFrame();
    Exit;
  B1776:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1724); goto B1724 end;
  B1781:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1782, B1802, B1805, B1814, B1821, B1827, B1832, B1845, B1848, B1855, B1859, B1864;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1782: goto B1782;
      1802: goto B1802;
      1805: goto B1805;
      1814: goto B1814;
      1821: goto B1821;
      1827: goto B1827;
      1832: goto B1832;
      1845: goto B1845;
      1848: goto B1848;
      1855: goto B1855;
      1859: goto B1859;
      1864: goto B1864;
    else D.Trap('invalid continuation') end;
  B1782:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1802); goto B1802 end;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(1832); goto B1832 end else begin D.Step(1814); goto B1814 end;
  B1814:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1821;
    D.Enter(24,D.Frame^);
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1827); goto B1827 end;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1805); goto B1805 end;
  B1832:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord(v5 >= v8);
    if v9=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1845); goto B1845 end;
  B1845:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1864); goto B1864 end else begin D.Step(1855); goto B1855 end;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1859;
    D.Enter(24,D.Frame^);
    Exit;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1848); goto B1848 end;
  B1864:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1865, B1890, B1894;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1865: goto B1865;
      1890: goto B1890;
      1894: goto B1894;
    else D.Trap('invalid continuation') end;
  B1865:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Words[D.Check(Int64(v8)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.Words[D.Check(Int64(v11)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v14);
    PC := 1890;
    D.Enter(18,D.Frame^);
    Exit;
  B1890:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1894;
    D.Enter(10,D.Frame^);
    Exit;
  B1894:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1895, B1915, B1919;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1895: goto B1895;
      1915: goto B1915;
      1919: goto B1919;
    else D.Trap('invalid continuation') end;
  B1895:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    PC := 1915;
    D.Enter(17,D.Frame^);
    Exit;
  B1915:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1919;
    D.Enter(10,D.Frame^);
    Exit;
  B1919:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1920, B1931, B1938, B1944, B1955, B1961, B1969, B1975, B1978, B1981, B1984, B1986, B1990, B1998, B2003;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1920: goto B1920;
      1931: goto B1931;
      1938: goto B1938;
      1944: goto B1944;
      1955: goto B1955;
      1961: goto B1961;
      1969: goto B1969;
      1975: goto B1975;
      1978: goto B1978;
      1981: goto B1981;
      1984: goto B1984;
      1986: goto B1986;
      1990: goto B1990;
      1998: goto B1998;
      2003: goto B2003;
    else D.Trap('invalid continuation') end;
  B1920:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1931;
    D.Enter(3,D.Frame^);
    Exit;
  B1931:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1938); goto B1938 end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1990); goto B1990 end else begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1955); goto B1955 end;
  B1955:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1961;
    D.Enter(29,D.Frame^);
    Exit;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(1975); goto B1975 end else begin D.Step(1969); goto B1969 end;
  B1969:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1975;
    D.Enter(30,D.Frame^);
    Exit;
  B1975:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(1986); goto B1986 end else begin D.Step(1978); goto B1978 end;
  B1978:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1981;
    D.Enter(16,D.Frame^);
    Exit;
  B1981:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1984;
    D.Enter(19,D.Frame^);
    Exit;
  B1984:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1986); goto B1986 end;
  B1986:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1938); goto B1938 end;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(2003); goto B2003 end else begin D.Step(1998); goto B1998 end;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2003;
    D.Enter(24,D.Frame^);
    Exit;
  B2003:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2004, B2014, B2038, B2042, B2043, B2047, B2056, B2062, B2063, B2069;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2004: goto B2004;
      2014: goto B2014;
      2038: goto B2038;
      2042: goto B2042;
      2043: goto B2043;
      2047: goto B2047;
      2056: goto B2056;
      2062: goto B2062;
      2063: goto B2063;
      2069: goto B2069;
    else D.Trap('invalid continuation') end;
  B2004:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2014;
    D.Enter(23,D.Frame^);
    Exit;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    PC := 2038;
    D.Enter(26,D.Frame^);
    Exit;
  B2038:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2043); goto B2043 end else begin D.Step(2042); goto B2042 end;
  B2042:
    D.ReturnFrame();
    Exit;
  B2043:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2047;
    D.Enter(28,D.Frame^);
    Exit;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2056;
    D.Enter(27,D.Frame^);
    Exit;
  B2056:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2063); goto B2063 end else begin D.Step(2062); goto B2062 end;
  B2062:
    D.ReturnFrame();
    Exit;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2069;
    D.Enter(31,D.Frame^);
    Exit;
  B2069:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2070, B2108, B2113, B2126, B2127, B2134, B2135, B2143, B2148, B2155;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2070: goto B2070;
      2108: goto B2108;
      2113: goto B2113;
      2126: goto B2126;
      2127: goto B2127;
      2134: goto B2134;
      2135: goto B2135;
      2143: goto B2143;
      2148: goto B2148;
      2155: goto B2155;
    else D.Trap('invalid continuation') end;
  B2070:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(Int64(v9)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+10)] := v13;
    D.ResultWord(v13);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v18) - (1));
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v19);
    PC := 2108;
    D.Enter(3,D.Frame^);
    Exit;
  B2108:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2113); goto B2113 end;
  B2113:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 >= v7);
    if v8=0 then begin D.Step(2127); goto B2127 end else begin D.Step(2126); goto B2126 end;
  B2126:
    D.ReturnFrame();
    Exit;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2134); goto B2134 end;
  B2134:
    D.ReturnFrame();
    Exit;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2143); goto B2143 end;
  B2143:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2127); goto B2127 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(2113); goto B2113 end else begin D.Step(2155); goto B2155 end;
  B2155:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2156, B2178, B2187, B2189, B2194, B2202, B2209, B2217, B2222, B2231, B2238, B2250, B2257, B2262, B2269, B2272, B2285, B2290, B2292, B2294, B2301, B2311, B2313, B2320, B2327;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2156: goto B2156;
      2178: goto B2178;
      2187: goto B2187;
      2189: goto B2189;
      2194: goto B2194;
      2202: goto B2202;
      2209: goto B2209;
      2217: goto B2217;
      2222: goto B2222;
      2231: goto B2231;
      2238: goto B2238;
      2250: goto B2250;
      2257: goto B2257;
      2262: goto B2262;
      2269: goto B2269;
      2272: goto B2272;
      2285: goto B2285;
      2290: goto B2290;
      2292: goto B2292;
      2294: goto B2294;
      2301: goto B2301;
      2311: goto B2311;
      2313: goto B2313;
      2320: goto B2320;
      2327: goto B2327;
    else D.Trap('invalid continuation') end;
  B2156:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v9 <= v11);
    if v12=0 then begin D.Step(2209); goto B2209 end else begin D.Step(2178); goto B2178 end;
  B2178:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v4 >= v6);
    if v7=0 then begin D.Step(2189); goto B2189 end else begin D.Step(2187); goto B2187 end;
  B2187:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2189:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(2269); goto B2269 end else begin D.Step(2202); goto B2202 end;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2194); goto B2194 end;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(2238); goto B2238 end else begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2222); goto B2222 end;
  B2222:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(2269); goto B2269 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2222); goto B2222 end;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2250); goto B2250 end;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2257); goto B2257 end;
  B2257:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2269); goto B2269 end;
  B2262:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2269:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2272); goto B2272 end;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 >= v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(2290); goto B2290 end end else begin D.Step(2285); goto B2285 end;
  B2285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(2290); goto B2290 end;
  B2290:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2294); goto B2294 end else begin D.Step(2292); goto B2292 end;
  B2292:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(2320); goto B2320 end else begin D.Step(2301); goto B2301 end;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(2313); goto B2313 end else begin D.Step(2311); goto B2311 end;
  B2311:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(2301); goto B2301 end else begin D.Step(2320); goto B2320 end;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2327); goto B2327 end;
  B2327:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2329, B2353, B2354, B2356, B2368, B2374, B2380, B2385, B2391, B2395, B2397, B2405, B2412, B2416, B2418, B2421, B2427, B2432, B2438, B2441, B2448, B2453, B2463, B2469, B2473, B2480, B2482, B2483, B2487, B2489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2329: goto B2329;
      2353: goto B2353;
      2354: goto B2354;
      2356: goto B2356;
      2368: goto B2368;
      2374: goto B2374;
      2380: goto B2380;
      2385: goto B2385;
      2391: goto B2391;
      2395: goto B2395;
      2397: goto B2397;
      2405: goto B2405;
      2412: goto B2412;
      2416: goto B2416;
      2418: goto B2418;
      2421: goto B2421;
      2427: goto B2427;
      2432: goto B2432;
      2438: goto B2438;
      2441: goto B2441;
      2448: goto B2448;
      2453: goto B2453;
      2463: goto B2463;
      2469: goto B2469;
      2473: goto B2473;
      2480: goto B2480;
      2482: goto B2482;
      2483: goto B2483;
      2487: goto B2487;
      2489: goto B2489;
    else D.Trap('invalid continuation') end;
  B2329:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 2353;
    D.Enter(3,D.Frame^);
    Exit;
  B2353:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(2356); goto B2356 end;
  B2356:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 >= v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2397); goto B2397 end else begin D.Step(2368); goto B2368 end;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2374); goto B2374 end;
  B2374:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(2368); goto B2368 end;
  B2385:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2395); goto B2395 end end else begin D.Step(2391); goto B2391 end;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    D.ResultWord(v4);
    begin D.Step(2395); goto B2395 end;
  B2395:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2356); goto B2356 end else begin D.Step(2397); goto B2397 end;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(2432); goto B2432 end else begin D.Step(2405); goto B2405 end;
  B2405:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(2418); goto B2418 end else begin D.Step(2412); goto B2412 end;
  B2412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    PC := 2416;
    D.IndirectCall();
    Exit;
  B2416:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B2418:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2483); goto B2483 end else begin D.Step(2427); goto B2427 end;
  B2427:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2421); goto B2421 end;
  B2432:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2453); goto B2453 end else begin D.Step(2438); goto B2438 end;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2441); goto B2441 end;
  B2441:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(2483); goto B2483 end else begin D.Step(2448); goto B2448 end;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2441); goto B2441 end;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(2473); goto B2473 end else begin D.Step(2463); goto B2463 end;
  B2463:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2473); goto B2473 end else begin D.Step(2469); goto B2469 end;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2483); goto B2483 end;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    PC := 2480;
    D.IndirectCall();
    Exit;
  B2480:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2397); goto B2397 end else begin D.Step(2482); goto B2482 end;
  B2482:
    D.ReturnFrame();
    Exit;
  B2483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    PC := 2487;
    D.IndirectCall();
    Exit;
  B2487:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2354); goto B2354 end else begin D.Step(2489); goto B2489 end;
  B2489:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2490, B2514, B2515, B2517, B2529, B2535, B2541, B2546, B2552, B2556, B2558, B2570, B2577, B2578, B2581, B2587, B2592, B2598, B2601, B2608, B2613, B2623, B2629, B2633;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2490: goto B2490;
      2514: goto B2514;
      2515: goto B2515;
      2517: goto B2517;
      2529: goto B2529;
      2535: goto B2535;
      2541: goto B2541;
      2546: goto B2546;
      2552: goto B2552;
      2556: goto B2556;
      2558: goto B2558;
      2570: goto B2570;
      2577: goto B2577;
      2578: goto B2578;
      2581: goto B2581;
      2587: goto B2587;
      2592: goto B2592;
      2598: goto B2598;
      2601: goto B2601;
      2608: goto B2608;
      2613: goto B2613;
      2623: goto B2623;
      2629: goto B2629;
      2633: goto B2633;
    else D.Trap('invalid continuation') end;
  B2490:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 2514;
    D.Enter(3,D.Frame^);
    Exit;
  B2514:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2515); goto B2515 end;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 >= v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2558); goto B2558 end else begin D.Step(2529); goto B2529 end;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2546); goto B2546 end else begin D.Step(2535); goto B2535 end;
  B2535:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2546); goto B2546 end else begin D.Step(2541); goto B2541 end;
  B2541:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(2529); goto B2529 end;
  B2546:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2556); goto B2556 end end else begin D.Step(2552); goto B2552 end;
  B2552:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    D.ResultWord(v4);
    begin D.Step(2556); goto B2556 end;
  B2556:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2517); goto B2517 end else begin D.Step(2558); goto B2558 end;
  B2558:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v2 or (v3);
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 <= v7);
    if v8=0 then begin D.Step(2592); goto B2592 end else begin D.Step(2570); goto B2570 end;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2577); goto B2577 end;
  B2577:
    D.ReturnFrame();
    Exit;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2581); goto B2581 end;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2581); goto B2581 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2598); goto B2598 end;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2601); goto B2601 end;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2608); goto B2608 end;
  B2608:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2601); goto B2601 end;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(2633); goto B2633 end else begin D.Step(2623); goto B2623 end;
  B2623:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2633); goto B2633 end else begin D.Step(2629); goto B2629 end;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2515); goto B2515 end;
  B2633:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2558); goto B2558 end;
  end;
  procedure Routine34;
  label B2638;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2638: goto B2638;
    else D.Trap('invalid continuation') end;
  B2638:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 or (v4);
    D.Words[D.Check(Int64(v2)+6)] := v5;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2649;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2649: goto B2649;
    else D.Trap('invalid continuation') end;
  B2649:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 and not (v4);
    D.Words[D.Check(Int64(v2)+6)] := v5;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2660, B2669, B2674, B2678, B2679, B2686, B2691, B2695, B2696, B2701, B2708, B2715, B2721, B2722, B2730, B2737, B2743, B2744, B2749;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2660: goto B2660;
      2669: goto B2669;
      2674: goto B2674;
      2678: goto B2678;
      2679: goto B2679;
      2686: goto B2686;
      2691: goto B2691;
      2695: goto B2695;
      2696: goto B2696;
      2701: goto B2701;
      2708: goto B2708;
      2715: goto B2715;
      2721: goto B2721;
      2722: goto B2722;
      2730: goto B2730;
      2737: goto B2737;
      2743: goto B2743;
      2744: goto B2744;
      2749: goto B2749;
    else D.Trap('invalid continuation') end;
  B2660:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Global(8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2679); goto B2679 end else begin D.Step(2669); goto B2669 end;
  B2669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2674;
    D.Enter(21,D.Frame^);
    Exit;
  B2674:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2679); goto B2679 end else begin D.Step(2678); goto B2678 end;
  B2678:
    D.ReturnFrame();
    Exit;
  B2679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2701); goto B2701 end else begin D.Step(2686); goto B2686 end;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2691;
    D.Enter(21,D.Frame^);
    Exit;
  B2691:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2696); goto B2696 end else begin D.Step(2695); goto B2695 end;
  B2695:
    D.ReturnFrame();
    Exit;
  B2696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2701); goto B2701 end;
  B2701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2722); goto B2722 end else begin D.Step(2708); goto B2708 end;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2715;
    D.Enter(22,D.Frame^);
    Exit;
  B2715:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2722); goto B2722 end else begin D.Step(2721); goto B2721 end;
  B2721:
    D.ReturnFrame();
    Exit;
  B2722:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2749); goto B2749 end else begin D.Step(2730); goto B2730 end;
  B2730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2737;
    D.Enter(22,D.Frame^);
    Exit;
  B2737:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2744); goto B2744 end else begin D.Step(2743); goto B2743 end;
  B2743:
    D.ReturnFrame();
    Exit;
  B2744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2749); goto B2749 end;
  B2749:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2750, B2767, B2774, B2778, B2781, B2785, B2789, B2791, B2798;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2750: goto B2750;
      2767: goto B2767;
      2774: goto B2774;
      2778: goto B2778;
      2781: goto B2781;
      2785: goto B2785;
      2789: goto B2789;
      2791: goto B2791;
      2798: goto B2798;
    else D.Trap('invalid continuation') end;
  B2750:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 and not (v4);
    D.Words[D.Check(Int64(v2)+6)] := v5;
    v6 := D.Words[D.Global(10)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Global(9)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2767;
    D.IndirectCall();
    Exit;
  B2767:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(2781); goto B2781 end else begin D.Step(2774); goto B2774 end;
  B2774:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2778;
    D.Enter(32,D.Frame^);
    Exit;
  B2778:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2781:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2785;
    D.Enter(36,D.Frame^);
    Exit;
  B2785:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2791); goto B2791 end else begin D.Step(2789); goto B2789 end;
  B2789:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2798;
    D.Enter(32,D.Frame^);
    Exit;
  B2798:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2801, B2811, B2817, B2849, B2862, B2868, B2879, B2881;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2801: goto B2801;
      2811: goto B2811;
      2817: goto B2817;
      2849: goto B2849;
      2862: goto B2862;
      2868: goto B2868;
      2879: goto B2879;
      2881: goto B2881;
    else D.Trap('invalid continuation') end;
  B2801:
    D.SaveValues();
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord((Cardinal(31)<32) and Odd(Cardinal(v1) shr (31 and 31)));
    if v2=0 then begin D.Step(2817); goto B2817 end else begin D.Step(2811); goto B2811 end;
  B2811:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B2817:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Global(7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Global(8)] := v11;
    v12 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v12);
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 2849;
    D.Enter(33,D.Frame^);
    Exit;
  B2849:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Token(0,37);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2862;
    D.Enter(4,D.Frame^);
    Exit;
  B2862:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2881); goto B2881 end else begin D.Step(2868); goto B2868 end;
  B2868:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Token(0,35);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2879;
    D.Enter(4,D.Frame^);
    Exit;
  B2879:
    D.Release(1);
    begin D.Step(2881); goto B2881 end;
  B2881:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B2882, B2900, B2902, B2906, B2911, B2913, B2916;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2882: goto B2882;
      2900: goto B2900;
      2902: goto B2902;
      2906: goto B2906;
      2911: goto B2911;
      2913: goto B2913;
      2916: goto B2916;
    else D.Trap('invalid continuation') end;
  B2882:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+9)];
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
    PC := 2900;
    D.Enter(6,D.Frame^);
    Exit;
  B2900:
    D.Release(1);
    begin D.Step(2902); goto B2902 end;
  B2902:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2906;
    D.Enter(7,D.Frame^);
    Exit;
  B2906:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.Step(2913); goto B2913 end else begin D.Step(2911); goto B2911 end;
  B2911:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2902); goto B2902 end else begin D.Step(2916); goto B2916 end;
  B2916:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2918;
  begin
    case PC of
      2918: goto B2918;
    else D.Trap('invalid continuation') end;
  B2918:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    152..202: Routine9;
    206..222: Routine10;
    230..245: Routine11;
    280..340: Routine12;
    341..437: Routine13;
    484..638: Routine1;
    721..808: Routine3;
    813..813: Routine14;
    821..821: Routine15;
    828..895: Routine2;
    896..921: Routine16;
    922..947: Routine17;
    948..975: Routine18;
    976..1003: Routine19;
    1004..1017: Routine20;
    1018..1168: Routine21;
    1169..1287: Routine22;
    1289..1405: Routine23;
    1406..1465: Routine24;
    1466..1519: Routine25;
    1520..1633: Routine26;
    1634..1781: Routine27;
    1782..1864: Routine28;
    1865..1894: Routine29;
    1895..1919: Routine30;
    1920..2003: Routine31;
    2004..2069: Routine32;
    2070..2155: Routine6;
    2156..2327: Routine7;
    2329..2489: Routine4;
    2490..2633: Routine33;
    2638..2638: Routine34;
    2649..2649: Routine35;
    2660..2749: Routine36;
    2750..2798: Routine37;
    2801..2881: Routine5;
    2882..2916: Routine8;
    2918..2918: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

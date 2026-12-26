unit ExAot617_tn;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/tn.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init617(var Image: TCodeModule);
procedure Run617(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init617(var Image: TCodeModule);
  const DataBytes: array[0..763] of Byte = (
    116,110,0,0,247,32,211,201,199,206,193,204,197,32,37,115,32,206,193,202,196,197,206,207,32,37,100,32,210,193,218,210,
    217,215,207,215,92,110,0,0,247,32,211,201,199,206,193,204,197,32,37,115,32,206,193,202,196,197,206,32,32,37,100,32,
    210,193,218,210,217,215,92,110,0,0,0,0,247,32,211,201,199,206,193,204,197,32,37,115,32,206,193,202,196,197,206,207,
    32,37,100,32,210,193,218,210,217,215,193,92,110,0,0,0,243,197,199,205,197,206,212,32,40,37,100,44,37,100,45,37,
    100,44,37,100,41,32,37,115,32,218,193,205,217,203,193,197,212,32,206,193,32,211,201,199,206,193,204,32,37,115,92,110,
    0,0,0,0,247,215,197,196,201,212,197,32,206,207,215,207,197,32,201,205,209,32,196,204,209,32,195,197,208,201,32,37,
    115,58,0,0,0,0,0,0,92,110,0,0,247,215,197,196,201,212,197,32,206,207,215,207,197,32,201,205,209,32,196,204,
    209,32,195,197,208,201,32,37,115,58,0,0,0,0,0,0,92,110,0,0,116,110,32,60,109,111,100,101,108,32,110,97,
    109,101,62,32,91,60,112,97,116,116,101,114,110,32,102,111,114,32,115,105,103,110,97,108,32,110,97,109,101,115,62,93,
    0,0,0,0,32,32,32,240,210,207,215,197,210,203,193,32,212,197,200,206,207,204,207,199,201,222,197,211,203,201,200,32,
    206,207,210,205,32,215,32,205,207,196,197,204,201,32,208,197,222,193,212,206,207,202,32,208,204,193,212,217,46,0,0,0,
    32,32,32,235,204,192,222,201,58,0,0,0,45,104,32,32,32,32,208,207,196,211,203,193,218,203,193,0,45,115,32,32,
    32,32,207,212,205,197,206,193,32,208,207,201,211,203,193,32,203,207,210,207,212,203,201,200,32,218,193,205,217,203,193,206,
    201,202,0,0,45,109,32,32,32,32,208,197,210,197,201,205,197,206,207,215,193,206,201,197,32,40,211,204,201,209,206,201,
    197,41,32,218,193,205,203,206,213,215,219,201,200,32,211,201,199,206,193,204,207,215,0,0,45,99,32,32,32,32,207,212,
    205,197,206,193,32,208,207,201,211,203,193,32,207,212,211,213,212,211,212,215,213,192,221,201,200,32,211,215,209,218,197,202,
    0,0,0,0,45,112,32,32,32,32,215,217,196,193,212,216,32,211,208,201,211,207,203,32,206,197,208,207,196,203,204,192,
    222,197,206,206,217,200,32,215,217,215,207,196,207,215,32,203,207,205,208,207,206,197,206,212,207,215,0,0,37,52,100,32,
    210,193,218,210,217,215,207,215,32,208,210,201,199,207,196,206,217,200,32,203,32,193,215,212,207,212,210,193,211,211,201,210,
    207,215,203,197,46,92,110,0,37,52,100,32,210,193,218,210,217,215,207,215,32,215,32,195,197,208,209,200,32,208,201,212,
    193,206,201,209,46,92,110,0,37,52,100,32,210,193,218,210,217,215,207,215,32,212,210,193,211,211,201,210,207,215,221,201,
    203,213,32,207,194,210,193,194,193,212,217,215,193,212,216,32,218,193,208,210,197,221,197,206,207,46,92,110,0,0,0,0,
    249,2,0,0,28,0,0,0,191,0,0,0,235,0,0,0,1,1,0,0,166,1,0,0,244,2,0,0,6,0,0,0,
    4,0,0,0,5,0,0,0,20,0,0,0,3,0,0,0,20,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'tn'; Path := Name+'.pas';
    Pool := 176; Procs := 7; Code := Procs;
    Multi := 4; Extra := 55;
    Globals := 29; SetLength(Imports,16);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 402;
    Imports[2].Target := 408;
    Imports[3].Target := 848;
    Imports[4].Target := 407;
    Imports[5].Target := 414;
    Imports[6].Target := 419;
    Imports[7].Target := 0;
    Imports[8].Target := 403;
    Imports[9].Target := 401;
    Imports[10].Target := 399;
    Imports[11].Target := 858;
    Imports[12].Target := 845;
    Imports[13].Target := 852;
    Imports[14].Target := 849;
    Imports[15].Target := 847;
  end end;

procedure Run617(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B40, B41, B51, B54, B55, B60, B72, B73, B87, B92, B96, B98, B113, B117, B122, B137, B141, B147, B162, B164, B170, B175, B181, B186;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      28: goto B28;
      40: goto B40;
      41: goto B41;
      51: goto B51;
      54: goto B54;
      55: goto B55;
      60: goto B60;
      72: goto B72;
      73: goto B73;
      87: goto B87;
      92: goto B92;
      96: goto B96;
      98: goto B98;
      113: goto B113;
      117: goto B117;
      122: goto B122;
      137: goto B137;
      141: goto B141;
      147: goto B147;
      162: goto B162;
      164: goto B164;
      170: goto B170;
      175: goto B175;
      181: goto B181;
      186: goto B186;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    if v5=0 then begin D.Step(41); goto B41 end else begin D.Step(40); goto B40 end;
  B40:
    D.ReturnFrame();
    Exit;
  B41:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 51;
    D.Invoke(D.Target(5),1);
    Exit;
  B51:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(55); goto B55 end else begin D.Step(54); goto B54 end;
  B54:
    D.ReturnFrame();
    Exit;
  B55:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 60;
    D.Invoke(D.Target(10),12);
    Exit;
  B60:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.ForwardWords(v2,v4,4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 <= 1);
    if v6=0 then begin D.Step(73); goto B73 end else begin D.Step(72); goto B72 end;
  B72:
    D.ReturnFrame();
    Exit;
  B73:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := KronosDivide(v2,10,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(993) shr (v3 and 31)));
    if v4<>0 then begin D.ResultWord(1); begin D.Step(96); goto B96 end end else begin D.Step(87); goto B87 end;
  B87:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 10);
    if v2=0 then begin D.Step(117); goto B117 end else begin D.Step(92); goto B92 end;
  B92:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 20);
    D.ResultWord(v2);
    begin D.Step(96); goto B96 end;
  B96:
    v1 := D.Argument();
    if v1=0 then begin D.Step(117); goto B117 end else begin D.Step(98); goto B98 end;
  B98:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 113;
    D.Invoke(D.Target(2),12);
    Exit;
  B113:
    D.Release(2);
    begin D.Step(164); goto B164 end;
  B117:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(141); goto B141 end else begin D.Step(122); goto B122 end;
  B122:
    v1 := D.Pool()+10;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 137;
    D.Invoke(D.Target(2),12);
    Exit;
  B137:
    D.Release(2);
    begin D.Step(164); goto B164 end;
  B141:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(28) shr (v1 and 31)));
    if v2=0 then begin D.Step(164); goto B164 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Pool()+19;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 162;
    D.Invoke(D.Target(2),12);
    Exit;
  B162:
    D.Release(2);
    begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(175); goto B175 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  B175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(186); goto B186 end else begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Global(9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  B186:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B191, B202, B203, B209, B216, B224, B234;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      191: goto B191;
      202: goto B202;
      203: goto B203;
      209: goto B209;
      216: goto B216;
      224: goto B224;
      234: goto B234;
    else D.Trap('invalid continuation') end;
  B191:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(203); goto B203 end else begin D.Step(202); goto B202 end;
  B202:
    D.ReturnFrame();
    Exit;
  B203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(224); goto B224 end else begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(224); goto B224 end else begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 224;
    D.Invoke(D.Target(6),4);
    Exit;
  B224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 234;
    D.Invoke(D.Target(6),3);
    Exit;
  B234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B235, B244, B245, B253, B254;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      235: goto B235;
      244: goto B244;
      245: goto B245;
      253: goto B253;
      254: goto B254;
    else D.Trap('invalid continuation') end;
  B235:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(245); goto B245 end else begin D.Step(244); goto B244 end;
  B244:
    D.ReturnFrame();
    Exit;
  B245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(254); goto B254 end else begin D.Step(253); goto B253 end;
  B253:
    D.ReturnFrame();
    Exit;
  B254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B257, B286, B291, B295, B309, B314, B315, B325, B332, B338, B345, B356, B359, B362, B364, B369, B380, B391, B395, B404, B410, B416, B421;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      257: goto B257;
      286: goto B286;
      291: goto B291;
      295: goto B295;
      309: goto B309;
      314: goto B314;
      315: goto B315;
      325: goto B325;
      332: goto B332;
      338: goto B338;
      345: goto B345;
      356: goto B356;
      359: goto B359;
      362: goto B362;
      364: goto B364;
      369: goto B369;
      380: goto B380;
      391: goto B391;
      395: goto B395;
      404: goto B404;
      410: goto B410;
      416: goto B416;
      421: goto B421;
    else D.Trap('invalid continuation') end;
  B257:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(30000);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v7,v8,4);
    D.Words[D.Global(7)] := 2147483520;
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Token(0,3);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(0);
    PC := 286;
    D.Invoke(D.Target(6),5);
    Exit;
  B286:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(309); goto B309 end else begin D.Step(291); goto B291 end;
  B291:
    D.ResultWord(0);
    PC := 295;
    D.Invoke(D.Target(6),10);
    Exit;
  B295:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Global(7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 309;
    D.Invoke(D.Target(6),3);
    Exit;
  B309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(315); goto B315 end else begin D.Step(314); goto B314 end;
  B314:
    D.ReturnFrame();
    Exit;
  B315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 325;
    D.Invoke(D.Target(6),5);
    Exit;
  B325:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 332;
    D.Invoke(D.Target(15),1);
    Exit;
  B332:
    v1 := D.ExternalWord(D.Target(15),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(364); goto B364 end else begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 9999);
    if v2=0 then begin D.Step(359); goto B359 end else begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>9999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    PC := 356;
    D.Invoke(D.Target(15),8);
    Exit;
  B356:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(359); goto B359 end;
  B359:
    PC := 362;
    D.Invoke(D.Target(15),2);
    Exit;
  B362:
    begin D.Step(332); goto B332 end;
  B364:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 369;
    D.Invoke(D.Target(15),1);
    Exit;
  B369:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(404); goto B404 end else begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>9999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    PC := 391;
    D.Invoke(D.Target(15),9);
    Exit;
  B391:
    D.ResultWord(0);
    PC := 395;
    D.Invoke(D.Target(15),3);
    Exit;
  B395:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(380); goto B380 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 410;
    D.Invoke(D.Target(6),2);
    Exit;
  B410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 416;
    D.Invoke(D.Target(6),11);
    Exit;
  B416:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 421;
    D.Invoke(D.Target(6),11);
    Exit;
  B421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B422, B445, B446, B456, B459, B460, B465, B467, B473, B518, B520, B531, B546, B553, B586, B588, B625, B632, B634, B649, B660, B669, B679, B696, B709, B718, B728, B731, B736, B746, B755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      422: goto B422;
      445: goto B445;
      446: goto B446;
      456: goto B456;
      459: goto B459;
      460: goto B460;
      465: goto B465;
      467: goto B467;
      473: goto B473;
      518: goto B518;
      520: goto B520;
      531: goto B531;
      546: goto B546;
      553: goto B553;
      586: goto B586;
      588: goto B588;
      625: goto B625;
      632: goto B632;
      634: goto B634;
      649: goto B649;
      660: goto B660;
      669: goto B669;
      679: goto B679;
      696: goto B696;
      709: goto B709;
      718: goto B718;
      728: goto B728;
      731: goto B731;
      736: goto B736;
      746: goto B746;
      755: goto B755;
    else D.Trap('invalid continuation') end;
  B422:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Reserve(12288);
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    if v8=0 then begin D.Step(446); goto B446 end else begin D.Step(445); goto B445 end;
  B445:
    D.ReturnFrame();
    Exit;
  B446:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 456;
    D.Invoke(D.Target(5),1);
    Exit;
  B456:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(460); goto B460 end else begin D.Step(459); goto B459 end;
  B459:
    D.ReturnFrame();
    Exit;
  B460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 465;
    D.Invoke(D.Target(15),1);
    Exit;
  B465:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(467); goto B467 end;
  B467:
    v1 := D.ExternalWord(D.Target(15),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(520); goto B520 end else begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>2047) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.ExternalWord(D.Target(15),2);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.ExternalWord(D.Target(15),3);
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.ExternalWord(D.Target(15),4);
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.ExternalWord(D.Target(15),5);
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.ExternalWord(D.Target(15),6);
    D.Words[D.Check(Int64(v11)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.ExternalWord(D.Target(15),8);
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v15)],1);
    PC := 518;
    D.Invoke(D.Target(15),2);
    Exit;
  B518:
    begin D.Step(467); goto B467 end;
  B520:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(755); goto B755 end else begin D.Step(531); goto B531 end;
  B531:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>2047) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    D.Words[D.Check(D.Frame^+16)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 7;
    begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(736); goto B736 end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(10),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.ExternalAddress(D.Target(10),3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.ExternalAddress(D.Target(10),4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.ExternalAddress(D.Target(10),5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Global(11)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 586;
    D.Invoke(D.Target(10),14);
    Exit;
  B586:
    v1 := D.Argument();
    if v1=0 then begin D.Step(736); goto B736 end else begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Pool()+28;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (11));
    D.Store(v12);
    v13 := D.ExternalWord(D.Target(10),6);
    v14 := LongInt(Int64(v13) + (11));
    D.Store(v14);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 625;
    D.Invoke(D.Target(2),12);
    Exit;
  B625:
    D.Release(6);
    D.ResultWord(109);
    PC := 632;
    D.Invoke(D.Target(4),4);
    Exit;
  B632:
    v1 := D.Argument();
    if v1=0 then begin D.Step(736); goto B736 end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Pool()+41;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 649;
    D.Invoke(D.Target(2),12);
    Exit;
  B649:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 660;
    D.Invoke(D.Target(3),3);
    Exit;
  B660:
    v1 := D.Pool()+49;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 669;
    D.Invoke(D.Target(13),1);
    Exit;
  B669:
    v1 := D.Pool()+50;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 679;
    D.Invoke(D.Target(2),12);
    Exit;
  B679:
    v1 := D.Pool()+51;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),6);
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 696;
    D.Invoke(D.Target(2),12);
    Exit;
  B696:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(10),6);
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 709;
    D.Invoke(D.Target(3),3);
    Exit;
  B709:
    v1 := D.Pool()+59;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 718;
    D.Invoke(D.Target(13),1);
    Exit;
  B718:
    v1 := D.Pool()+60;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 728;
    D.Invoke(D.Target(2),12);
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 731;
    D.Enter(4,D.Frame^);
    Exit;
  B731:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 736;
    D.Enter(4,D.Frame^);
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(546); goto B546 end else begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(531); goto B531 end else begin D.Step(755); goto B755 end;
  B755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B756;
  var v1, v2: LongInt;
  begin
    case PC of
      756: goto B756;
    else D.Trap('invalid continuation') end;
  B756:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B761, B770, B776, B782, B788, B792, B798, B803, B805, B813, B821, B828, B835, B843, B851, B859, B867, B870, B874, B876, B884, B887, B893, B900, B919, B924, B927, B943, B956, B971, B986, B988, B993, B996, B1006, B1011, B1013, B1023;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      761: goto B761;
      770: goto B770;
      776: goto B776;
      782: goto B782;
      788: goto B788;
      792: goto B792;
      798: goto B798;
      803: goto B803;
      805: goto B805;
      813: goto B813;
      821: goto B821;
      828: goto B828;
      835: goto B835;
      843: goto B843;
      851: goto B851;
      859: goto B859;
      867: goto B867;
      870: goto B870;
      874: goto B874;
      876: goto B876;
      884: goto B884;
      887: goto B887;
      893: goto B893;
      900: goto B900;
      919: goto B919;
      924: goto B924;
      927: goto B927;
      943: goto B943;
      956: goto B956;
      971: goto B971;
      986: goto B986;
      988: goto B988;
      993: goto B993;
      996: goto B996;
      1006: goto B1006;
      1011: goto B1011;
      1013: goto B1013;
      1023: goto B1023;
    else D.Trap('invalid continuation') end;
  B761:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    PC := 770;
    D.Invoke(D.Target(4),3);
    Exit;
  B770:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 776;
    D.Invoke(D.Target(4),1);
    Exit;
  B776:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 782;
    D.Invoke(D.Target(4),1);
    Exit;
  B782:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(792); goto B792 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 42;
    begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(803); goto B803 end end else begin D.Step(798); goto B798 end;
  B798:
    D.ResultWord(104);
    PC := 803;
    D.Invoke(D.Target(4),4);
    Exit;
  B803:
    v1 := D.Argument();
    if v1=0 then begin D.Step(870); goto B870 end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 813;
    D.Invoke(D.Target(2),16);
    Exit;
  B813:
    v1 := D.Pool()+73;
    D.ResultWord(v1);
    D.ResultWord(57);
    PC := 821;
    D.Invoke(D.Target(2),16);
    Exit;
  B821:
    v1 := D.Pool()+88;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 828;
    D.Invoke(D.Target(2),16);
    Exit;
  B828:
    v1 := D.Pool()+91;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 835;
    D.Invoke(D.Target(2),16);
    Exit;
  B835:
    v1 := D.Pool()+95;
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 843;
    D.Invoke(D.Target(2),16);
    Exit;
  B843:
    v1 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(50);
    PC := 851;
    D.Invoke(D.Target(2),16);
    Exit;
  B851:
    v1 := D.Pool()+118;
    D.ResultWord(v1);
    D.ResultWord(40);
    PC := 859;
    D.Invoke(D.Target(2),16);
    Exit;
  B859:
    v1 := D.Pool()+129;
    D.ResultWord(v1);
    D.ResultWord(54);
    PC := 867;
    D.Invoke(D.Target(2),16);
    Exit;
  B867:
    D.Finished^ := True;
    Exit;
  B870:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 874;
    D.Invoke(D.Target(8),1);
    Exit;
  B874:
    v1 := D.Argument();
    if v1=0 then begin D.Step(887); goto B887 end else begin D.Step(876); goto B876 end;
  B876:
    v1 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 884;
    D.Invoke(D.Target(2),16);
    Exit;
  B884:
    D.Finished^ := True;
    Exit;
  B887:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 893;
    D.Invoke(D.Target(7),1);
    Exit;
  B893:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Global(11);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 900;
    D.Invoke(D.Target(14),4);
    Exit;
  B900:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    v7 := D.Words[D.Global(11)];
    D.ResultWord(v7);
    PC := 919;
    D.Invoke(D.Target(11),1);
    Exit;
  B919:
    D.ResultWord(99);
    PC := 924;
    D.Invoke(D.Target(4),4);
    Exit;
  B924:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(988); goto B988 end else begin D.Step(927); goto B927 end;
  B927:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 943;
    D.Invoke(D.Target(6),5);
    Exit;
  B943:
    v1 := D.Pool()+143;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 956;
    D.Invoke(D.Target(2),12);
    Exit;
  B956:
    D.Release(1);
    v1 := D.Pool()+154;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 971;
    D.Invoke(D.Target(2),12);
    Exit;
  B971:
    D.Release(1);
    v1 := D.Pool()+162;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 986;
    D.Invoke(D.Target(2),12);
    Exit;
  B986:
    D.Release(1);
    begin D.Step(988); goto B988 end;
  B988:
    D.ResultWord(115);
    PC := 993;
    D.Invoke(D.Target(4),4);
    Exit;
  B993:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1006); goto B1006 end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1006;
    D.Invoke(D.Target(6),5);
    Exit;
  B1006:
    D.ResultWord(112);
    PC := 1011;
    D.Invoke(D.Target(4),4);
    Exit;
  B1011:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1023); goto B1023 end else begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1023;
    D.Invoke(D.Target(6),5);
    Exit;
  B1023:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..186: Routine1;
    191..234: Routine2;
    235..254: Routine3;
    257..421: Routine4;
    422..755: Routine5;
    756..756: Routine6;
    761..1023: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

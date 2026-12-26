unit ExAot538_pedEditor;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedEditor.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init538(var Image: TCodeModule);
procedure Run538(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init538(var Image: TCodeModule);
  const DataBytes: array[0..707] of Byte = (
    112,101,100,69,100,105,116,111,114,0,0,0,218,197,204,197,206,217,202,32,211,204,207,202,0,0,0,0,203,210,193,211,
    206,217,202,32,211,204,207,202,0,0,0,0,207,211,212,193,204,216,206,217,197,32,211,204,207,201,0,0,203,207,206,212,
    193,203,212,217,0,0,0,0,203,207,205,208,207,206,197,206,212,217,0,0,206,193,196,208,201,211,201,0,211,197,212,203,
    193,0,0,0,242,8,0,0,12,9,0,0,38,9,0,0,64,9,0,0,245,203,193,214,201,212,197,32,211,201,199,206,
    193,204,46,0,32,32,77,69,78,85,92,110,211,203,207,208,201,210,207,215,193,212,216,32,205,197,212,193,204,201,218,193,
    195,201,192,92,110,213,196,193,204,201,212,216,32,205,197,212,193,204,201,218,193,195,201,192,92,110,208,193,210,193,205,197,
    212,210,217,32,207,203,206,193,92,110,208,193,210,193,205,197,212,210,217,32,211,197,212,203,201,0,0,0,151,20,0,0,
    127,20,0,0,134,20,0,0,141,20,0,0,144,20,0,0,37,115,0,0,77,69,78,85,0,0,0,0,67,68,83,32,
    112,105,99,116,117,114,101,32,37,115,92,110,0,0,0,0,37,115,0,0,69,68,73,84,79,82,92,110,203,207,205,208,
    207,206,197,206,212,217,92,110,205,197,212,193,204,201,218,193,195,201,209,92,110,212,201,208,217,32,203,207,205,208,207,206,
    197,206,212,207,215,92,110,218,193,208,201,211,193,212,216,32,215,32,198,193,202,204,92,110,208,197,210,197,201,205,197,206,
    207,215,193,212,216,0,0,0,238,197,32,210,197,193,204,201,218,207,215,193,206,207,0,0,238,197,32,210,197,193,204,201,
    218,207,215,193,206,207,0,0,250,193,208,201,211,193,206,207,32,208,207,196,32,201,205,197,206,197,205,92,110,34,37,115,
    34,46,0,0,0,0,0,0,238,207,215,207,197,32,201,205,209,32,205,207,196,197,204,201,58,0,0,0,0,0,0,0,
    27,28,0,0,27,27,0,0,54,27,0,0,73,27,0,0,100,27,0,0,151,27,0,0,247,217,32,213,215,197,210,197,
    206,217,32,222,212,207,32,206,197,32,200,207,212,201,212,197,92,110,218,193,208,201,211,193,212,216,32,201,218,205,197,206,
    197,206,201,209,32,215,32,198,193,202,204,63,0,0,0,0,60,80,67,66,62,0,0,0,69,68,73,84,79,82,0,0,
    203,29,0,0,235,28,0,0,221,13,0,0,186,0,0,0,164,0,0,0,107,1,0,0,8,3,0,0,242,2,0,0,
    185,3,0,0,167,4,0,0,203,4,0,0,227,4,0,0,3,5,0,0,27,5,0,0,101,5,0,0,59,5,0,0,
    46,6,0,0,224,6,0,0,82,7,0,0,101,8,0,0,213,8,0,0,159,9,0,0,86,10,0,0,111,10,0,0,
    21,14,0,0,99,14,0,0,172,14,0,0,0,15,0,0,97,15,0,0,169,15,0,0,121,17,0,0,32,18,0,0,
    67,20,0,0,152,20,0,0,139,24,0,0,189,20,0,0,46,21,0,0,195,25,0,0,145,26,0,0,190,26,0,0,
    32,28,0,0);

  begin with Image do begin
    Name := 'pedEditor'; Path := Name+'.pas';
    Pool := 136; Procs := 41; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 17; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 540;
    Imports[2].Target := 537;
    Imports[3].Target := 722;
    Imports[4].Target := 534;
    Imports[5].Target := 533;
    Imports[6].Target := 723;
    Imports[7].Target := 543;
    Imports[8].Target := 55;
    Imports[9].Target := 0;
    Imports[10].Target := 544;
    Imports[11].Target := 541;
  end end;

procedure Run538(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B164, B185;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      164: goto B164;
      185: goto B185;
    else D.Trap('invalid continuation') end;
  B164:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(Int64(v3)+14)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+14)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(Int64(v6)+25)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 185;
    D.Enter(2,D.Frame^);
    Exit;
  B185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B186, B193, B194, B201, B216, B218, B219, B220, B226, B237, B245, B250, B256, B262, B268, B269, B280, B288, B294, B300, B306, B321, B326, B330, B340, B341, B347, B351, B352, B358, B362;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      186: goto B186;
      193: goto B193;
      194: goto B194;
      201: goto B201;
      216: goto B216;
      218: goto B218;
      219: goto B219;
      220: goto B220;
      226: goto B226;
      237: goto B237;
      245: goto B245;
      250: goto B250;
      256: goto B256;
      262: goto B262;
      268: goto B268;
      269: goto B269;
      280: goto B280;
      288: goto B288;
      294: goto B294;
      300: goto B300;
      306: goto B306;
      321: goto B321;
      326: goto B326;
      330: goto B330;
      340: goto B340;
      341: goto B341;
      347: goto B347;
      351: goto B351;
      352: goto B352;
      358: goto B358;
      362: goto B362;
    else D.Trap('invalid continuation') end;
  B186:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(194); goto B194 end else begin D.Step(193); goto B193 end;
  B193:
    D.ReturnFrame();
    Exit;
  B194:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+19)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 216;
    D.Invoke(D.Target(9),6);
    Exit;
  B216:
    v1 := D.Argument();
    if v1=0 then begin D.Step(220); goto B220 end else begin D.Step(218); goto B218 end;
  B218:
    PC := 219;
    D.Enter(4,D.Frame^);
    Exit;
  B219:
    D.ReturnFrame();
    Exit;
  B220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(341); goto B341 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (16));
    v5 := LongInt(Int64(v4) - (2));
    v6 := Ord(v1 >= v5);
    if v6=0 then begin D.Step(269); goto B269 end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(269); goto B269 end else begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(269); goto B269 end else begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 18);
    if v2=0 then begin D.Step(269); goto B269 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    PC := 262;
    D.Invoke(D.Target(6),2);
    Exit;
  B262:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    PC := 268;
    D.Invoke(D.Target(9),7);
    Exit;
  B268:
    D.ReturnFrame();
    Exit;
  B269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (16));
    v5 := LongInt(Int64(v4) - (2));
    v6 := Ord(v1 >= v5);
    if v6=0 then begin D.Step(341); goto B341 end else begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(341); goto B341 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 18);
    if v2=0 then begin D.Step(341); goto B341 end else begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 34);
    if v2=0 then begin D.Step(341); goto B341 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(306); goto B306 end;
  B306:
    D.Store(1);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 321;
    D.Invoke(D.Target(6),11);
    Exit;
  B321:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(306); goto B306 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 330;
    D.Invoke(D.Target(6),6);
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 340;
    D.Invoke(D.Target(6),5);
    Exit;
  B340:
    D.ReturnFrame();
    Exit;
  B341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(352); goto B352 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 351;
    D.Invoke(D.Target(6),8);
    Exit;
  B351:
    D.ReturnFrame();
    Exit;
  B352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(362); goto B362 end else begin D.Step(358); goto B358 end;
  B358:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 362;
    D.Invoke(D.Target(6),7);
    Exit;
  B362:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B363, B374, B379, B380, B387, B423, B428, B433, B447, B452, B457, B468, B485, B490, B495, B500, B511, B522, B533, B544, B555, B565, B579, B593, B607, B621, B635, B648, B673, B700, B707, B712, B725, B739, B753;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      363: goto B363;
      374: goto B374;
      379: goto B379;
      380: goto B380;
      387: goto B387;
      423: goto B423;
      428: goto B428;
      433: goto B433;
      447: goto B447;
      452: goto B452;
      457: goto B457;
      468: goto B468;
      485: goto B485;
      490: goto B490;
      495: goto B495;
      500: goto B500;
      511: goto B511;
      522: goto B522;
      533: goto B533;
      544: goto B544;
      555: goto B555;
      565: goto B565;
      579: goto B579;
      593: goto B593;
      607: goto B607;
      621: goto B621;
      635: goto B635;
      648: goto B648;
      673: goto B673;
      700: goto B700;
      707: goto B707;
      712: goto B712;
      725: goto B725;
      739: goto B739;
      753: goto B753;
    else D.Trap('invalid continuation') end;
  B363:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(380); goto B380 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 379;
    D.Invoke(D.Target(6),7);
    Exit;
  B379:
    D.ReturnFrame();
    Exit;
  B380:
    D.ResultWord(230);
    D.ResultWord(105);
    PC := 387;
    D.Invoke(D.Target(6),1);
    Exit;
  B387:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.ExternalWord(D.Target(6),3);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := SarLongInt(v9,1 and 31);
    D.Words[D.Check(Int64(v4)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.ExternalWord(D.Target(6),3);
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := SarLongInt(v16,1 and 31);
    D.Words[D.Check(Int64(v11)+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    D.ResultWord(v18);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v20);
    D.ResultWord(v22);
    PC := 423;
    D.Invoke(D.Target(8),2);
    Exit;
  B423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 428;
    D.Invoke(D.Target(7),1);
    Exit;
  B428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 433;
    D.Invoke(D.Target(7),2);
    Exit;
  B433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (5));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (5));
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 447;
    D.Invoke(D.Target(7),10);
    Exit;
  B447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 452;
    D.Invoke(D.Target(7),1);
    Exit;
  B452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 457;
    D.Invoke(D.Target(7),2);
    Exit;
  B457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (5));
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 468;
    D.Invoke(D.Target(7),6);
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (5));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (5));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (5));
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 485;
    D.Invoke(D.Target(7),6);
    Exit;
  B485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 490;
    D.Invoke(D.Target(7),1);
    Exit;
  B490:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 495;
    D.Invoke(D.Target(7),2);
    Exit;
  B495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 500;
    D.Invoke(D.Target(7),4);
    Exit;
  B500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(86);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 511;
    D.Invoke(D.Target(7),17);
    Exit;
  B511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 522;
    D.Invoke(D.Target(7),17);
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(54);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 533;
    D.Invoke(D.Target(7),17);
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+15;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 544;
    D.Invoke(D.Target(7),17);
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 555;
    D.Invoke(D.Target(7),17);
    Exit;
  B555:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 565;
    D.Invoke(D.Target(7),17);
    Exit;
  B565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(150);
    D.ResultWord(85);
    D.ResultWord(v5);
    PC := 579;
    D.Invoke(D.Target(9),3);
    Exit;
  B579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(150);
    D.ResultWord(69);
    D.ResultWord(v5);
    PC := 593;
    D.Invoke(D.Target(9),3);
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (5));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(150);
    D.ResultWord(53);
    D.ResultWord(v5);
    PC := 607;
    D.Invoke(D.Target(9),3);
    Exit;
  B607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(150);
    D.ResultWord(37);
    D.ResultWord(v5);
    PC := 621;
    D.Invoke(D.Target(9),3);
    Exit;
  B621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(150);
    D.ResultWord(21);
    D.ResultWord(v5);
    PC := 635;
    D.Invoke(D.Target(9),3);
    Exit;
  B635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (10));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(150);
    D.ResultWord(5);
    D.ResultWord(v5);
    PC := 648;
    D.Invoke(D.Target(9),3);
    Exit;
  B648:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (12));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+2)] := 190;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (6));
    D.ResultWord(85);
    D.ResultWord(30);
    D.ResultWord(0);
    D.ResultWord(7);
    D.ResultWord(v6);
    PC := 673;
    D.Invoke(D.Target(9),4);
    Exit;
  B673:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (12));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+2)] := 190;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(69);
    D.ResultWord(30);
    D.ResultWord(0);
    D.ResultWord(7);
    D.ResultWord(v6);
    PC := 700;
    D.Invoke(D.Target(9),4);
    Exit;
  B700:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 707;
    D.Invoke(D.Target(7),1);
    Exit;
  B707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 712;
    D.Invoke(D.Target(7),2);
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := LongInt(Int64(v3) - (2));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(8);
    PC := 725;
    D.Invoke(D.Target(7),13);
    Exit;
  B725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := LongInt(Int64(v3) - (2));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(18);
    D.ResultWord(4);
    PC := 739;
    D.Invoke(D.Target(7),13);
    Exit;
  B739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,3);
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 753;
    D.Invoke(D.Target(6),5);
    Exit;
  B753:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B754, B775;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      754: goto B754;
      775: goto B775;
    else D.Trap('invalid continuation') end;
  B754:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(Int64(v3)+14)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+14)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(Int64(v6)+25)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 775;
    D.Enter(2,D.Frame^);
    Exit;
  B775:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B776, B783, B784, B807, B809, B810, B811, B817, B828, B836, B847, B855, B861, B867, B868, B879, B890, B896, B911, B916, B920, B930, B931, B937, B941, B942, B948, B952;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      776: goto B776;
      783: goto B783;
      784: goto B784;
      807: goto B807;
      809: goto B809;
      810: goto B810;
      811: goto B811;
      817: goto B817;
      828: goto B828;
      836: goto B836;
      847: goto B847;
      855: goto B855;
      861: goto B861;
      867: goto B867;
      868: goto B868;
      879: goto B879;
      890: goto B890;
      896: goto B896;
      911: goto B911;
      916: goto B916;
      920: goto B920;
      930: goto B930;
      931: goto B931;
      937: goto B937;
      941: goto B941;
      942: goto B942;
      948: goto B948;
      952: goto B952;
    else D.Trap('invalid continuation') end;
  B776:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(784); goto B784 end else begin D.Step(783); goto B783 end;
  B783:
    D.ReturnFrame();
    Exit;
  B784:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+19)];
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(Int64(v10)+16)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 807;
    D.Invoke(D.Target(9),6);
    Exit;
  B807:
    v1 := D.Argument();
    if v1=0 then begin D.Step(811); goto B811 end else begin D.Step(809); goto B809 end;
  B809:
    PC := 810;
    D.Enter(7,D.Frame^);
    Exit;
  B810:
    D.ReturnFrame();
    Exit;
  B811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(931); goto B931 end else begin D.Step(817); goto B817 end;
  B817:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := LongInt(Int64(v4) - (16));
    v6 := Ord(v1 >= v5);
    if v6=0 then begin D.Step(931); goto B931 end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(931); goto B931 end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (16));
    v5 := LongInt(Int64(v4) - (2));
    v6 := Ord(v1 >= v5);
    if v6=0 then begin D.Step(868); goto B868 end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(868); goto B868 end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (15));
    D.ResultWord(v2);
    PC := 861;
    D.Invoke(D.Target(6),2);
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    PC := 867;
    D.Invoke(D.Target(9),7);
    Exit;
  B867:
    D.ReturnFrame();
    Exit;
  B868:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (32));
    v5 := LongInt(Int64(v4) - (2));
    v6 := Ord(v1 >= v5);
    if v6=0 then begin D.Step(931); goto B931 end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (16));
    v5 := LongInt(Int64(v4) - (2));
    v6 := Ord(v1 < v5);
    if v6=0 then begin D.Step(931); goto B931 end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(896); goto B896 end;
  B896:
    D.Store(1);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 911;
    D.Invoke(D.Target(6),11);
    Exit;
  B911:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(896); goto B896 end else begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 920;
    D.Invoke(D.Target(6),6);
    Exit;
  B920:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 930;
    D.Invoke(D.Target(6),5);
    Exit;
  B930:
    D.ReturnFrame();
    Exit;
  B931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(942); goto B942 end else begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 941;
    D.Invoke(D.Target(6),8);
    Exit;
  B941:
    D.ReturnFrame();
    Exit;
  B942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(952); goto B952 end else begin D.Step(948); goto B948 end;
  B948:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 952;
    D.Invoke(D.Target(6),7);
    Exit;
  B952:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B953, B964, B969, B970, B977, B1013, B1018, B1023, B1037, B1042, B1047, B1058, B1075, B1080, B1085, B1090, B1102, B1116, B1128, B1133, B1138, B1157, B1176, B1190;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      953: goto B953;
      964: goto B964;
      969: goto B969;
      970: goto B970;
      977: goto B977;
      1013: goto B1013;
      1018: goto B1018;
      1023: goto B1023;
      1037: goto B1037;
      1042: goto B1042;
      1047: goto B1047;
      1058: goto B1058;
      1075: goto B1075;
      1080: goto B1080;
      1085: goto B1085;
      1090: goto B1090;
      1102: goto B1102;
      1116: goto B1116;
      1128: goto B1128;
      1133: goto B1133;
      1138: goto B1138;
      1157: goto B1157;
      1176: goto B1176;
      1190: goto B1190;
    else D.Trap('invalid continuation') end;
  B953:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(970); goto B970 end else begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    PC := 969;
    D.Invoke(D.Target(6),7);
    Exit;
  B969:
    D.ReturnFrame();
    Exit;
  B970:
    D.ResultWord(232);
    D.ResultWord(41);
    PC := 977;
    D.Invoke(D.Target(6),1);
    Exit;
  B977:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.ExternalWord(D.Target(6),3);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := SarLongInt(v9,1 and 31);
    D.Words[D.Check(Int64(v4)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.ExternalWord(D.Target(6),3);
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := SarLongInt(v16,1 and 31);
    D.Words[D.Check(Int64(v11)+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    D.ResultWord(v18);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v20);
    D.ResultWord(v22);
    PC := 1013;
    D.Invoke(D.Target(8),2);
    Exit;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1018;
    D.Invoke(D.Target(7),1);
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1023;
    D.Invoke(D.Target(7),2);
    Exit;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (5));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (5));
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 1037;
    D.Invoke(D.Target(7),10);
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1042;
    D.Invoke(D.Target(7),1);
    Exit;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1047;
    D.Invoke(D.Target(7),2);
    Exit;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (5));
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 1058;
    D.Invoke(D.Target(7),6);
    Exit;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (5));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (5));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (5));
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 1075;
    D.Invoke(D.Target(7),6);
    Exit;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1080;
    D.Invoke(D.Target(7),1);
    Exit;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1085;
    D.Invoke(D.Target(7),2);
    Exit;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1090;
    D.Invoke(D.Target(7),4);
    Exit;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 1102;
    D.Invoke(D.Target(7),17);
    Exit;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (14));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(150);
    D.ResultWord(21);
    D.ResultWord(v5);
    PC := 1116;
    D.Invoke(D.Target(9),3);
    Exit;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (13));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(5);
    D.ResultWord(v5);
    PC := 1128;
    D.Invoke(D.Target(9),5);
    Exit;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1133;
    D.Invoke(D.Target(7),1);
    Exit;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1138;
    D.Invoke(D.Target(7),2);
    Exit;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := LongInt(Int64(v7) - (16));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(8);
    PC := 1157;
    D.Invoke(D.Target(7),13);
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (32));
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := LongInt(Int64(v7) - (16));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 1176;
    D.Invoke(D.Target(7),13);
    Exit;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,6);
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 1190;
    D.Invoke(D.Target(6),5);
    Exit;
  B1190:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1191;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1191: goto B1191;
    else D.Trap('invalid continuation') end;
  B1191:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+13)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v9,v11,kdDiv);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := LongInt(Int64(v12) * (v14));
    D.Words[D.Check(Int64(v4)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+13)];
    v20 := SarLongInt(v19,1 and 31);
    v21 := LongInt(Int64(v17) + (v20));
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(Int64(v22)+13)];
    if v23=0 then D.Trap('division by zero');
    v24 := KronosDivide(v21,v23,kdDiv);
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := D.Words[D.Check(Int64(v25)+13)];
    v27 := LongInt(Int64(v24) * (v26));
    D.Words[D.Check(Int64(v16)+0)] := v27;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1227;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1227: goto B1227;
    else D.Trap('invalid continuation') end;
  B1227:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+31)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+33)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+32)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+33)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdDiv);
    D.Words[D.Check(Int64(v9)+0)] := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1251;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1251: goto B1251;
    else D.Trap('invalid continuation') end;
  B1251:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+31)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+33)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Check(Int64(v1)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+32)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+33)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v17,v19,kdDiv);
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := D.Words[D.Check(Int64(v22)+9)];
    v24 := LongInt(Int64(v20) + (v23));
    D.Words[D.Check(Int64(v13)+0)] := v24;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1283;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1283: goto B1283;
    else D.Trap('invalid continuation') end;
  B1283:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+33)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+31)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+33)];
    v13 := LongInt(Int64(v10) * (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+32)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.Check(Int64(v9)+0)] := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1307;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1307: goto B1307;
    else D.Trap('invalid continuation') end;
  B1307:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+33)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+31)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(Int64(v1)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Check(Int64(v16)+9)];
    v18 := LongInt(Int64(v14) - (v17));
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+33)];
    v21 := LongInt(Int64(v18) * (v20));
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(Int64(v22)+32)];
    v24 := LongInt(Int64(v21) + (v23));
    D.Words[D.Check(Int64(v13)+0)] := v24;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1339, B1347, B1352, B1353, B1358, B1360, B1364, B1379;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1339: goto B1339;
      1347: goto B1347;
      1352: goto B1352;
      1353: goto B1353;
      1358: goto B1358;
      1360: goto B1360;
      1364: goto B1364;
      1379: goto B1379;
    else D.Trap('invalid continuation') end;
  B1339:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1352;
    D.Enter(15,v3);
    Exit;
  B1352:
    D.ReturnFrame();
    Exit;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1360:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 >= v8);
    if v9=0 then begin D.Step(1364); goto B1364 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1381, B1389, B1398, B1399, B1411, B1416, B1420, B1425, B1433, B1434, B1438, B1439, B1457, B1461, B1470, B1471, B1532, B1555, B1569, B1581;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      1381: goto B1381;
      1389: goto B1389;
      1398: goto B1398;
      1399: goto B1399;
      1411: goto B1411;
      1416: goto B1416;
      1420: goto B1420;
      1425: goto B1425;
      1433: goto B1433;
      1434: goto B1434;
      1438: goto B1438;
      1439: goto B1439;
      1457: goto B1457;
      1461: goto B1461;
      1470: goto B1470;
      1471: goto B1471;
      1532: goto B1532;
      1555: goto B1555;
      1569: goto B1569;
      1581: goto B1581;
    else D.Trap('invalid continuation') end;
  B1381:
    D.SaveValues();
    D.Reserve(12);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1398;
    D.Invoke(D.Target(7),6);
    Exit;
  B1398:
    D.ReturnFrame();
    Exit;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1411); goto B1411 end;
  B1411:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1434); goto B1434 end;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1434); goto B1434 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 1433;
    D.Enter(15,D.Frame^);
    Exit;
  B1433:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1439); goto B1439 end else begin D.Step(1438); goto B1438 end;
  B1438:
    D.ReturnFrame();
    Exit;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdQuot);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Check(D.Frame^+11)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdQuot);
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1470;
    D.Invoke(D.Target(7),6);
    Exit;
  B1470:
    D.ReturnFrame();
    Exit;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+19)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(D.Frame^+16)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(D.Frame^+17)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+13)];
    v21 := LongInt(Int64(v19) + (v20));
    D.Words[D.Check(D.Frame^+20)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+21)] := v24;
    v25 := D.Reserve(3);
    v26 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v25)+0)] := v26;
    v27 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v25)+1)] := v27;
    v28 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v25)+2)] := v28;
    v29 := D.Words[D.Check(D.Frame^+17)];
    v30 := D.Words[D.Check(D.Frame^+21)];
    v31 := D.Words[D.Check(D.Frame^+16)];
    v32 := D.Words[D.Check(D.Frame^+20)];
    v33 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v29);
    D.ResultWord(v30);
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    PC := 1532;
    D.Invoke(D.Target(7),9);
    Exit;
  B1532:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1555;
    D.Invoke(D.Target(7),9);
    Exit;
  B1555:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1569;
    D.Invoke(D.Target(7),6);
    Exit;
  B1569:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1581;
    D.Invoke(D.Target(7),6);
    Exit;
  B1581:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1582, B1591, B1595, B1597, B1602, B1606, B1612, B1624, B1628, B1634, B1646, B1650, B1653, B1657, B1662, B1669, B1676, B1686, B1700, B1704, B1716, B1723, B1724, B1734, B1744, B1757, B1759;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1582: goto B1582;
      1591: goto B1591;
      1595: goto B1595;
      1597: goto B1597;
      1602: goto B1602;
      1606: goto B1606;
      1612: goto B1612;
      1624: goto B1624;
      1628: goto B1628;
      1634: goto B1634;
      1646: goto B1646;
      1650: goto B1650;
      1653: goto B1653;
      1657: goto B1657;
      1662: goto B1662;
      1669: goto B1669;
      1676: goto B1676;
      1686: goto B1686;
      1700: goto B1700;
      1704: goto B1704;
      1716: goto B1716;
      1723: goto B1723;
      1724: goto B1724;
      1734: goto B1734;
      1744: goto B1744;
      1757: goto B1757;
      1759: goto B1759;
    else D.Trap('invalid continuation') end;
  B1582:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then begin D.Step(1595); goto B1595 end else begin D.Step(1591); goto B1591 end;
  B1591:
    D.Words[D.Check(D.Frame^+12)] := 2;
    begin D.Step(1597); goto B1597 end;
  B1595:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(1597); goto B1597 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(1624); goto B1624 end else begin D.Step(1606); goto B1606 end;
  B1606:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v3) shr (v2 and 31)));
    if v4=0 then begin D.Step(1624); goto B1624 end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Check(D.Frame^+14);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(v3);
    if Cardinal(v5)>31 then D.Trap('set element');
    D.Words[v6] := D.Words[v6] and not (1 shl v5);
    begin D.Step(1624); goto B1624 end;
  B1624:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(1646); goto B1646 end else begin D.Step(1628); goto B1628 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v3) shr (v2 and 31)));
    if v4=0 then begin D.Step(1646); goto B1646 end else begin D.Step(1634); goto B1634 end;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Check(D.Frame^+14);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(v3);
    if Cardinal(v5)>31 then D.Trap('set element');
    D.Words[v6] := D.Words[v6] and not (1 shl v5);
    begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1650); goto B1650 end;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1653); goto B1653 end;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(1657); goto B1657 end;
  B1657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1662;
    D.Invoke(D.Target(7),2);
    Exit;
  B1662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1724); goto B1724 end else begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1724); goto B1724 end else begin D.Step(1676); goto B1676 end;
  B1676:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(D.Frame^+8);
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1686;
    D.Enter(10,D.Frame^);
    Exit;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+33)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1700;
    D.Invoke(D.Target(7),8);
    Exit;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(1759); goto B1759 end else begin D.Step(1704); goto B1704 end;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+33)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(15);
    PC := 1716;
    D.Invoke(D.Target(7),2);
    Exit;
  B1716:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1723;
    D.Invoke(D.Target(7),8);
    Exit;
  B1723:
    D.ReturnFrame();
    Exit;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(D.Frame^+8);
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1734;
    D.Enter(10,D.Frame^);
    Exit;
  B1734:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1744;
    D.Enter(10,D.Frame^);
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+33)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v10);
    PC := 1757;
    D.Enter(14,D.Frame^);
    Exit;
  B1757:
    D.Release(1);
    begin D.Step(1759); goto B1759 end;
  B1759:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1760, B1777, B1780, B1785, B1788, B1794, B1798, B1805, B1815, B1821, B1826, B1844, B1851, B1853, B1860, B1873;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1760: goto B1760;
      1777: goto B1777;
      1780: goto B1780;
      1785: goto B1785;
      1788: goto B1788;
      1794: goto B1794;
      1798: goto B1798;
      1805: goto B1805;
      1815: goto B1815;
      1821: goto B1821;
      1826: goto B1826;
      1844: goto B1844;
      1851: goto B1851;
      1853: goto B1853;
      1860: goto B1860;
      1873: goto B1873;
    else D.Trap('invalid continuation') end;
  B1760:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+3)] := 1;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1777;
    D.Invoke(D.Target(10),1);
    Exit;
  B1777:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1780); goto B1780 end;
  B1780:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1785); goto B1785 end;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1815); goto B1815 end else begin D.Step(1788); goto B1788 end;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1794;
    D.Invoke(D.Target(7),1);
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1798); goto B1798 end;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(1826); goto B1826 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v2)+4)] := 1431655765;
    begin D.Step(1826); goto B1826 end;
  B1815:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1821;
    D.Invoke(D.Target(7),1);
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (20));
    v7 := LongInt(Int64(v6) - (2));
    D.Words[D.Check(Int64(v2)+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+22)];
    v11 := Ord(v8 = v10);
    if v11=0 then begin D.Step(1853); goto B1853 end else begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 1851;
    D.Enter(16,D.Frame^);
    Exit;
  B1851:
    begin D.Step(1860); goto B1860 end;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1860;
    D.Enter(16,D.Frame^);
    Exit;
  B1860:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v2)+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(1780); goto B1780 end;
  B1873:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1874, B1891, B1901, B1907, B1910, B1916, B1919, B1925, B1928, B1934, B1937, B1941, B1946, B1951, B1959, B1964, B1965, B1977, B1978, B1986, B1987, B1995, B1996, B2002, B2019, B2046, B2052, B2068, B2081, B2122, B2127, B2148;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      1874: goto B1874;
      1891: goto B1891;
      1901: goto B1901;
      1907: goto B1907;
      1910: goto B1910;
      1916: goto B1916;
      1919: goto B1919;
      1925: goto B1925;
      1928: goto B1928;
      1934: goto B1934;
      1937: goto B1937;
      1941: goto B1941;
      1946: goto B1946;
      1951: goto B1951;
      1959: goto B1959;
      1964: goto B1964;
      1965: goto B1965;
      1977: goto B1977;
      1978: goto B1978;
      1986: goto B1986;
      1987: goto B1987;
      1995: goto B1995;
      1996: goto B1996;
      2002: goto B2002;
      2019: goto B2019;
      2046: goto B2046;
      2052: goto B2052;
      2068: goto B2068;
      2081: goto B2081;
      2122: goto B2122;
      2127: goto B2127;
      2148: goto B2148;
    else D.Trap('invalid continuation') end;
  B1874:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Check(D.Frame^+8);
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1891;
    D.Enter(10,D.Frame^);
    Exit;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1901;
    D.Enter(10,D.Frame^);
    Exit;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1910); goto B1910 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1910); goto B1910 end;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1919); goto B1919 end else begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1919); goto B1919 end;
  B1919:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1925); goto B1925 end;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1937); goto B1937 end;
  B1937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1941); goto B1941 end;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1946;
    D.Invoke(D.Target(7),2);
    Exit;
  B1946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1951;
    D.Invoke(D.Target(7),1);
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1959;
    D.Invoke(D.Target(7),11);
    Exit;
  B1959:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1965); goto B1965 end else begin D.Step(1964); goto B1964 end;
  B1964:
    D.ReturnFrame();
    Exit;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+33)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v5 < 3);
    if v6=0 then begin D.Step(1978); goto B1978 end else begin D.Step(1977); goto B1977 end;
  B1977:
    D.ReturnFrame();
    Exit;
  B1978:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+33)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdMod);
    if v5=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1986); goto B1986 end;
  B1986:
    D.ReturnFrame();
    Exit;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(1024 < v2);
    if v3=0 then begin D.Step(1996); goto B1996 end else begin D.Step(1995); goto B1995 end;
  B1995:
    D.ReturnFrame();
    Exit;
  B1996:
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 31;
    begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2002); goto B2002 end else begin D.Step(2019); goto B2019 end;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+33)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+33)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v6,v8,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v9;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v11) - (1));
    D.Words[D.Check(D.Frame^+17)] := v12;
    v13 := Ord(v12 >= 0);
    if v13=0 then begin D.Step(2081); goto B2081 end else begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2068); goto B2068 end else begin D.Step(2052); goto B2052 end;
  B2052:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := SarLongInt(v2,5 and 31);
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := v5 and (31);
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Check(v4);
    if Cardinal(v6)>31 then D.Trap('set element');
    D.Words[v7] := D.Words[v7] or (1 shl v6);
    begin D.Step(2068); goto B2068 end;
  B2068:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2046); goto B2046 end else begin D.Step(2081); goto B2081 end;
  B2081:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+32)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+33)];
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+33)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v9,v11,kdDiv);
    v13 := LongInt(Int64(v3) + (v12));
    v14 := LongInt(Int64(v2) - (v13));
    v15 := D.Words[D.Check(D.Frame^+12)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdMod);
    v17 := LongInt(Int64(v1) + (v16));
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+15)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := LongInt(Int64(v21) - (v22));
    v24 := LongInt(Int64(v23) - (1));
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    v27 := LongInt(Int64(v24) * (v26));
    v28 := LongInt(Int64(v19) + (v27));
    D.Words[D.Check(D.Frame^+16)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    v31 := D.Words[D.Check(D.Frame^+12)];
    v32 := LongInt(Int64(v30) * (v31));
    D.Words[D.Check(D.Frame^+13)] := v32;
    begin D.Step(2122); goto B2122 end;
  B2122:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2127); goto B2127 end;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.BitTransfer(False);
    v9 := D.Check(D.Frame^+16);
    v10 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v9)],v10);
    v11 := D.Check(D.Frame^+9);
    v12 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v11)],v12);
    begin D.Step(2122); goto B2122 end;
  B2148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2149, B2161, B2162, B2167, B2171, B2179, B2183, B2185, B2188, B2193, B2195, B2200, B2209, B2215, B2221, B2227, B2229, B2231, B2237, B2244, B2251, B2258, B2260;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2149: goto B2149;
      2161: goto B2161;
      2162: goto B2162;
      2167: goto B2167;
      2171: goto B2171;
      2179: goto B2179;
      2183: goto B2183;
      2185: goto B2185;
      2188: goto B2188;
      2193: goto B2193;
      2195: goto B2195;
      2200: goto B2200;
      2209: goto B2209;
      2215: goto B2215;
      2221: goto B2221;
      2227: goto B2227;
      2229: goto B2229;
      2231: goto B2231;
      2237: goto B2237;
      2244: goto B2244;
      2251: goto B2251;
      2258: goto B2258;
      2260: goto B2260;
    else D.Trap('invalid continuation') end;
  B2149:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2162); goto B2162 end else begin D.Step(2161); goto B2161 end;
  B2161:
    D.ReturnFrame();
    Exit;
  B2162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2171); goto B2171 end else begin D.Step(2167); goto B2167 end;
  B2167:
    D.Words[D.Check(D.Frame^+10)] := 2;
    begin D.Step(2185); goto B2185 end;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(2183); goto B2183 end else begin D.Step(2179); goto B2179 end;
  B2179:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(2185); goto B2185 end;
  B2183:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2185); goto B2185 end;
  B2185:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2195); goto B2195 end else begin D.Step(2188); goto B2188 end;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2193;
    D.Invoke(D.Target(7),1);
    Exit;
  B2193:
    begin D.Step(2200); goto B2200 end;
  B2195:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2200;
    D.Invoke(D.Target(7),1);
    Exit;
  B2200:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2209;
    D.Invoke(D.Target(10),16);
    Exit;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2260); goto B2260 end else begin D.Step(2215); goto B2215 end;
  B2215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2221;
    D.Invoke(D.Target(10),1);
    Exit;
  B2221:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2229); goto B2229 end end else begin D.Step(2227); goto B2227 end;
  B2227:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2237); goto B2237 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2244); goto B2244 end;
  B2237:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := 1431655765;
    begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2251;
    D.Enter(16,D.Frame^);
    Exit;
  B2251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2258;
    D.Invoke(D.Target(10),16);
    Exit;
  B2258:
    begin D.Step(2209); goto B2209 end;
  B2260:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2261, B2273, B2274, B2287, B2290, B2316, B2342, B2368, B2394, B2398, B2404, B2408, B2410, B2411, B2417, B2421, B2423, B2424, B2432, B2440, B2445, B2450, B2462;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2261: goto B2261;
      2273: goto B2273;
      2274: goto B2274;
      2287: goto B2287;
      2290: goto B2290;
      2316: goto B2316;
      2342: goto B2342;
      2368: goto B2368;
      2394: goto B2394;
      2398: goto B2398;
      2404: goto B2404;
      2408: goto B2408;
      2410: goto B2410;
      2411: goto B2411;
      2417: goto B2417;
      2421: goto B2421;
      2423: goto B2423;
      2424: goto B2424;
      2432: goto B2432;
      2440: goto B2440;
      2445: goto B2445;
      2450: goto B2450;
      2462: goto B2462;
    else D.Trap('invalid continuation') end;
  B2261:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+25;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2274); goto B2274 end else begin D.Step(2273); goto B2273 end;
  B2273:
    D.ReturnFrame();
    Exit;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord((v6>=0) and (v6<=3));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(2394); goto B2394 end else begin D.Step(2287); goto B2287 end;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v6) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v13) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    D.Words[D.Check(D.Frame^+11)] := v18;
    begin D.Step(2398); goto B2398 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v6) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v13) - (v16));
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+9)] := v18;
    begin D.Step(2398); goto B2398 end;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v13) - (v16));
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+9)] := v18;
    begin D.Step(2398); goto B2398 end;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v13) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    D.Words[D.Check(D.Frame^+11)] := v18;
    begin D.Step(2398); goto B2398 end;
  B2394:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2398:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2408); goto B2408 end end else begin D.Step(2404); goto B2404 end;
  B2404:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(2408); goto B2408 end;
  B2408:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2411); goto B2411 end else begin D.Step(2410); goto B2410 end;
  B2410:
    D.ReturnFrame();
    Exit;
  B2411:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2421); goto B2421 end end else begin D.Step(2417); goto B2417 end;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2424); goto B2424 end else begin D.Step(2423); goto B2423 end;
  B2423:
    D.ReturnFrame();
    Exit;
  B2424:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2432;
    D.Enter(10,D.Frame^);
    Exit;
  B2432:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2440;
    D.Enter(10,D.Frame^);
    Exit;
  B2440:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2445;
    D.Invoke(D.Target(7),2);
    Exit;
  B2445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2450;
    D.Invoke(D.Target(7),1);
    Exit;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2462;
    D.Invoke(D.Target(7),10);
    Exit;
  B2462:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2463, B2482, B2483, B2491, B2496, B2504, B2509, B2516, B2517, B2525, B2530, B2538, B2543, B2550, B2551, B2572, B2582, B2594, B2605, B2615, B2626, B2635, B2645;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2463: goto B2463;
      2482: goto B2482;
      2483: goto B2483;
      2491: goto B2491;
      2496: goto B2496;
      2504: goto B2504;
      2509: goto B2509;
      2516: goto B2516;
      2517: goto B2517;
      2525: goto B2525;
      2530: goto B2530;
      2538: goto B2538;
      2543: goto B2543;
      2550: goto B2550;
      2551: goto B2551;
      2572: goto B2572;
      2582: goto B2582;
      2594: goto B2594;
      2605: goto B2605;
      2615: goto B2615;
      2626: goto B2626;
      2635: goto B2635;
      2645: goto B2645;
    else D.Trap('invalid continuation') end;
  B2463:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+4)] := v6;
    D.CopyWords(v6,v4,v5);
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+25)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(2483); goto B2483 end else begin D.Step(2482); goto B2482 end;
  B2482:
    D.ReturnFrame();
    Exit;
  B2483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2496); goto B2496 end else begin D.Step(2491); goto B2491 end;
  B2491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+26)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2496); goto B2496 end;
  B2496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+27)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(2509); goto B2509 end else begin D.Step(2504); goto B2504 end;
  B2504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+27)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(2509); goto B2509 end;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2517); goto B2517 end else begin D.Step(2516); goto B2516 end;
  B2516:
    D.ReturnFrame();
    Exit;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+28)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+28)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(2530); goto B2530 end;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+29)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(2543); goto B2543 end else begin D.Step(2538); goto B2538 end;
  B2538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+29)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(2543); goto B2543 end;
  B2543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2551); goto B2551 end else begin D.Step(2550); goto B2550 end;
  B2550:
    D.ReturnFrame();
    Exit;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (20));
    v8 := LongInt(Int64(v7) - (2));
    D.Words[D.Check(Int64(v5)+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(v11);
    PC := 2572;
    D.Enter(18,D.Frame^);
    Exit;
  B2572:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2605); goto B2605 end else begin D.Step(2582); goto B2582 end;
  B2582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2594;
    D.Enter(19,D.Frame^);
    Exit;
  B2594:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2582); goto B2582 end else begin D.Step(2605); goto B2605 end;
  B2605:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2635); goto B2635 end else begin D.Step(2615); goto B2615 end;
  B2615:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2626;
    D.Enter(20,D.Frame^);
    Exit;
  B2626:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2635); goto B2635 end;
  B2635:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    PC := 2645;
    D.Invoke(D.Target(6),4);
    Exit;
  B2645:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2646, B2655, B2660, B2665, B2670;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2646: goto B2646;
      2655: goto B2655;
      2660: goto B2660;
      2665: goto B2665;
      2670: goto B2670;
    else D.Trap('invalid continuation') end;
  B2646:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(2655); goto B2655 end;
  B2655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2670); goto B2670 end else begin D.Step(2660); goto B2660 end;
  B2660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2665;
    D.Enter(21,D.Frame^);
    Exit;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2655); goto B2655 end;
  B2670:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2671, B2697, B2707, B2740, B2751, B2759, B2770, B2778, B2789, B2797, B2808, B2816, B2825, B2832, B2834, B2840, B2867, B2868, B2870, B2876, B2894, B2952, B2957, B2967, B2979, B2985, B2986, B2995, B3005, B3016, B3020, B3021, B3030, B3034, B3045, B3075, B3085, B3097, B3103, B3104, B3113, B3123, B3134, B3138, B3139, B3148, B3156, B3167, B3197, B3207, B3219, B3225, B3226, B3235, B3245, B3256, B3260, B3261, B3270, B3278, B3289, B3319, B3329, B3341, B3347, B3348, B3357, B3367, B3378, B3382, B3383, B3392, B3400, B3411, B3441, B3451, B3463, B3469, B3470, B3479, B3489, B3500, B3504, B3505, B3514, B3522, B3527, B3532, B3540, B3548;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      2671: goto B2671;
      2697: goto B2697;
      2707: goto B2707;
      2740: goto B2740;
      2751: goto B2751;
      2759: goto B2759;
      2770: goto B2770;
      2778: goto B2778;
      2789: goto B2789;
      2797: goto B2797;
      2808: goto B2808;
      2816: goto B2816;
      2825: goto B2825;
      2832: goto B2832;
      2834: goto B2834;
      2840: goto B2840;
      2867: goto B2867;
      2868: goto B2868;
      2870: goto B2870;
      2876: goto B2876;
      2894: goto B2894;
      2952: goto B2952;
      2957: goto B2957;
      2967: goto B2967;
      2979: goto B2979;
      2985: goto B2985;
      2986: goto B2986;
      2995: goto B2995;
      3005: goto B3005;
      3016: goto B3016;
      3020: goto B3020;
      3021: goto B3021;
      3030: goto B3030;
      3034: goto B3034;
      3045: goto B3045;
      3075: goto B3075;
      3085: goto B3085;
      3097: goto B3097;
      3103: goto B3103;
      3104: goto B3104;
      3113: goto B3113;
      3123: goto B3123;
      3134: goto B3134;
      3138: goto B3138;
      3139: goto B3139;
      3148: goto B3148;
      3156: goto B3156;
      3167: goto B3167;
      3197: goto B3197;
      3207: goto B3207;
      3219: goto B3219;
      3225: goto B3225;
      3226: goto B3226;
      3235: goto B3235;
      3245: goto B3245;
      3256: goto B3256;
      3260: goto B3260;
      3261: goto B3261;
      3270: goto B3270;
      3278: goto B3278;
      3289: goto B3289;
      3319: goto B3319;
      3329: goto B3329;
      3341: goto B3341;
      3347: goto B3347;
      3348: goto B3348;
      3357: goto B3357;
      3367: goto B3367;
      3378: goto B3378;
      3382: goto B3382;
      3383: goto B3383;
      3392: goto B3392;
      3400: goto B3400;
      3411: goto B3411;
      3441: goto B3441;
      3451: goto B3451;
      3463: goto B3463;
      3469: goto B3469;
      3470: goto B3470;
      3479: goto B3479;
      3489: goto B3489;
      3500: goto B3500;
      3504: goto B3504;
      3505: goto B3505;
      3514: goto B3514;
      3522: goto B3522;
      3527: goto B3527;
      3532: goto B3532;
      3540: goto B3540;
      3548: goto B3548;
    else D.Trap('invalid continuation') end;
  B2671:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+30)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+33)];
    v11 := Ord(v8 <> v10);
    if v11=0 then begin D.Step(2707); goto B2707 end else begin D.Step(2697); goto B2697 end;
  B2697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+25)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+33)];
    D.Words[D.Check(Int64(v2)+30)] := v3;
    begin D.Step(2707); goto B2707 end;
  B2707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+30)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+30)];
    v10 := LongInt(Int64(v7) * (v9));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+30)];
    v15 := LongInt(Int64(v12) * (v14));
    D.Words[D.Check(D.Frame^+12)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+13)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+30)];
    v20 := LongInt(Int64(v17) * (v19));
    D.Words[D.Check(D.Frame^+13)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+25)];
    if v22=0 then begin D.Step(2876); goto B2876 end else begin D.Step(2740); goto B2740 end;
  B2740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+26)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(2759); goto B2759 end else begin D.Step(2751); goto B2751 end;
  B2751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+26)] := v4;
    begin D.Step(2759); goto B2759 end;
  B2759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+27)];
    v7 := Ord(v4 < v6);
    if v7=0 then begin D.Step(2778); goto B2778 end else begin D.Step(2770); goto B2770 end;
  B2770:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+27)] := v4;
    begin D.Step(2778); goto B2778 end;
  B2778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+28)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(2797); goto B2797 end else begin D.Step(2789); goto B2789 end;
  B2789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+28)] := v4;
    begin D.Step(2797); goto B2797 end;
  B2797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+29)];
    v7 := Ord(v4 < v6);
    if v7=0 then begin D.Step(2816); goto B2816 end else begin D.Step(2808); goto B2808 end;
  B2808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+29)] := v4;
    begin D.Step(2816); goto B2816 end;
  B2816:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+27)];
    v5 := Ord(v2 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2832); goto B2832 end end else begin D.Step(2825); goto B2825 end;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+28)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+29)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(2832); goto B2832 end;
  B2832:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2840); goto B2840 end else begin D.Step(2834); goto B2834 end;
  B2834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+25)] := 0;
    begin D.Step(2876); goto B2876 end;
  B2840:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+31)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+33)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+24)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+32)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+33)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    if v17<>0 then begin D.ResultWord(1); begin D.Step(2868); goto B2868 end end else begin D.Step(2867); goto B2867 end;
  B2867:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(2868); goto B2868 end;
  B2868:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2876); goto B2876 end else begin D.Step(2870); goto B2870 end;
  B2870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2876;
    D.Invoke(D.Target(7),15);
    Exit;
  B2876:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    D.Words[D.Check(Int64(v1)+23)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+32)];
    D.Words[D.Check(Int64(v3)+24)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+25)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(3034); goto B3034 end else begin D.Step(2894); goto B2894 end;
  B2894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+26)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+23)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+27)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+24)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(Int64(v9)+28)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+24)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := LongInt(Int64(v14) + (v15));
    D.Words[D.Check(Int64(v13)+29)] := v16;
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+26)];
    D.Words[D.Check(Int64(v17)+0)] := v19;
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+27)];
    D.Words[D.Check(Int64(v20)+2)] := v22;
    v23 := D.Words[D.Check(D.Frame^+14)];
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(Int64(v24)+28)];
    D.Words[D.Check(Int64(v23)+1)] := v25;
    v26 := D.Words[D.Check(D.Frame^+14)];
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(Int64(v27)+29)];
    D.Words[D.Check(Int64(v26)+3)] := v28;
    v29 := D.Words[D.Check(D.Frame^+5)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v29);
    D.ResultWord(v30);
    D.ResultWord(0);
    D.ResultWord(v31);
    PC := 2952;
    D.Enter(18,D.Frame^);
    Exit;
  B2952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2957;
    D.Invoke(D.Target(7),1);
    Exit;
  B2957:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2995); goto B2995 end else begin D.Step(2967); goto B2967 end;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2979;
    D.Enter(19,D.Frame^);
    Exit;
  B2979:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(2986); goto B2986 end else begin D.Step(2985); goto B2985 end;
  B2985:
    D.ReturnFrame();
    Exit;
  B2986:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2967); goto B2967 end else begin D.Step(2995); goto B2995 end;
  B2995:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3030); goto B3030 end else begin D.Step(3005); goto B3005 end;
  B3005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3016;
    D.Enter(20,D.Frame^);
    Exit;
  B3016:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3021); goto B3021 end else begin D.Step(3020); goto B3020 end;
  B3020:
    D.ReturnFrame();
    Exit;
  B3021:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3005); goto B3005 end else begin D.Step(3030); goto B3030 end;
  B3030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+25)] := 1;
    begin D.Step(3034); goto B3034 end;
  B3034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v2 > v6);
    if v7=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3045); goto B3045 end;
  B3045:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+26)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(Int64(v6)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+28)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+29)];
    D.Words[D.Check(Int64(v13)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(1);
    D.ResultWord(v18);
    PC := 3075;
    D.Enter(18,D.Frame^);
    Exit;
  B3075:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3113); goto B3113 end else begin D.Step(3085); goto B3085 end;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3097;
    D.Enter(19,D.Frame^);
    Exit;
  B3097:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3104); goto B3104 end else begin D.Step(3103); goto B3103 end;
  B3103:
    D.ReturnFrame();
    Exit;
  B3104:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3085); goto B3085 end else begin D.Step(3113); goto B3113 end;
  B3113:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3148); goto B3148 end else begin D.Step(3123); goto B3123 end;
  B3123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3134;
    D.Enter(20,D.Frame^);
    Exit;
  B3134:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3139); goto B3139 end else begin D.Step(3138); goto B3138 end;
  B3138:
    D.ReturnFrame();
    Exit;
  B3139:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3123); goto B3123 end else begin D.Step(3148); goto B3148 end;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+26)] := v4;
    begin D.Step(3156); goto B3156 end;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+27)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v2 < v6);
    if v7=0 then begin D.Step(3278); goto B3278 end else begin D.Step(3167); goto B3167 end;
  B3167:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+27)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+23)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(Int64(v5)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+28)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+29)];
    D.Words[D.Check(Int64(v13)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(1);
    D.ResultWord(v18);
    PC := 3197;
    D.Enter(18,D.Frame^);
    Exit;
  B3197:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3235); goto B3235 end else begin D.Step(3207); goto B3207 end;
  B3207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3219;
    D.Enter(19,D.Frame^);
    Exit;
  B3219:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3226); goto B3226 end else begin D.Step(3225); goto B3225 end;
  B3225:
    D.ReturnFrame();
    Exit;
  B3226:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3207); goto B3207 end else begin D.Step(3235); goto B3235 end;
  B3235:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3270); goto B3270 end else begin D.Step(3245); goto B3245 end;
  B3245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3256;
    D.Enter(20,D.Frame^);
    Exit;
  B3256:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3261); goto B3261 end else begin D.Step(3260); goto B3260 end;
  B3260:
    D.ReturnFrame();
    Exit;
  B3261:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3245); goto B3245 end else begin D.Step(3270); goto B3270 end;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+27)] := v4;
    begin D.Step(3278); goto B3278 end;
  B3278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+28)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v2 > v6);
    if v7=0 then begin D.Step(3400); goto B3400 end else begin D.Step(3289); goto B3289 end;
  B3289:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+26)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+27)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+24)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(Int64(v7)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+28)];
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(Int64(v12)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(1);
    D.ResultWord(v18);
    PC := 3319;
    D.Enter(18,D.Frame^);
    Exit;
  B3319:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3357); goto B3357 end else begin D.Step(3329); goto B3329 end;
  B3329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3341;
    D.Enter(19,D.Frame^);
    Exit;
  B3341:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3348); goto B3348 end else begin D.Step(3347); goto B3347 end;
  B3347:
    D.ReturnFrame();
    Exit;
  B3348:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3329); goto B3329 end else begin D.Step(3357); goto B3357 end;
  B3357:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3392); goto B3392 end else begin D.Step(3367); goto B3367 end;
  B3367:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3378;
    D.Enter(20,D.Frame^);
    Exit;
  B3378:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3383); goto B3383 end else begin D.Step(3382); goto B3382 end;
  B3382:
    D.ReturnFrame();
    Exit;
  B3383:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3367); goto B3367 end else begin D.Step(3392); goto B3392 end;
  B3392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+28)] := v4;
    begin D.Step(3400); goto B3400 end;
  B3400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+29)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v2 < v6);
    if v7=0 then begin D.Step(3522); goto B3522 end else begin D.Step(3411); goto B3411 end;
  B3411:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+26)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+27)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+29)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(Int64(v7)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+24)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := LongInt(Int64(v13) + (v14));
    D.Words[D.Check(Int64(v11)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(1);
    D.ResultWord(v18);
    PC := 3441;
    D.Enter(18,D.Frame^);
    Exit;
  B3441:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3479); goto B3479 end else begin D.Step(3451); goto B3451 end;
  B3451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3463;
    D.Enter(19,D.Frame^);
    Exit;
  B3463:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3470); goto B3470 end else begin D.Step(3469); goto B3469 end;
  B3469:
    D.ReturnFrame();
    Exit;
  B3470:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3451); goto B3451 end else begin D.Step(3479); goto B3479 end;
  B3479:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3514); goto B3514 end else begin D.Step(3489); goto B3489 end;
  B3489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3500;
    D.Enter(20,D.Frame^);
    Exit;
  B3500:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3505); goto B3505 end else begin D.Step(3504); goto B3504 end;
  B3504:
    D.ReturnFrame();
    Exit;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3489); goto B3489 end else begin D.Step(3514); goto B3514 end;
  B3514:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+29)] := v4;
    begin D.Step(3522); goto B3522 end;
  B3522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3527;
    D.Invoke(D.Target(7),2);
    Exit;
  B3527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3532;
    D.Invoke(D.Target(7),1);
    Exit;
  B3532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3540;
    D.Enter(10,D.Frame^);
    Exit;
  B3540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(56);
    PC := 3548;
    D.Invoke(D.Target(7),13);
    Exit;
  B3548:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B3549, B3565, B3570, B3575, B3594, B3599, B3604;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3549: goto B3549;
      3565: goto B3565;
      3570: goto B3570;
      3575: goto B3575;
      3594: goto B3594;
      3599: goto B3599;
      3604: goto B3604;
    else D.Trap('invalid continuation') end;
  B3549:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(3565); goto B3565 end;
  B3565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3604); goto B3604 end else begin D.Step(3570); goto B3570 end;
  B3570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3604); goto B3604 end else begin D.Step(3575); goto B3575 end;
  B3575:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ForwardWords(v1,v3,21);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (20));
    v7 := LongInt(Int64(v6) - (2));
    D.Words[D.Check(Int64(v4)+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3594;
    D.Enter(23,D.Frame^);
    Exit;
  B3594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 3599;
    D.Invoke(D.Target(6),4);
    Exit;
  B3599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3565); goto B3565 end;
  B3604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3605, B3617, B3624, B3631, B3638, B3644, B3650, B3657, B3664, B3669, B3676, B3682;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3605: goto B3605;
      3617: goto B3617;
      3624: goto B3624;
      3631: goto B3631;
      3638: goto B3638;
      3644: goto B3644;
      3650: goto B3650;
      3657: goto B3657;
      3664: goto B3664;
      3669: goto B3669;
      3676: goto B3676;
      3682: goto B3682;
    else D.Trap('invalid continuation') end;
  B3605:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v4);
    PC := 3617;
    D.Invoke(D.Target(6),2);
    Exit;
  B3617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (12));
    D.ResultWord(v3);
    PC := 3624;
    D.Invoke(D.Target(9),7);
    Exit;
  B3624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (15));
    D.ResultWord(v3);
    PC := 3631;
    D.Invoke(D.Target(6),2);
    Exit;
  B3631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 3638;
    D.Invoke(D.Target(9),7);
    Exit;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(3644); goto B3644 end;
  B3644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3669); goto B3669 end else begin D.Step(3650); goto B3650 end;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(3664); goto B3664 end else begin D.Step(3657); goto B3657 end;
  B3657:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(3644); goto B3644 end;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3644); goto B3644 end;
  B3669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 3676;
    D.Invoke(D.Target(6),2);
    Exit;
  B3676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 3682;
    D.Invoke(D.Target(2),2);
    Exit;
  B3682:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3683, B3702, B3717, B3725, B3755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3683: goto B3683;
      3702: goto B3702;
      3717: goto B3717;
      3725: goto B3725;
      3755: goto B3755;
    else D.Trap('invalid continuation') end;
  B3683:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+14)] := 1;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+14)] := 0;
    begin D.Step(3702); goto B3702 end;
  B3702:
    D.Store(0);
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3717;
    D.Invoke(D.Target(6),11);
    Exit;
  B3717:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 159);
    if v2=0 then begin D.Step(3702); goto B3702 end else begin D.Step(3725); goto B3725 end;
  B3725:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+33)];
    v8 := LongInt(Int64(v5) * (v7));
    v9 := LongInt(Int64(v2) + (v8));
    D.Words[D.Check(Int64(v1)+31)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+32)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+33)];
    v17 := LongInt(Int64(v14) * (v16));
    v18 := LongInt(Int64(v11) + (v17));
    D.Words[D.Check(Int64(v10)+32)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v19);
    PC := 3755;
    D.Enter(2,D.Frame^);
    Exit;
  B3755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3756, B3769, B3784, B3792, B3833;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      3756: goto B3756;
      3769: goto B3769;
      3784: goto B3784;
      3792: goto B3792;
      3833: goto B3833;
    else D.Trap('invalid continuation') end;
  B3756:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    begin D.Step(3769); goto B3769 end;
  B3769:
    D.Store(0);
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3784;
    D.Invoke(D.Target(6),11);
    Exit;
  B3784:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 159);
    if v2=0 then begin D.Step(3769); goto B3769 end else begin D.Step(3792); goto B3792 end;
  B3792:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+33)];
    v8 := LongInt(Int64(v5) * (v7));
    v9 := LongInt(Int64(v2) + (v8));
    D.Words[D.Check(Int64(v1)+31)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+32)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+33)];
    v17 := LongInt(Int64(v14) * (v16));
    v18 := LongInt(Int64(v11) + (v17));
    D.Words[D.Check(Int64(v10)+32)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v20) - (20));
    v22 := LongInt(Int64(v21) - (2));
    D.Words[D.Check(Int64(v19)+13)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v23);
    D.ResultWord(v24);
    PC := 3833;
    D.Enter(23,D.Frame^);
    Exit;
  B3833:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+13)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3840, B3851, B3852, B3857, B3893, B3904, B3906, B3911, B3920, B3922, B3932;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3840: goto B3840;
      3851: goto B3851;
      3852: goto B3852;
      3857: goto B3857;
      3893: goto B3893;
      3904: goto B3904;
      3906: goto B3906;
      3911: goto B3911;
      3920: goto B3920;
      3922: goto B3922;
      3932: goto B3932;
    else D.Trap('invalid continuation') end;
  B3840:
    D.SaveValues();
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3852); goto B3852 end else begin D.Step(3851); goto B3851 end;
  B3851:
    D.ReturnFrame();
    Exit;
  B3852:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+25)];
    if v2=0 then begin D.Step(3932); goto B3932 end else begin D.Step(3857); goto B3857 end;
  B3857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (20));
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(Int64(v1)+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+26)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+27)];
    D.Words[D.Check(Int64(v8)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+28)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+29)];
    D.Words[D.Check(Int64(v14)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+22)];
    v19 := Ord(v18 <> 2147483520);
    if v19=0 then begin D.Step(3906); goto B3906 end else begin D.Step(3893); goto B3893 end;
  B3893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3904;
    D.Enter(19,D.Frame^);
    Exit;
  B3904:
    D.Release(1);
    begin D.Step(3906); goto B3906 end;
  B3906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3922); goto B3922 end else begin D.Step(3911); goto B3911 end;
  B3911:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3920;
    D.Enter(19,D.Frame^);
    Exit;
  B3920:
    D.Release(1);
    begin D.Step(3922); goto B3922 end;
  B3922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 3932;
    D.Invoke(D.Target(6),4);
    Exit;
  B3932:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+22)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3937, B3948, B3953, B3959, B3964, B3967, B3976, B3981, B4004, B4008;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3937: goto B3937;
      3948: goto B3948;
      3953: goto B3953;
      3959: goto B3959;
      3964: goto B3964;
      3967: goto B3967;
      3976: goto B3976;
      3981: goto B3981;
      4004: goto B4004;
      4008: goto B4008;
    else D.Trap('invalid continuation') end;
  B3937:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(3953); goto B3953 end else begin D.Step(3948); goto B3948 end;
  B3948:
    D.Words[D.Check(D.Frame^+7)] := 64;
    begin D.Step(3967); goto B3967 end;
  B3953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(3964); goto B3964 end else begin D.Step(3959); goto B3959 end;
  B3959:
    D.Words[D.Check(D.Frame^+7)] := 60;
    begin D.Step(3967); goto B3967 end;
  B3964:
    D.Words[D.Check(D.Frame^+7)] := 56;
    begin D.Step(3967); goto B3967 end;
  B3967:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3976;
    D.Invoke(D.Target(7),1);
    Exit;
  B3976:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 3981;
    D.Invoke(D.Target(7),2);
    Exit;
  B3981:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) * (5));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.ExternalWord(D.Target(7),5);
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) - (2));
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 4004;
    D.Invoke(D.Target(7),13);
    Exit;
  B4004:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4008;
    D.Invoke(D.Target(6),4);
    Exit;
  B4008:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4009, B4022, B4037, B4045, B4055, B4063, B4069, B4072, B4077, B4080, B4090, B4124, B4129, B4131, B4136, B4141, B4148, B4156, B4171, B4179, B4185, B4189, B4191, B4198, B4206, B4222, B4232, B4240, B4247, B4254, B4257, B4299, B4305, B4320, B4323, B4327, B4331, B4339, B4346, B4353, B4356, B4387, B4393, B4408, B4411, B4424, B4431, B4437, B4444, B4450, B4458, B4462, B4465, B4472;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      4009: goto B4009;
      4022: goto B4022;
      4037: goto B4037;
      4045: goto B4045;
      4055: goto B4055;
      4063: goto B4063;
      4069: goto B4069;
      4072: goto B4072;
      4077: goto B4077;
      4080: goto B4080;
      4090: goto B4090;
      4124: goto B4124;
      4129: goto B4129;
      4131: goto B4131;
      4136: goto B4136;
      4141: goto B4141;
      4148: goto B4148;
      4156: goto B4156;
      4171: goto B4171;
      4179: goto B4179;
      4185: goto B4185;
      4189: goto B4189;
      4191: goto B4191;
      4198: goto B4198;
      4206: goto B4206;
      4222: goto B4222;
      4232: goto B4232;
      4240: goto B4240;
      4247: goto B4247;
      4254: goto B4254;
      4257: goto B4257;
      4299: goto B4299;
      4305: goto B4305;
      4320: goto B4320;
      4323: goto B4323;
      4327: goto B4327;
      4331: goto B4331;
      4339: goto B4339;
      4346: goto B4346;
      4353: goto B4353;
      4356: goto B4356;
      4387: goto B4387;
      4393: goto B4393;
      4408: goto B4408;
      4411: goto B4411;
      4424: goto B4424;
      4431: goto B4431;
      4437: goto B4437;
      4444: goto B4444;
      4450: goto B4450;
      4458: goto B4458;
      4462: goto B4462;
      4465: goto B4465;
      4472: goto B4472;
    else D.Trap('invalid continuation') end;
  B4009:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4055); goto B4055 end else begin D.Step(4022); goto B4022 end;
  B4022:
    D.Store(3);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4037;
    D.Invoke(D.Target(6),11);
    Exit;
  B4037:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 149);
    if v2=0 then begin D.Step(4022); goto B4022 end else begin D.Step(4045); goto B4045 end;
  B4045:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(4055); goto B4055 end;
  B4055:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4063;
    D.Enter(12,D.Frame^);
    Exit;
  B4063:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4069;
    D.Enter(9,D.Frame^);
    Exit;
  B4069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4077); goto B4077 end else begin D.Step(4072); goto B4072 end;
  B4072:
    D.Words[D.Check(D.Frame^+10)] := 40;
    begin D.Step(4080); goto B4080 end;
  B4077:
    D.Words[D.Check(D.Frame^+10)] := 44;
    begin D.Step(4080); goto B4080 end;
  B4080:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(D.Frame^+14);
    v7 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4090;
    D.Enter(10,D.Frame^);
    Exit;
  B4090:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Check(D.Frame^+14);
    v6 := D.ExternalWord(D.Target(7),4);
    v7 := SarLongInt(v6,1 and 31);
    Dec(D.Words[D.Check(v5)],v7);
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := D.Check(D.Frame^+15);
    v13 := D.ExternalWord(D.Target(7),5);
    v14 := SarLongInt(v13,1 and 31);
    Dec(D.Words[D.Check(v12)],v14);
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+21)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    v19 := Ord(v16 = v18);
    if v19=0 then begin D.Step(4131); goto B4131 end else begin D.Step(4124); goto B4124 end;
  B4124:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 4129;
    D.Invoke(D.Target(7),2);
    Exit;
  B4129:
    begin D.Step(4136); goto B4136 end;
  B4131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 4136;
    D.Invoke(D.Target(7),2);
    Exit;
  B4136:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 4141;
    D.Invoke(D.Target(7),1);
    Exit;
  B4141:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4148;
    D.Invoke(D.Target(7),13);
    Exit;
  B4148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.ExternalWord(D.Target(7),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4156;
    D.Invoke(D.Target(6),3);
    Exit;
  B4156:
    D.Store(0);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+12);
    v4 := D.Check(D.Frame^+13);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4171;
    D.Invoke(D.Target(6),11);
    Exit;
  B4171:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 141);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4189); goto B4189 end end else begin D.Step(4179); goto B4179 end;
  B4179:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 151);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4189); goto B4189 end end else begin D.Step(4185); goto B4185 end;
  B4185:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(4189); goto B4189 end;
  B4189:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4156); goto B4156 end else begin D.Step(4191); goto B4191 end;
  B4191:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4198;
    D.Invoke(D.Target(7),13);
    Exit;
  B4198:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.ExternalWord(D.Target(7),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4206;
    D.Invoke(D.Target(6),3);
    Exit;
  B4206:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v9 = 141);
    if v10=0 then begin D.Step(4444); goto B4444 end else begin D.Step(4222); goto B4222 end;
  B4222:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) + (3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 4232;
    D.Enter(12,D.Frame^);
    Exit;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4240;
    D.Enter(9,D.Frame^);
    Exit;
  B4240:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4353); goto B4353 end else begin D.Step(4247); goto B4247 end;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4353); goto B4353 end else begin D.Step(4254); goto B4254 end;
  B4254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4305); goto B4305 end else begin D.Step(4257); goto B4257 end;
  B4257:
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Token(0,17);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+19)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+20)];
    v16 := D.Words[D.Check(D.Frame^-1)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(Int64(v17)+12)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+17)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v18);
    D.ResultWord(v20);
    PC := 4299;
    D.Invoke(D.Target(10),12);
    Exit;
  B4299:
    D.Release(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(4323); goto B4323 end;
  B4305:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Token(0,17);
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 4320;
    D.Invoke(D.Target(10),14);
    Exit;
  B4320:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(4323); goto B4323 end;
  B4323:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(4411); goto B4411 end else begin D.Step(4327); goto B4327 end;
  B4327:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(4411); goto B4411 end else begin D.Step(4331); goto B4331 end;
  B4331:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4346); goto B4346 end else begin D.Step(4339); goto B4339 end;
  B4339:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    begin D.Step(4411); goto B4411 end;
  B4346:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    begin D.Step(4411); goto B4411 end;
  B4353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4393); goto B4393 end else begin D.Step(4356); goto B4356 end;
  B4356:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Token(0,17);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+18)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+21)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+17)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 4387;
    D.Invoke(D.Target(10),11);
    Exit;
  B4387:
    D.Release(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(4411); goto B4411 end;
  B4393:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Token(0,17);
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+21)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 4408;
    D.Invoke(D.Target(10),13);
    Exit;
  B4408:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(4411); goto B4411 end;
  B4411:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+17)] := v6;
    begin D.Step(4424); goto B4424 end;
  B4424:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4069); goto B4069 end else begin D.Step(4431); goto B4431 end;
  B4431:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 4437;
    D.Invoke(D.Target(6),4);
    Exit;
  B4437:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    begin D.Step(4424); goto B4424 end;
  B4444:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 151);
    if v2=0 then begin D.Step(4465); goto B4465 end else begin D.Step(4450); goto B4450 end;
  B4450:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4458;
    D.Enter(26,D.Frame^);
    Exit;
  B4458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4462;
    D.Invoke(D.Target(6),4);
    Exit;
  B4462:
    begin D.Step(4069); goto B4069 end;
  B4465:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(4069); goto B4069 end else begin D.Step(4472); goto B4472 end;
  B4472:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4473, B4485, B4488, B4492, B4493, B4501, B4522, B4530, B4536, B4543, B4571, B4574, B4589, B4594, B4610, B4619, B4622, B4628, B4637, B4639;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4473: goto B4473;
      4485: goto B4485;
      4488: goto B4488;
      4492: goto B4492;
      4493: goto B4493;
      4501: goto B4501;
      4522: goto B4522;
      4530: goto B4530;
      4536: goto B4536;
      4543: goto B4543;
      4571: goto B4571;
      4574: goto B4574;
      4589: goto B4589;
      4594: goto B4594;
      4610: goto B4610;
      4619: goto B4619;
      4622: goto B4622;
      4628: goto B4628;
      4637: goto B4637;
      4639: goto B4639;
    else D.Trap('invalid continuation') end;
  B4473:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 4485;
    D.Invoke(D.Target(6),9);
    Exit;
  B4485:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4493); goto B4493 end else begin D.Step(4488); goto B4488 end;
  B4488:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4492;
    D.Invoke(D.Target(6),7);
    Exit;
  B4492:
    D.ReturnFrame();
    Exit;
  B4493:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4501;
    D.Enter(12,D.Frame^);
    Exit;
  B4501:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+21)];
    v10 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(1);
    D.ResultWord(v10);
    PC := 4522;
    D.Invoke(D.Target(10),15);
    Exit;
  B4522:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4536); goto B4536 end else begin D.Step(4530); goto B4530 end;
  B4530:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4536;
    D.Enter(27,D.Frame^);
    Exit;
  B4536:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4574); goto B4574 end else begin D.Step(4543); goto B4543 end;
  B4543:
    v1 := D.Reserve(3);
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (20));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v8 := D.Pool()+29;
    v9 := -(1);
    D.ResultWord(4);
    D.ResultWord(v8);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 4571;
    D.Invoke(D.Target(8),3);
    Exit;
  B4571:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B4574:
    D.Store(3);
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+4);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4589;
    D.Invoke(D.Target(6),11);
    Exit;
  B4589:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(4574); goto B4574 end else begin D.Step(4594); goto B4594 end;
  B4594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := Ord(v9 = 149);
    if v10=0 then begin D.Step(4622); goto B4622 end else begin D.Step(4610); goto B4610 end;
  B4610:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 4619;
    D.Enter(29,D.Frame^);
    Exit;
  B4619:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4622:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(4639); goto B4639 end else begin D.Step(4628); goto B4628 end;
  B4628:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 4637;
    D.Enter(29,D.Frame^);
    Exit;
  B4637:
    D.Release(1);
    begin D.Step(4639); goto B4639 end;
  B4639:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4640, B4653, B4667, B4682, B4688, B4695, B4696, B4704, B4711, B4730, B4734, B4736, B4754, B4761, B4773, B4785, B4790, B4795, B4819, B4823, B4833, B4848, B4854, B4861, B4881, B4891, B4892, B4899, B4919, B4929, B4941, B4953, B4959, B4963, B4965, B4985, B4995, B4996, B5018, B5028, B5032, B5047, B5056, B5061, B5063, B5073, B5095, B5115, B5122, B5126, B5146, B5151, B5155, B5157, B5162, B5169, B5174, B5176, B5180;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4640: goto B4640;
      4653: goto B4653;
      4667: goto B4667;
      4682: goto B4682;
      4688: goto B4688;
      4695: goto B4695;
      4696: goto B4696;
      4704: goto B4704;
      4711: goto B4711;
      4730: goto B4730;
      4734: goto B4734;
      4736: goto B4736;
      4754: goto B4754;
      4761: goto B4761;
      4773: goto B4773;
      4785: goto B4785;
      4790: goto B4790;
      4795: goto B4795;
      4819: goto B4819;
      4823: goto B4823;
      4833: goto B4833;
      4848: goto B4848;
      4854: goto B4854;
      4861: goto B4861;
      4881: goto B4881;
      4891: goto B4891;
      4892: goto B4892;
      4899: goto B4899;
      4919: goto B4919;
      4929: goto B4929;
      4941: goto B4941;
      4953: goto B4953;
      4959: goto B4959;
      4963: goto B4963;
      4965: goto B4965;
      4985: goto B4985;
      4995: goto B4995;
      4996: goto B4996;
      5018: goto B5018;
      5028: goto B5028;
      5032: goto B5032;
      5047: goto B5047;
      5056: goto B5056;
      5061: goto B5061;
      5063: goto B5063;
      5073: goto B5073;
      5095: goto B5095;
      5115: goto B5115;
      5122: goto B5122;
      5126: goto B5126;
      5146: goto B5146;
      5151: goto B5151;
      5155: goto B5155;
      5157: goto B5157;
      5162: goto B5162;
      5169: goto B5169;
      5174: goto B5174;
      5176: goto B5176;
      5180: goto B5180;
    else D.Trap('invalid continuation') end;
  B4640:
    D.SaveValues();
    D.Reserve(13);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+19)] := v1;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    D.Words[D.Check(D.Frame^+21)] := 2147483520;
    begin D.Step(4653); goto B4653 end;
  B4653:
    v1 := D.ExternalWord(D.Target(6),5);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(6),6);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 20;
    D.Words[D.Check(D.Frame^+11)] := 20;
    begin D.Step(4667); goto B4667 end;
  B4667:
    D.Store(1);
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4682;
    D.Invoke(D.Target(6),11);
    Exit;
  B4682:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(4667); goto B4667 end else begin D.Step(4688); goto B4688 end;
  B4688:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(4696); goto B4696 end else begin D.Step(4695); goto B4695 end;
  B4695:
    D.ReturnFrame();
    Exit;
  B4696:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 141);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4736); goto B4736 end else begin D.Step(4704); goto B4704 end;
  B4704:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 151);
    if v2=0 then begin D.Step(4653); goto B4653 end else begin D.Step(4711); goto B4711 end;
  B4711:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+14)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+14)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    v13 := LongInt(Int64(v10) - (v12));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 4730;
    D.Enter(26,D.Frame^);
    Exit;
  B4730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4734;
    D.Invoke(D.Target(6),4);
    Exit;
  B4734:
    begin D.Step(4653); goto B4653 end;
  B4736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (20));
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(Int64(v1)+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4754;
    D.Enter(13,D.Frame^);
    Exit;
  B4754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4761;
    D.Enter(9,D.Frame^);
    Exit;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(D.Frame^+8);
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4773;
    D.Enter(11,D.Frame^);
    Exit;
  B4773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(D.Frame^+14);
    v7 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4785;
    D.Enter(10,D.Frame^);
    Exit;
  B4785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 4790;
    D.Invoke(D.Target(7),2);
    Exit;
  B4790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 4795;
    D.Invoke(D.Target(7),1);
    Exit;
  B4795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.ExternalWord(D.Target(7),4);
    v6 := SarLongInt(v5,1 and 31);
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.ExternalWord(D.Target(7),5);
    v10 := SarLongInt(v9,1 and 31);
    v11 := LongInt(Int64(v8) - (v10));
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(40);
    PC := 4819;
    D.Invoke(D.Target(7),13);
    Exit;
  B4819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4823;
    D.Invoke(D.Target(6),4);
    Exit;
  B4823:
    v1 := D.ExternalAddress(D.Target(6),5);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.ExternalAddress(D.Target(6),6);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(4833); goto B4833 end;
  B4833:
    D.Store(2);
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4848;
    D.Invoke(D.Target(6),11);
    Exit;
  B4848:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(4833); goto B4833 end else begin D.Step(4854); goto B4854 end;
  B4854:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(4892); goto B4892 end else begin D.Step(4861); goto B4861 end;
  B4861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.ExternalWord(D.Target(7),5);
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(40);
    PC := 4881;
    D.Invoke(D.Target(7),13);
    Exit;
  B4881:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 4891;
    D.Invoke(D.Target(6),4);
    Exit;
  B4891:
    D.ReturnFrame();
    Exit;
  B4892:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(4833); goto B4833 end else begin D.Step(4899); goto B4899 end;
  B4899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := LongInt(Int64(v10) + (2));
    v12 := D.Words[D.Check(D.Frame^+19)];
    v13 := LongInt(Int64(v12) + (3));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 4919;
    D.Enter(13,D.Frame^);
    Exit;
  B4919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4929;
    D.Enter(9,D.Frame^);
    Exit;
  B4929:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Check(D.Frame^+12);
    v7 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4941;
    D.Enter(11,D.Frame^);
    Exit;
  B4941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Check(D.Frame^+16);
    v7 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4953;
    D.Enter(10,D.Frame^);
    Exit;
  B4953:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 <= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4963); goto B4963 end end else begin D.Step(4959); goto B4959 end;
  B4959:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(4963); goto B4963 end;
  B4963:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4996); goto B4996 end else begin D.Step(4965); goto B4965 end;
  B4965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.ExternalWord(D.Target(7),5);
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(40);
    PC := 4985;
    D.Invoke(D.Target(7),13);
    Exit;
  B4985:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 4995;
    D.Invoke(D.Target(6),4);
    Exit;
  B4995:
    D.ReturnFrame();
    Exit;
  B4996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.ExternalWord(D.Target(7),5);
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(40);
    PC := 5018;
    D.Invoke(D.Target(7),13);
    Exit;
  B5018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5028;
    D.Invoke(D.Target(7),10);
    Exit;
  B5028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5032;
    D.Invoke(D.Target(6),4);
    Exit;
  B5032:
    D.Store(3);
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Check(D.Frame^+12);
    v4 := D.Check(D.Frame^+13);
    v5 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5047;
    D.Invoke(D.Target(6),11);
    Exit;
  B5047:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 150);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5061); goto B5061 end end else begin D.Step(5056); goto B5056 end;
  B5056:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 141);
    D.ResultWord(v2);
    begin D.Step(5061); goto B5061 end;
  B5061:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5032); goto B5032 end else begin D.Step(5063); goto B5063 end;
  B5063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5073;
    D.Invoke(D.Target(7),10);
    Exit;
  B5073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.ExternalWord(D.Target(7),5);
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(40);
    PC := 5095;
    D.Invoke(D.Target(7),13);
    Exit;
  B5095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.ExternalWord(D.Target(7),5);
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(40);
    PC := 5115;
    D.Invoke(D.Target(7),13);
    Exit;
  B5115:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(5176); goto B5176 end else begin D.Step(5122); goto B5122 end;
  B5122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5157); goto B5157 end else begin D.Step(5126); goto B5126 end;
  B5126:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Check(D.Frame^+20);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 5146;
    D.Invoke(D.Target(11),1);
    Exit;
  B5146:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 5151;
    D.Enter(1,D.Frame^);
    Exit;
  B5151:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5155;
    D.Invoke(D.Target(6),4);
    Exit;
  B5155:
    begin D.Step(5180); goto B5180 end;
  B5157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5180); goto B5180 end else begin D.Step(5162); goto B5162 end;
  B5162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5169;
    D.Invoke(D.Target(11),2);
    Exit;
  B5169:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5174;
    D.Enter(22,D.Frame^);
    Exit;
  B5174:
    begin D.Step(5180); goto B5180 end;
  B5176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5180;
    D.Invoke(D.Target(6),4);
    Exit;
  B5180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+13)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B5187, B5234, B5243, B5246, B5247, B5253, B5254, B5260, B5261, B5263, B5264, B5266, B5267, B5271;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      5187: goto B5187;
      5234: goto B5234;
      5243: goto B5243;
      5246: goto B5246;
      5247: goto B5247;
      5253: goto B5253;
      5254: goto B5254;
      5260: goto B5260;
      5261: goto B5261;
      5263: goto B5263;
      5264: goto B5264;
      5266: goto B5266;
      5267: goto B5267;
      5271: goto B5271;
    else D.Trap('invalid continuation') end;
  B5187:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+55;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.ExternalWord(D.Target(7),4);
    v11 := LongInt(Int64(v10) + (2));
    v12 := LongInt(Int64(8) * (v11));
    v13 := LongInt(Int64(v9) - (v12));
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.ExternalWord(D.Target(7),3);
    v20 := LongInt(Int64(5) * (v19));
    v21 := LongInt(Int64(v18) - (v20));
    v22 := LongInt(Int64(v21) - (8));
    v23 := D.Pool()+33;
    v24 := -(1);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(85);
    D.ResultWord(2147483520);
    D.ResultWord(v24);
    PC := 5234;
    D.Invoke(D.Target(8),5);
    Exit;
  B5234:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5267); goto B5267 end else begin D.Step(5243); goto B5243 end;
  B5243:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5246:
    D.ReturnFrame();
    Exit;
  B5247:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5253;
    D.Enter(31,D.Frame^);
    Exit;
  B5253:
    D.ReturnFrame();
    Exit;
  B5254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5260;
    D.Enter(31,D.Frame^);
    Exit;
  B5260:
    D.ReturnFrame();
    Exit;
  B5261:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5263;
    D.Enter(5,D.Frame^);
    Exit;
  B5263:
    D.ReturnFrame();
    Exit;
  B5264:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5266;
    D.Enter(8,D.Frame^);
    Exit;
  B5266:
    D.ReturnFrame();
    Exit;
  B5267:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5271:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B5272;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      5272: goto B5272;
    else D.Trap('invalid continuation') end;
  B5272:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+33)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+31)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := SarLongInt(v11,1 and 31);
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(Int64(v5)+31)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+32)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v15,v16,kdDiv);
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Int64(v17) * (v18));
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := SarLongInt(v20,1 and 31);
    v22 := LongInt(Int64(v19) - (v21));
    D.Words[D.Check(Int64(v14)+32)] := v22;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5309, B5332, B5347, B5352, B5356, B5358, B5362, B5363, B5369, B5383, B5386, B5392, B5395, B5402, B5417, B5421;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      5309: goto B5309;
      5332: goto B5332;
      5347: goto B5347;
      5352: goto B5352;
      5356: goto B5356;
      5358: goto B5358;
      5362: goto B5362;
      5363: goto B5363;
      5369: goto B5369;
      5383: goto B5383;
      5386: goto B5386;
      5392: goto B5392;
      5395: goto B5395;
      5402: goto B5402;
      5417: goto B5417;
      5421: goto B5421;
    else D.Trap('invalid continuation') end;
  B5309:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(78);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    D.Words[D.Check(D.Frame^+8)] := v14;
    begin D.Step(5332); goto B5332 end;
  B5332:
    D.Store(2);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5347;
    D.Invoke(D.Target(6),11);
    Exit;
  B5347:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5332); goto B5332 end else begin D.Step(5352); goto B5352 end;
  B5352:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 5356;
    D.Invoke(D.Target(5),1);
    Exit;
  B5356:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5358); goto B5358 end;
  B5358:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 5362;
    D.Enter(24,D.Frame^);
    Exit;
  B5362:
    D.ReturnFrame();
    Exit;
  B5363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 5369;
    D.Invoke(D.Target(6),2);
    Exit;
  B5369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    v3 := SarLongInt(v2,5 and 31);
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 < 23);
    if v6=0 then begin D.Step(5386); goto B5386 end else begin D.Step(5383); goto B5383 end;
  B5383:
    D.Words[D.Check(D.Frame^+6)] := 23;
    begin D.Step(5386); goto B5386 end;
  B5386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 192);
    if v2=0 then begin D.Step(5395); goto B5395 end else begin D.Step(5392); goto B5392 end;
  B5392:
    D.Words[D.Check(D.Frame^+5)] := 192;
    begin D.Step(5395); goto B5395 end;
  B5395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5402;
    D.Invoke(D.Target(6),1);
    Exit;
  B5402:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 5417;
    D.Enter(34,D.Frame^);
    Exit;
  B5417:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 5421;
    D.Invoke(D.Target(5),2);
    Exit;
  B5421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B5422, B5456, B5462, B5467, B5471, B5473, B5474, B5479, B5481, B5516, B5519, B5529, B5535, B5541, B5545, B5547, B5559, B5565, B5594, B5599, B5608, B5612, B5615, B5618, B5623, B5628, B5633, B5636, B5639, B5653, B5669, B5677, B5683, B5686, B5692, B5695, B5698, B5712, B5728, B5737, B5750, B5757, B5762, B5786, B5790, B5792, B5800, B5808, B5813, B5837, B5841, B5843, B5849, B5884, B5886, B5889, B5892, B5906, B5922, B5930, B5943, B5950, B5955, B5979, B5983, B5985, B5993, B6001, B6006, B6030, B6034, B6036, B6042, B6077, B6079, B6081, B6084, B6098, B6110, B6122, B6137, B6142, B6146, B6170, B6179, B6183, B6185, B6188, B6200, B6208, B6211, B6213, B6219, B6223, B6225, B6231;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      5422: goto B5422;
      5456: goto B5456;
      5462: goto B5462;
      5467: goto B5467;
      5471: goto B5471;
      5473: goto B5473;
      5474: goto B5474;
      5479: goto B5479;
      5481: goto B5481;
      5516: goto B5516;
      5519: goto B5519;
      5529: goto B5529;
      5535: goto B5535;
      5541: goto B5541;
      5545: goto B5545;
      5547: goto B5547;
      5559: goto B5559;
      5565: goto B5565;
      5594: goto B5594;
      5599: goto B5599;
      5608: goto B5608;
      5612: goto B5612;
      5615: goto B5615;
      5618: goto B5618;
      5623: goto B5623;
      5628: goto B5628;
      5633: goto B5633;
      5636: goto B5636;
      5639: goto B5639;
      5653: goto B5653;
      5669: goto B5669;
      5677: goto B5677;
      5683: goto B5683;
      5686: goto B5686;
      5692: goto B5692;
      5695: goto B5695;
      5698: goto B5698;
      5712: goto B5712;
      5728: goto B5728;
      5737: goto B5737;
      5750: goto B5750;
      5757: goto B5757;
      5762: goto B5762;
      5786: goto B5786;
      5790: goto B5790;
      5792: goto B5792;
      5800: goto B5800;
      5808: goto B5808;
      5813: goto B5813;
      5837: goto B5837;
      5841: goto B5841;
      5843: goto B5843;
      5849: goto B5849;
      5884: goto B5884;
      5886: goto B5886;
      5889: goto B5889;
      5892: goto B5892;
      5906: goto B5906;
      5922: goto B5922;
      5930: goto B5930;
      5943: goto B5943;
      5950: goto B5950;
      5955: goto B5955;
      5979: goto B5979;
      5983: goto B5983;
      5985: goto B5985;
      5993: goto B5993;
      6001: goto B6001;
      6006: goto B6006;
      6030: goto B6030;
      6034: goto B6034;
      6036: goto B6036;
      6042: goto B6042;
      6077: goto B6077;
      6079: goto B6079;
      6081: goto B6081;
      6084: goto B6084;
      6098: goto B6098;
      6110: goto B6110;
      6122: goto B6122;
      6137: goto B6137;
      6142: goto B6142;
      6146: goto B6146;
      6170: goto B6170;
      6179: goto B6179;
      6183: goto B6183;
      6185: goto B6185;
      6188: goto B6188;
      6200: goto B6200;
      6208: goto B6208;
      6211: goto B6211;
      6213: goto B6213;
      6219: goto B6219;
      6223: goto B6223;
      6225: goto B6225;
      6231: goto B6231;
    else D.Trap('invalid continuation') end;
  B5422:
    D.SaveValues();
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(78);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := LongInt(Int64(v9) - (v11));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := Ord(v13 < 0);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(5471); goto B5471 end end else begin D.Step(5456); goto B5456 end;
  B5456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5471); goto B5471 end end else begin D.Step(5462); goto B5462 end;
  B5462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5471); goto B5471 end end else begin D.Step(5467); goto B5467 end;
  B5467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(5471); goto B5471 end;
  B5471:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5474); goto B5474 end else begin D.Step(5473); goto B5473 end;
  B5473:
    D.ReturnFrame();
    Exit;
  B5474:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 5479;
    D.Invoke(D.Target(5),1);
    Exit;
  B5479:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5519); goto B5519 end else begin D.Step(5481); goto B5481 end;
  B5481:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := -(1);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v5 := D.Pool()+60;
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := LongInt(Int64(v7) + (14));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 5516;
    D.Invoke(D.Target(8),3);
    Exit;
  B5516:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B5519:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (20));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin PC := 6237; Exit end else begin D.Step(5529); goto B5529 end;
  B5529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5545); goto B5545 end end else begin D.Step(5535); goto B5535 end;
  B5535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 151);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5545); goto B5545 end end else begin D.Step(5541); goto B5541 end;
  B5541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(5545); goto B5545 end;
  B5545:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(5565); goto B5565 end end else begin D.Step(5547); goto B5547 end;
  B5547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.ExternalWord(D.Target(7),5);
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (2));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.ResultWord(0); begin D.Step(5565); goto B5565 end end else begin D.Step(5559); goto B5559 end;
  B5559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (3));
    v5 := Ord(v1 <= v4);
    D.ResultWord(v5);
    begin D.Step(5565); goto B5565 end;
  B5565:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) * (5));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) - (3));
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := D.ExternalWord(D.Target(7),2);
    v10 := LongInt(Int64(v9) + (2));
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    v12 := LongInt(Int64(v8) - (v11));
    v13 := LongInt(Int64(v12) - (3));
    D.Words[D.Check(D.Frame^+14)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    if v14=0 then begin D.Step(5615); goto B5615 end else begin D.Step(5594); goto B5594 end;
  B5594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(5615); goto B5615 end else begin D.Step(5599); goto B5599 end;
  B5599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := LongInt(Int64(1) + (v2));
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(5615); goto B5615 end else begin D.Step(5608); goto B5608 end;
  B5608:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 5612;
    D.Enter(24,D.Frame^);
    Exit;
  B5612:
    begin PC := 6277; Exit end;
  B5615:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(5636); goto B5636 end else begin D.Step(5618); goto B5618 end;
  B5618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(5636); goto B5636 end else begin D.Step(5623); goto B5623 end;
  B5623:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5636); goto B5636 end else begin D.Step(5628); goto B5628 end;
  B5628:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5633;
    D.Enter(32,D.Frame^);
    Exit;
  B5633:
    begin PC := 6277; Exit end;
  B5636:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(5695); goto B5695 end else begin D.Step(5639); goto B5639 end;
  B5639:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) * (5));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := Ord(v1 >= v7);
    if v8=0 then begin D.Step(5695); goto B5695 end else begin D.Step(5653); goto B5653 end;
  B5653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) - (3));
    v9 := Ord(v1 <= v8);
    if v9=0 then begin D.Step(5695); goto B5695 end else begin D.Step(5669); goto B5669 end;
  B5669:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(5686); goto B5686 end else begin D.Step(5677); goto B5677 end;
  B5677:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5683;
    D.Enter(28,D.Frame^);
    Exit;
  B5683:
    begin PC := 6277; Exit end;
  B5686:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5692;
    D.Enter(28,D.Frame^);
    Exit;
  B5692:
    begin PC := 6277; Exit end;
  B5695:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(5889); goto B5889 end else begin D.Step(5698); goto B5698 end;
  B5698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := Ord(v1 >= v7);
    if v8=0 then begin D.Step(5889); goto B5889 end else begin D.Step(5712); goto B5712 end;
  B5712:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) * (3));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) - (3));
    v9 := Ord(v1 <= v8);
    if v9=0 then begin D.Step(5889); goto B5889 end else begin D.Step(5728); goto B5728 end;
  B5728:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := Ord(v2 < 48);
    if v3=0 then begin PC := 6277; Exit end else begin D.Step(5737); goto B5737 end;
  B5737:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+14)] := 1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+14)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+33)];
    v5 := Ord(v4 < 3);
    if v5=0 then begin D.Step(5792); goto B5792 end else begin D.Step(5750); goto B5750 end;
  B5750:
    D.Words[D.Check(D.Frame^+13)] := 3;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5757;
    D.Invoke(D.Target(7),1);
    Exit;
  B5757:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 5762;
    D.Invoke(D.Target(7),2);
    Exit;
  B5762:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.ExternalWord(D.Target(7),5);
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) - (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(52);
    PC := 5786;
    D.Invoke(D.Target(7),13);
    Exit;
  B5786:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5790;
    D.Invoke(D.Target(6),4);
    Exit;
  B5790:
    begin D.Step(5849); goto B5849 end;
  B5792:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := Ord(v2 >= 24);
    if v3=0 then begin D.Step(5843); goto B5843 end else begin D.Step(5800); goto B5800 end;
  B5800:
    D.Words[D.Check(D.Frame^+13)] := 48;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5808;
    D.Invoke(D.Target(7),1);
    Exit;
  B5808:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 5813;
    D.Invoke(D.Target(7),2);
    Exit;
  B5813:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.ExternalWord(D.Target(7),5);
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) - (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(56);
    PC := 5837;
    D.Invoke(D.Target(7),13);
    Exit;
  B5837:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5841;
    D.Invoke(D.Target(6),4);
    Exit;
  B5841:
    begin D.Step(5849); goto B5849 end;
  B5843:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(5849); goto B5849 end;
  B5849:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+31);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+33)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v4) * (v8));
    v10 := SarLongInt(v9,1 and 31);
    Inc(D.Words[D.Check(v2)],v10);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Check(Int64(v11)+32);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) - (20));
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(Int64(v16)+33)];
    v18 := D.Words[D.Check(D.Frame^+13)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := LongInt(Int64(v15) * (v19));
    v21 := SarLongInt(v20,1 and 31);
    Inc(D.Words[D.Check(v12)],v21);
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 5884;
    D.Enter(33,D.Frame^);
    Exit;
  B5884:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5886;
    D.Enter(2,D.Frame^);
    Exit;
  B5886:
    begin PC := 6277; Exit end;
  B5889:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(6081); goto B6081 end else begin D.Step(5892); goto B5892 end;
  B5892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) * (3));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := Ord(v1 >= v7);
    if v8=0 then begin D.Step(6081); goto B6081 end else begin D.Step(5906); goto B5906 end;
  B5906:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) - (3));
    v9 := Ord(v1 <= v8);
    if v9=0 then begin D.Step(6081); goto B6081 end else begin D.Step(5922); goto B5922 end;
  B5922:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin PC := 6277; Exit end else begin D.Step(5930); goto B5930 end;
  B5930:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+14)] := 1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+14)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+33)];
    v5 := Ord(v4 <= 3);
    if v5=0 then begin D.Step(5985); goto B5985 end else begin D.Step(5943); goto B5943 end;
  B5943:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5950;
    D.Invoke(D.Target(7),1);
    Exit;
  B5950:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 5955;
    D.Invoke(D.Target(7),2);
    Exit;
  B5955:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.ExternalWord(D.Target(7),5);
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) - (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(56);
    PC := 5979;
    D.Invoke(D.Target(7),13);
    Exit;
  B5979:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5983;
    D.Invoke(D.Target(6),4);
    Exit;
  B5983:
    begin D.Step(6042); goto B6042 end;
  B5985:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := Ord(v2 >= 48);
    if v3=0 then begin D.Step(6036); goto B6036 end else begin D.Step(5993); goto B5993 end;
  B5993:
    D.Words[D.Check(D.Frame^+13)] := 24;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6001;
    D.Invoke(D.Target(7),1);
    Exit;
  B6001:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 6006;
    D.Invoke(D.Target(7),2);
    Exit;
  B6006:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.ExternalWord(D.Target(7),5);
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) - (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(48);
    PC := 6030;
    D.Invoke(D.Target(7),13);
    Exit;
  B6030:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6034;
    D.Invoke(D.Target(6),4);
    Exit;
  B6034:
    begin D.Step(6042); goto B6042 end;
  B6036:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(6042); goto B6042 end;
  B6042:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+31);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+33)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v4) * (v8));
    v10 := SarLongInt(v9,1 and 31);
    Inc(D.Words[D.Check(v2)],v10);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Check(Int64(v11)+32);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) - (20));
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(Int64(v16)+33)];
    v18 := D.Words[D.Check(D.Frame^+13)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := LongInt(Int64(v15) * (v19));
    v21 := SarLongInt(v20,1 and 31);
    Inc(D.Words[D.Check(v12)],v21);
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 6077;
    D.Enter(33,D.Frame^);
    Exit;
  B6077:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 6079;
    D.Enter(2,D.Frame^);
    Exit;
  B6079:
    begin PC := 6277; Exit end;
  B6081:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(6185); goto B6185 end else begin D.Step(6084); goto B6084 end;
  B6084:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := Ord(v1 >= v7);
    if v8=0 then begin D.Step(6185); goto B6185 end else begin D.Step(6098); goto B6098 end;
  B6098:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (5));
    v7 := Ord(v1 <= v6);
    if v7=0 then begin D.Step(6185); goto B6185 end else begin D.Step(6110); goto B6110 end;
  B6110:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(6122); goto B6122 end;
  B6122:
    D.Store(1);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6137;
    D.Invoke(D.Target(6),11);
    Exit;
  B6137:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6122); goto B6122 end else begin D.Step(6142); goto B6142 end;
  B6142:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6146;
    D.Invoke(D.Target(6),6);
    Exit;
  B6146:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v2)+16);
    v4 := SarLongInt(v3,5 and 31);
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    D.Words[D.Check(Int64(v1)+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.ExternalWord(D.Target(6),3);
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := Ord(v12 > v14);
    if v15=0 then begin D.Step(6179); goto B6179 end else begin D.Step(6170); goto B6170 end;
  B6170:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(6),3);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+8)] := v6;
    begin D.Step(6179); goto B6179 end;
  B6179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6183;
    D.Invoke(D.Target(6),5);
    Exit;
  B6183:
    begin PC := 6277; Exit end;
  B6185:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(6213); goto B6213 end else begin D.Step(6188); goto B6188 end;
  B6188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (2));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(6213); goto B6213 end else begin D.Step(6200); goto B6200 end;
  B6200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (3));
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(6213); goto B6213 end else begin D.Step(6208); goto B6208 end;
  B6208:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6211;
    D.Enter(35,D.Frame^);
    Exit;
  B6211:
    begin PC := 6277; Exit end;
  B6213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(6225); goto B6225 end else begin D.Step(6219); goto B6219 end;
  B6219:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6223;
    D.Invoke(D.Target(6),7);
    Exit;
  B6223:
    begin PC := 6277; Exit end;
  B6225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin PC := 6277; Exit end else begin D.Step(6231); goto B6231 end;
  B6231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6235;
    D.Invoke(D.Target(6),8);
    Exit;
  end;
  procedure Routine36_1;
  label B6235, B6237, B6243, B6250, B6252, B6258, B6265, B6267, B6273, B6277, B6282;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6235: goto B6235;
      6237: goto B6237;
      6243: goto B6243;
      6250: goto B6250;
      6252: goto B6252;
      6258: goto B6258;
      6265: goto B6265;
      6267: goto B6267;
      6273: goto B6273;
      6277: goto B6277;
      6282: goto B6282;
    else D.Trap('invalid continuation') end;
  B6235:
    begin D.Step(6277); goto B6277 end;
  B6237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(6252); goto B6252 end else begin D.Step(6243); goto B6243 end;
  B6243:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6250;
    D.Enter(30,D.Frame^);
    Exit;
  B6250:
    begin D.Step(6277); goto B6277 end;
  B6252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 151);
    if v2=0 then begin D.Step(6267); goto B6267 end else begin D.Step(6258); goto B6258 end;
  B6258:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6265;
    D.Enter(25,D.Frame^);
    Exit;
  B6265:
    begin D.Step(6277); goto B6277 end;
  B6267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(6277); goto B6277 end else begin D.Step(6273); goto B6273 end;
  B6273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6277;
    D.Invoke(D.Target(6),8);
    Exit;
  B6277:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 6282;
    D.Invoke(D.Target(5),2);
    Exit;
  B6282:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B6283, B6296, B6305, B6323, B6328, B6348, B6353, B6370, B6386, B6403, B6420, B6437, B6453, B6467, B6497, B6511, B6516, B6521, B6531, B6545, B6559, B6591, B6594;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6283: goto B6283;
      6296: goto B6296;
      6305: goto B6305;
      6323: goto B6323;
      6328: goto B6328;
      6348: goto B6348;
      6353: goto B6353;
      6370: goto B6370;
      6386: goto B6386;
      6403: goto B6403;
      6420: goto B6420;
      6437: goto B6437;
      6453: goto B6453;
      6467: goto B6467;
      6497: goto B6497;
      6511: goto B6511;
      6516: goto B6516;
      6521: goto B6521;
      6531: goto B6531;
      6545: goto B6545;
      6559: goto B6559;
      6591: goto B6591;
      6594: goto B6594;
    else D.Trap('invalid continuation') end;
  B6283:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+30)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 6296;
    D.Invoke(D.Target(7),1);
    Exit;
  B6296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6305;
    D.Invoke(D.Target(7),2);
    Exit;
  B6305:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (20));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 6323;
    D.Invoke(D.Target(7),10);
    Exit;
  B6323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 6328;
    D.Invoke(D.Target(7),2);
    Exit;
  B6328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (20));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 6348;
    D.Invoke(D.Target(7),11);
    Exit;
  B6348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 6353;
    D.Invoke(D.Target(7),2);
    Exit;
  B6353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (20));
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 6370;
    D.Invoke(D.Target(7),10);
    Exit;
  B6370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(7),5);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(v7);
    D.ResultWord(8);
    PC := 6386;
    D.Invoke(D.Target(7),13);
    Exit;
  B6386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) * (5));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(60);
    PC := 6403;
    D.Invoke(D.Target(7),13);
    Exit;
  B6403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(48);
    PC := 6420;
    D.Invoke(D.Target(7),13);
    Exit;
  B6420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(52);
    PC := 6437;
    D.Invoke(D.Target(7),13);
    Exit;
  B6437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 6453;
    D.Invoke(D.Target(7),13);
    Exit;
  B6453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 6467;
    D.Invoke(D.Target(7),13);
    Exit;
  B6467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) * (5));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := LongInt(Int64(v6) - (3));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.ExternalWord(D.Target(7),2);
    v9 := LongInt(Int64(v8) + (2));
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := LongInt(Int64(v11) - (3));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(1);
    PC := 6497;
    D.Invoke(D.Target(7),2);
    Exit;
  B6497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(7),5);
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 6511;
    D.Invoke(D.Target(7),10);
    Exit;
  B6511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 6516;
    D.Invoke(D.Target(7),2);
    Exit;
  B6516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 6521;
    D.Invoke(D.Target(7),1);
    Exit;
  B6521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6531;
    D.Invoke(D.Target(7),6);
    Exit;
  B6531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(7),5);
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 6545;
    D.Invoke(D.Target(7),6);
    Exit;
  B6545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 6559;
    D.Invoke(D.Target(7),17);
    Exit;
  B6559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(Int64(v2)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+12)] := 1;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (2));
    D.Words[D.Check(Int64(v6)+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+19)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Token(0,36);
    D.Words[D.Check(Int64(v11)+18)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    PC := 6591;
    D.Invoke(D.Target(6),5);
    Exit;
  B6591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 6594;
    D.Enter(2,D.Frame^);
    Exit;
  B6594:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B6595, B6613, B6617, B6619, B6623, B6627, B6713, B6716, B6722, B6725, B6730, B6735, B6774, B6782, B6798;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      6595: goto B6595;
      6613: goto B6613;
      6617: goto B6617;
      6619: goto B6619;
      6623: goto B6623;
      6627: goto B6627;
      6713: goto B6713;
      6716: goto B6716;
      6722: goto B6722;
      6725: goto B6725;
      6730: goto B6730;
      6735: goto B6735;
      6774: goto B6774;
      6782: goto B6782;
      6798: goto B6798;
    else D.Trap('invalid continuation') end;
  B6595:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(78);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(34);
    PC := 6613;
    D.Invoke(D.Target(2),1);
    Exit;
  B6613:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 6617;
    D.Invoke(D.Target(5),1);
    Exit;
  B6617:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6627); goto B6627 end else begin D.Step(6619); goto B6619 end;
  B6619:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 6623;
    D.Enter(24,D.Frame^);
    Exit;
  B6623:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 6627;
    D.Invoke(D.Target(5),4);
    Exit;
  B6627:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+22)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+3)] := 1;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+4)] := 1;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+7)] := 1;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+8)] := 1;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+10)] := 0;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+11)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v12)+12)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v13)+14)] := 1;
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+13)] := 48;
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v15)+15)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v16)+16)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v17)+17)] := 0;
    v18 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v18)+18)] := 40;
    v19 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v19)+19)] := 80;
    v20 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v20)+20)] := 30;
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    D.Words[D.Check(Int64(v21)+0)] := v23;
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v24)+1)] := v25;
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v26)+1)] := v27;
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := Ord(v28 < 23);
    if v29=0 then begin D.Step(6716); goto B6716 end else begin D.Step(6713); goto B6713 end;
  B6713:
    D.Words[D.Check(D.Frame^+4)] := 23;
    begin D.Step(6716); goto B6716 end;
  B6716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 192);
    if v2=0 then begin D.Step(6725); goto B6725 end else begin D.Step(6722); goto B6722 end;
  B6722:
    D.Words[D.Check(D.Frame^+5)] := 192;
    begin D.Step(6725); goto B6725 end;
  B6725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6730;
    D.Invoke(D.Target(6),1);
    Exit;
  B6730:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    PC := 6735;
    D.Invoke(D.Target(5),2);
    Exit;
  B6735:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) * (12));
    v14 := LongInt(Int64(v10) - (v13));
    v15 := SarLongInt(v14,1 and 31);
    D.Words[D.Check(Int64(v7)+31)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(Int64(v18)+11)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) * (12));
    v23 := LongInt(Int64(v19) - (v22));
    v24 := SarLongInt(v23,1 and 31);
    D.Words[D.Check(Int64(v16)+32)] := v24;
    v25 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v25);
    D.ResultWord(12);
    PC := 6774;
    D.Enter(33,D.Frame^);
    Exit;
  B6774:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+21)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6782;
    D.Enter(34,D.Frame^);
    Exit;
  B6782:
    v1 := D.Pool()+63;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (6));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6798;
    D.Invoke(D.Target(12),5);
    Exit;
  B6798:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B6801, B6806, B6813, B6826, B6828, B6835, B6840, B6845;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6801: goto B6801;
      6806: goto B6806;
      6813: goto B6813;
      6826: goto B6826;
      6828: goto B6828;
      6835: goto B6835;
      6840: goto B6840;
      6845: goto B6845;
    else D.Trap('invalid continuation') end;
  B6801:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(6806); goto B6806 end;
  B6806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(6828); goto B6828 end else begin D.Step(6813); goto B6813 end;
  B6813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Check(D.Frame^+5);
    D.ResultWord(v8);
    PC := 6826;
    D.Enter(24,D.Frame^);
    Exit;
  B6826:
    begin D.Step(6806); goto B6806 end;
  B6828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 6835;
    D.Invoke(D.Target(6),2);
    Exit;
  B6835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6840;
    D.Invoke(D.Target(1),2);
    Exit;
  B6840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 6845;
    D.Invoke(D.Target(2),2);
    Exit;
  B6845:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B6846, B6864, B6866, B6898, B6901, B6925, B6933, B6936, B6939, B6962, B6966, B6983, B6985, B7008, B7012, B7022, B7056, B7063, B7084, B7094, B7110, B7116, B7137, B7139, B7146, B7151, B7163, B7184, B7189, B7191, B7195, B7199;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      6846: goto B6846;
      6864: goto B6864;
      6866: goto B6866;
      6898: goto B6898;
      6901: goto B6901;
      6925: goto B6925;
      6933: goto B6933;
      6936: goto B6936;
      6939: goto B6939;
      6962: goto B6962;
      6966: goto B6966;
      6983: goto B6983;
      6985: goto B6985;
      7008: goto B7008;
      7012: goto B7012;
      7022: goto B7022;
      7056: goto B7056;
      7063: goto B7063;
      7084: goto B7084;
      7094: goto B7094;
      7110: goto B7110;
      7116: goto B7116;
      7137: goto B7137;
      7139: goto B7139;
      7146: goto B7146;
      7151: goto B7151;
      7163: goto B7163;
      7184: goto B7184;
      7189: goto B7189;
      7191: goto B7191;
      7195: goto B7195;
      7199: goto B7199;
    else D.Trap('invalid continuation') end;
  B6846:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+112;
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Reserve(78);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.ResultWord(v4);
    PC := 6864;
    D.Invoke(D.Target(5),1);
    Exit;
  B6864:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6901); goto B6901 end else begin D.Step(6866); goto B6866 end;
  B6866:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := -(1);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v5 := D.Pool()+68;
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (14));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 6898;
    D.Invoke(D.Target(8),3);
    Exit;
  B6898:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B6901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.ExternalWord(D.Target(7),3);
    v8 := LongInt(Int64(v7) * (3));
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Pool()+69;
    v11 := -(1);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(81);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 6925;
    D.Invoke(D.Target(8),5);
    Exit;
  B6925:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(7191); goto B7191 end else begin D.Step(6933); goto B6933 end;
  B6933:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6936:
    begin D.Step(7195); goto B7195 end;
  B6939:
    v1 := D.Reserve(3);
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v4 := D.Pool()+90;
    v5 := -(1);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 6962;
    D.Invoke(D.Target(8),3);
    Exit;
  B6962:
    D.Release(3);
    begin D.Step(7195); goto B7195 end;
  B6966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),3);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(6),3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := KronosDivide(v5,3,kdDiv);
    v7 := LongInt(Int64(v6) + (v6));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 6983;
    D.Enter(37,D.Frame^);
    Exit;
  B6983:
    begin D.Step(7195); goto B7195 end;
  B6985:
    v1 := D.Reserve(3);
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v4 := D.Pool()+94;
    v5 := -(1);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 7008;
    D.Invoke(D.Target(8),3);
    Exit;
  B7008:
    D.Release(3);
    begin D.Step(7195); goto B7195 end;
  B7012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(v5);
    PC := 7022;
    D.Invoke(D.Target(1),11);
    Exit;
  B7022:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := -(1);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v5 := D.Pool()+98;
    D.ResultWord(8);
    D.ResultWord(v5);
    D.ResultWord(26);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (6));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 7056;
    D.Invoke(D.Target(8),3);
    Exit;
  B7056:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(7195); goto B7195 end;
  B7063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+105;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := -(1);
    D.Store(v4);
    v5 := -(1);
    v6 := D.Pool()+106;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(17);
    D.ResultWord(v7);
    D.ResultWord(15);
    PC := 7084;
    D.Invoke(D.Target(8),6);
    Exit;
  B7084:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+111;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(7195); goto B7195 end else begin D.Step(7094); goto B7094 end;
  B7094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := 1;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 7110;
    D.Invoke(D.Target(7),2);
    Exit;
  B7110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 7116;
    D.Invoke(D.Target(7),1);
    Exit;
  B7116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(7),5);
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v11) - (2));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 7137;
    D.Invoke(D.Target(7),11);
    Exit;
  B7137:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(7139); goto B7139 end;
  B7139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(7151); goto B7151 end else begin D.Step(7146); goto B7146 end;
  B7146:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7139); goto B7139 end;
  B7151:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(15) - (v1));
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 7163;
    D.Invoke(D.Target(7),1);
    Exit;
  B7163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(7),2);
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v3) * (v5));
    v7 := LongInt(Int64(2) + (v6));
    v8 := D.ExternalWord(D.Target(7),5);
    v9 := LongInt(Int64(v8) + (3));
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(15);
    PC := 7184;
    D.Invoke(D.Target(7),17);
    Exit;
  B7184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 7189;
    D.Invoke(D.Target(6),4);
    Exit;
  B7189:
    begin D.Step(7195); goto B7195 end;
  B7191:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B7195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7199;
    D.Invoke(D.Target(5),2);
    Exit;
  B7199:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B7200, B7225, B7231, B7235, B7237, B7242, B7246, B7253, B7259, B7262, B7268, B7283, B7291, B7297, B7301, B7303, B7307, B7317, B7318, B7324, B7330, B7333, B7336, B7337, B7342, B7348, B7351, B7356, B7372, B7374, B7376, B7380, B7381, B7387, B7391, B7392, B7398, B7402;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      7200: goto B7200;
      7225: goto B7225;
      7231: goto B7231;
      7235: goto B7235;
      7237: goto B7237;
      7242: goto B7242;
      7246: goto B7246;
      7253: goto B7253;
      7259: goto B7259;
      7262: goto B7262;
      7268: goto B7268;
      7283: goto B7283;
      7291: goto B7291;
      7297: goto B7297;
      7301: goto B7301;
      7303: goto B7303;
      7307: goto B7307;
      7317: goto B7317;
      7318: goto B7318;
      7324: goto B7324;
      7330: goto B7330;
      7333: goto B7333;
      7336: goto B7336;
      7337: goto B7337;
      7342: goto B7342;
      7348: goto B7348;
      7351: goto B7351;
      7356: goto B7356;
      7372: goto B7372;
      7374: goto B7374;
      7376: goto B7376;
      7380: goto B7380;
      7381: goto B7381;
      7387: goto B7387;
      7391: goto B7391;
      7392: goto B7392;
      7398: goto B7398;
      7402: goto B7402;
    else D.Trap('invalid continuation') end;
  B7200:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+19)];
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := Ord(v11 = 141);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(7235); goto B7235 end end else begin D.Step(7225); goto B7225 end;
  B7225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 151);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7235); goto B7235 end end else begin D.Step(7231); goto B7231 end;
  B7231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(7235); goto B7235 end;
  B7235:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(7246); goto B7246 end end else begin D.Step(7237); goto B7237 end;
  B7237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(7246); goto B7246 end end else begin D.Step(7242); goto B7242 end;
  B7242:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 16);
    D.ResultWord(v2);
    begin D.Step(7246); goto B7246 end;
  B7246:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 >= 176);
    if v3=0 then begin D.Step(7318); goto B7318 end else begin D.Step(7253); goto B7253 end;
  B7253:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 192);
    if v2=0 then begin D.Step(7318); goto B7318 end else begin D.Step(7259); goto B7259 end;
  B7259:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(7318); goto B7318 end else begin D.Step(7262); goto B7262 end;
  B7262:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(7268); goto B7268 end;
  B7268:
    D.Store(1);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7283;
    D.Invoke(D.Target(6),11);
    Exit;
  B7283:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 149);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7301); goto B7301 end end else begin D.Step(7291); goto B7291 end;
  B7291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 159);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7301); goto B7301 end end else begin D.Step(7297); goto B7297 end;
  B7297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 158);
    D.ResultWord(v2);
    begin D.Step(7301); goto B7301 end;
  B7301:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7268); goto B7268 end else begin D.Step(7303); goto B7303 end;
  B7303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7307;
    D.Invoke(D.Target(6),6);
    Exit;
  B7307:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 7317;
    D.Invoke(D.Target(6),5);
    Exit;
  B7317:
    D.ReturnFrame();
    Exit;
  B7318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 96);
    if v2=0 then begin D.Step(7337); goto B7337 end else begin D.Step(7324); goto B7324 end;
  B7324:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 176);
    if v2=0 then begin D.Step(7337); goto B7337 end else begin D.Step(7330); goto B7330 end;
  B7330:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(7337); goto B7337 end else begin D.Step(7333); goto B7333 end;
  B7333:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7336;
    D.Enter(39,D.Frame^);
    Exit;
  B7336:
    D.ReturnFrame();
    Exit;
  B7337:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(7381); goto B7381 end else begin D.Step(7342); goto B7342 end;
  B7342:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(7381); goto B7381 end else begin D.Step(7348); goto B7348 end;
  B7348:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(7381); goto B7381 end else begin D.Step(7351); goto B7351 end;
  B7351:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7374); goto B7374 end end else begin D.Step(7356); goto B7356 end;
  B7356:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Pool()+118;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(52);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 7372;
    D.Invoke(D.Target(8),7);
    Exit;
  B7372:
    D.Release(1);
    begin D.Step(7374); goto B7374 end;
  B7374:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7402); goto B7402 end else begin D.Step(7376); goto B7376 end;
  B7376:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 7380;
    D.Enter(38,D.Frame^);
    Exit;
  B7380:
    D.ReturnFrame();
    Exit;
  B7381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(7392); goto B7392 end else begin D.Step(7387); goto B7387 end;
  B7387:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7391;
    D.Invoke(D.Target(6),7);
    Exit;
  B7391:
    D.ReturnFrame();
    Exit;
  B7392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(7402); goto B7402 end else begin D.Step(7398); goto B7398 end;
  B7398:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7402;
    D.Invoke(D.Target(6),8);
    Exit;
  B7402:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B7403, B7420, B7422, B7426, B7431, B7435, B7441, B7470, B7494, B7496, B7502, B7506, B7528, B7553, B7578, B7585, B7590, B7597, B7605, B7619, B7626;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7403: goto B7403;
      7420: goto B7420;
      7422: goto B7422;
      7426: goto B7426;
      7431: goto B7431;
      7435: goto B7435;
      7441: goto B7441;
      7470: goto B7470;
      7494: goto B7494;
      7496: goto B7496;
      7502: goto B7502;
      7506: goto B7506;
      7528: goto B7528;
      7553: goto B7553;
      7578: goto B7578;
      7585: goto B7585;
      7590: goto B7590;
      7597: goto B7597;
      7605: goto B7605;
      7619: goto B7619;
      7626: goto B7626;
    else D.Trap('invalid continuation') end;
  B7403:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(78);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 7420;
    D.Invoke(D.Target(5),1);
    Exit;
  B7420:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7435); goto B7435 end else begin D.Step(7422); goto B7422 end;
  B7422:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 7426;
    D.Enter(38,D.Frame^);
    Exit;
  B7426:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7431;
    D.Invoke(D.Target(1),2);
    Exit;
  B7431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7435;
    D.Invoke(D.Target(5),4);
    Exit;
  B7435:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 7441;
    D.Invoke(D.Target(2),1);
    Exit;
  B7441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+2)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+14)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 192;
    D.Words[D.Check(D.Frame^+8)] := 32;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 7470;
    D.Invoke(D.Target(6),1);
    Exit;
  B7470:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+9)] := v7;
    v8 := D.Global(2);
    Inc(D.Words[D.Check(v8)],10);
    v9 := D.Global(3);
    Dec(D.Words[D.Check(v9)],10);
    v10 := D.Words[D.Global(2)];
    v11 := Ord(v10 > 80);
    if v11=0 then begin D.Step(7496); goto B7496 end else begin D.Step(7494); goto B7494 end;
  B7494:
    D.Words[D.Global(2)] := 0;
    begin D.Step(7496); goto B7496 end;
  B7496:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 < 50);
    if v2=0 then begin D.Step(7506); goto B7506 end else begin D.Step(7502); goto B7502 end;
  B7502:
    D.Words[D.Global(3)] := 300;
    begin D.Step(7506); goto B7506 end;
  B7506:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 16;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (6));
    D.ResultWord(v3);
    D.ResultWord(16);
    D.ResultWord(3);
    D.ResultWord(v5);
    D.ResultWord(15);
    PC := 7528;
    D.Invoke(D.Target(8),1);
    Exit;
  B7528:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 16;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v3 := D.Pool()+132;
    D.ResultWord(80);
    D.ResultWord(16);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 7553;
    D.Invoke(D.Target(8),1);
    Exit;
  B7553:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 96;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v3 := D.Pool()+134;
    D.ResultWord(80);
    D.ResultWord(16);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 7578;
    D.Invoke(D.Target(8),1);
    Exit;
  B7578:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 7585;
    D.Invoke(D.Target(7),2);
    Exit;
  B7585:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7590;
    D.Invoke(D.Target(7),1);
    Exit;
  B7590:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 7597;
    D.Invoke(D.Target(7),13);
    Exit;
  B7597:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(176);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 7605;
    D.Invoke(D.Target(7),13);
    Exit;
  B7605:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Token(0,40);
    D.Words[D.Check(Int64(v3)+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 7619;
    D.Invoke(D.Target(5),2);
    Exit;
  B7619:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    PC := 7626;
    D.Invoke(D.Target(6),5);
    Exit;
  B7626:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7627, B7640, B7643, B7651, B7654;
  var v1, v2: LongInt;
  begin
    case PC of
      7627: goto B7627;
      7640: goto B7640;
      7643: goto B7643;
      7651: goto B7651;
      7654: goto B7654;
    else D.Trap('invalid continuation') end;
  B7627:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 100;
    v1 := D.ExternalWord(D.Target(7),4);
    v2 := Ord(16 <> v1);
    if v2=0 then begin D.Step(7643); goto B7643 end else begin D.Step(7640); goto B7640 end;
  B7640:
    D.Trap('TRAP 72');
    Exit;
  B7643:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := Ord(16 <> v1);
    if v2=0 then begin D.Step(7654); goto B7654 end else begin D.Step(7651); goto B7651 end;
  B7651:
    D.Trap('TRAP 72');
    Exit;
  B7654:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    164..185: Routine4;
    186..362: Routine3;
    363..753: Routine5;
    754..775: Routine7;
    776..952: Routine6;
    953..1190: Routine8;
    1191..1191: Routine9;
    1227..1227: Routine10;
    1251..1251: Routine11;
    1283..1283: Routine12;
    1307..1307: Routine13;
    1339..1379: Routine15;
    1381..1581: Routine14;
    1582..1759: Routine16;
    1760..1873: Routine17;
    1874..2148: Routine18;
    2149..2260: Routine19;
    2261..2462: Routine20;
    2463..2645: Routine21;
    2646..2670: Routine22;
    2671..3548: Routine23;
    3549..3604: Routine2;
    3605..3682: Routine24;
    3683..3755: Routine25;
    3756..3833: Routine26;
    3840..3932: Routine27;
    3937..4008: Routine28;
    4009..4472: Routine29;
    4473..4639: Routine30;
    4640..5180: Routine31;
    5187..5271: Routine32;
    5272..5272: Routine33;
    5309..5421: Routine35;
    5422..6231: Routine36;
    6235..6282: Routine36_1;
    6283..6594: Routine34;
    6595..6798: Routine37;
    6801..6845: Routine38;
    6846..7199: Routine39;
    7200..7402: Routine40;
    7403..7626: Routine1;
    7627..7654: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

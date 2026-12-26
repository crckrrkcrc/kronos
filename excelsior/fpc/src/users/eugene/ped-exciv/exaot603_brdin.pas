unit ExAot603_BRDin;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/BRDin.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init603(var Image: TCodeModule);
procedure Run603(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init603(var Image: TCodeModule);
  const DataBytes: array[0..183] of Byte = (
    66,82,68,105,110,0,0,0,85,110,100,101,102,105,110,101,100,32,109,97,115,107,32,37,98,98,46,32,73,103,110,111,
    114,101,100,46,92,110,0,0,73,108,108,101,103,97,108,32,102,105,108,101,32,115,116,114,117,99,116,117,114,101,46,0,
    46,46,102,114,101,101,46,46,0,0,0,0,247,215,197,196,201,212,197,32,203,207,204,201,222,197,211,212,215,207,32,211,
    204,207,197,215,32,215,32,208,204,193,212,197,58,32,0,0,92,110,0,0,238,197,32,208,207,206,209,204,46,32,0,0,
    37,115,46,98,114,100,0,0,119,2,0,0,154,1,0,0,24,0,0,0,79,0,0,0,126,0,0,0,96,2,0,0,
    11,0,0,0,0,1,0,0,10,0,0,0,8,0,0,0,6,0,0,0,0,4,0,0);

  begin with Image do begin
    Name := 'BRDin'; Path := Name+'.pas';
    Pool := 34; Procs := 6; Code := Procs;
    Multi := 3; Extra := 1288;
    Globals := 29; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 845;
    Imports[2].Target := 843;
    Imports[3].Target := 847;
    Imports[4].Target := 848;
    Imports[5].Target := 846;
    Imports[6].Target := 844;
    Imports[7].Target := 410;
    Imports[8].Target := 402;
    Imports[9].Target := 0;
    Imports[10].Target := 403;
    Imports[11].Target := 399;
  end end;

procedure Run603(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B24, B33, B45, B51, B53;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      24: goto B24;
      33: goto B33;
      45: goto B45;
      51: goto B51;
      53: goto B53;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(1);
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 4095);
    if v2=0 then begin D.Step(53); goto B53 end else begin D.Step(33); goto B33 end;
  B33:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 45;
    D.Invoke(D.Target(10),11);
    Exit;
  B45:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 51;
    D.Invoke(D.Target(10),13);
    Exit;
  B51:
    D.Words[D.Global(8)] := 0;
    begin D.Step(53); goto B53 end;
  B53:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(8)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>4095) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    v8 := LongInt(Cardinal(v7) shl (8 and 31));
    v9 := LongInt(Int64(v3) + (v8));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Global(8);
    Inc(D.Words[D.Check(v10)],2);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B79, B85, B109, B110, B111, B113, B120, B121, B122, B124;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      79: goto B79;
      85: goto B85;
      109: goto B109;
      110: goto B110;
      111: goto B111;
      113: goto B113;
      120: goto B120;
      121: goto B121;
      122: goto B122;
      124: goto B124;
    else D.Trap('invalid continuation') end;
  B79:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 85;
    D.Enter(2,D.Frame^);
    Exit;
  B85:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := v3 and (255);
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := SarLongInt(v6,8 and 31);
    v8 := v7 and (15);
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := SarLongInt(v10,12 and 31);
    D.Words[D.Check(Int64(v9)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := Ord(v13=0);
    if v14=0 then begin D.Step(110); goto B110 end else begin D.Step(109); goto B109 end;
  B109:
    D.ReturnFrame();
    Exit;
  B110:
    PC := 111;
    D.Enter(2,D.Frame^);
    Exit;
  B111:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    PC := 113;
    D.Enter(2,D.Frame^);
    Exit;
  B113:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(121); goto B121 end else begin D.Step(120); goto B120 end;
  B120:
    D.ReturnFrame();
    Exit;
  B121:
    PC := 122;
    D.Enter(2,D.Frame^);
    Exit;
  B122:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    PC := 124;
    D.Enter(2,D.Frame^);
    Exit;
  B124:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B126, B140, B153, B156, B161, B176, B193, B270, B271, B276, B396, B397, B409;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      126: goto B126;
      140: goto B140;
      153: goto B153;
      156: goto B156;
      161: goto B161;
      176: goto B176;
      193: goto B193;
      270: goto B270;
      271: goto B271;
      276: goto B276;
      396: goto B396;
      397: goto B397;
      409: goto B409;
    else D.Trap('invalid continuation') end;
  B126:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(156); goto B156 end else begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 153;
    D.Invoke(D.Target(9),1);
    Exit;
  B153:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B156:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(271); goto B271 end else begin D.Step(161); goto B161 end;
  B161:
    D.Words[D.ExternalAddress(D.Target(4),8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(193); goto B193 end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.ExternalAddress(D.Target(4),8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(176); goto B176 end else begin D.Step(193); goto B193 end;
  B193:
    D.Words[D.ExternalAddress(D.Target(4),9)] := 1;
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := KronosDivide(v2,25,kdDiv);
    D.Words[D.ExternalAddress(D.Target(4),2)] := v3;
    v4 := LongInt(Int64(v3) + (12));
    v5 := KronosDivide(v4,24,kdDiv);
    v6 := LongInt(Int64(v5) * (24));
    D.Words[D.ExternalAddress(D.Target(4),2)] := v6;
    D.Words[D.ExternalAddress(D.Target(4),3)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) * (24));
    v9 := KronosDivide(v8,25,kdDiv);
    D.Words[D.ExternalAddress(D.Target(4),4)] := v9;
    v10 := LongInt(Int64(v9) + (12));
    v11 := KronosDivide(v10,24,kdDiv);
    v12 := LongInt(Int64(v11) * (24));
    D.Words[D.ExternalAddress(D.Target(4),4)] := v12;
    D.Words[D.ExternalAddress(D.Target(4),5)] := v12;
    v13 := D.Words[D.Global(11)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    if (v14<0) or (v14>255) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    D.Words[D.ExternalAddress(D.Target(4),6)] := v15;
    D.Words[D.ExternalAddress(D.Target(4),7)] := 1;
    v16 := D.Words[D.Global(13)];
    D.Words[D.ExternalAddress(D.Target(4),12)] := v16;
    D.ResultWord(0);
    PC := 270;
    D.Invoke(D.Target(4),3);
    Exit;
  B270:
    D.ReturnFrame();
    Exit;
  B271:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(397); goto B397 end else begin D.Step(276); goto B276 end;
  B276:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    D.Words[D.ExternalAddress(D.Target(4),8)] := v4;
    D.Words[D.ExternalAddress(D.Target(4),9)] := 1;
    v5 := D.Words[D.Global(2)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := KronosDivide(v6,25,kdDiv);
    D.Words[D.ExternalAddress(D.Target(4),2)] := v7;
    v8 := LongInt(Int64(v7) + (12));
    v9 := KronosDivide(v8,24,kdDiv);
    v10 := LongInt(Int64(v9) * (24));
    D.Words[D.ExternalAddress(D.Target(4),2)] := v10;
    v11 := D.Words[D.Global(3)];
    v12 := LongInt(Int64(v11) * (24));
    v13 := KronosDivide(v12,25,kdDiv);
    D.Words[D.ExternalAddress(D.Target(4),3)] := v13;
    v14 := LongInt(Int64(v13) + (12));
    v15 := KronosDivide(v14,24,kdDiv);
    v16 := LongInt(Int64(v15) * (24));
    D.Words[D.ExternalAddress(D.Target(4),3)] := v16;
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v17) * (24));
    v19 := KronosDivide(v18,25,kdDiv);
    D.Words[D.ExternalAddress(D.Target(4),4)] := v19;
    v20 := LongInt(Int64(v19) + (12));
    v21 := KronosDivide(v20,24,kdDiv);
    v22 := LongInt(Int64(v21) * (24));
    D.Words[D.ExternalAddress(D.Target(4),4)] := v22;
    v23 := D.Words[D.Global(5)];
    v24 := LongInt(Int64(v23) * (24));
    v25 := KronosDivide(v24,25,kdDiv);
    D.Words[D.ExternalAddress(D.Target(4),5)] := v25;
    v26 := LongInt(Int64(v25) + (12));
    v27 := KronosDivide(v26,24,kdDiv);
    v28 := LongInt(Int64(v27) * (24));
    D.Words[D.ExternalAddress(D.Target(4),5)] := v28;
    v29 := D.Words[D.Global(11)];
    v30 := D.Words[D.Check(D.Frame^+5)];
    if (v30<0) or (v30>255) then D.Trap('range');
    v31 := D.Words[D.Check(Int64(v29)+(v30))];
    D.Words[D.ExternalAddress(D.Target(4),6)] := v31;
    D.Words[D.ExternalAddress(D.Target(4),7)] := 0;
    v32 := D.Words[D.Global(13)];
    D.Words[D.ExternalAddress(D.Target(4),12)] := v32;
    D.ResultWord(0);
    PC := 396;
    D.Invoke(D.Target(4),3);
    Exit;
  B396:
    D.ReturnFrame();
    Exit;
  B397:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Pool()+10;
    D.ForwardWords(v1,v2,6);
    D.ResultWord(4);
    PC := 409;
    D.Invoke(D.Target(2),4);
    Exit;
  B409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B410, B423, B426, B430, B446, B450, B460, B470, B477, B482, B492, B494, B525, B530, B538, B544, B548, B552, B561, B567, B574, B579, B583, B585, B589, B595, B600, B602, B607;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      410: goto B410;
      423: goto B423;
      426: goto B426;
      430: goto B430;
      446: goto B446;
      450: goto B450;
      460: goto B460;
      470: goto B470;
      477: goto B477;
      482: goto B482;
      492: goto B492;
      494: goto B494;
      525: goto B525;
      530: goto B530;
      538: goto B538;
      544: goto B544;
      548: goto B548;
      552: goto B552;
      561: goto B561;
      567: goto B567;
      574: goto B574;
      579: goto B579;
      583: goto B583;
      585: goto B585;
      589: goto B589;
      595: goto B595;
      600: goto B600;
      602: goto B602;
      607: goto B607;
    else D.Trap('invalid continuation') end;
  B410:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 4);
    if v5=0 then begin D.Step(426); goto B426 end else begin D.Step(423); goto B423 end;
  B423:
    D.Trap('TRAP 72');
    Exit;
  B426:
    D.ResultWord(0);
    PC := 430;
    D.Invoke(D.Target(1),10);
    Exit;
  B430:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+16;
    D.ForwardWords(v2,v3,3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Global(13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 446;
    D.Invoke(D.Target(1),3);
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 50;
    begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Pool()+19;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 460;
    D.Invoke(D.Target(8),1);
    Exit;
  B460:
    v1 := D.Pool()+28;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 470;
    D.Invoke(D.Target(9),1);
    Exit;
  B470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 477;
    D.Invoke(D.Target(7),4);
    Exit;
  B477:
    v1 := D.Argument();
    v2 := Ord(v1 >= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(494); goto B494 end else begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Pool()+29;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 492;
    D.Invoke(D.Target(9),1);
    Exit;
  B492:
    begin D.Step(450); goto B450 end;
  B494:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(7)] := 0;
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+32;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (11));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 525;
    D.Invoke(D.Target(7),1);
    Exit;
  B525:
    D.Release(3);
    PC := 530;
    D.Invoke(D.Target(10),1);
    Exit;
  B530:
    v1 := D.Global(9);
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 538;
    D.Invoke(D.Target(10),4);
    Exit;
  B538:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 544;
    D.Invoke(D.Target(10),13);
    Exit;
  B544:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 548;
    D.Invoke(D.Target(10),9);
    Exit;
  B548:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(567); goto B567 end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 561;
    D.Invoke(D.Target(10),11);
    Exit;
  B561:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 567;
    D.Invoke(D.Target(10),13);
    Exit;
  B567:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 574;
    D.Enter(3,D.Frame^);
    Exit;
  B574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(585); goto B585 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 583;
    D.Enter(4,D.Frame^);
    Exit;
  B583:
    begin D.Step(567); goto B567 end;
  B585:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 589;
    D.Invoke(D.Target(10),2);
    Exit;
  B589:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 595;
    D.Invoke(D.Target(10),13);
    Exit;
  B595:
    D.ResultWord(100);
    PC := 600;
    D.Invoke(D.Target(11),4);
    Exit;
  B600:
    v1 := D.Argument();
    if v1=0 then begin D.Step(607); goto B607 end else begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 607;
    D.Invoke(D.Target(5),3);
    Exit;
  B607:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B608;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      608: goto B608;
    else D.Trap('invalid continuation') end;
  B608:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := LongInt(Int64(v6) + (625));
    v8 := KronosDivide(v7,1250,kdDiv);
    D.Words[D.Check(Int64(v3)+(v4))] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B631, B638, B654, B659, B664, B669, B674, B680, B686, B692, B698, B704, B710, B715, B720, B726, B732;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      631: goto B631;
      638: goto B638;
      654: goto B654;
      659: goto B659;
      664: goto B664;
      669: goto B669;
      674: goto B674;
      680: goto B680;
      686: goto B686;
      692: goto B692;
      698: goto B698;
      704: goto B704;
      710: goto B710;
      715: goto B715;
      720: goto B720;
      726: goto B726;
      732: goto B732;
    else D.Trap('invalid continuation') end;
  B631:
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(15)] := 255;
    begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(14)] := v4;
    v5 := D.Words[D.Global(15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(638); goto B638 end else begin D.Step(654); goto B654 end;
  B654:
    D.ResultWord(2200);
    D.ResultWord(11);
    PC := 659;
    D.Enter(5,D.Frame^);
    Exit;
  B659:
    D.ResultWord(1400);
    D.ResultWord(12);
    PC := 664;
    D.Enter(5,D.Frame^);
    Exit;
  B664:
    D.ResultWord(350);
    D.ResultWord(13);
    PC := 669;
    D.Enter(5,D.Frame^);
    Exit;
  B669:
    D.ResultWord(150);
    D.ResultWord(17);
    PC := 674;
    D.Enter(5,D.Frame^);
    Exit;
  B674:
    D.ResultWord(2800);
    D.ResultWord(18);
    PC := 680;
    D.Enter(5,D.Frame^);
    Exit;
  B680:
    D.ResultWord(1300);
    D.ResultWord(19);
    PC := 686;
    D.Enter(5,D.Frame^);
    Exit;
  B686:
    D.ResultWord(800);
    D.ResultWord(21);
    PC := 692;
    D.Enter(5,D.Frame^);
    Exit;
  B692:
    D.ResultWord(2000);
    D.ResultWord(22);
    PC := 698;
    D.Enter(5,D.Frame^);
    Exit;
  B698:
    D.ResultWord(1000);
    D.ResultWord(29);
    PC := 704;
    D.Enter(5,D.Frame^);
    Exit;
  B704:
    D.ResultWord(500);
    D.ResultWord(45);
    PC := 710;
    D.Enter(5,D.Frame^);
    Exit;
  B710:
    D.ResultWord(250);
    D.ResultWord(46);
    PC := 715;
    D.Enter(5,D.Frame^);
    Exit;
  B715:
    D.ResultWord(75);
    D.ResultWord(47);
    PC := 720;
    D.Enter(5,D.Frame^);
    Exit;
  B720:
    D.ResultWord(1400);
    D.ResultWord(48);
    PC := 726;
    D.Enter(5,D.Frame^);
    Exit;
  B726:
    D.ResultWord(2800);
    D.ResultWord(49);
    PC := 732;
    D.Enter(5,D.Frame^);
    Exit;
  B732:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..53: Routine2;
    79..124: Routine3;
    126..409: Routine4;
    410..607: Routine1;
    608..608: Routine5;
    631..732: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

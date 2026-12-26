unit ExAot696_intMemory;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from vmcpu/intMemory.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init696(var Image: TCodeModule);
procedure Run696(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init696(var Image: TCodeModule);
  const DataBytes: array[0..387] of Byte = (
    105,110,116,77,101,109,111,114,121,0,0,0,73,108,108,101,103,97,108,32,112,104,46,32,97,100,100,114,101,115,115,92,
    110,0,0,0,219,0,0,0,185,0,0,0,62,1,0,0,25,1,0,0,73,108,108,101,103,97,108,32,70,92,110,0,
    243,212,193,212,201,211,212,201,203,193,32,208,193,205,209,212,201,58,92,110,0,0,0,0,32,32,215,211,197,199,207,32,
    207,194,210,193,221,197,206,201,202,32,203,32,208,193,205,209,212,201,32,32,58,32,37,54,100,92,110,0,32,32,215,211,
    197,199,207,32,207,208,197,210,193,195,201,202,32,222,212,197,206,201,209,32,32,32,32,32,58,32,37,54,100,92,110,0,
    32,32,215,211,197,199,207,32,207,208,197,210,193,195,201,202,32,218,193,208,201,211,201,32,32,32,32,32,58,32,37,54,
    100,92,110,0,32,32,205,197,196,204,197,206,206,217,200,32,222,212,197,206,201,202,32,32,32,32,32,32,32,32,32,32,
    58,32,37,54,100,92,110,0,32,32,194,217,211,212,210,217,200,32,207,208,197,210,193,195,201,202,32,32,32,32,32,32,
    32,32,32,32,58,32,37,54,100,92,110,0,32,32,205,197,196,204,197,206,206,217,200,32,207,208,197,210,193,195,201,202,
    32,32,32,32,32,32,32,32,58,32,37,54,100,92,110,0,32,32,207,212,203,193,218,207,215,32,208,193,205,209,212,201,
    32,32,32,32,32,32,32,32,32,32,32,32,58,32,37,54,100,92,110,0,168,2,0,0,24,0,0,0,108,1,0,0,
    219,1,0,0,7,2,0,0,41,2,0,0,4,0,0,0,128,1,0,0,3,0,0,0,0,1,0,0,2,0,0,0,
    0,0,1,0);

  begin with Image do begin
    Name := 'intMemory'; Path := Name+'.pas';
    Pool := 85; Procs := 6; Code := Procs;
    Multi := 3; Extra := 66176;
    Globals := 16; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 856;
    Imports[1].Target := 448;
    Imports[2].Target := 847;
  end end;

procedure Run696(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24, B55, B83, B91, B97, B105, B113, B119, B121, B123, B126, B132, B137, B142, B147, B149, B160, B163, B169, B182, B185, B219, B235, B247, B281, B294, B305, B318, B334, B346, B359, B363;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      24: goto B24;
      55: goto B55;
      83: goto B83;
      91: goto B91;
      97: goto B97;
      105: goto B105;
      113: goto B113;
      119: goto B119;
      121: goto B121;
      123: goto B123;
      126: goto B126;
      132: goto B132;
      137: goto B137;
      142: goto B142;
      147: goto B147;
      149: goto B149;
      160: goto B160;
      163: goto B163;
      169: goto B169;
      182: goto B182;
      185: goto B185;
      219: goto B219;
      235: goto B235;
      247: goto B247;
      281: goto B281;
      294: goto B294;
      305: goto B305;
      318: goto B318;
      334: goto B334;
      346: goto B346;
      359: goto B359;
      363: goto B363;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 and not (1023);
    v7 := LongInt(RorDWord(Cardinal(v6),10 and 31));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := v8 and (1023);
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord((Cardinal(v10)<32) and Odd(Cardinal(102) shr (v10 and 31)));
    if v11=0 then begin D.Step(119); goto B119 end else begin D.Step(55); goto B55 end;
  B55:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := v3 and (63);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := v5 and (3145728);
    v7 := Ord(v6=0);
    v8 := LongInt(Int64(v4) + (v7));
    if (v8<0) or (v8>63) then D.Trap('range');
    v9 := D.Check(Int64(v1)+Int64(v8)*6);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(91); goto B91 end else begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(113); goto B113 end;
  B91:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(105); goto B105 end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(113); goto B113 end;
  B105:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.ExternalAddress(D.Target(2),2)] := 1;
    D.ReturnFrame();
    Exit;
  B113:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(123); goto B123 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(121); goto B121 end;
  B121:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(123); goto B123 end;
  B123:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(137); goto B137 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(68) shr (v1 and 31)));
    if v2=0 then begin D.Step(137); goto B137 end else begin D.Step(132); goto B132 end;
  B132:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 1;
    D.ReturnFrame();
    Exit;
  B137:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(147); goto B147 end end else begin D.Step(142); goto B142 end;
  B142:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 65535);
    D.ResultWord(v2);
    begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Argument();
    if v1=0 then begin D.Step(163); goto B163 end else begin D.Step(149); goto B149 end;
  B149:
    v1 := D.Pool()+3;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 160;
    D.Invoke(D.Target(1),1);
    Exit;
  B160:
    D.Finished^ := True;
    Exit;
  B163:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(30) shr (v1 and 31)));
    if v2=0 then begin D.Step(363); goto B363 end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (127);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(359); goto B359 end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B185:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>127) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    if (v13<0) or (v13>65535) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v12)+(v13))] := v15;
    v16 := D.Global(7);
    Inc(D.Words[D.Check(v16)],1);
    D.ReturnFrame();
    Exit;
  B219:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(247); goto B247 end else begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>127) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Global(3)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (v12<0) or (v12>127) then D.Trap('range');
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+0)] := v15;
    v16 := D.Global(8);
    Inc(D.Words[D.Check(v16)],1);
    D.ReturnFrame();
    Exit;
  B281:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(305); goto B305 end else begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Global(7);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  B318:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(346); goto B346 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Global(8);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  B359:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B363:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B364, B416, B420, B422, B428, B434, B440, B446, B447, B451, B463;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      364: goto B364;
      416: goto B416;
      420: goto B420;
      422: goto B422;
      428: goto B428;
      434: goto B434;
      440: goto B440;
      446: goto B446;
      447: goto B447;
      451: goto B451;
      463: goto B463;
    else D.Trap('invalid continuation') end;
  B364:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Global(10);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 and not (1023);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := v7 and not (1023);
    v9 := LongInt(RorDWord(Cardinal(v8),10 and 31));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) + (v11));
    v13 := v12 and (63);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := v14 and (3145728);
    v16 := Ord(v15=0);
    v17 := LongInt(Int64(v13) + (v16));
    if (v17<0) or (v17>63) then D.Trap('range');
    v18 := D.Check(Int64(v10)+Int64(v17)*6);
    D.Words[D.Check(D.Frame^+8)] := v18;
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := Ord(v19 = v20);
    if v21<>0 then begin D.ResultWord(1); begin D.Step(420); goto B420 end end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Argument();
    if v1=0 then begin D.Step(447); goto B447 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(434); goto B434 end else begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(446); goto B446 end else begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    begin D.Step(446); goto B446 end;
  B446:
    D.ReturnFrame();
    Exit;
  B447:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(463); goto B463 end else begin D.Step(451); goto B451 end;
  B451:
    D.Words[D.Global(5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+5)] := v6;
    D.ReturnFrame();
    Exit;
  B463:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B475;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      475: goto B475;
    else D.Trap('invalid continuation') end;
  B475:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (31);
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (-1073741824);
    v7 := Ord(v6=0);
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>63) then D.Trap('range');
    v11 := D.Check(Int64(v9)+Int64(v10)*6);
    D.Words[D.Check(Int64(v11)+0)] := -1073741824;
    v12 := D.Words[D.Global(4)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    if (v13<0) or (v13>63) then D.Trap('range');
    v14 := D.Check(Int64(v12)+Int64(v13)*6);
    D.Words[D.Check(Int64(v14)+3)] := -1073741824;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B519, B525, B530, B532, B542, B545;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      519: goto B519;
      525: goto B525;
      530: goto B530;
      532: goto B532;
      542: goto B542;
      545: goto B545;
    else D.Trap('invalid continuation') end;
  B519:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(530); goto B530 end end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 65535);
    D.ResultWord(v2);
    begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Argument();
    if v1=0 then begin D.Step(545); goto B545 end else begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 542;
    D.Invoke(D.Target(1),1);
    Exit;
  B542:
    D.Finished^ := True;
    Exit;
  B545:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B553, B564, B581, B596, B611, B626, B645, B662, B677;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      553: goto B553;
      564: goto B564;
      581: goto B581;
      596: goto B596;
      611: goto B611;
      626: goto B626;
      645: goto B645;
      662: goto B662;
      677: goto B677;
    else D.Trap('invalid continuation') end;
  B553:
    v1 := D.Pool()+16;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 564;
    D.Invoke(D.Target(1),1);
    Exit;
  B564:
    v1 := D.Pool()+22;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(10)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 581;
    D.Invoke(D.Target(1),1);
    Exit;
  B581:
    D.Release(1);
    v1 := D.Pool()+31;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 596;
    D.Invoke(D.Target(1),1);
    Exit;
  B596:
    D.Release(1);
    v1 := D.Pool()+40;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 611;
    D.Invoke(D.Target(1),1);
    Exit;
  B611:
    D.Release(1);
    v1 := D.Pool()+49;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 626;
    D.Invoke(D.Target(1),1);
    Exit;
  B626:
    D.Release(1);
    v1 := D.Pool()+58;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(8)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 645;
    D.Invoke(D.Target(1),1);
    Exit;
  B645:
    D.Release(1);
    v1 := D.Pool()+67;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 662;
    D.Invoke(D.Target(1),1);
    Exit;
  B662:
    D.Release(1);
    v1 := D.Pool()+76;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 677;
    D.Invoke(D.Target(1),1);
    Exit;
  B677:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B680, B698;
  var v1: LongInt;
  begin
    case PC of
      680: goto B680;
      698: goto B698;
    else D.Trap('invalid continuation') end;
  B680:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 0;
    v1 := D.Token(0,5);
    D.ResultWord(v1);
    PC := 698;
    D.Invoke(D.Target(3),1);
    Exit;
  B698:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..363: Routine1;
    364..463: Routine2;
    475..475: Routine3;
    519..545: Routine4;
    553..677: Routine5;
    680..698: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot218_lvme;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/lvme.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init218(var Image: TCodeModule);
procedure Run218(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init218(var Image: TCodeModule);
  const DataBytes: array[0..407] of Byte = (
    108,118,109,101,0,0,0,0,73,79,32,101,114,114,111,114,44,32,102,105,108,101,32,34,37,115,34,44,32,37,37,115,
    46,92,110,0,37,115,46,111,98,106,0,0,114,0,0,0,73,109,112,111,114,116,32,102,114,111,109,32,112,114,111,103,
    114,97,109,32,109,111,100,117,108,101,32,34,37,115,34,46,92,110,0,0,86,101,114,115,105,111,110,32,99,111,110,102,
    108,105,99,116,44,32,105,109,112,111,114,116,32,102,114,111,109,32,34,37,115,32,116,111,32,34,37,115,34,46,92,110,
    84,114,121,32,116,111,32,114,101,99,111,109,112,105,108,101,32,34,37,115,46,109,34,46,92,110,0,0,87,97,114,110,
    105,110,103,58,32,34,37,115,34,32,105,115,32,110,111,116,32,112,114,111,103,114,97,109,32,109,111,100,117,108,101,46,
    92,110,0,0,37,115,0,0,73,108,108,101,103,97,108,32,99,111,100,101,32,118,101,114,115,105,111,110,58,32,34,37,
    115,34,46,92,110,0,0,0,37,45,50,48,115,58,32,37,53,100,32,99,111,100,101,44,32,37,53,100,32,103,108,111,
    98,97,108,59,92,110,0,0,108,118,109,101,32,60,99,111,100,101,32,102,105,108,101,32,110,97,109,101,62,92,110,0,
    37,115,46,118,109,101,0,0,119,0,0,0,134,7,0,0,44,0,0,0,80,0,0,0,180,0,0,0,120,1,0,0,
    242,0,0,0,203,3,0,0,6,4,0,0,7,6,0,0,161,6,0,0,66,7,0,0,13,0,0,0,20,0,0,0,
    10,0,0,0,100,0,0,0,8,0,0,0,232,3,0,0,7,0,0,0,232,3,0,0,5,0,0,0,100,0,0,0,
    4,0,0,0,100,0,0,0,3,0,0,0,64,6,0,0,2,0,0,0,100,0,0,0);

  begin with Image do begin
    Name := 'lvme'; Path := Name+'.pas';
    Pool := 75; Procs := 11; Code := Procs;
    Multi := 8; Extra := 4020;
    Globals := 23; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 45;
    Imports[2].Target := 34;
    Imports[3].Target := 7;
    Imports[4].Target := 36;
  end end;

procedure Run218(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B53, B54, B74, B79;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      44: goto B44;
      53: goto B53;
      54: goto B54;
      74: goto B74;
      79: goto B79;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),8);
    if v3=0 then begin D.Step(54); goto B54 end else begin D.Step(53); goto B53 end;
  B53:
    D.ReturnFrame();
    Exit;
  B54:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+2;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(27);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 74;
    D.Invoke(D.Target(2),7);
    Exit;
  B74:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B79:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B80, B121, B135, B139, B146, B154, B161, B165, B169, B174, B178;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      80: goto B80;
      121: goto B121;
      135: goto B135;
      139: goto B139;
      146: goto B146;
      154: goto B154;
      161: goto B161;
      165: goto B165;
      169: goto B169;
      174: goto B174;
      178: goto B178;
    else D.Trap('invalid continuation') end;
  B80:
    D.Reserve(6);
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
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v7 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v7;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    D.Words[D.Check(Int64(v9)+0)] := 63;
    v11 := D.Pool()+9;
    D.ResultWord(v11);
    D.ResultWord(6);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 121;
    D.Invoke(D.Target(3),4);
    Exit;
  B121:
    D.Release(3);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 135;
    D.Invoke(D.Target(1),1);
    Exit;
  B135:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 139;
    D.Enter(1,D.Frame^);
    Exit;
  B139:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 146;
    D.Invoke(D.Target(1),18);
    Exit;
  B146:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v4);
    PC := 154;
    D.Invoke(D.Target(5),1);
    Exit;
  B154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 161;
    D.Invoke(D.Target(1),18);
    Exit;
  B161:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 165;
    D.Invoke(D.Target(1),30);
    Exit;
  B165:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 169;
    D.Enter(1,D.Frame^);
    Exit;
  B169:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 174;
    D.Invoke(D.Target(1),3);
    Exit;
  B174:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 178;
    D.Enter(1,D.Frame^);
    Exit;
  B178:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B180;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      180: goto B180;
    else D.Trap('invalid continuation') end;
  B180:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>16777215) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    if (v8<0) or (v8>16777215) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v6,v8)];
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    v11 := LongInt(Int64(v5) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (2));
    if (v14<0) or (v14>16777215) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v12,v14)];
    v16 := LongInt(RolDWord(Cardinal(v15),16 and 31));
    v17 := LongInt(Int64(v11) + (v16));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (3));
    if (v20<0) or (v20>16777215) then D.Trap('range');
    v21 := D.Bytes[D.ByteIndex(v18,v20)];
    v22 := LongInt(RolDWord(Cardinal(v21),24 and 31));
    v23 := LongInt(Int64(v17) + (v22));
    D.ResultWord(v23);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B242, B260, B267, B287, B292, B293, B300, B340, B345, B346, B353, B373, B375;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      242: goto B242;
      260: goto B260;
      267: goto B267;
      287: goto B287;
      292: goto B292;
      293: goto B293;
      300: goto B300;
      340: goto B340;
      345: goto B345;
      346: goto B346;
      353: goto B353;
      373: goto B373;
      375: goto B375;
    else D.Trap('invalid continuation') end;
  B242:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(346); goto B346 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(293); goto B293 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Pool()+12;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 287;
    D.Invoke(D.Target(2),5);
    Exit;
  B287:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B292:
    D.ReturnFrame();
    Exit;
  B293:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(375); goto B375 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Pool()+21;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.Store(v6);
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (4 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Store(v11);
    v12 := D.Words[D.Global(3)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    if (v14<0) or (v14>99) then D.Trap('range');
    v15 := LongInt(Cardinal(v14) shl (4 and 31));
    v16 := LongInt(Int64(v12) + (v15));
    D.Store(v16);
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 340;
    D.Invoke(D.Target(2),5);
    Exit;
  B340:
    D.Release(3);
    D.Finished^ := True;
    Exit;
  B345:
    D.ReturnFrame();
    Exit;
  B346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(375); goto B375 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Pool()+39;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 373;
    D.Invoke(D.Target(2),5);
    Exit;
  B373:
    D.Release(1);
    begin D.Step(375); goto B375 end;
  B375:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B376, B405, B418, B420, B421, B431, B470, B481, B500, B513, B518, B520, B539, B547, B592, B628, B660, B674, B744, B766, B805, B818, B830, B839, B850, B880, B907, B918, B940, B950, B960;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      376: goto B376;
      405: goto B405;
      418: goto B418;
      420: goto B420;
      421: goto B421;
      431: goto B431;
      470: goto B470;
      481: goto B481;
      500: goto B500;
      513: goto B513;
      518: goto B518;
      520: goto B520;
      539: goto B539;
      547: goto B547;
      592: goto B592;
      628: goto B628;
      660: goto B660;
      674: goto B674;
      744: goto B744;
      766: goto B766;
      805: goto B805;
      818: goto B818;
      830: goto B830;
      839: goto B839;
      850: goto B850;
      880: goto B880;
      907: goto B907;
      918: goto B918;
      940: goto B940;
      950: goto B950;
      960: goto B960;
    else D.Trap('invalid continuation') end;
  B376:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v5;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v6 := D.Words[D.Global(6)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(431); goto B431 end else begin D.Step(405); goto B405 end;
  B405:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(421); goto B421 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 420;
    D.Enter(5,D.Frame^);
    Exit;
  B420:
    D.ReturnFrame();
    Exit;
  B421:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(405); goto B405 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (4 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v4)+1)] := v8;
    D.Words[D.Check(Int64(v4)+0)] := 63;
    v9 := D.Pool()+49;
    D.ResultWord(v9);
    D.ResultWord(2);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 470;
    D.Invoke(D.Target(3),4);
    Exit;
  B470:
    D.Release(3);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 481;
    D.Enter(2,D.Frame^);
    Exit;
  B481:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+14)] := v7;
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 <> 771);
    if v10=0 then begin D.Step(518); goto B518 end else begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Pool()+50;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 513;
    D.Invoke(D.Target(2),5);
    Exit;
  B513:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B518:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 520;
    D.Enter(5,D.Frame^);
    Exit;
  B520:
    v1 := D.Pool()+58;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 539;
    D.Invoke(D.Target(2),5);
    Exit;
  B539:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(592); goto B592 end else begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(64) + (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    if (v8<0) or (v8>16777215) then D.Trap('range');
    v9 := D.Words[D.Global(14)];
    v10 := LongInt(Cardinal(v9) shl (3 and 31));
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v10);
    v11 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    if (v13<0) or (v13>16777215) then D.Trap('range');
    v14 := D.Words[D.Global(14)];
    v15 := SarLongInt(v14,5 and 31);
    D.Bytes[D.ByteIndex(v12,v13)] := Byte(v15);
    v16 := D.Global(14);
    Inc(D.Words[D.Check(v16)],1);
    begin D.Step(628); goto B628 end;
  B592:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(64) + (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    if (v7<0) or (v7>16777215) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(0);
    v8 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v10<0) or (v10>16777215) then D.Trap('range');
    D.Bytes[D.ByteIndex(v9,v10)] := Byte(0);
    begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(14);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(64) + (v6));
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+11)] := v10;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(D.Frame^+17)] := v13;
    v14 := Ord(v13 >= 0);
    if v14=0 then begin D.Step(766); goto B766 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(9)];
    if (v2<0) or (v2>999) then D.Trap('range');
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    D.ResultWord(64);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 674;
    D.Enter(3,D.Frame^);
    Exit;
  B674:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v5)],4);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    if (v7<0) or (v7>16777215) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(0);
    v8 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v10<0) or (v10>16777215) then D.Trap('range');
    D.Bytes[D.ByteIndex(v9,v10)] := Byte(0);
    v11 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    if (v13<0) or (v13>16777215) then D.Trap('range');
    v14 := D.Words[D.Global(14)];
    v15 := LongInt(Cardinal(v14) shl (3 and 31));
    D.Bytes[D.ByteIndex(v12,v13)] := Byte(v15);
    v16 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    if (v18<0) or (v18>16777215) then D.Trap('range');
    v19 := D.Words[D.Global(14)];
    v20 := SarLongInt(v19,5 and 31);
    D.Bytes[D.ByteIndex(v17,v18)] := Byte(v20);
    v21 := D.Words[D.Global(8)];
    v22 := D.Words[D.Global(9)];
    if (v22<0) or (v22>999) then D.Trap('range');
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.SaveValues();
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v23);
    D.ResultWord(v24);
    PC := 744;
    D.Enter(3,D.Frame^);
    Exit;
  B744:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v5)],4);
    v6 := D.Global(9);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Global(14);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(660); goto B660 end else begin D.Step(766); goto B766 end;
  B766:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(Int64(v11)+11)];
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := LongInt(Int64(v10) + (v13));
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := D.Words[D.Check(Int64(v15)+10)];
    v17 := LongInt(Int64(v16) + (v16));
    v18 := LongInt(Int64(v14) + (v17));
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Check(D.Frame^+15);
    v20 := D.Check(D.Frame^+16);
    v21 := -(1);
    D.Words[D.Check(Int64(v20)+0)] := v21;
    v22 := D.Words[D.Check(D.Frame^+14)];
    v23 := D.Words[D.Check(Int64(v22)+7)];
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v23);
    D.ResultWord(84);
    PC := 805;
    D.Invoke(D.Target(5),3);
    Exit;
  B805:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(907); goto B907 end else begin D.Step(818); goto B818 end;
  B818:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*21);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 830;
    D.Enter(3,D.Frame^);
    Exit;
  B830:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+20)] := v2;
    v4 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v4)],8);
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>16777215) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(880); goto B880 end else begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*21);
    v5 := D.Words[D.Check(D.Frame^+13)];
    if (v5<0) or (v5>79) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    if (v7<0) or (v7>16777215) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v8);
    v9 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(839); goto B839 end;
  B880:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*21);
    v6 := D.Words[D.Check(D.Frame^+13)];
    if (v6<0) or (v6>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v6)] := Byte(0);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(818); goto B818 end else begin D.Step(907); goto B907 end;
  B907:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*21);
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*21);
    v9 := D.Words[D.Check(Int64(v8)+20)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 940;
    D.Enter(4,D.Frame^);
    Exit;
  B940:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(918); goto B918 end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(84);
    PC := 960;
    D.Invoke(D.Target(5),3);
    Exit;
  B960:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(11);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B971;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      971: goto B971;
    else D.Trap('invalid continuation') end;
  B971:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(64) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Cardinal(v13) shl (3 and 31));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Cardinal(v16) shl (2 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(D.Frame^+8)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(D.Frame^+8)];
    if (v20<0) or (v20>16777215) then D.Trap('range');
    v21 := D.Bytes[D.ByteIndex(v19,v20)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := LongInt(Int64(v23) + (1));
    if (v24<0) or (v24>16777215) then D.Trap('range');
    v25 := D.Bytes[D.ByteIndex(v22,v24)];
    v26 := LongInt(Cardinal(v25) shl (8 and 31));
    v27 := LongInt(Int64(v21) + (v26));
    D.ResultWord(v27);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1030, B1053, B1101, B1113, B1128, B1137, B1148, B1177, B1202, B1211, B1213, B1232, B1237, B1260, B1309, B1318, B1349, B1434, B1438, B1450, B1453, B1522, B1532, B1542;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      1030: goto B1030;
      1053: goto B1053;
      1101: goto B1101;
      1113: goto B1113;
      1128: goto B1128;
      1137: goto B1137;
      1148: goto B1148;
      1177: goto B1177;
      1202: goto B1202;
      1211: goto B1211;
      1213: goto B1213;
      1232: goto B1232;
      1237: goto B1237;
      1260: goto B1260;
      1309: goto B1309;
      1318: goto B1318;
      1349: goto B1349;
      1434: goto B1434;
      1438: goto B1438;
      1450: goto B1450;
      1453: goto B1453;
      1522: goto B1522;
      1532: goto B1532;
      1542: goto B1542;
    else D.Trap('invalid continuation') end;
  B1030:
    D.Reserve(12);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1542); goto B1542 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(64) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Cardinal(v11) shl (3 and 31));
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+11)];
    v16 := LongInt(Cardinal(v15) shl (2 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+10)];
    v20 := LongInt(Int64(v19) + (v19));
    v21 := LongInt(Int64(v17) + (v20));
    D.Words[D.Check(D.Frame^+9)] := v21;
    v22 := D.Check(D.Frame^+12);
    v23 := D.Check(D.Frame^+13);
    v24 := -(1);
    D.Words[D.Check(Int64(v23)+0)] := v24;
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+7)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v26);
    D.ResultWord(88);
    PC := 1101;
    D.Invoke(D.Target(5),3);
    Exit;
  B1101:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],4);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*22);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1128;
    D.Enter(3,D.Frame^);
    Exit;
  B1128:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+20)] := v2;
    v4 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v4)],4);
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1137); goto B1137 end;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>16777215) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1148); goto B1148 end;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*22);
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>79) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v7<0) or (v7>16777215) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v8);
    v9 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(1137); goto B1137 end;
  B1177:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*22);
    v6 := D.Words[D.Check(D.Frame^+10)];
    if (v6<0) or (v6>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v6)] := Byte(0);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1113); goto B1113 end else begin D.Step(1202); goto B1202 end;
  B1202:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1211); goto B1211 end;
  B1211:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*22);
    D.CompareText(v4,v8,v9,v10);
    v11 := Ord(v9 <> v10);
    if v11=0 then begin D.Step(1237); goto B1237 end else begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1213); goto B1213 end;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*22);
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+21)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v7)*22);
    v10 := D.Words[D.Check(Int64(v9)+20)];
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1260); goto B1260 end;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*22);
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := LongInt(Int64(64) + (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    if (v8<0) or (v8>16777215) then D.Trap('range');
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    if (v10<0) or (v10>99) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := LongInt(Cardinal(v11) shl (3 and 31));
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := LongInt(Int64(v14) + (1));
    if (v15<0) or (v15>16777215) then D.Trap('range');
    v16 := D.Words[D.Global(4)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    if (v17<0) or (v17>99) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v16)+(v17))];
    v19 := SarLongInt(v18,5 and 31);
    D.Bytes[D.ByteIndex(v13,v15)] := Byte(v19);
    begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+11)];
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := LongInt(Int64(v10) + (v13));
    D.Words[D.Check(D.Frame^+9)] := v14;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+10)];
    v17 := LongInt(Int64(v16) - (1));
    D.Words[D.Check(D.Frame^+15)] := v17;
    v18 := Ord(v17 >= 0);
    if v18=0 then begin D.Step(1522); goto B1522 end else begin D.Step(1349); goto B1349 end;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>16777215) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := LongInt(Int64(64) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>16777215) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v4) + (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v11)],2);
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    if (v13<0) or (v13>16777215) then D.Trap('range');
    v14 := D.Bytes[D.ByteIndex(v12,v13)];
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := LongInt(Int64(v16) + (1));
    if (v17<0) or (v17>16777215) then D.Trap('range');
    v18 := D.Bytes[D.ByteIndex(v15,v17)];
    v19 := LongInt(Cardinal(v18) shl (8 and 31));
    v20 := LongInt(Int64(v14) + (v19));
    D.Words[D.Check(D.Frame^+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := LongInt(Int64(v22) + (2));
    if (v23<0) or (v23>16777215) then D.Trap('range');
    v24 := D.Bytes[D.ByteIndex(v21,v23)];
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := LongInt(Int64(v26) + (3));
    if (v27<0) or (v27>16777215) then D.Trap('range');
    v28 := D.Bytes[D.ByteIndex(v25,v27)];
    v29 := LongInt(Cardinal(v28) shl (8 and 31));
    v30 := LongInt(Int64(v24) + (v29));
    D.Words[D.Check(D.Frame^+6)] := v30;
    v31 := Ord(v30=0);
    if v31=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1450); goto B1450 end;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+13)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*22);
    v6 := D.Words[D.Check(Int64(v5)+21)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(1450); goto B1450 end;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1453;
    D.Enter(6,D.Frame^);
    Exit;
  B1453:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    if (v7<0) or (v7>16777215) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>16777215) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(RorDWord(Cardinal(v12),8 and 31));
    D.Bytes[D.ByteIndex(v9,v11)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v15) + (2));
    if (v16<0) or (v16>16777215) then D.Trap('range');
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v14,v16)] := Byte(v17);
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := LongInt(Int64(v19) + (3));
    if (v20<0) or (v20>16777215) then D.Trap('range');
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := LongInt(RorDWord(Cardinal(v21),8 and 31));
    D.Bytes[D.ByteIndex(v18,v20)] := Byte(v22);
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := LongInt(Int64(v23) + (1));
    D.Words[D.Check(D.Frame^+8)] := v24;
    v25 := D.Words[D.Check(D.Frame^+15)];
    v26 := Ord(v24 > v25);
    if v26=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(88);
    PC := 1532;
    D.Invoke(D.Target(5),3);
    Exit;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1542); goto B1542 end;
  B1542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1543, B1554, B1558, B1567, B1571, B1584, B1588, B1599, B1616, B1620, B1623, B1631, B1635, B1651, B1655, B1664, B1677, B1681, B1692, B1696;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1543: goto B1543;
      1554: goto B1554;
      1558: goto B1558;
      1567: goto B1567;
      1571: goto B1571;
      1584: goto B1584;
      1588: goto B1588;
      1599: goto B1599;
      1616: goto B1616;
      1620: goto B1620;
      1623: goto B1623;
      1631: goto B1631;
      1635: goto B1635;
      1651: goto B1651;
      1655: goto B1655;
      1664: goto B1664;
      1677: goto B1677;
      1681: goto B1681;
      1692: goto B1692;
      1696: goto B1696;
    else D.Trap('invalid continuation') end;
  B1543:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1554;
    D.Invoke(D.Target(1),31);
    Exit;
  B1554:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1558;
    D.Enter(1,D.Frame^);
    Exit;
  B1558:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1567;
    D.Invoke(D.Target(1),31);
    Exit;
  B1567:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1571;
    D.Enter(1,D.Frame^);
    Exit;
  B1571:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) * (5));
    v3 := LongInt(Int64(v2) + (5));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1584;
    D.Invoke(D.Target(1),31);
    Exit;
  B1584:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1588;
    D.Enter(1,D.Frame^);
    Exit;
  B1588:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1664); goto B1664 end else begin D.Step(1599); goto B1599 end;
  B1599:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 154;
    v4 := D.Words[D.Global(12)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1616;
    D.Invoke(D.Target(1),31);
    Exit;
  B1616:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1620;
    D.Enter(1,D.Frame^);
    Exit;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1623;
    D.Enter(6,D.Frame^);
    Exit;
  B1623:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1631;
    D.Invoke(D.Target(1),31);
    Exit;
  B1631:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1635;
    D.Enter(1,D.Frame^);
    Exit;
  B1635:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 1651;
    D.Invoke(D.Target(1),31);
    Exit;
  B1651:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1655;
    D.Enter(1,D.Frame^);
    Exit;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1599); goto B1599 end else begin D.Step(1664); goto B1664 end;
  B1664:
    D.Words[D.Check(D.Frame^+5)] := 4980920;
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1677;
    D.Invoke(D.Target(1),31);
    Exit;
  B1677:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1681;
    D.Enter(1,D.Frame^);
    Exit;
  B1681:
    D.Words[D.Check(D.Frame^+5)] := 8653;
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1692;
    D.Invoke(D.Target(1),31);
    Exit;
  B1692:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1696;
    D.Enter(1,D.Frame^);
    Exit;
  B1696:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1697, B1712, B1729, B1742, B1746, B1753, B1757, B1765, B1769, B1778, B1782, B1792, B1805, B1809, B1816, B1820, B1828, B1832, B1844, B1848, B1857;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1697: goto B1697;
      1712: goto B1712;
      1729: goto B1729;
      1742: goto B1742;
      1746: goto B1746;
      1753: goto B1753;
      1757: goto B1757;
      1765: goto B1765;
      1769: goto B1769;
      1778: goto B1778;
      1782: goto B1782;
      1792: goto B1792;
      1805: goto B1805;
      1809: goto B1809;
      1816: goto B1816;
      1820: goto B1820;
      1828: goto B1828;
      1832: goto B1832;
      1844: goto B1844;
      1848: goto B1848;
      1857: goto B1857;
    else D.Trap('invalid continuation') end;
  B1697:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1857); goto B1857 end else begin D.Step(1712); goto B1712 end;
  B1712:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1729); goto B1729 end;
  B1729:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1742;
    D.Invoke(D.Target(1),31);
    Exit;
  B1742:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1746;
    D.Enter(1,D.Frame^);
    Exit;
  B1746:
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1753;
    D.Invoke(D.Target(1),31);
    Exit;
  B1753:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1757;
    D.Enter(1,D.Frame^);
    Exit;
  B1757:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1765;
    D.Invoke(D.Target(1),31);
    Exit;
  B1765:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1769;
    D.Enter(1,D.Frame^);
    Exit;
  B1769:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 1778;
    D.Invoke(D.Target(1),33);
    Exit;
  B1778:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1782;
    D.Enter(1,D.Frame^);
    Exit;
  B1782:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1792); goto B1792 end;
  B1792:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1805;
    D.Invoke(D.Target(1),31);
    Exit;
  B1805:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1809;
    D.Enter(1,D.Frame^);
    Exit;
  B1809:
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1816;
    D.Invoke(D.Target(1),31);
    Exit;
  B1816:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1820;
    D.Enter(1,D.Frame^);
    Exit;
  B1820:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1828;
    D.Invoke(D.Target(1),31);
    Exit;
  B1828:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1832;
    D.Enter(1,D.Frame^);
    Exit;
  B1832:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(64) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1844;
    D.Invoke(D.Target(1),33);
    Exit;
  B1844:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1848;
    D.Enter(1,D.Frame^);
    Exit;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1712); goto B1712 end else begin D.Step(1857); goto B1857 end;
  B1857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1858, B1873, B1885, B1889, B1896, B1900, B1912, B1916, B1925;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1858: goto B1858;
      1873: goto B1873;
      1885: goto B1885;
      1889: goto B1889;
      1896: goto B1896;
      1900: goto B1900;
      1912: goto B1912;
      1916: goto B1916;
      1925: goto B1925;
    else D.Trap('invalid continuation') end;
  B1858:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1873); goto B1873 end;
  B1873:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>999) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1885;
    D.Invoke(D.Target(1),31);
    Exit;
  B1885:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1889;
    D.Enter(1,D.Frame^);
    Exit;
  B1889:
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1896;
    D.Invoke(D.Target(1),31);
    Exit;
  B1896:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1900;
    D.Enter(1,D.Frame^);
    Exit;
  B1900:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>999) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1912;
    D.Invoke(D.Target(1),31);
    Exit;
  B1912:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1916;
    D.Enter(1,D.Frame^);
    Exit;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1925); goto B1925 end;
  B1925:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1926, B1945, B1956, B1959, B1997, B2013, B2019, B2038, B2043, B2046, B2047, B2048, B2049, B2050, B2060, B2064, B2069, B2073;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1926: goto B1926;
      1945: goto B1945;
      1956: goto B1956;
      1959: goto B1959;
      1997: goto B1997;
      2013: goto B2013;
      2019: goto B2019;
      2038: goto B2038;
      2043: goto B2043;
      2046: goto B2046;
      2047: goto B2047;
      2048: goto B2048;
      2049: goto B2049;
      2050: goto B2050;
      2060: goto B2060;
      2064: goto B2064;
      2069: goto B2069;
      2073: goto B2073;
    else D.Trap('invalid continuation') end;
  B1926:
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(14)] := 2;
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := LongInt(Int64(v1) + (1));
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1945); goto B1945 end;
  B1945:
    v1 := D.Pool()+66;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1956;
    D.Invoke(D.Target(2),5);
    Exit;
  B1956:
    D.Finished^ := True;
    Exit;
  B1959:
    v1 := D.Reserve(1);
    D.Words[D.Global(16)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+72;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Global(16)];
    v6 := D.ExternalWord(D.Target(4),2);
    v7 := D.ExternalWord(D.Target(4),3);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Int64(0) + (0));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1997;
    D.Invoke(D.Target(3),4);
    Exit;
  B1997:
    D.Release(3);
    v1 := D.Global(12);
    D.Store(v1);
    v2 := D.Words[D.Global(13)];
    v3 := D.Pool()+74;
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 2013;
    D.Invoke(D.Target(1),2);
    Exit;
  B2013:
    D.Release(1);
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2019;
    D.Enter(1,D.Frame^);
    Exit;
  B2019:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.ExternalWord(D.Target(4),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 2038;
    D.Enter(4,D.Frame^);
    Exit;
  B2038:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2046); goto B2046 end else begin D.Step(2043); goto B2043 end;
  B2043:
    D.Trap('TRAP 72');
    Exit;
  B2046:
    PC := 2047;
    D.Enter(7,D.Frame^);
    Exit;
  B2047:
    PC := 2048;
    D.Enter(8,D.Frame^);
    Exit;
  B2048:
    PC := 2049;
    D.Enter(9,D.Frame^);
    Exit;
  B2049:
    PC := 2050;
    D.Enter(10,D.Frame^);
    Exit;
  B2050:
    v1 := -(1);
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Global(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2060;
    D.Invoke(D.Target(1),31);
    Exit;
  B2060:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2064;
    D.Enter(1,D.Frame^);
    Exit;
  B2064:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 2069;
    D.Invoke(D.Target(1),3);
    Exit;
  B2069:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2073;
    D.Enter(1,D.Frame^);
    Exit;
  B2073:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..79: Routine1;
    80..178: Routine2;
    180..180: Routine3;
    242..375: Routine5;
    376..960: Routine4;
    971..971: Routine6;
    1030..1542: Routine7;
    1543..1696: Routine8;
    1697..1857: Routine9;
    1858..1925: Routine10;
    1926..2073: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

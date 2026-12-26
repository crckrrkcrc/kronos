unit ExAot553_GPHtechnology;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/GPHtechnology.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init553(var Image: TCodeModule);
procedure Run553(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init553(var Image: TCodeModule);
  const DataBytes: array[0..539] of Byte = (
    71,80,72,116,101,99,104,110,111,108,111,103,121,0,0,0,37,115,46,116,101,99,104,110,111,108,111,103,121,0,0,0,
    80,105,110,115,92,110,0,0,45,45,32,100,105,97,109,101,116,101,114,48,32,100,105,97,109,101,116,101,114,49,92,110,
    0,0,0,0,37,50,100,32,37,57,100,32,37,57,100,92,110,0,0,0,92,110,84,114,97,99,107,115,92,110,0,0,
    45,45,32,100,105,97,109,101,116,101,114,32,100,105,115,112,108,97,99,101,88,32,100,105,115,112,108,97,99,101,89,92,
    110,0,0,0,37,50,100,32,37,56,100,32,37,57,100,32,37,57,100,92,110,0,0,0,92,110,86,105,97,115,92,110,
    0,0,0,0,45,45,32,116,121,112,101,32,100,114,105,108,32,100,105,115,112,108,97,99,101,88,32,100,105,115,112,108,
    97,99,101,89,92,110,0,0,37,50,100,32,37,52,100,32,37,52,100,32,37,57,100,32,37,57,100,92,110,0,0,0,
    92,110,82,111,117,116,101,114,77,111,100,101,32,37,53,100,92,110,0,0,82,111,117,116,71,114,105,100,32,32,32,37,
    53,100,32,37,53,100,92,110,0,0,0,0,86,105,97,115,71,114,105,100,32,32,32,37,53,100,92,110,0,0,0,0,
    67,108,101,97,114,97,110,99,101,32,32,37,53,100,92,110,0,0,0,0,82,101,115,105,115,116,32,32,32,32,32,37,
    53,100,92,110,0,0,0,0,69,114,114,111,114,32,105,110,32,116,101,99,104,110,111,108,111,103,121,32,102,105,108,101,
    46,92,110,0,45,45,0,0,37,115,46,116,101,99,104,110,111,108,111,103,121,0,0,0,84,114,97,99,107,115,0,0,
    80,105,110,115,0,0,0,0,86,105,97,115,0,0,0,0,82,111,117,116,101,114,77,111,100,101,0,0,82,111,117,116,
    71,114,105,100,0,0,0,0,86,105,97,115,71,114,105,100,0,0,0,0,67,108,101,97,114,97,110,99,101,0,0,0,
    82,101,115,105,115,116,0,0,255,4,0,0,95,0,0,0,151,3,0,0,36,0,0,0,228,2,0,0,244,2,0,0,
    42,3,0,0,49,3,0,0,115,3,0,0,14,0,0,0,8,0,0,0,10,0,0,0,0,4,0,0,8,0,0,0,
    64,0,0,0,7,0,0,0,32,0,0,0,6,0,0,0,48,0,0,0,3,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'GPHtechnology'; Path := Name+'.pas';
    Pool := 114; Procs := 9; Code := Procs;
    Multi := 6; Extra := 1178;
    Globals := 25; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 847;
    Imports[2].Target := 843;
    Imports[3].Target := 32;
    Imports[4].Target := 844;
  end end;

procedure Run553(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B36, B42, B49, B56, B63, B69, B74, B94;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      36: goto B36;
      42: goto B42;
      49: goto B49;
      56: goto B56;
      63: goto B63;
      69: goto B69;
      74: goto B74;
      94: goto B94;
    else D.Trap('invalid continuation') end;
  B36:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(42); goto B42 end;
  B42:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(94); goto B94 end else begin D.Step(49); goto B49 end;
  B49:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 = 4096);
    if v2=0 then begin D.Step(74); goto B74 end else begin D.Step(56); goto B56 end;
  B56:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 63;
    D.Invoke(D.Target(3),12);
    Exit;
  B63:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 69;
    D.Invoke(D.Target(3),13);
    Exit;
  B69:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(11)] := 0;
    begin D.Step(74); goto B74 end;
  B74:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Global(11);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(42); goto B42 end;
  B94:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B95, B136, B143, B149, B171, B177, B196, B202, B206, B251, B257, B266, B284, B290, B309, B315, B319, B372, B378, B387, B405, B411, B430, B436, B440, B506, B512, B521, B547, B553, B584, B590, B616, B622, B648, B654, B680, B686, B691, B698, B704, B713, B716, B723, B729, B733, B739;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      95: goto B95;
      136: goto B136;
      143: goto B143;
      149: goto B149;
      171: goto B171;
      177: goto B177;
      196: goto B196;
      202: goto B202;
      206: goto B206;
      251: goto B251;
      257: goto B257;
      266: goto B266;
      284: goto B284;
      290: goto B290;
      309: goto B309;
      315: goto B315;
      319: goto B319;
      372: goto B372;
      378: goto B378;
      387: goto B387;
      405: goto B405;
      411: goto B411;
      430: goto B430;
      436: goto B436;
      440: goto B440;
      506: goto B506;
      512: goto B512;
      521: goto B521;
      547: goto B547;
      553: goto B553;
      584: goto B584;
      590: goto B590;
      616: goto B616;
      622: goto B622;
      648: goto B648;
      654: goto B654;
      680: goto B680;
      686: goto B686;
      691: goto B691;
      698: goto B698;
      704: goto B704;
      713: goto B713;
      716: goto B716;
      723: goto B723;
      729: goto B729;
      733: goto B733;
      739: goto B739;
    else D.Trap('invalid continuation') end;
  B95:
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
    v7 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(11)] := 0;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    D.Words[D.Check(Int64(v9)+0)] := 31;
    v11 := D.Pool()+4;
    D.ResultWord(v11);
    D.ResultWord(13);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 136;
    D.Invoke(D.Target(5),1);
    Exit;
  B136:
    D.Release(3);
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 143;
    D.Invoke(D.Target(3),3);
    Exit;
  B143:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 149;
    D.Invoke(D.Target(3),13);
    Exit;
  B149:
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(11)] := 0;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+8;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 171;
    D.Invoke(D.Target(5),1);
    Exit;
  B171:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 177;
    D.Enter(3,D.Frame^);
    Exit;
  B177:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+10;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 196;
    D.Invoke(D.Target(5),1);
    Exit;
  B196:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 202;
    D.Enter(3,D.Frame^);
    Exit;
  B202:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+17;
    D.ResultWord(v4);
    D.ResultWord(13);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v5)+1)] := v11;
    v12 := D.Words[D.Global(7)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(Int64(v5)+2)] := v16;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 251;
    D.Invoke(D.Target(5),1);
    Exit;
  B251:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 257;
    D.Enter(3,D.Frame^);
    Exit;
  B257:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(206); goto B206 end else begin D.Step(266); goto B266 end;
  B266:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+21;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 284;
    D.Invoke(D.Target(5),1);
    Exit;
  B284:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 290;
    D.Enter(3,D.Frame^);
    Exit;
  B290:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+24;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 309;
    D.Invoke(D.Target(5),1);
    Exit;
  B309:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 315;
    D.Enter(3,D.Frame^);
    Exit;
  B315:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+33;
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v5)+1)] := v10;
    v11 := D.Words[D.Global(6)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    if (v12<0) or (v12>15) then D.Trap('range');
    v13 := D.Check(Int64(v11)+Int64(v12)*3);
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(Int64(v5)+2)] := v14;
    v15 := D.Words[D.Global(6)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := D.Check(Int64(v15)+Int64(v16)*3);
    v18 := D.Words[D.Check(Int64(v17)+2)];
    D.Words[D.Check(Int64(v5)+3)] := v18;
    D.RestoreValues(v5);
    D.ResultWord(3);
    PC := 372;
    D.Invoke(D.Target(5),1);
    Exit;
  B372:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 378;
    D.Enter(3,D.Frame^);
    Exit;
  B378:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(319); goto B319 end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+38;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 405;
    D.Invoke(D.Target(5),1);
    Exit;
  B405:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 411;
    D.Enter(3,D.Frame^);
    Exit;
  B411:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+41;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 430;
    D.Invoke(D.Target(5),1);
    Exit;
  B430:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 436;
    D.Enter(3,D.Frame^);
    Exit;
  B436:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+50;
    D.ResultWord(v4);
    D.ResultWord(21);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v5)+1)] := v11;
    v12 := D.Words[D.Global(8)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(Int64(v5)+2)] := v16;
    v17 := D.Words[D.Global(8)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    if (v18<0) or (v18>15) then D.Trap('range');
    v19 := LongInt(Cardinal(v18) shl (2 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+2)];
    D.Words[D.Check(Int64(v5)+3)] := v21;
    v22 := D.Words[D.Global(8)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    if (v23<0) or (v23>15) then D.Trap('range');
    v24 := LongInt(Cardinal(v23) shl (2 and 31));
    v25 := LongInt(Int64(v22) + (v24));
    v26 := D.Words[D.Check(Int64(v25)+3)];
    D.Words[D.Check(Int64(v5)+4)] := v26;
    D.RestoreValues(v5);
    D.ResultWord(4);
    PC := 506;
    D.Invoke(D.Target(5),1);
    Exit;
  B506:
    D.Release(7);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 512;
    D.Enter(3,D.Frame^);
    Exit;
  B512:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(440); goto B440 end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+56;
    D.ResultWord(v4);
    D.ResultWord(18);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 547;
    D.Invoke(D.Target(5),1);
    Exit;
  B547:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 553;
    D.Enter(3,D.Frame^);
    Exit;
  B553:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+61;
    D.ResultWord(v4);
    D.ResultWord(20);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v5)+1)] := v9;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 584;
    D.Invoke(D.Target(5),1);
    Exit;
  B584:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 590;
    D.Enter(3,D.Frame^);
    Exit;
  B590:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+67;
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 616;
    D.Invoke(D.Target(5),1);
    Exit;
  B616:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 622;
    D.Enter(3,D.Frame^);
    Exit;
  B622:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+72;
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 648;
    D.Invoke(D.Target(5),1);
    Exit;
  B648:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 654;
    D.Enter(3,D.Frame^);
    Exit;
  B654:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+77;
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 680;
    D.Invoke(D.Target(5),1);
    Exit;
  B680:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 686;
    D.Enter(3,D.Frame^);
    Exit;
  B686:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(704); goto B704 end else begin D.Step(691); goto B691 end;
  B691:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 698;
    D.Invoke(D.Target(3),12);
    Exit;
  B698:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 704;
    D.Invoke(D.Target(3),13);
    Exit;
  B704:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Words[D.Global(11)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 713;
    D.Invoke(D.Target(3),10);
    Exit;
  B713:
    PC := 716;
    D.Invoke(D.Target(3),1);
    Exit;
  B716:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 723;
    D.Invoke(D.Target(3),6);
    Exit;
  B723:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 729;
    D.Invoke(D.Target(3),13);
    Exit;
  B729:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 733;
    D.Invoke(D.Target(3),2);
    Exit;
  B733:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 739;
    D.Invoke(D.Target(3),13);
    Exit;
  B739:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B740, B751, B755;
  var v1, v2: LongInt;
  begin
    case PC of
      740: goto B740;
      751: goto B751;
      755: goto B755;
    else D.Trap('invalid continuation') end;
  B740:
    v1 := D.Pool()+82;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 751;
    D.Invoke(D.Target(4),1);
    Exit;
  B751:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B756, B767, B770, B777, B791, B797;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      756: goto B756;
      767: goto B767;
      770: goto B770;
      777: goto B777;
      791: goto B791;
      797: goto B797;
    else D.Trap('invalid continuation') end;
  B756:
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(15)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(770); goto B770 end else begin D.Step(767); goto B767 end;
  B767:
    D.ResultWord(30);
    D.ReturnFrame();
    Exit;
  B770:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 = 4096);
    if v2=0 then begin D.Step(797); goto B797 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(11)] := 0;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 791;
    D.Invoke(D.Target(3),11);
    Exit;
  B791:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 797;
    D.Invoke(D.Target(3),13);
    Exit;
  B797:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Global(11);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B810, B811, B816;
  var v1, v2: LongInt;
  begin
    case PC of
      810: goto B810;
      811: goto B811;
      816: goto B816;
    else D.Trap('invalid continuation') end;
  B810:
    PC := 811;
    D.Enter(5,D.Frame^);
    Exit;
  B811:
    v1 := D.Argument();
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(810); goto B810 end else begin D.Step(816); goto B816 end;
  B816:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B817, B821, B822, B829, B835, B837, B844, B853, B859, B863, B865, B879, B880, B881;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      817: goto B817;
      821: goto B821;
      822: goto B822;
      829: goto B829;
      835: goto B835;
      837: goto B837;
      844: goto B844;
      853: goto B853;
      859: goto B859;
      863: goto B863;
      865: goto B865;
      879: goto B879;
      880: goto B880;
      881: goto B881;
    else D.Trap('invalid continuation') end;
  B817:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(821); goto B821 end;
  B821:
    PC := 822;
    D.Enter(5,D.Frame^);
    Exit;
  B822:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(821); goto B821 end else begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 30);
    if v2=0 then begin D.Step(821); goto B821 end else begin D.Step(835); goto B835 end;
  B835:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    PC := 844;
    D.Enter(5,D.Frame^);
    Exit;
  B844:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(863); goto B863 end end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(863); goto B863 end end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 30);
    D.ResultWord(v2);
    begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Argument();
    if v1=0 then begin D.Step(837); goto B837 end else begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+89;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(880); goto B880 end else begin D.Step(879); goto B879 end;
  B879:
    D.ReturnFrame();
    Exit;
  B880:
    PC := 881;
    D.Enter(6,D.Frame^);
    Exit;
  B881:
    begin D.Step(821); goto B821 end;
  end;
  procedure Routine8;
  label B883, B893, B902, B908, B914, B916, B917;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      883: goto B883;
      893: goto B893;
      902: goto B902;
      908: goto B908;
      914: goto B914;
      916: goto B916;
      917: goto B917;
    else D.Trap('invalid continuation') end;
  B883:
    D.Reserve(3);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 893;
    D.Enter(7,D.Frame^);
    Exit;
  B893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 902;
    D.Invoke(D.Target(5),3);
    Exit;
  B902:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(914); goto B914 end end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Argument();
    if v1=0 then begin D.Step(917); goto B917 end else begin D.Step(916); goto B916 end;
  B916:
    PC := 917;
    D.Enter(4,D.Frame^);
    Exit;
  B917:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B919, B960, B965, B973, B979, B990, B991, B1001, B1005, B1013, B1017, B1020, B1024, B1025, B1033, B1043, B1053, B1064, B1066, B1074, B1078, B1081, B1085, B1086, B1095, B1106, B1117, B1119, B1127, B1131, B1134, B1138, B1139, B1148, B1159, B1170, B1181, B1192, B1194, B1202, B1203, B1206, B1214, B1217, B1222, B1226, B1234, B1235, B1238, B1246, B1247, B1251, B1259, B1260, B1264, B1265, B1268, B1272, B1278;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      919: goto B919;
      960: goto B960;
      965: goto B965;
      973: goto B973;
      979: goto B979;
      990: goto B990;
      991: goto B991;
      1001: goto B1001;
      1005: goto B1005;
      1013: goto B1013;
      1017: goto B1017;
      1020: goto B1020;
      1024: goto B1024;
      1025: goto B1025;
      1033: goto B1033;
      1043: goto B1043;
      1053: goto B1053;
      1064: goto B1064;
      1066: goto B1066;
      1074: goto B1074;
      1078: goto B1078;
      1081: goto B1081;
      1085: goto B1085;
      1086: goto B1086;
      1095: goto B1095;
      1106: goto B1106;
      1117: goto B1117;
      1119: goto B1119;
      1127: goto B1127;
      1131: goto B1131;
      1134: goto B1134;
      1138: goto B1138;
      1139: goto B1139;
      1148: goto B1148;
      1159: goto B1159;
      1170: goto B1170;
      1181: goto B1181;
      1192: goto B1192;
      1194: goto B1194;
      1202: goto B1202;
      1203: goto B1203;
      1206: goto B1206;
      1214: goto B1214;
      1217: goto B1217;
      1222: goto B1222;
      1226: goto B1226;
      1234: goto B1234;
      1235: goto B1235;
      1238: goto B1238;
      1246: goto B1246;
      1247: goto B1247;
      1251: goto B1251;
      1259: goto B1259;
      1260: goto B1260;
      1264: goto B1264;
      1265: goto B1265;
      1268: goto B1268;
      1272: goto B1272;
      1278: goto B1278;
    else D.Trap('invalid continuation') end;
  B919:
    D.Reserve(5);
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
    v7 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(11)] := 0;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    D.Words[D.Check(Int64(v9)+0)] := 31;
    v11 := D.Pool()+90;
    D.ResultWord(v11);
    D.ResultWord(13);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 960;
    D.Invoke(D.Target(5),1);
    Exit;
  B960:
    D.Release(3);
    PC := 965;
    D.Invoke(D.Target(3),1);
    Exit;
  B965:
    v1 := D.Global(13);
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 973;
    D.Invoke(D.Target(3),4);
    Exit;
  B973:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 979;
    D.Invoke(D.Target(3),13);
    Exit;
  B979:
    v1 := -(1);
    D.Words[D.Global(12)] := v1;
    D.Words[D.Global(11)] := 4096;
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v2);
    PC := 990;
    D.Invoke(D.Target(3),9);
    Exit;
  B990:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(15)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1268); goto B1268 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1005;
    D.Enter(7,D.Frame^);
    Exit;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+94;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1013); goto B1013 end;
  B1013:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1020;
    D.Enter(8,D.Frame^);
    Exit;
  B1020:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1025); goto B1025 end else begin D.Step(1024); goto B1024 end;
  B1024:
    PC := 1025;
    D.Enter(4,D.Frame^);
    Exit;
  B1025:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 1033;
    D.Enter(8,D.Frame^);
    Exit;
  B1033:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    D.ResultWord(v6);
    D.SaveValues();
    PC := 1043;
    D.Enter(8,D.Frame^);
    Exit;
  B1043:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    D.ResultWord(v6);
    D.SaveValues();
    PC := 1053;
    D.Enter(8,D.Frame^);
    Exit;
  B1053:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1064); goto B1064 end;
  B1064:
    begin D.Step(991); goto B991 end;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+96;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1119); goto B1119 end else begin D.Step(1074); goto B1074 end;
  B1074:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(1078); goto B1078 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1081;
    D.Enter(8,D.Frame^);
    Exit;
  B1081:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1086); goto B1086 end else begin D.Step(1085); goto B1085 end;
  B1085:
    PC := 1086;
    D.Enter(4,D.Frame^);
    Exit;
  B1086:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1095;
    D.Enter(8,D.Frame^);
    Exit;
  B1095:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v7);
    D.SaveValues();
    PC := 1106;
    D.Enter(8,D.Frame^);
    Exit;
  B1106:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1117); goto B1117 end;
  B1117:
    begin D.Step(991); goto B991 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+98;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1127); goto B1127 end;
  B1127:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1134;
    D.Enter(8,D.Frame^);
    Exit;
  B1134:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1138); goto B1138 end;
  B1138:
    PC := 1139;
    D.Enter(4,D.Frame^);
    Exit;
  B1139:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1148;
    D.Enter(8,D.Frame^);
    Exit;
  B1148:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v7);
    D.SaveValues();
    PC := 1159;
    D.Enter(8,D.Frame^);
    Exit;
  B1159:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v7);
    D.SaveValues();
    PC := 1170;
    D.Enter(8,D.Frame^);
    Exit;
  B1170:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v7);
    D.SaveValues();
    PC := 1181;
    D.Enter(8,D.Frame^);
    Exit;
  B1181:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1131); goto B1131 end else begin D.Step(1192); goto B1192 end;
  B1192:
    begin D.Step(991); goto B991 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+100;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1206); goto B1206 end else begin D.Step(1202); goto B1202 end;
  B1202:
    PC := 1203;
    D.Enter(8,D.Frame^);
    Exit;
  B1203:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    begin D.Step(991); goto B991 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+103;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1226); goto B1226 end else begin D.Step(1214); goto B1214 end;
  B1214:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1217;
    D.Enter(8,D.Frame^);
    Exit;
  B1217:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1222;
    D.Enter(8,D.Frame^);
    Exit;
  B1222:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    begin D.Step(991); goto B991 end;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+106;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1234); goto B1234 end;
  B1234:
    PC := 1235;
    D.Enter(8,D.Frame^);
    Exit;
  B1235:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    begin D.Step(991); goto B991 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+109;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1246); goto B1246 end;
  B1246:
    PC := 1247;
    D.Enter(8,D.Frame^);
    Exit;
  B1247:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    begin D.Step(991); goto B991 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+112;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1264); goto B1264 end else begin D.Step(1259); goto B1259 end;
  B1259:
    PC := 1260;
    D.Enter(8,D.Frame^);
    Exit;
  B1260:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    begin D.Step(991); goto B991 end;
  B1264:
    PC := 1265;
    D.Enter(4,D.Frame^);
    Exit;
  B1265:
    begin D.Step(991); goto B991 end;
  B1268:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 1272;
    D.Invoke(D.Target(3),2);
    Exit;
  B1272:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1278;
    D.Invoke(D.Target(3),13);
    Exit;
  B1278:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1279, B1293, B1367;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1279: goto B1279;
      1293: goto B1293;
      1367: goto B1367;
    else D.Trap('invalid continuation') end;
  B1279:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(17)] := 15;
    begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Global(18)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Global(16)];
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Global(18)] := v9;
    D.Words[D.Check(Int64(v9)+0)] := 0;
    v10 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Global(8)];
    v12 := D.Words[D.Global(16)];
    if (v12<0) or (v12>15) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.Global(18)] := v14;
    D.Words[D.Check(Int64(v14)+0)] := 0;
    v15 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v15)+1)] := 0;
    v16 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v16)+2)] := 0;
    v17 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v17)+3)] := 0;
    v18 := D.Words[D.Global(16)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Global(16)] := v19;
    v20 := D.Words[D.Global(17)];
    v21 := Ord(v19 > v20);
    if v21=0 then begin D.Step(1293); goto B1293 end else begin D.Step(1367); goto B1367 end;
  B1367:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..94: Routine3;
    95..739: Routine1;
    740..755: Routine4;
    756..797: Routine5;
    810..816: Routine6;
    817..881: Routine7;
    883..917: Routine8;
    919..1278: Routine2;
    1279..1367: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

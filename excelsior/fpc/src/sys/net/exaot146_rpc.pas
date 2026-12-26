unit ExAot146_rpc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/rpc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init146(var Image: TCodeModule);
procedure Run146(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init146(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    114,112,99,0,82,2,0,0,142,2,0,0,160,2,0,0,180,2,0,0,211,2,0,0,110,2,0,0,211,2,0,0,
    211,2,0,0,250,6,0,0,18,7,0,0,80,6,0,0,207,6,0,0,181,6,0,0,207,6,0,0,207,6,0,0,
    168,11,0,0,134,3,0,0,101,1,0,0,198,1,0,0,126,8,0,0,72,10,0,0,231,9,0,0,227,10,0,0,
    158,11,0,0,144,0,0,0,153,0,0,0,181,0,0,0,34,1,0,0,154,1,0,0,223,1,0,0,239,1,0,0,
    3,2,0,0,227,2,0,0,235,2,0,0,243,2,0,0,251,2,0,0,3,3,0,0,11,3,0,0,19,3,0,0,
    190,3,0,0,79,4,0,0,114,4,0,0,239,4,0,0,224,5,0,0,54,7,0,0,158,7,0,0,218,7,0,0,
    241,7,0,0,171,10,0,0,182,10,0,0,163,11,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'rpc'; Path := Name+'.pas';
    Pool := 16; Procs := 36; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 13; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 148;
    Imports[1].Target := 139;
    Imports[2].Target := 142;
    Imports[3].Target := 56;
    Imports[4].Target := 55;
    Imports[5].Target := 141;
    Imports[6].Target := 0;
  end end;

procedure Run146(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B144, B152;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      144: goto B144;
      152: goto B152;
    else D.Trap('invalid continuation') end;
  B144:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+57);
    D.ResultWord(v3);
    PC := 152;
    D.Invoke(D.Target(1),12);
    Exit;
  B152:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B153, B162, B173, B180;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      153: goto B153;
      162: goto B162;
      173: goto B173;
      180: goto B180;
    else D.Trap('invalid continuation') end;
  B153:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+56)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(173); goto B173 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+55);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+56)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 173;
    D.Invoke(D.Target(2),5);
    Exit;
  B173:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(61);
    PC := 180;
    D.Invoke(D.Target(2),5);
    Exit;
  B180:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B181, B281, B285, B289;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      181: goto B181;
      281: goto B281;
      285: goto B285;
      289: goto B289;
    else D.Trap('invalid continuation') end;
  B181:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+9)] := 200;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Token(0,10);
    D.Words[D.Check(Int64(v8)+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (3));
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Check(Int64(v12)+46);
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+1)] := 0;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+54)];
    v18 := LongInt(Cardinal(v17) shl (2 and 31));
    D.Words[D.Check(Int64(v15)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Check(Int64(v20)+57);
    D.Words[D.Check(Int64(v19)+3)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Check(Int64(v22)+57);
    D.Words[D.Check(D.Frame^+9)] := v23;
    v24 := D.Words[D.Check(D.Frame^+7)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(Int64(v24)+55)];
    D.Words[D.Check(Int64(v23)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v26)+1)] := 0;
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(D.Frame^+7)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(Int64(v28)+56)];
    v30 := LongInt(Cardinal(v29) shl (2 and 31));
    D.Words[D.Check(Int64(v27)+2)] := v30;
    v31 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v31)+3)] := 2147483520;
    v32 := D.Words[D.Check(D.Frame^+7)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := D.Words[D.Check(D.Frame^+7)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := D.Words[D.Check(Int64(v33)+54)];
    v35 := D.Words[D.Check(D.Frame^+7)];
    if v35=$7FFFFF80 then D.Trap('NIL');
    v36 := D.Words[D.Check(Int64(v35)+56)];
    v37 := LongInt(Int64(v34) + (v36));
    v38 := LongInt(Cardinal(v37) shl (2 and 31));
    D.Words[D.Check(Int64(v32)+7)] := v38;
    v39 := D.Words[D.Check(D.Frame^+7)];
    if v39=$7FFFFF80 then D.Trap('NIL');
    v40 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v39)+11)] := v40;
    v41 := D.Words[D.Check(D.Frame^+7)];
    if v41=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v41);
    PC := 281;
    D.Invoke(D.Target(7),1);
    Exit;
  B281:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(289); goto B289 end else begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 289;
    D.Enter(10,D.Frame^);
    Exit;
  B289:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B290, B356;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      290: goto B290;
      356: goto B356;
    else D.Trap('invalid continuation') end;
  B290:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Token(0,9);
    D.Words[D.Check(Int64(v9)+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^-2)];
    v12 := LongInt(Int64(v11) + (3));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^-2)];
    v14 := D.Check(Int64(v13)+46);
    D.Words[D.Check(Int64(v12)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v15)+1)] := 0;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^-2)];
    v18 := D.Words[D.Check(Int64(v17)+56)];
    v19 := LongInt(Cardinal(v18) shl (2 and 31));
    D.Words[D.Check(Int64(v16)+2)] := v19;
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v20)+3)] := v21;
    v22 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v22)+11)] := v22;
    v23 := D.Words[D.Check(D.Frame^-2)];
    v24 := D.Words[D.Check(Int64(v23)+56)];
    v25 := LongInt(Cardinal(v24) shl (2 and 31));
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Int64(v25) + (v26));
    D.Words[D.Check(Int64(v23)+7)] := v27;
    v28 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v28);
    PC := 356;
    D.Invoke(D.Target(7),1);
    Exit;
  B356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B357, B364, B367;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      357: goto B357;
      364: goto B364;
      367: goto B367;
    else D.Trap('invalid continuation') end;
  B357:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(367); goto B367 end else begin D.Step(364); goto B364 end;
  B364:
    D.Trap('TRAP 72');
    Exit;
  B367:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (255);
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := v8 and (65280);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    v11 := v7 or (v10);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := v12 and (16711680);
    v14 := LongInt(RorDWord(Cardinal(v13),8 and 31));
    v15 := v11 or (v14);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := v16 and (-8388608);
    v18 := LongInt(RolDWord(Cardinal(v17),8 and 31));
    v19 := v15 or (v18);
    D.Words[D.Check(Int64(v1)+(v3))] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v20)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B410;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      410: goto B410;
    else D.Trap('invalid continuation') end;
  B410:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (255);
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := v8 and (65280);
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    v11 := v7 or (v10);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := v12 and (16711680);
    v14 := LongInt(RorDWord(Cardinal(v13),8 and 31));
    v15 := v11 or (v14);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := v16 and (-8388608);
    v18 := LongInt(RolDWord(Cardinal(v17),8 and 31));
    v19 := v15 or (v18);
    D.Words[D.Check(Int64(v1)+(v3))] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v20)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B454, B461, B464;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      454: goto B454;
      461: goto B461;
      464: goto B464;
    else D.Trap('invalid continuation') end;
  B454:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(464); goto B464 end else begin D.Step(461); goto B461 end;
  B461:
    D.Trap('TRAP 72');
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (255);
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    D.Words[D.Check(Int64(v1)+(v3))] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B479;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      479: goto B479;
    else D.Trap('invalid continuation') end;
  B479:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (255);
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    D.Words[D.Check(Int64(v1)+(v3))] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B495, B505;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      495: goto B495;
      505: goto B505;
    else D.Trap('invalid continuation') end;
  B495:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 505;
    D.Enter(14,D.Frame^);
    Exit;
  B505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B515, B541, B546, B547, B567, B576, B585, B591, B594, B602, B611, B619, B622, B634, B646, B648, B652, B654, B663, B669, B672, B681, B690, B692, B699, B702, B711, B713, B717, B719, B723, B738;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      515: goto B515;
      541: goto B541;
      546: goto B546;
      547: goto B547;
      567: goto B567;
      576: goto B576;
      585: goto B585;
      591: goto B591;
      594: goto B594;
      602: goto B602;
      611: goto B611;
      619: goto B619;
      622: goto B622;
      634: goto B634;
      646: goto B646;
      648: goto B648;
      652: goto B652;
      654: goto B654;
      663: goto B663;
      669: goto B669;
      672: goto B672;
      681: goto B681;
      690: goto B690;
      692: goto B692;
      699: goto B699;
      702: goto B702;
      711: goto B711;
      713: goto B713;
      717: goto B717;
      719: goto B719;
      723: goto B723;
      738: goto B738;
    else D.Trap('invalid continuation') end;
  B515:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v4);
    D.ResultWord(61);
    PC := 541;
    D.Invoke(D.Target(2),4);
    Exit;
  B541:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(547); goto B547 end else begin D.Step(546); goto B546 end;
  B546:
    D.ReturnFrame();
    Exit;
  B547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+55)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+56)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+46);
    v5 := D.Check(D.Frame^+9);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 567;
    D.Enter(13,D.Frame^);
    Exit;
  B567:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 576;
    D.Enter(14,D.Frame^);
    Exit;
  B576:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 585;
    D.Enter(14,D.Frame^);
    Exit;
  B585:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(719); goto B719 end else begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B594:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 602;
    D.Enter(15,D.Frame^);
    Exit;
  B602:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 611;
    D.Enter(14,D.Frame^);
    Exit;
  B611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(648); goto B648 end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B622:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 634;
    D.Enter(13,D.Frame^);
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 646;
    D.Enter(13,D.Frame^);
    Exit;
  B646:
    begin D.Step(723); goto B723 end;
  B648:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B652:
    begin D.Step(723); goto B723 end;
  B654:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 663;
    D.Enter(14,D.Frame^);
    Exit;
  B663:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(713); goto B713 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B672:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 681;
    D.Enter(14,D.Frame^);
    Exit;
  B681:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 690;
    D.Enter(14,D.Frame^);
    Exit;
  B690:
    begin D.Step(723); goto B723 end;
  B692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(62) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(702); goto B702 end else begin D.Step(699); goto B699 end;
  B699:
    D.Trap('TRAP 72');
    Exit;
  B702:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 711;
    D.Enter(14,D.Frame^);
    Exit;
  B711:
    begin D.Step(723); goto B723 end;
  B713:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B717:
    begin D.Step(723); goto B723 end;
  B719:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B723:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+54)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 738;
    D.Enter(11,D.Frame^);
    Exit;
  B738:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B739, B746;
  var v1, v2: LongInt;
  begin
    case PC of
      739: goto B739;
      746: goto B746;
    else D.Trap('invalid continuation') end;
  B739:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 746;
    D.Enter(16,D.Frame^);
    Exit;
  B746:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B747, B754;
  var v1, v2: LongInt;
  begin
    case PC of
      747: goto B747;
      754: goto B754;
    else D.Trap('invalid continuation') end;
  B747:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 754;
    D.Enter(16,D.Frame^);
    Exit;
  B754:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B755, B762;
  var v1, v2: LongInt;
  begin
    case PC of
      755: goto B755;
      762: goto B762;
    else D.Trap('invalid continuation') end;
  B755:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 762;
    D.Enter(16,D.Frame^);
    Exit;
  B762:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B763, B770;
  var v1, v2: LongInt;
  begin
    case PC of
      763: goto B763;
      770: goto B770;
    else D.Trap('invalid continuation') end;
  B763:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 770;
    D.Enter(16,D.Frame^);
    Exit;
  B770:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B771, B778;
  var v1, v2: LongInt;
  begin
    case PC of
      771: goto B771;
      778: goto B778;
    else D.Trap('invalid continuation') end;
  B771:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 778;
    D.Enter(16,D.Frame^);
    Exit;
  B778:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B779, B786;
  var v1, v2: LongInt;
  begin
    case PC of
      779: goto B779;
      786: goto B786;
    else D.Trap('invalid continuation') end;
  B779:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 786;
    D.Enter(16,D.Frame^);
    Exit;
  B786:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B787, B799, B801, B808, B822, B824, B832, B834;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      787: goto B787;
      799: goto B799;
      801: goto B801;
      808: goto B808;
      822: goto B822;
      824: goto B824;
      832: goto B832;
      834: goto B834;
    else D.Trap('invalid continuation') end;
  B787:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 < 4);
    if v5=0 then begin D.Step(801); goto B801 end else begin D.Step(799); goto B799 end;
  B799:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(834); goto B834 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v6 and (3);
    if v7=0 then begin D.Step(824); goto B824 end else begin D.Step(822); goto B822 end;
  B822:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := v3 and (3);
    if v4=0 then begin D.Step(834); goto B834 end else begin D.Step(832); goto B832 end;
  B832:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.Bytes[D.ByteIndex(v8,v10)];
    v12 := LongInt(RolDWord(Cardinal(v11),0 and 31));
    v13 := D.Words[D.Check(D.Frame^+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) + (2));
    v16 := D.Bytes[D.ByteIndex(v13,v15)];
    v17 := LongInt(RolDWord(Cardinal(v16),8 and 31));
    v18 := v12 or (v17);
    v19 := D.Words[D.Check(D.Frame^+6)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := LongInt(Int64(v20) + (1));
    v22 := D.Bytes[D.ByteIndex(v19,v21)];
    v23 := LongInt(RolDWord(Cardinal(v22),16 and 31));
    v24 := v18 or (v23);
    v25 := D.Words[D.Check(D.Frame^+6)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Bytes[D.ByteIndex(v25,v26)];
    v28 := LongInt(RolDWord(Cardinal(v27),24 and 31));
    v29 := v24 or (v28);
    D.Words[D.Check(Int64(v7)+0)] := v29;
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := D.Words[D.Check(Int64(v30)+1)];
    if v31=$7FFFFF80 then D.Trap('NIL');
    v32 := LongInt(Int64(v31) + (6));
    Inc(D.Words[D.Check(v32)],4);
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := D.Words[D.Check(Int64(v33)+1)];
    if v34=$7FFFFF80 then D.Trap('NIL');
    v35 := LongInt(Int64(v34) + (7));
    Dec(D.Words[D.Check(v35)],4);
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := LongInt(Int64(v36) + (2));
    Dec(D.Words[D.Check(v37)],4);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B902, B909, B911;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      902: goto B902;
      909: goto B909;
      911: goto B911;
    else D.Trap('invalid continuation') end;
  B902:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(911); goto B911 end else begin D.Step(909); goto B909 end;
  B909:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B911:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := v7 and (255);
    v9 := LongInt(RorDWord(Cardinal(v8),8 and 31));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := v10 and (65280);
    v12 := LongInt(RolDWord(Cardinal(v11),8 and 31));
    v13 := v9 or (v12);
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := v14 and (16711680);
    v16 := LongInt(RorDWord(Cardinal(v15),8 and 31));
    v17 := v13 or (v16);
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := v18 and (-16777216);
    v20 := LongInt(RolDWord(Cardinal(v19),8 and 31));
    v21 := v17 or (v20);
    D.Words[D.Check(Int64(v6)+0)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v22)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B958, B967, B970, B972, B977, B980, B983, B985, B999, B1002, B1005, B1007, B1012, B1020, B1043, B1077, B1080, B1083, B1085, B1093, B1096, B1099, B1101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      958: goto B958;
      967: goto B967;
      970: goto B970;
      972: goto B972;
      977: goto B977;
      980: goto B980;
      983: goto B983;
      985: goto B985;
      999: goto B999;
      1002: goto B1002;
      1005: goto B1005;
      1007: goto B1007;
      1012: goto B1012;
      1020: goto B1020;
      1043: goto B1043;
      1077: goto B1077;
      1080: goto B1080;
      1083: goto B1083;
      1085: goto B1085;
      1093: goto B1093;
      1096: goto B1096;
      1099: goto B1099;
      1101: goto B1101;
    else D.Trap('invalid continuation') end;
  B958:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 967;
    D.Enter(23,D.Frame^);
    Exit;
  B967:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(972); goto B972 end else begin D.Step(970); goto B970 end;
  B970:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(985); goto B985 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(983); goto B983 end else begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 983;
    D.Enter(17,D.Frame^);
    Exit;
  B983:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 < v7);
    if v8=0 then begin D.Step(1007); goto B1007 end else begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1005); goto B1005 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1005;
    D.Enter(17,D.Frame^);
    Exit;
  B1005:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1012); goto B1012 end;
  B1012:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(1043); goto B1043 end else begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (2));
    v11 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v10)],v11);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1007); goto B1007 end;
  B1043:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    Dec(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    Dec(D.Words[D.Check(v6)],v9);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v11)+7)] := 0;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v12)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := v17 and (3);
    if v18=0 then begin D.Step(1085); goto B1085 end else begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1080); goto B1080 end;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1083;
    D.Enter(17,D.Frame^);
    Exit;
  B1083:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := v3 and (3);
    if v4=0 then begin D.Step(1007); goto B1007 end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1099); goto B1099 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1099;
    D.Enter(17,D.Frame^);
    Exit;
  B1099:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1101:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1103, B1111, B1114, B1116, B1122, B1125, B1127, B1131, B1134, B1136;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1103: goto B1103;
      1111: goto B1111;
      1114: goto B1114;
      1116: goto B1116;
      1122: goto B1122;
      1125: goto B1125;
      1127: goto B1127;
      1131: goto B1131;
      1134: goto B1134;
      1136: goto B1136;
    else D.Trap('invalid continuation') end;
  B1103:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1111;
    D.Enter(23,D.Frame^);
    Exit;
  B1111:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1116); goto B1116 end else begin D.Step(1114); goto B1114 end;
  B1114:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(1) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1127); goto B1127 end else begin D.Step(1122); goto B1122 end;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1125;
    D.Enter(18,D.Frame^);
    Exit;
  B1125:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1131;
    D.Enter(24,D.Frame^);
    Exit;
  B1131:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1134); goto B1134 end;
  B1134:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1136:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1138, B1153, B1156, B1158, B1164, B1171, B1185, B1188, B1190, B1198, B1201, B1203, B1212, B1217, B1222, B1236, B1261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1138: goto B1138;
      1153: goto B1153;
      1156: goto B1156;
      1158: goto B1158;
      1164: goto B1164;
      1171: goto B1171;
      1185: goto B1185;
      1188: goto B1188;
      1190: goto B1190;
      1198: goto B1198;
      1201: goto B1201;
      1203: goto B1203;
      1212: goto B1212;
      1217: goto B1217;
      1222: goto B1222;
      1236: goto B1236;
      1261: goto B1261;
    else D.Trap('invalid continuation') end;
  B1138:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1153); goto B1153 end;
  B1153:
    D.Trap('TRAP 72');
    Exit;
  B1156:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1261); goto B1261 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v6 and (3);
    if v7=0 then begin D.Step(1190); goto B1190 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1188;
    D.Enter(17,D.Frame^);
    Exit;
  B1188:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := v3 and (3);
    if v4=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1198); goto B1198 end;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1201;
    D.Enter(17,D.Frame^);
    Exit;
  B1201:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1217); goto B1217 end else begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1222); goto B1222 end;
  B1217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1222); goto B1222 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1236;
    D.Invoke(D.Target(2),1);
    Exit;
  B1236:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (6));
    v9 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v12)],v13);
    begin D.Step(1158); goto B1158 end;
  B1261:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1263, B1273, B1276, B1277, B1282, B1285, B1286, B1291, B1294, B1295, B1303, B1306, B1307, B1312, B1315, B1316, B1324, B1327, B1328, B1336, B1339, B1340, B1345, B1348, B1349, B1357, B1360, B1361, B1364, B1367, B1368, B1371, B1374, B1375, B1381, B1384, B1397, B1402, B1403, B1436, B1452, B1474, B1477, B1485, B1486, B1495, B1503;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1263: goto B1263;
      1273: goto B1273;
      1276: goto B1276;
      1277: goto B1277;
      1282: goto B1282;
      1285: goto B1285;
      1286: goto B1286;
      1291: goto B1291;
      1294: goto B1294;
      1295: goto B1295;
      1303: goto B1303;
      1306: goto B1306;
      1307: goto B1307;
      1312: goto B1312;
      1315: goto B1315;
      1316: goto B1316;
      1324: goto B1324;
      1327: goto B1327;
      1328: goto B1328;
      1336: goto B1336;
      1339: goto B1339;
      1340: goto B1340;
      1345: goto B1345;
      1348: goto B1348;
      1349: goto B1349;
      1357: goto B1357;
      1360: goto B1360;
      1361: goto B1361;
      1364: goto B1364;
      1367: goto B1367;
      1368: goto B1368;
      1371: goto B1371;
      1374: goto B1374;
      1375: goto B1375;
      1381: goto B1381;
      1384: goto B1384;
      1397: goto B1397;
      1402: goto B1402;
      1403: goto B1403;
      1436: goto B1436;
      1452: goto B1452;
      1474: goto B1474;
      1477: goto B1477;
      1485: goto B1485;
      1486: goto B1486;
      1495: goto B1495;
      1503: goto B1503;
    else D.Trap('invalid continuation') end;
  B1263:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1273;
    D.Enter(23,D.Frame^);
    Exit;
  B1273:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1276); goto B1276 end;
  B1276:
    D.ReturnFrame();
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1285;
    D.Enter(19,D.Frame^);
    Exit;
  B1285:
    D.ReturnFrame();
    Exit;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1291;
    D.Enter(23,D.Frame^);
    Exit;
  B1291:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1295); goto B1295 end else begin D.Step(1294); goto B1294 end;
  B1294:
    D.ReturnFrame();
    Exit;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1303); goto B1303 end;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1306;
    D.Enter(20,D.Frame^);
    Exit;
  B1306:
    D.ReturnFrame();
    Exit;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1312;
    D.Enter(23,D.Frame^);
    Exit;
  B1312:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1315); goto B1315 end;
  B1315:
    D.ReturnFrame();
    Exit;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1327;
    D.Enter(21,D.Frame^);
    Exit;
  B1327:
    D.ReturnFrame();
    Exit;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1339;
    D.Enter(21,D.Frame^);
    Exit;
  B1339:
    D.ReturnFrame();
    Exit;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1345;
    D.Enter(23,D.Frame^);
    Exit;
  B1345:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1348); goto B1348 end;
  B1348:
    D.ReturnFrame();
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(1361); goto B1361 end else begin D.Step(1357); goto B1357 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1360;
    D.Enter(22,D.Frame^);
    Exit;
  B1360:
    D.ReturnFrame();
    Exit;
  B1361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1364;
    D.Enter(25,D.Frame^);
    Exit;
  B1364:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1368); goto B1368 end else begin D.Step(1367); goto B1367 end;
  B1367:
    D.ReturnFrame();
    Exit;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1371;
    D.Enter(25,D.Frame^);
    Exit;
  B1371:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1374); goto B1374 end;
  B1374:
    D.ReturnFrame();
    Exit;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (3);
    if v3=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1381); goto B1381 end;
  B1381:
    D.Trap('TRAP 72');
    Exit;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(10) + (v5));
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1397;
    D.Invoke(D.Target(2),4);
    Exit;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1403); goto B1403 end else begin D.Step(1402); goto B1402 end;
  B1402:
    D.ReturnFrame();
    Exit;
  B1403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v7)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := LongInt(Int64(10) + (v15));
    D.Words[D.Check(Int64(v14)+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := Ord(v17=0);
    if v18=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (7));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(1486); goto B1486 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v4)+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(Int64(v7)+8)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1474;
    D.Enter(26,D.Frame^);
    Exit;
  B1474:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1485;
    D.Invoke(D.Target(2),5);
    Exit;
  B1485:
    D.ReturnFrame();
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1495;
    D.Invoke(D.Target(2),18);
    Exit;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (12));
    D.ResultWord(v3);
    PC := 1503;
    D.Invoke(D.Target(1),12);
    Exit;
  B1503:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1504, B1524, B1525, B1535, B1536, B1546, B1547, B1557, B1558, B1566, B1569, B1570, B1584, B1587, B1590, B1591, B1599, B1602, B1603, B1613, B1616, B1622, B1625, B1631, B1643, B1652, B1653, B1676, B1679, B1694, B1702, B1717, B1725, B1728, B1729, B1737, B1740, B1741, B1743, B1751, B1752, B1761, B1769, B1772, B1773, B1783, B1786, B1794, B1797, B1798, B1806, B1809, B1810, B1818, B1821, B1822, B1833, B1834, B1836, B1844, B1845;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1504: goto B1504;
      1524: goto B1524;
      1525: goto B1525;
      1535: goto B1535;
      1536: goto B1536;
      1546: goto B1546;
      1547: goto B1547;
      1557: goto B1557;
      1558: goto B1558;
      1566: goto B1566;
      1569: goto B1569;
      1570: goto B1570;
      1584: goto B1584;
      1587: goto B1587;
      1590: goto B1590;
      1591: goto B1591;
      1599: goto B1599;
      1602: goto B1602;
      1603: goto B1603;
      1613: goto B1613;
      1616: goto B1616;
      1622: goto B1622;
      1625: goto B1625;
      1631: goto B1631;
      1643: goto B1643;
      1652: goto B1652;
      1653: goto B1653;
      1676: goto B1676;
      1679: goto B1679;
      1694: goto B1694;
      1702: goto B1702;
      1717: goto B1717;
      1725: goto B1725;
      1728: goto B1728;
      1729: goto B1729;
      1737: goto B1737;
      1740: goto B1740;
      1741: goto B1741;
      1743: goto B1743;
      1751: goto B1751;
      1752: goto B1752;
      1761: goto B1761;
      1769: goto B1769;
      1772: goto B1772;
      1773: goto B1773;
      1783: goto B1783;
      1786: goto B1786;
      1794: goto B1794;
      1797: goto B1797;
      1798: goto B1798;
      1806: goto B1806;
      1809: goto B1809;
      1810: goto B1810;
      1818: goto B1818;
      1821: goto B1821;
      1822: goto B1822;
      1833: goto B1833;
      1834: goto B1834;
      1836: goto B1836;
      1844: goto B1844;
      1845: goto B1845;
    else D.Trap('invalid continuation') end;
  B1504:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+22)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1524); goto B1524 end;
  B1524:
    D.ReturnFrame();
    Exit;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(1536); goto B1536 end else begin D.Step(1535); goto B1535 end;
  B1535:
    D.ReturnFrame();
    Exit;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(1547); goto B1547 end else begin D.Step(1546); goto B1546 end;
  B1546:
    D.ReturnFrame();
    Exit;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(1558); goto B1558 end else begin D.Step(1557); goto B1557 end;
  B1557:
    D.ReturnFrame();
    Exit;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+30);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1566;
    D.Enter(23,D.Frame^);
    Exit;
  B1566:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1569); goto B1569 end;
  B1569:
    D.ReturnFrame();
    Exit;
  B1570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+16)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+30)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1752); goto B1752 end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1587;
    D.Enter(25,D.Frame^);
    Exit;
  B1587:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1590); goto B1590 end;
  B1590:
    D.ReturnFrame();
    Exit;
  B1591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1599;
    D.Enter(23,D.Frame^);
    Exit;
  B1599:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1602); goto B1602 end;
  B1602:
    D.ReturnFrame();
    Exit;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := Ord((v3>=0) and (v3<=4));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1741); goto B1741 end else begin D.Step(1613); goto B1613 end;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (3);
    if v3=0 then begin D.Step(1625); goto B1625 end else begin D.Step(1622); goto B1622 end;
  B1622:
    D.Trap('TRAP 72');
    Exit;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1643;
    D.Invoke(D.Target(2),4);
    Exit;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1652); goto B1652 end;
  B1652:
    D.ReturnFrame();
    Exit;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v2)+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+16)];
    v10 := D.Words[D.Check(Int64(v8)+17)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1676;
    D.Enter(26,D.Frame^);
    Exit;
  B1676:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1743); goto B1743 end else begin D.Step(1679); goto B1679 end;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 1694;
    D.Invoke(D.Target(2),5);
    Exit;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+17)] := v3;
    D.ReturnFrame();
    Exit;
  B1702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+16)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+17)] := v5;
    begin D.Step(1743); goto B1743 end;
  B1717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1725;
    D.Enter(23,D.Frame^);
    Exit;
  B1725:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1728); goto B1728 end;
  B1728:
    D.ReturnFrame();
    Exit;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+33);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1737;
    D.Enter(23,D.Frame^);
    Exit;
  B1737:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1743); goto B1743 end else begin D.Step(1740); goto B1740 end;
  B1740:
    D.ReturnFrame();
    Exit;
  B1741:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B1743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+21);
    D.ResultWord(v3);
    PC := 1751;
    D.Invoke(D.Target(1),12);
    Exit;
  B1751:
    D.ReturnFrame();
    Exit;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+30)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(1845); goto B1845 end else begin D.Step(1761); goto B1761 end;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1769;
    D.Enter(23,D.Frame^);
    Exit;
  B1769:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1772); goto B1772 end;
  B1772:
    D.ReturnFrame();
    Exit;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1834); goto B1834 end else begin D.Step(1783); goto B1783 end;
  B1783:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1794;
    D.Enter(23,D.Frame^);
    Exit;
  B1794:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1798); goto B1798 end else begin D.Step(1797); goto B1797 end;
  B1797:
    D.ReturnFrame();
    Exit;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+33);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1806;
    D.Enter(23,D.Frame^);
    Exit;
  B1806:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1836); goto B1836 end else begin D.Step(1809); goto B1809 end;
  B1809:
    D.ReturnFrame();
    Exit;
  B1810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+29);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1818;
    D.Enter(23,D.Frame^);
    Exit;
  B1818:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1822); goto B1822 end else begin D.Step(1821); goto B1821 end;
  B1821:
    D.ReturnFrame();
    Exit;
  B1822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+29)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(62) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1836); goto B1836 end else begin D.Step(1833); goto B1833 end;
  B1833:
    D.ReturnFrame();
    Exit;
  B1834:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B1836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+21);
    D.ResultWord(v3);
    PC := 1844;
    D.Invoke(D.Target(1),12);
    Exit;
  B1844:
    D.ReturnFrame();
    Exit;
  B1845:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1846, B1880, B1881, B1889, B1890, B1896, B1897, B1903, B1906, B1907, B1912, B1915, B1916, B1920, B1923, B1924, B1929, B1937, B1940, B1948, B1949;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1846: goto B1846;
      1880: goto B1880;
      1881: goto B1881;
      1889: goto B1889;
      1890: goto B1890;
      1896: goto B1896;
      1897: goto B1897;
      1903: goto B1903;
      1906: goto B1906;
      1907: goto B1907;
      1912: goto B1912;
      1915: goto B1915;
      1916: goto B1916;
      1920: goto B1920;
      1923: goto B1923;
      1924: goto B1924;
      1929: goto B1929;
      1937: goto B1937;
      1940: goto B1940;
      1948: goto B1948;
      1949: goto B1949;
    else D.Trap('invalid continuation') end;
  B1846:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+5)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := v16 and (3);
    if v17=0 then begin D.Step(1881); goto B1881 end else begin D.Step(1880); goto B1880 end;
  B1880:
    D.ReturnFrame();
    Exit;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and (3);
    if v4=0 then begin D.Step(1890); goto B1890 end else begin D.Step(1889); goto B1889 end;
  B1889:
    D.ReturnFrame();
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (3);
    if v3=0 then begin D.Step(1897); goto B1897 end else begin D.Step(1896); goto B1896 end;
  B1896:
    D.ReturnFrame();
    Exit;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1903;
    D.Enter(23,D.Frame^);
    Exit;
  B1903:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1906); goto B1906 end;
  B1906:
    D.ReturnFrame();
    Exit;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1912;
    D.Enter(23,D.Frame^);
    Exit;
  B1912:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1916); goto B1916 end else begin D.Step(1915); goto B1915 end;
  B1915:
    D.ReturnFrame();
    Exit;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1924); goto B1924 end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1923;
    D.Enter(27,D.Frame^);
    Exit;
  B1923:
    D.ReturnFrame();
    Exit;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1949); goto B1949 end else begin D.Step(1929); goto B1929 end;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+25);
    D.ResultWord(v3);
    PC := 1937;
    D.Invoke(D.Target(1),15);
    Exit;
  B1937:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1940;
    D.Enter(28,D.Frame^);
    Exit;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+25);
    D.ResultWord(v3);
    PC := 1948;
    D.Invoke(D.Target(1),12);
    Exit;
  B1948:
    D.ReturnFrame();
    Exit;
  B1949:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1950, B1962, B1969, B1993, B2000, B2008;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1950: goto B1950;
      1962: goto B1962;
      1969: goto B1969;
      1993: goto B1993;
      2000: goto B2000;
      2008: goto B2008;
    else D.Trap('invalid continuation') end;
  B1950:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    PC := 1962;
    D.Invoke(D.Target(1),12);
    Exit;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    PC := 1969;
    D.Invoke(D.Target(1),15);
    Exit;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(Int64(v11)+8)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 1993;
    D.IndirectCall();
    Exit;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    PC := 2000;
    D.Invoke(D.Target(2),19);
    Exit;
  B2000:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2008;
    D.Invoke(D.Target(2),5);
    Exit;
  B2008:
    begin D.Step(1962); goto B1962 end;
  end;
  procedure Routine31;
  label B2010, B2024, B2032;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2010: goto B2010;
      2024: goto B2024;
      2032: goto B2032;
    else D.Trap('invalid continuation') end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+18);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Check(Int64(v5)+25);
    D.ResultWord(v6);
    PC := 2024;
    D.Invoke(D.Target(1),12);
    Exit;
  B2024:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+34);
    D.ResultWord(v3);
    PC := 2032;
    D.Invoke(D.Target(1),12);
    Exit;
  B2032:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2033, B2050, B2059, B2068, B2079, B2090, B2101, B2109, B2117, B2147, B2171;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2033: goto B2033;
      2050: goto B2050;
      2059: goto B2059;
      2068: goto B2068;
      2079: goto B2079;
      2090: goto B2090;
      2101: goto B2101;
      2109: goto B2109;
      2117: goto B2117;
      2147: goto B2147;
      2171: goto B2171;
    else D.Trap('invalid continuation') end;
  B2033:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+18)];
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 2050;
    D.Enter(13,D.Frame^);
    Exit;
  B2050:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2059;
    D.Enter(14,D.Frame^);
    Exit;
  B2059:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 2068;
    D.Enter(14,D.Frame^);
    Exit;
  B2068:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 2079;
    D.Enter(13,D.Frame^);
    Exit;
  B2079:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 2090;
    D.Enter(13,D.Frame^);
    Exit;
  B2090:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 2101;
    D.Enter(13,D.Frame^);
    Exit;
  B2101:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    PC := 2109;
    D.Enter(15,D.Frame^);
    Exit;
  B2109:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    PC := 2117;
    D.Enter(15,D.Frame^);
    Exit;
  B2117:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v2)+20)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v7)+19)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+56)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := D.Check(Int64(v15)+57);
    D.ResultWord(v16);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 2147;
    D.Invoke(D.Target(1),11);
    Exit;
  B2147:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+11)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 2171;
    D.Enter(12,D.Frame^);
    Exit;
  B2171:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2174, B2193, B2196, B2212, B2218, B2221, B2226, B2232, B2238, B2245, B2254, B2265, B2267, B2273, B2275, B2278, B2284, B2289, B2295, B2306, B2308, B2314, B2320, B2325, B2328, B2341, B2349, B2357, B2364, B2377, B2390, B2392, B2395, B2399, B2448, B2450, B2457, B2465, B2472, B2511, B2513, B2519, B2523, B2525, B2528, B2532;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2174: goto B2174;
      2193: goto B2193;
      2196: goto B2196;
      2212: goto B2212;
      2218: goto B2218;
      2221: goto B2221;
      2226: goto B2226;
      2232: goto B2232;
      2238: goto B2238;
      2245: goto B2245;
      2254: goto B2254;
      2265: goto B2265;
      2267: goto B2267;
      2273: goto B2273;
      2275: goto B2275;
      2278: goto B2278;
      2284: goto B2284;
      2289: goto B2289;
      2295: goto B2295;
      2306: goto B2306;
      2308: goto B2308;
      2314: goto B2314;
      2320: goto B2320;
      2325: goto B2325;
      2328: goto B2328;
      2341: goto B2341;
      2349: goto B2349;
      2357: goto B2357;
      2364: goto B2364;
      2377: goto B2377;
      2390: goto B2390;
      2392: goto B2392;
      2395: goto B2395;
      2399: goto B2399;
      2448: goto B2448;
      2450: goto B2450;
      2457: goto B2457;
      2465: goto B2465;
      2472: goto B2472;
      2511: goto B2511;
      2513: goto B2513;
      2519: goto B2519;
      2523: goto B2523;
      2525: goto B2525;
      2528: goto B2528;
      2532: goto B2532;
    else D.Trap('invalid continuation') end;
  B2174:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(61);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 1329);
    if v5=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2193); goto B2193 end;
  B2193:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B2196:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Check(Int64(v7)+34);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2212;
    D.Invoke(D.Target(1),16);
    Exit;
  B2212:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2221); goto B2221 end else begin D.Step(2218); goto B2218 end;
  B2218:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B2221:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2232); goto B2232 end else begin D.Step(2226); goto B2226 end;
  B2226:
    D.ResultWord(-2147483135);
    D.ReturnFrame();
    Exit;
  B2232:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 2238;
    D.Invoke(D.Target(1),11);
    Exit;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    PC := 2245;
    D.Invoke(D.Target(1),15);
    Exit;
  B2245:
    D.Words[D.Check(D.Frame^+11)] := 200;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2273); goto B2273 end else begin D.Step(2254); goto B2254 end;
  B2254:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(2273); goto B2273 end else begin D.Step(2265); goto B2265 end;
  B2265:
    PC := 2267;
    D.Enter(31,D.Frame^);
    Exit;
  B2267:
    D.ResultWord(-2147483135);
    D.ReturnFrame();
    Exit;
  B2273:
    PC := 2275;
    D.Enter(32,D.Frame^);
    Exit;
  B2275:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2513); goto B2513 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+57);
    D.ResultWord(v2);
    PC := 2284;
    D.Invoke(D.Target(1),15);
    Exit;
  B2284:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2513); goto B2513 end else begin D.Step(2289); goto B2289 end;
  B2289:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2295); goto B2295 end;
  B2295:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(2314); goto B2314 end else begin D.Step(2306); goto B2306 end;
  B2306:
    PC := 2308;
    D.Enter(31,D.Frame^);
    Exit;
  B2308:
    D.ResultWord(-2147483135);
    D.ReturnFrame();
    Exit;
  B2314:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 200);
    if v2=0 then begin D.Step(2328); goto B2328 end else begin D.Step(2320); goto B2320 end;
  B2320:
    D.Words[D.Check(D.Frame^+11)] := 200;
    begin D.Step(2328); goto B2328 end;
  B2325:
    D.Words[D.Check(D.Frame^+11)] := 200;
    begin D.Step(2328); goto B2328 end;
  B2328:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+13)] := v1;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+25);
    D.ResultWord(v4);
    PC := 2341;
    D.Invoke(D.Target(1),12);
    Exit;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+21);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2349;
    D.Invoke(D.Target(1),16);
    Exit;
  B2349:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2395); goto B2395 end else begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    PC := 2364;
    D.Invoke(D.Target(1),15);
    Exit;
  B2364:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+23)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2390); goto B2390 end else begin D.Step(2377); goto B2377 end;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2390;
    D.Invoke(D.Target(2),5);
    Exit;
  B2390:
    PC := 2392;
    D.Enter(31,D.Frame^);
    Exit;
  B2392:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B2395:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2450); goto B2450 end else begin D.Step(2399); goto B2399 end;
  B2399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+16)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+17)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+30)];
    D.Words[D.Check(Int64(v11)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+31)];
    D.Words[D.Check(Int64(v14)+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Check(Int64(v17)+18);
    Inc(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Check(D.Frame^+7)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Check(Int64(v19)+34);
    D.ResultWord(v20);
    PC := 2448;
    D.Invoke(D.Target(1),12);
    Exit;
  B2448:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+25);
    D.ResultWord(v2);
    PC := 2457;
    D.Invoke(D.Target(1),15);
    Exit;
  B2457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2513); goto B2513 end else begin D.Step(2465); goto B2465 end;
  B2465:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+21);
    D.ResultWord(v2);
    PC := 2472;
    D.Invoke(D.Target(1),15);
    Exit;
  B2472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+16)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+17)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+30)];
    D.Words[D.Check(Int64(v11)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+31)];
    D.Words[D.Check(Int64(v14)+6)] := v16;
    PC := 2511;
    D.Enter(31,D.Frame^);
    Exit;
  B2511:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2513:
    v1 := -(1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2519;
    D.Invoke(D.Target(1),16);
    Exit;
  B2519:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2528); goto B2528 end else begin D.Step(2523); goto B2523 end;
  B2523:
    PC := 2525;
    D.Enter(31,D.Frame^);
    Exit;
  B2525:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B2528:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 2532;
    D.Invoke(D.Target(1),12);
    Exit;
  B2532:
    begin D.Step(2245); goto B2245 end;
  end;
  procedure Routine6;
  label B2535, B2548, B2553, B2554, B2569, B2578, B2587, B2595, B2604, B2631;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2535: goto B2535;
      2548: goto B2548;
      2553: goto B2553;
      2554: goto B2554;
      2569: goto B2569;
      2578: goto B2578;
      2587: goto B2587;
      2595: goto B2595;
      2604: goto B2604;
      2631: goto B2631;
    else D.Trap('invalid continuation') end;
  B2535:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(61);
    PC := 2548;
    D.Invoke(D.Target(2),4);
    Exit;
  B2548:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2554); goto B2554 end else begin D.Step(2553); goto B2553 end;
  B2553:
    D.ReturnFrame();
    Exit;
  B2554:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2569;
    D.Enter(13,D.Frame^);
    Exit;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2578;
    D.Enter(14,D.Frame^);
    Exit;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2587;
    D.Enter(14,D.Frame^);
    Exit;
  B2587:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 2595;
    D.Enter(15,D.Frame^);
    Exit;
  B2595:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2604;
    D.Enter(14,D.Frame^);
    Exit;
  B2604:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+54)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+55);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v4,v5,2);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+11)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+11)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 2631;
    D.Enter(11,D.Frame^);
    Exit;
  B2631:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2632, B2644, B2649, B2650, B2665, B2674, B2683, B2691, B2700, B2730;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2632: goto B2632;
      2644: goto B2644;
      2649: goto B2649;
      2650: goto B2650;
      2665: goto B2665;
      2674: goto B2674;
      2683: goto B2683;
      2691: goto B2691;
      2700: goto B2700;
      2730: goto B2730;
    else D.Trap('invalid continuation') end;
  B2632:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(61);
    PC := 2644;
    D.Invoke(D.Target(2),4);
    Exit;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2650); goto B2650 end else begin D.Step(2649); goto B2649 end;
  B2649:
    D.ReturnFrame();
    Exit;
  B2650:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2665;
    D.Enter(13,D.Frame^);
    Exit;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2674;
    D.Enter(14,D.Frame^);
    Exit;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2683;
    D.Enter(14,D.Frame^);
    Exit;
  B2683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 2691;
    D.Enter(15,D.Frame^);
    Exit;
  B2691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+46);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2700;
    D.Enter(14,D.Frame^);
    Exit;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+54)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+55)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+56)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+11)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+11)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 2730;
    D.Enter(11,D.Frame^);
    Exit;
  B2730:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2731, B2738, B2741;
  var v1, v2: LongInt;
  begin
    case PC of
      2731: goto B2731;
      2738: goto B2738;
      2741: goto B2741;
    else D.Trap('invalid continuation') end;
  B2731:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(38);
    PC := 2738;
    D.Invoke(D.Target(2),5);
    Exit;
  B2738:
    PC := 2741;
    D.Invoke(D.Target(1),7);
    Exit;
  B2741:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2742, B2753, B2764, B2775, B2786;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2742: goto B2742;
      2753: goto B2753;
      2764: goto B2764;
      2775: goto B2775;
      2786: goto B2786;
    else D.Trap('invalid continuation') end;
  B2742:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2753;
    D.Invoke(D.Target(1),11);
    Exit;
  B2753:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+21);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 2764;
    D.Invoke(D.Target(1),11);
    Exit;
  B2764:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+34);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 2775;
    D.Invoke(D.Target(1),11);
    Exit;
  B2775:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+25);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 2786;
    D.Invoke(D.Target(1),11);
    Exit;
  B2786:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2787, B2797, B2800, B2803, B2809, B2815, B2817, B2820, B2895, B2905, B2909, B2911, B2913, B2927, B2931, B2936, B2939, B2941, B2955, B2965, B2969, B2972;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      2787: goto B2787;
      2797: goto B2797;
      2800: goto B2800;
      2803: goto B2803;
      2809: goto B2809;
      2815: goto B2815;
      2817: goto B2817;
      2820: goto B2820;
      2895: goto B2895;
      2905: goto B2905;
      2909: goto B2909;
      2911: goto B2911;
      2913: goto B2913;
      2927: goto B2927;
      2931: goto B2931;
      2936: goto B2936;
      2939: goto B2939;
      2941: goto B2941;
      2955: goto B2955;
      2965: goto B2965;
      2969: goto B2969;
      2972: goto B2972;
    else D.Trap('invalid continuation') end;
  B2787:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(2800); goto B2800 end else begin D.Step(2797); goto B2797 end;
  B2797:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2800:
    PC := 2803;
    D.Invoke(D.Target(1),6);
    Exit;
  B2803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 2809;
    D.Invoke(D.Target(2),4);
    Exit;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2820); goto B2820 end else begin D.Step(2815); goto B2815 end;
  B2815:
    PC := 2817;
    D.Enter(33,D.Frame^);
    Exit;
  B2817:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B2820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(Int64(v4)+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Words[D.Check(Int64(v8)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.Words[D.Check(Int64(v12)+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.Words[D.Check(Int64(v16)+8)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    D.Words[D.Check(Int64(v20)+3)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+1)];
    D.Words[D.Check(Int64(v24)+4)] := v26;
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := D.Words[D.Check(Int64(v29)+6)];
    D.Words[D.Check(Int64(v28)+9)] := v30;
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(Int64(v31)+0)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v32)+18)] := v33;
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Check(Int64(v34)+0)];
    if v35=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v35)+11)] := 2147483520;
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    if v37=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v37)+16)] := 2147483520;
    v38 := D.Words[D.Check(D.Frame^+5)];
    v39 := D.Words[D.Check(Int64(v38)+0)];
    if v39=$7FFFFF80 then D.Trap('NIL');
    v40 := -(1);
    D.Words[D.Check(Int64(v39)+17)] := v40;
    PC := 2895;
    D.Enter(34,D.Frame^);
    Exit;
  B2895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Token(0,29);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2905;
    D.Invoke(D.Target(7),2);
    Exit;
  B2905:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(2913); goto B2913 end else begin D.Step(2909); goto B2909 end;
  B2909:
    PC := 2911;
    D.Enter(33,D.Frame^);
    Exit;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Token(0,30);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1024);
    PC := 2927;
    D.Invoke(D.Target(1),41);
    Exit;
  B2927:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(2941); goto B2941 end else begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2936;
    D.Invoke(D.Target(7),3);
    Exit;
  B2936:
    v1 := D.Argument();
    PC := 2939;
    D.Enter(33,D.Frame^);
    Exit;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+2)] := 1329;
    v3 := D.Global(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2955;
    D.Invoke(D.Target(2),18);
    Exit;
  B2955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.ResultWord(v5);
    PC := 2965;
    D.Invoke(D.Target(1),2);
    Exit;
  B2965:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 2969;
    D.Invoke(D.Target(1),15);
    Exit;
  B2969:
    PC := 2972;
    D.Invoke(D.Target(1),7);
    Exit;
  B2972:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B2974, B2978;
  var v1: LongInt;
  begin
    case PC of
      2974: goto B2974;
      2978: goto B2978;
    else D.Trap('invalid continuation') end;
  B2974:
    v1 := D.Argument();
    D.Store(v1);
    D.Trap('TRAP 70');
    Exit;
  B2978:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2979;
  begin
    case PC of
      2979: goto B2979;
    else D.Trap('invalid continuation') end;
  B2979:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2984, B2996, B2999, B3005;
  var v1: LongInt;
  begin
    case PC of
      2984: goto B2984;
      2996: goto B2996;
      2999: goto B2999;
      3005: goto B3005;
    else D.Trap('invalid continuation') end;
  B2984:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2996;
    D.Invoke(D.Target(1),11);
    Exit;
  B2996:
    PC := 2999;
    D.Invoke(D.Target(1),33);
    Exit;
  B2999:
    v1 := D.Token(0,35);
    D.ResultWord(v1);
    PC := 3005;
    D.Invoke(D.Target(1),40);
    Exit;
  B3005:
    v1 := D.Argument();
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    144..152: Routine9;
    153..180: Routine10;
    181..289: Routine11;
    290..356: Routine12;
    357..367: Routine2;
    410..410: Routine13;
    454..464: Routine3;
    479..479: Routine14;
    495..505: Routine15;
    515..738: Routine16;
    739..746: Routine17;
    747..754: Routine18;
    755..762: Routine19;
    763..770: Routine20;
    771..778: Routine21;
    779..786: Routine22;
    787..834: Routine23;
    902..911: Routine1;
    958..1101: Routine24;
    1103..1136: Routine25;
    1138..1261: Routine26;
    1263..1503: Routine27;
    1504..1845: Routine28;
    1846..1949: Routine29;
    1950..2008: Routine30;
    2010..2032: Routine31;
    2033..2171: Routine32;
    2174..2532: Routine4;
    2535..2631: Routine6;
    2632..2730: Routine5;
    2731..2741: Routine33;
    2742..2786: Routine34;
    2787..2972: Routine7;
    2974..2978: Routine8;
    2979..2979: Routine35;
    2984..3005: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

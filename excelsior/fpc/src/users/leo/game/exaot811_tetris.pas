unit ExAot811_tetris;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/tetris.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init811(var Image: TCodeModule);
procedure Run811(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init811(var Image: TCodeModule);
  const DataBytes: array[0..451] of Byte = (
    116,101,116,114,105,115,0,0,140,0,0,0,222,0,0,0,48,1,0,0,130,1,0,0,67,111,110,103,114,97,116,117,
    108,97,116,105,111,110,115,33,32,89,111,117,32,104,97,118,101,32,98,101,115,116,32,114,101,115,117,108,116,46,0,0,
    80,108,101,97,115,101,44,32,101,110,116,101,114,32,121,111,117,114,32,110,97,109,101,58,0,0,0,0,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,0,0,0,0,116,101,116,114,105,115,46,98,101,115,116,0,114,119,0,0,
    115,99,111,114,101,0,0,0,37,53,100,0,84,104,101,32,98,101,115,116,32,105,115,58,0,0,0,0,37,49,53,115,
    32,37,52,100,0,0,0,0,32,32,71,97,109,101,32,79,86,69,82,32,32,32,0,0,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,0,0,70,79,78,84,49,48,46,102,110,116,0,0,114,119,0,0,116,101,116,114,105,115,46,98,
    101,115,116,0,114,119,0,0,65,114,101,32,121,111,117,32,114,101,97,100,121,63,0,0,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,0,0,184,15,0,0,76,0,0,0,116,0,0,0,125,0,0,0,217,1,0,0,29,2,0,0,
    214,2,0,0,220,2,0,0,60,4,0,0,208,5,0,0,100,7,0,0,210,8,0,0,62,10,0,0,222,10,0,0,
    187,10,0,0,252,11,0,0,87,12,0,0,86,13,0,0,8,15,0,0,18,0,0,0,0,12,0,0,15,0,0,0,
    50,0,0,0,8,0,0,0,14,0,0,0,7,0,0,0,56,0,0,0,6,0,0,0,240,0,0,0,5,0,0,0,
    0,1,0,0);

  begin with Image do begin
    Name := 'tetris'; Path := Name+'.pas';
    Pool := 82; Procs := 19; Code := Procs;
    Multi := 6; Extra := 3688;
    Globals := 31; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 6;
    Imports[2].Target := 267;
    Imports[3].Target := 43;
    Imports[4].Target := 46;
    Imports[5].Target := 36;
    Imports[6].Target := 55;
    Imports[7].Target := 0;
  end end;

procedure Run811(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B76, B87, B93, B101, B104, B110;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      76: goto B76;
      87: goto B87;
      93: goto B93;
      101: goto B101;
      104: goto B104;
      110: goto B110;
    else D.Trap('invalid continuation') end;
  B76:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(4)] := v3;
    v4 := Ord(v3 > 32767);
    if v4=0 then begin D.Step(93); goto B93 end else begin D.Step(87); goto B87 end;
  B87:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],32768);
    begin D.Step(93); goto B93 end;
  B93:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Global(4)] := v2;
    D.ResultWord(v2);
    D.ResultWord(32767);
    begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3=0 then begin D.Step(110); goto B110 end else begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],32767);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B116;
  begin
    case PC of
      116: goto B116;
    else D.Trap('invalid continuation') end;
  B116:
    D.Words[D.Global(2)] := 30000;
    D.Words[D.Global(3)] := 17000;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B125, B137, B140, B222, B304, B386, B468, B472;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50: LongInt;
  begin
    case PC of
      125: goto B125;
      137: goto B137;
      140: goto B140;
      222: goto B222;
      304: goto B304;
      386: goto B386;
      468: goto B468;
      472: goto B472;
    else D.Trap('invalid continuation') end;
  B125:
    D.SaveValues();
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(468); goto B468 end else begin D.Step(137); goto B137 end;
  B137:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(11)];
    if (v5<0) or (v5>6) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Global(8)];
    v13 := D.Words[D.Global(11)];
    if (v13<0) or (v13>6) then D.Trap('range');
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v11) - (v16));
    v18 := LongInt(Int64(v3) + (v17));
    v19 := D.Words[D.Global(8)];
    v20 := D.Words[D.Global(11)];
    if (v20<0) or (v20>6) then D.Trap('range');
    v21 := LongInt(Int64(v20) + (v20));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v18) + (v23));
    v25 := SarLongInt(v24,1 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := LongInt(Int64(v27) + (v27));
    v29 := D.Words[D.Global(7)];
    v30 := D.Words[D.Global(11)];
    if (v30<0) or (v30>6) then D.Trap('range');
    v31 := LongInt(Cardinal(v30) shl (3 and 31));
    v32 := LongInt(Int64(v29) + (v31));
    v33 := D.Words[D.Check(D.Frame^+6)];
    if (v33<0) or (v33>3) then D.Trap('range');
    v34 := LongInt(Int64(v33) + (v33));
    v35 := LongInt(Int64(v32) + (v34));
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := D.Words[D.Global(8)];
    v38 := D.Words[D.Global(11)];
    if (v38<0) or (v38>6) then D.Trap('range');
    v39 := LongInt(Int64(v38) + (v38));
    v40 := LongInt(Int64(v37) + (v39));
    v41 := D.Words[D.Check(Int64(v40)+1)];
    v42 := LongInt(Int64(v36) - (v41));
    v43 := LongInt(Int64(v28) + (v42));
    v44 := D.Words[D.Global(8)];
    v45 := D.Words[D.Global(11)];
    if (v45<0) or (v45>6) then D.Trap('range');
    v46 := LongInt(Int64(v45) + (v45));
    v47 := LongInt(Int64(v44) + (v46));
    v48 := D.Words[D.Check(Int64(v47)+1)];
    v49 := LongInt(Int64(v43) + (v48));
    v50 := SarLongInt(v49,1 and 31);
    D.Words[D.Check(Int64(v26)+0)] := v50;
    D.ReturnFrame();
    Exit;
  B222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(11)];
    if (v5<0) or (v5>6) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Global(8)];
    v13 := D.Words[D.Global(11)];
    if (v13<0) or (v13>6) then D.Trap('range');
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v11) - (v16));
    v18 := LongInt(Int64(v3) - (v17));
    v19 := D.Words[D.Global(8)];
    v20 := D.Words[D.Global(11)];
    if (v20<0) or (v20>6) then D.Trap('range');
    v21 := LongInt(Int64(v20) + (v20));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v18) + (v23));
    v25 := SarLongInt(v24,1 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := LongInt(Int64(v27) + (v27));
    v29 := D.Words[D.Global(7)];
    v30 := D.Words[D.Global(11)];
    if (v30<0) or (v30>6) then D.Trap('range');
    v31 := LongInt(Cardinal(v30) shl (3 and 31));
    v32 := LongInt(Int64(v29) + (v31));
    v33 := D.Words[D.Check(D.Frame^+6)];
    if (v33<0) or (v33>3) then D.Trap('range');
    v34 := LongInt(Int64(v33) + (v33));
    v35 := LongInt(Int64(v32) + (v34));
    v36 := D.Words[D.Check(Int64(v35)+0)];
    v37 := D.Words[D.Global(8)];
    v38 := D.Words[D.Global(11)];
    if (v38<0) or (v38>6) then D.Trap('range');
    v39 := LongInt(Int64(v38) + (v38));
    v40 := LongInt(Int64(v37) + (v39));
    v41 := D.Words[D.Check(Int64(v40)+0)];
    v42 := LongInt(Int64(v36) - (v41));
    v43 := LongInt(Int64(v28) + (v42));
    v44 := D.Words[D.Global(8)];
    v45 := D.Words[D.Global(11)];
    if (v45<0) or (v45>6) then D.Trap('range');
    v46 := LongInt(Int64(v45) + (v45));
    v47 := LongInt(Int64(v44) + (v46));
    v48 := D.Words[D.Check(Int64(v47)+1)];
    v49 := LongInt(Int64(v43) + (v48));
    v50 := SarLongInt(v49,1 and 31);
    D.Words[D.Check(Int64(v26)+0)] := v50;
    D.ReturnFrame();
    Exit;
  B304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(11)];
    if (v5<0) or (v5>6) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Global(8)];
    v13 := D.Words[D.Global(11)];
    if (v13<0) or (v13>6) then D.Trap('range');
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v11) - (v16));
    v18 := LongInt(Int64(v3) - (v17));
    v19 := D.Words[D.Global(8)];
    v20 := D.Words[D.Global(11)];
    if (v20<0) or (v20>6) then D.Trap('range');
    v21 := LongInt(Int64(v20) + (v20));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v18) + (v23));
    v25 := SarLongInt(v24,1 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := LongInt(Int64(v27) + (v27));
    v29 := D.Words[D.Global(7)];
    v30 := D.Words[D.Global(11)];
    if (v30<0) or (v30>6) then D.Trap('range');
    v31 := LongInt(Cardinal(v30) shl (3 and 31));
    v32 := LongInt(Int64(v29) + (v31));
    v33 := D.Words[D.Check(D.Frame^+6)];
    if (v33<0) or (v33>3) then D.Trap('range');
    v34 := LongInt(Int64(v33) + (v33));
    v35 := LongInt(Int64(v32) + (v34));
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := D.Words[D.Global(8)];
    v38 := D.Words[D.Global(11)];
    if (v38<0) or (v38>6) then D.Trap('range');
    v39 := LongInt(Int64(v38) + (v38));
    v40 := LongInt(Int64(v37) + (v39));
    v41 := D.Words[D.Check(Int64(v40)+1)];
    v42 := LongInt(Int64(v36) - (v41));
    v43 := LongInt(Int64(v28) - (v42));
    v44 := D.Words[D.Global(8)];
    v45 := D.Words[D.Global(11)];
    if (v45<0) or (v45>6) then D.Trap('range');
    v46 := LongInt(Int64(v45) + (v45));
    v47 := LongInt(Int64(v44) + (v46));
    v48 := D.Words[D.Check(Int64(v47)+1)];
    v49 := LongInt(Int64(v43) + (v48));
    v50 := SarLongInt(v49,1 and 31);
    D.Words[D.Check(Int64(v26)+0)] := v50;
    D.ReturnFrame();
    Exit;
  B386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(11)];
    if (v5<0) or (v5>6) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Global(8)];
    v13 := D.Words[D.Global(11)];
    if (v13<0) or (v13>6) then D.Trap('range');
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v11) - (v16));
    v18 := LongInt(Int64(v3) + (v17));
    v19 := D.Words[D.Global(8)];
    v20 := D.Words[D.Global(11)];
    if (v20<0) or (v20>6) then D.Trap('range');
    v21 := LongInt(Int64(v20) + (v20));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v18) + (v23));
    v25 := SarLongInt(v24,1 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := LongInt(Int64(v27) + (v27));
    v29 := D.Words[D.Global(7)];
    v30 := D.Words[D.Global(11)];
    if (v30<0) or (v30>6) then D.Trap('range');
    v31 := LongInt(Cardinal(v30) shl (3 and 31));
    v32 := LongInt(Int64(v29) + (v31));
    v33 := D.Words[D.Check(D.Frame^+6)];
    if (v33<0) or (v33>3) then D.Trap('range');
    v34 := LongInt(Int64(v33) + (v33));
    v35 := LongInt(Int64(v32) + (v34));
    v36 := D.Words[D.Check(Int64(v35)+0)];
    v37 := D.Words[D.Global(8)];
    v38 := D.Words[D.Global(11)];
    if (v38<0) or (v38>6) then D.Trap('range');
    v39 := LongInt(Int64(v38) + (v38));
    v40 := LongInt(Int64(v37) + (v39));
    v41 := D.Words[D.Check(Int64(v40)+0)];
    v42 := LongInt(Int64(v36) - (v41));
    v43 := LongInt(Int64(v28) - (v42));
    v44 := D.Words[D.Global(8)];
    v45 := D.Words[D.Global(11)];
    if (v45<0) or (v45>6) then D.Trap('range');
    v46 := LongInt(Int64(v45) + (v45));
    v47 := LongInt(Int64(v44) + (v46));
    v48 := D.Words[D.Check(Int64(v47)+1)];
    v49 := LongInt(Int64(v43) + (v48));
    v50 := SarLongInt(v49,1 and 31);
    D.Words[D.Check(Int64(v26)+0)] := v50;
    D.ReturnFrame();
    Exit;
  B468:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B472:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B473, B482, B492, B499, B504, B510, B515, B526, B528, B530, B539;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      473: goto B473;
      482: goto B482;
      492: goto B492;
      499: goto B499;
      504: goto B504;
      510: goto B510;
      515: goto B515;
      526: goto B526;
      528: goto B528;
      530: goto B530;
      539: goto B539;
    else D.Trap('invalid continuation') end;
  B473:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 3;
    begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(D.Frame^+7);
    v6 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 492;
    D.Enter(3,D.Frame^);
    Exit;
  B492:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(526); goto B526 end end else begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(526); goto B526 end end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 23);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(526); goto B526 end end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 9);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(526); goto B526 end end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*10);
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>9) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v5);
    begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Argument();
    if v1=0 then begin D.Step(530); goto B530 end else begin D.Step(528); goto B528 end;
  B528:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B530:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(482); goto B482 end else begin D.Step(539); goto B539 end;
  B539:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B541, B559, B562, B564, B568, B578, B594, B596, B603, B607, B612, B614, B621, B625, B630, B635, B638, B641, B646, B651, B654, B657, B674, B699, B708, B724;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      541: goto B541;
      559: goto B559;
      562: goto B562;
      564: goto B564;
      568: goto B568;
      578: goto B578;
      594: goto B594;
      596: goto B596;
      603: goto B603;
      607: goto B607;
      612: goto B612;
      614: goto B614;
      621: goto B621;
      625: goto B625;
      630: goto B630;
      635: goto B635;
      638: goto B638;
      641: goto B641;
      646: goto B646;
      651: goto B651;
      654: goto B654;
      657: goto B657;
      674: goto B674;
      699: goto B699;
      708: goto B708;
      724: goto B724;
    else D.Trap('invalid continuation') end;
  B541:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := 800;
    D.Words[D.Check(D.Frame^+9)] := 300;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 559;
    D.Enter(4,D.Frame^);
    Exit;
  B559:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(564); goto B564 end else begin D.Step(562); goto B562 end;
  B562:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B564:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 3;
    begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 578;
    D.Enter(3,D.Frame^);
    Exit;
  B578:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (20));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) * (10));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(596); goto B596 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(596); goto B596 end;
  B596:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(607); goto B607 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(614); goto B614 end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(614); goto B614 end;
  B614:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(625); goto B625 end else begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(635); goto B635 end end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 300);
    D.ResultWord(v2);
    begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(641); goto B641 end else begin D.Step(638); goto B638 end;
  B638:
    D.Trap('TRAP 72');
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(651); goto B651 end end else begin D.Step(646); goto B646 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 800);
    D.ResultWord(v2);
    begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(657); goto B657 end else begin D.Step(654); goto B654 end;
  B654:
    D.Trap('TRAP 72');
    Exit;
  B657:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 9;
    begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(300) + (v2));
    v4 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(20);
    D.ResultWord(v4);
    D.BitField(True);
    v5 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v5)],25);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(674); goto B674 end else begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(568); goto B568 end else begin D.Step(708); goto B708 end;
  B708:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(300) + (v1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 724;
    D.Invoke(D.Target(6),5);
    Exit;
  B724:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B726, B731;
  begin
    case PC of
      726: goto B726;
      731: goto B731;
    else D.Trap('invalid continuation') end;
  B726:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 731;
    D.Invoke(D.Target(5),7);
    Exit;
  B731:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B732, B754, B757, B758, B762, B772, B788, B790, B797, B801, B806, B808, B815, B819, B824, B829, B832, B835, B840, B845, B848, B851, B868, B892, B901, B911, B921, B936, B939, B953, B955, B962, B966, B971, B973, B980, B984, B989, B994, B997, B1000, B1005, B1010, B1013, B1016, B1033, B1058, B1067, B1083;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      732: goto B732;
      754: goto B754;
      757: goto B757;
      758: goto B758;
      762: goto B762;
      772: goto B772;
      788: goto B788;
      790: goto B790;
      797: goto B797;
      801: goto B801;
      806: goto B806;
      808: goto B808;
      815: goto B815;
      819: goto B819;
      824: goto B824;
      829: goto B829;
      832: goto B832;
      835: goto B835;
      840: goto B840;
      845: goto B845;
      848: goto B848;
      851: goto B851;
      868: goto B868;
      892: goto B892;
      901: goto B901;
      911: goto B911;
      921: goto B921;
      936: goto B936;
      939: goto B939;
      953: goto B953;
      955: goto B955;
      962: goto B962;
      966: goto B966;
      971: goto B971;
      973: goto B973;
      980: goto B980;
      984: goto B984;
      989: goto B989;
      994: goto B994;
      997: goto B997;
      1000: goto B1000;
      1005: goto B1005;
      1010: goto B1010;
      1013: goto B1013;
      1016: goto B1016;
      1033: goto B1033;
      1058: goto B1058;
      1067: goto B1067;
      1083: goto B1083;
    else D.Trap('invalid continuation') end;
  B732:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := 800;
    D.Words[D.Check(D.Frame^+9)] := 300;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := v4 and (3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 754;
    D.Enter(4,D.Frame^);
    Exit;
  B754:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(758); goto B758 end else begin D.Step(757); goto B757 end;
  B757:
    D.ReturnFrame();
    Exit;
  B758:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 3;
    begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 772;
    D.Enter(3,D.Frame^);
    Exit;
  B772:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (20));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) * (10));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(790); goto B790 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(801); goto B801 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(808); goto B808 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(819); goto B819 end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(829); goto B829 end end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 300);
    D.ResultWord(v2);
    begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(835); goto B835 end else begin D.Step(832); goto B832 end;
  B832:
    D.Trap('TRAP 72');
    Exit;
  B835:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(845); goto B845 end end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 800);
    D.ResultWord(v2);
    begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(851); goto B851 end else begin D.Step(848); goto B848 end;
  B848:
    D.Trap('TRAP 72');
    Exit;
  B851:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 9;
    begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(300) + (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(20);
    D.ResultWord(0);
    D.BitField(True);
    v4 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v4)],25);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(868); goto B868 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(762); goto B762 end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := v2 and (3);
    D.Words[D.Global(12)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 3;
    begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 921;
    D.Enter(3,D.Frame^);
    Exit;
  B921:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>9) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    if v5=0 then begin D.Step(939); goto B939 end else begin D.Step(936); goto B936 end;
  B936:
    D.Trap('TRAP 72');
    Exit;
  B939:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (20));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) * (10));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(955); goto B955 end else begin D.Step(953); goto B953 end;
  B953:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(966); goto B966 end else begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(973); goto B973 end else begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(984); goto B984 end else begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(994); goto B994 end end else begin D.Step(989); goto B989 end;
  B989:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 300);
    D.ResultWord(v2);
    begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1000); goto B1000 end else begin D.Step(997); goto B997 end;
  B997:
    D.Trap('TRAP 72');
    Exit;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1010); goto B1010 end end else begin D.Step(1005); goto B1005 end;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 800);
    D.ResultWord(v2);
    begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1013); goto B1013 end;
  B1013:
    D.Trap('TRAP 72');
    Exit;
  B1016:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 9;
    begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(300) + (v2));
    v4 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(20);
    D.ResultWord(v4);
    D.BitField(True);
    v5 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v5)],25);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(911); goto B911 end else begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(300) + (v1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1083;
    D.Invoke(D.Target(6),5);
    Exit;
  B1083:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1084, B1101, B1104, B1105, B1121, B1134, B1178, B1184, B1193, B1199, B1208, B1214, B1225, B1233, B1242, B1251, B1256, B1269, B1282, B1296, B1306, B1315, B1320, B1325, B1334, B1356, B1387, B1396, B1418, B1448, B1458, B1474, B1475, B1484;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1084: goto B1084;
      1101: goto B1101;
      1104: goto B1104;
      1105: goto B1105;
      1121: goto B1121;
      1134: goto B1134;
      1178: goto B1178;
      1184: goto B1184;
      1193: goto B1193;
      1199: goto B1199;
      1208: goto B1208;
      1214: goto B1214;
      1225: goto B1225;
      1233: goto B1233;
      1242: goto B1242;
      1251: goto B1251;
      1256: goto B1256;
      1269: goto B1269;
      1282: goto B1282;
      1296: goto B1296;
      1306: goto B1306;
      1315: goto B1315;
      1320: goto B1320;
      1325: goto B1325;
      1334: goto B1334;
      1356: goto B1356;
      1387: goto B1387;
      1396: goto B1396;
      1418: goto B1418;
      1448: goto B1448;
      1458: goto B1458;
      1474: goto B1474;
      1475: goto B1475;
      1484: goto B1484;
    else D.Trap('invalid continuation') end;
  B1084:
    D.Reserve(14);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(9)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(10)];
    v7 := D.Words[D.Global(12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1101;
    D.Enter(4,D.Frame^);
    Exit;
  B1101:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1104); goto B1104 end;
  B1104:
    D.ReturnFrame();
    Exit;
  B1105:
    D.Words[D.Check(D.Frame^+10)] := 800;
    D.Words[D.Check(D.Frame^+12)] := 300;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 3;
    begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>3) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1134;
    D.Enter(3,D.Frame^);
    Exit;
  B1134:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v5) * (20));
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    if (v10<0) or (v10>3) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := D.Check(Int64(v11)+20);
    D.Words[D.Check(Int64(v7)+(v8))] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    if (v14<0) or (v14>3) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := LongInt(Int64(v15) * (10));
    D.Words[D.Check(Int64(v13)+(v14))] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    if (v18<0) or (v18>3) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(v18))];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := Ord(v19 < v20);
    if v21=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(1199); goto B1199 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1214); goto B1214 end else begin D.Step(1208); goto B1208 end;
  B1208:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1214); goto B1214 end;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1233); goto B1233 end else begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(D.Frame^+13)] := v4;
    begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1242); goto B1242 end;
  B1242:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],20);
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 3;
    begin D.Step(1251); goto B1251 end;
  B1251:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 3;
    begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := -(1);
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1306); goto B1306 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1315); goto B1315 end;
  B1315:
    D.Words[D.Check(D.Frame^+7)] := 2;
    D.Words[D.Check(D.Frame^+15)] := 20;
    begin D.Step(1320); goto B1320 end;
  B1320:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 3;
    begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1387); goto B1387 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    if (v5<0) or (v5>299) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v5)*25);
    D.Words[D.Check(D.Frame^+14)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 9;
    begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(300) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.ResultWord(v8);
    D.BitField(True);
    v9 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v9)],25);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(1356); goto B1356 end else begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1448); goto B1448 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    if (v5<0) or (v5>299) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v5)*25);
    D.Words[D.Check(D.Frame^+14)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 9;
    begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(300) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.ResultWord(0);
    D.BitField(True);
    v8 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v8)],25);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1418); goto B1418 end else begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(300) + (v1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1474;
    D.Invoke(D.Target(6),5);
    Exit;
  B1474:
    PC := 1475;
    D.Enter(6,D.Frame^);
    Exit;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1320); goto B1320 end else begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1488, B1505, B1508, B1509, B1525, B1538, B1582, B1588, B1597, B1603, B1612, B1618, B1629, B1637, B1646, B1655, B1660, B1673, B1686, B1700, B1710, B1719, B1724, B1729, B1738, B1760, B1790, B1799, B1821, B1852, B1862, B1878, B1879, B1888;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1488: goto B1488;
      1505: goto B1505;
      1508: goto B1508;
      1509: goto B1509;
      1525: goto B1525;
      1538: goto B1538;
      1582: goto B1582;
      1588: goto B1588;
      1597: goto B1597;
      1603: goto B1603;
      1612: goto B1612;
      1618: goto B1618;
      1629: goto B1629;
      1637: goto B1637;
      1646: goto B1646;
      1655: goto B1655;
      1660: goto B1660;
      1673: goto B1673;
      1686: goto B1686;
      1700: goto B1700;
      1710: goto B1710;
      1719: goto B1719;
      1724: goto B1724;
      1729: goto B1729;
      1738: goto B1738;
      1760: goto B1760;
      1790: goto B1790;
      1799: goto B1799;
      1821: goto B1821;
      1852: goto B1852;
      1862: goto B1862;
      1878: goto B1878;
      1879: goto B1879;
      1888: goto B1888;
    else D.Trap('invalid continuation') end;
  B1488:
    D.Reserve(14);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(9)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Global(10)];
    v7 := D.Words[D.Global(12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1505;
    D.Enter(4,D.Frame^);
    Exit;
  B1505:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1508); goto B1508 end;
  B1508:
    D.ReturnFrame();
    Exit;
  B1509:
    D.Words[D.Check(D.Frame^+10)] := 800;
    D.Words[D.Check(D.Frame^+12)] := 300;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 3;
    begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>3) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1538;
    D.Enter(3,D.Frame^);
    Exit;
  B1538:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v5) * (20));
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    if (v10<0) or (v10>3) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := D.Check(Int64(v11)+20);
    D.Words[D.Check(Int64(v7)+(v8))] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    if (v14<0) or (v14>3) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := LongInt(Int64(v15) * (10));
    D.Words[D.Check(Int64(v13)+(v14))] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    if (v18<0) or (v18>3) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(v18))];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := Ord(v19 < v20);
    if v21=0 then begin D.Step(1588); goto B1588 end else begin D.Step(1582); goto B1582 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1588); goto B1588 end;
  B1588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1597); goto B1597 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1637); goto B1637 end else begin D.Step(1629); goto B1629 end;
  B1629:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(D.Frame^+13)] := v4;
    begin D.Step(1637); goto B1637 end;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],20);
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 3;
    begin D.Step(1655); goto B1655 end;
  B1655:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 3;
    begin D.Step(1660); goto B1660 end;
  B1660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1700); goto B1700 end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1700); goto B1700 end else begin D.Step(1686); goto B1686 end;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := -(1);
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    begin D.Step(1700); goto B1700 end;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1660); goto B1660 end else begin D.Step(1710); goto B1710 end;
  B1710:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1719); goto B1719 end;
  B1719:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 19;
    begin D.Step(1724); goto B1724 end;
  B1724:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 3;
    begin D.Step(1729); goto B1729 end;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1790); goto B1790 end else begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    if (v5<0) or (v5>299) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v5)*25);
    D.Words[D.Check(D.Frame^+14)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 9;
    begin D.Step(1760); goto B1760 end;
  B1760:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(300) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.ResultWord(0);
    D.BitField(True);
    v8 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v8)],25);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1760); goto B1760 end else begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    if (v5<0) or (v5>299) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v5)*25);
    D.Words[D.Check(D.Frame^+14)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 9;
    begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(300) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.ResultWord(v8);
    D.BitField(True);
    v9 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v9)],25);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1862); goto B1862 end;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(300) + (v1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1878;
    D.Invoke(D.Target(6),5);
    Exit;
  B1878:
    PC := 1879;
    D.Enter(6,D.Frame^);
    Exit;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1724); goto B1724 end else begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1892, B1909, B1912, B1914, B1930, B1943, B1987, B1993, B2004, B2012, B2021, B2027, B2036, B2042, B2051, B2059, B2064, B2077, B2090, B2104, B2114, B2123, B2127, B2132, B2141, B2174, B2183, B2217, B2227, B2243, B2244, B2253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1892: goto B1892;
      1909: goto B1909;
      1912: goto B1912;
      1914: goto B1914;
      1930: goto B1930;
      1943: goto B1943;
      1987: goto B1987;
      1993: goto B1993;
      2004: goto B2004;
      2012: goto B2012;
      2021: goto B2021;
      2027: goto B2027;
      2036: goto B2036;
      2042: goto B2042;
      2051: goto B2051;
      2059: goto B2059;
      2064: goto B2064;
      2077: goto B2077;
      2090: goto B2090;
      2104: goto B2104;
      2114: goto B2114;
      2123: goto B2123;
      2127: goto B2127;
      2132: goto B2132;
      2141: goto B2141;
      2174: goto B2174;
      2183: goto B2183;
      2217: goto B2217;
      2227: goto B2227;
      2243: goto B2243;
      2244: goto B2244;
      2253: goto B2253;
    else D.Trap('invalid continuation') end;
  B1892:
    D.Reserve(13);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Global(10)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(12)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1909;
    D.Enter(4,D.Frame^);
    Exit;
  B1909:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1914); goto B1914 end else begin D.Step(1912); goto B1912 end;
  B1912:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1914:
    D.Words[D.Check(D.Frame^+10)] := 800;
    D.Words[D.Check(D.Frame^+12)] := 300;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 3;
    begin D.Step(1930); goto B1930 end;
  B1930:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>3) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1943;
    D.Enter(3,D.Frame^);
    Exit;
  B1943:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v5) * (20));
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) * (10));
    D.Words[D.Check(Int64(v7)+(v8))] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    if (v12<0) or (v12>3) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    if (v14<0) or (v14>3) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    v16 := LongInt(Int64(v15) + (10));
    D.Words[D.Check(Int64(v11)+(v12))] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    if (v18<0) or (v18>3) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(v18))];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := Ord(v19 < v20);
    if v21=0 then begin D.Step(1993); goto B1993 end else begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2012); goto B2012 end else begin D.Step(2004); goto B2004 end;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(Int64(v3)+20);
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2027); goto B2027 end else begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2042); goto B2042 end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(2042); goto B2042 end;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1930); goto B1930 end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],10);
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 3;
    begin D.Step(2059); goto B2059 end;
  B2059:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 3;
    begin D.Step(2064); goto B2064 end;
  B2064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2090); goto B2090 end;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := -(1);
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    begin D.Step(2104); goto B2104 end;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2064); goto B2064 end else begin D.Step(2114); goto B2114 end;
  B2114:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2059); goto B2059 end else begin D.Step(2123); goto B2123 end;
  B2123:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 9;
    begin D.Step(2127); goto B2127 end;
  B2127:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 3;
    begin D.Step(2132); goto B2132 end;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2174); goto B2174 end else begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) + (v6));
    if (v7<0) or (v7>299) then D.Trap('range');
    v8 := D.Check(Int64(v2)+Int64(v7)*25);
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    if (v10<0) or (v10>3) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := LongInt(Int64(300) + (v11));
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(20);
    D.ResultWord(0);
    D.BitField(True);
    begin D.Step(2174); goto B2174 end;
  B2174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2217); goto B2217 end else begin D.Step(2183); goto B2183 end;
  B2183:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) + (v6));
    if (v7<0) or (v7>299) then D.Trap('range');
    v8 := D.Check(Int64(v2)+Int64(v7)*25);
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    if (v10<0) or (v10>3) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := LongInt(Int64(300) + (v11));
    v13 := -(1);
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(20);
    D.ResultWord(v13);
    D.BitField(True);
    begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2132); goto B2132 end else begin D.Step(2227); goto B2227 end;
  B2227:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(300) + (v1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2243;
    D.Invoke(D.Target(6),5);
    Exit;
  B2243:
    PC := 2244;
    D.Enter(6,D.Frame^);
    Exit;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2127); goto B2127 end else begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2258, B2274, B2282, B2284, B2289, B2293, B2294, B2298, B2308, B2324, B2326, B2333, B2337, B2342, B2344, B2351, B2355, B2360, B2365, B2368, B2371, B2376, B2381, B2384, B2387, B2404, B2428, B2437, B2445, B2455, B2470, B2473, B2487, B2489, B2496, B2500, B2505, B2507, B2514, B2518, B2523, B2528, B2531, B2534, B2539, B2544, B2547, B2550, B2567, B2592, B2601, B2617;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2258: goto B2258;
      2274: goto B2274;
      2282: goto B2282;
      2284: goto B2284;
      2289: goto B2289;
      2293: goto B2293;
      2294: goto B2294;
      2298: goto B2298;
      2308: goto B2308;
      2324: goto B2324;
      2326: goto B2326;
      2333: goto B2333;
      2337: goto B2337;
      2342: goto B2342;
      2344: goto B2344;
      2351: goto B2351;
      2355: goto B2355;
      2360: goto B2360;
      2365: goto B2365;
      2368: goto B2368;
      2371: goto B2371;
      2376: goto B2376;
      2381: goto B2381;
      2384: goto B2384;
      2387: goto B2387;
      2404: goto B2404;
      2428: goto B2428;
      2437: goto B2437;
      2445: goto B2445;
      2455: goto B2455;
      2470: goto B2470;
      2473: goto B2473;
      2487: goto B2487;
      2489: goto B2489;
      2496: goto B2496;
      2500: goto B2500;
      2505: goto B2505;
      2507: goto B2507;
      2514: goto B2514;
      2518: goto B2518;
      2523: goto B2523;
      2528: goto B2528;
      2531: goto B2531;
      2534: goto B2534;
      2539: goto B2539;
      2544: goto B2544;
      2547: goto B2547;
      2550: goto B2550;
      2567: goto B2567;
      2592: goto B2592;
      2601: goto B2601;
      2617: goto B2617;
    else D.Trap('invalid continuation') end;
  B2258:
    D.Reserve(12);
    D.Words[D.Check(D.Frame^+8)] := 800;
    D.Words[D.Check(D.Frame^+9)] := 300;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(2274); goto B2274 end;
  B2274:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2282;
    D.Enter(4,D.Frame^);
    Exit;
  B2282:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2289); goto B2289 end else begin D.Step(2284); goto B2284 end;
  B2284:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2274); goto B2274 end;
  B2289:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2294); goto B2294 end else begin D.Step(2293); goto B2293 end;
  B2293:
    D.ReturnFrame();
    Exit;
  B2294:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 3;
    begin D.Step(2298); goto B2298 end;
  B2298:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2308;
    D.Enter(3,D.Frame^);
    Exit;
  B2308:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (20));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) * (10));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(2326); goto B2326 end else begin D.Step(2324); goto B2324 end;
  B2324:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2326); goto B2326 end;
  B2326:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2337); goto B2337 end else begin D.Step(2333); goto B2333 end;
  B2333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2344); goto B2344 end else begin D.Step(2342); goto B2342 end;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2344); goto B2344 end;
  B2344:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2351); goto B2351 end;
  B2351:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2355); goto B2355 end;
  B2355:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2365); goto B2365 end end else begin D.Step(2360); goto B2360 end;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 300);
    D.ResultWord(v2);
    begin D.Step(2365); goto B2365 end;
  B2365:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2368); goto B2368 end;
  B2368:
    D.Trap('TRAP 72');
    Exit;
  B2371:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2381); goto B2381 end end else begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 800);
    D.ResultWord(v2);
    begin D.Step(2381); goto B2381 end;
  B2381:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2384); goto B2384 end;
  B2384:
    D.Trap('TRAP 72');
    Exit;
  B2387:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    D.Words[D.Check(D.Frame^+13)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 9;
    begin D.Step(2404); goto B2404 end;
  B2404:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(300) + (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(20);
    D.ResultWord(0);
    D.BitField(True);
    v4 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v4)],25);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2404); goto B2404 end else begin D.Step(2428); goto B2428 end;
  B2428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2298); goto B2298 end else begin D.Step(2437); goto B2437 end;
  B2437:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(10)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 3;
    begin D.Step(2445); goto B2445 end;
  B2445:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2455;
    D.Enter(3,D.Frame^);
    Exit;
  B2455:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>9) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    if v5=0 then begin D.Step(2473); goto B2473 end else begin D.Step(2470); goto B2470 end;
  B2470:
    D.Trap('TRAP 72');
    Exit;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (20));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) * (10));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(2489); goto B2489 end else begin D.Step(2487); goto B2487 end;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2489); goto B2489 end;
  B2489:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2496); goto B2496 end;
  B2496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(2500); goto B2500 end;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2507); goto B2507 end else begin D.Step(2505); goto B2505 end;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2507); goto B2507 end;
  B2507:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2518); goto B2518 end else begin D.Step(2514); goto B2514 end;
  B2514:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2518); goto B2518 end;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2528); goto B2528 end end else begin D.Step(2523); goto B2523 end;
  B2523:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 300);
    D.ResultWord(v2);
    begin D.Step(2528); goto B2528 end;
  B2528:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2534); goto B2534 end else begin D.Step(2531); goto B2531 end;
  B2531:
    D.Trap('TRAP 72');
    Exit;
  B2534:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2544); goto B2544 end end else begin D.Step(2539); goto B2539 end;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 800);
    D.ResultWord(v2);
    begin D.Step(2544); goto B2544 end;
  B2544:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2550); goto B2550 end else begin D.Step(2547); goto B2547 end;
  B2547:
    D.Trap('TRAP 72');
    Exit;
  B2550:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    D.Words[D.Check(D.Frame^+13)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 9;
    begin D.Step(2567); goto B2567 end;
  B2567:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(300) + (v2));
    v4 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(20);
    D.ResultWord(v4);
    D.BitField(True);
    v5 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v5)],25);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2567); goto B2567 end else begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2445); goto B2445 end else begin D.Step(2601); goto B2601 end;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(300) + (v1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2617;
    D.Invoke(D.Target(6),5);
    Exit;
  B2617:
    v1 := D.Global(14);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2622, B2628, B2629, B2632, B2636, B2641, B2643, B2645, B2651, B2652, B2654, B2660, B2661, B2663, B2669, B2670, B2672, B2678, B2679, B2681, B2687, B2692, B2698, B2702, B2705, B2706, B2709, B2713, B2723, B2746;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2622: goto B2622;
      2628: goto B2628;
      2629: goto B2629;
      2632: goto B2632;
      2636: goto B2636;
      2641: goto B2641;
      2643: goto B2643;
      2645: goto B2645;
      2651: goto B2651;
      2652: goto B2652;
      2654: goto B2654;
      2660: goto B2660;
      2661: goto B2661;
      2663: goto B2663;
      2669: goto B2669;
      2670: goto B2670;
      2672: goto B2672;
      2678: goto B2678;
      2679: goto B2679;
      2681: goto B2681;
      2687: goto B2687;
      2692: goto B2692;
      2698: goto B2698;
      2702: goto B2702;
      2705: goto B2705;
      2706: goto B2706;
      2709: goto B2709;
      2713: goto B2713;
      2723: goto B2723;
      2746: goto B2746;
    else D.Trap('invalid continuation') end;
  B2622:
    D.Reserve(6);
    D.ResultWord(0);
    PC := 2628;
    D.Invoke(D.Target(5),5);
    Exit;
  B2628:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    begin D.Step(2629); goto B2629 end;
  B2629:
    PC := 2632;
    D.Invoke(D.Target(7),5);
    Exit;
  B2632:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2643); goto B2643 end else begin D.Step(2636); goto B2636 end;
  B2636:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 2641;
    D.Invoke(D.Target(7),1);
    Exit;
  B2641:
    begin D.Step(2645); goto B2645 end;
  B2643:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2645); goto B2645 end;
  B2645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 55);
    if v2=0 then begin D.Step(2654); goto B2654 end else begin D.Step(2651); goto B2651 end;
  B2651:
    PC := 2652;
    D.Enter(8,D.Frame^);
    Exit;
  B2652:
    begin D.Step(2629); goto B2629 end;
  B2654:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 56);
    if v2=0 then begin D.Step(2663); goto B2663 end else begin D.Step(2660); goto B2660 end;
  B2660:
    PC := 2661;
    D.Enter(7,D.Frame^);
    Exit;
  B2661:
    begin D.Step(2629); goto B2629 end;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 57);
    if v2=0 then begin D.Step(2672); goto B2672 end else begin D.Step(2669); goto B2669 end;
  B2669:
    PC := 2670;
    D.Enter(9,D.Frame^);
    Exit;
  B2670:
    begin D.Step(2629); goto B2629 end;
  B2672:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2681); goto B2681 end else begin D.Step(2678); goto B2678 end;
  B2678:
    PC := 2679;
    D.Enter(11,D.Frame^);
    Exit;
  B2679:
    begin D.Step(2629); goto B2629 end;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 112);
    if v2=0 then begin D.Step(2705); goto B2705 end else begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2692;
    D.Invoke(D.Target(7),1);
    Exit;
  B2692:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 112);
    if v2=0 then begin D.Step(2687); goto B2687 end else begin D.Step(2698); goto B2698 end;
  B2698:
    D.ResultWord(0);
    PC := 2702;
    D.Invoke(D.Target(5),5);
    Exit;
  B2702:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    begin D.Step(2629); goto B2629 end;
  B2705:
    PC := 2706;
    D.Enter(10,D.Frame^);
    Exit;
  B2706:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2709); goto B2709 end;
  B2709:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(2713); goto B2713 end;
  B2713:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2723;
    D.Enter(3,D.Frame^);
    Exit;
  B2723:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*10);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>9) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2713); goto B2713 end else begin D.Step(2746); goto B2746 end;
  B2746:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2747, B2756, B2759, B2770, B2780;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2747: goto B2747;
      2756: goto B2756;
      2759: goto B2759;
      2770: goto B2770;
      2780: goto B2780;
    else D.Trap('invalid continuation') end;
  B2747:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 9;
    begin D.Step(2756); goto B2756 end;
  B2756:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(2770); goto B2770 end end else begin D.Step(2759); goto B2759 end;
  B2759:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>9) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v5);
    begin D.Step(2770); goto B2770 end;
  B2770:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2756); goto B2756 end else begin D.Step(2780); goto B2780 end;
  B2780:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2782, B2793, B2809, B2813, B2815, B2817, B2819, B2827, B2831, B2833, B2838, B2883, B2907, B2922, B2941, B2954, B2981, B2992, B2996, B3017, B3026, B3041, B3044, B3050, B3055, B3067;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2782: goto B2782;
      2793: goto B2793;
      2809: goto B2809;
      2813: goto B2813;
      2815: goto B2815;
      2817: goto B2817;
      2819: goto B2819;
      2827: goto B2827;
      2831: goto B2831;
      2833: goto B2833;
      2838: goto B2838;
      2883: goto B2883;
      2907: goto B2907;
      2922: goto B2922;
      2941: goto B2941;
      2954: goto B2954;
      2981: goto B2981;
      2992: goto B2992;
      2996: goto B2996;
      3017: goto B3017;
      3026: goto B3026;
      3041: goto B3041;
      3044: goto B3044;
      3050: goto B3050;
      3055: goto B3055;
      3067: goto B3067;
    else D.Trap('invalid continuation') end;
  B2782:
    D.Reserve(10);
    v1 := D.Reserve(25);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 24;
    begin D.Step(2793); goto B2793 end;
  B2793:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2793); goto B2793 end else begin D.Step(2809); goto B2809 end;
  B2809:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2813); goto B2813 end;
  B2813:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2815;
    D.Enter(14,D.Frame^);
    Exit;
  B2815:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3041); goto B3041 end else begin D.Step(2817); goto B2817 end;
  B2817:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(2819); goto B2819 end;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 <= 23);
    if v4=0 then begin D.Step(2838); goto B2838 end else begin D.Step(2827); goto B2827 end;
  B2827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 2831;
    D.Enter(14,D.Frame^);
    Exit;
  B2831:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2838); goto B2838 end else begin D.Step(2833); goto B2833 end;
  B2833:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2819); goto B2819 end;
  B2838:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) * (10));
    if (v4<0) or (v4>299) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*25);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.ExternalWord(D.Target(6),2);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) * (10));
    if (v11<0) or (v11>299) then D.Trap('range');
    v12 := D.Check(Int64(v7)+Int64(v11)*25);
    D.Words[D.Check(D.Frame^+11)] := v12;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) * (10));
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(D.Frame^+12)] := v15;
    v16 := Ord(v15 >= 0);
    if v16=0 then begin D.Step(2907); goto B2907 end else begin D.Step(2883); goto B2883 end;
  B2883:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],25);
    v2 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v2)],25);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v3,v4,25);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2907); goto B2907 end;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) * (10));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2941); goto B2941 end else begin D.Step(2922); goto B2922 end;
  B2922:
    v1 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v1)],25);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v2,v3,25);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2922); goto B2922 end else begin D.Step(2941); goto B2941 end;
  B2941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(2981); goto B2981 end else begin D.Step(2954); goto B2954 end;
  B2954:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*10);
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    if (v7<0) or (v7>23) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v7)*10);
    D.ForwardWords(v3,v8,10);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(2954); goto B2954 end else begin D.Step(2981); goto B2981 end;
  B2981:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3026); goto B3026 end else begin D.Step(2992); goto B2992 end;
  B2992:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 9;
    begin D.Step(2996); goto B2996 end;
  B2996:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>9) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2996); goto B2996 end else begin D.Step(3017); goto B3017 end;
  B3017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(2992); goto B2992 end else begin D.Step(3026); goto B3026 end;
  B3026:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Global(14);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) * (10));
    Inc(D.Words[D.Check(v4)],v6);
    begin D.Step(3044); goto B3044 end;
  B3041:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3044); goto B3044 end;
  B3044:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 23);
    if v2=0 then begin D.Step(2813); goto B2813 end else begin D.Step(3050); goto B3050 end;
  B3050:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3067); goto B3067 end else begin D.Step(3055); goto B3055 end;
  B3055:
    D.ResultWord(0);
    D.ResultWord(300);
    D.ResultWord(0);
    D.ResultWord(200);
    D.ResultWord(240);
    PC := 3067;
    D.Invoke(D.Target(6),5);
    Exit;
  B3067:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B3068, B3090, B3097, B3103, B3135, B3144, B3158;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3068: goto B3068;
      3090: goto B3090;
      3097: goto B3097;
      3103: goto B3103;
      3135: goto B3135;
      3144: goto B3144;
      3158: goto B3158;
    else D.Trap('invalid continuation') end;
  B3068:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>299) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*25);
    D.Words[D.Check(D.Frame^+10)] := v8;
    begin D.Step(3090); goto B3090 end;
  B3090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3144); goto B3144 end else begin D.Step(3097); goto B3097 end;
  B3097:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 11;
    begin D.Step(3103); goto B3103 end;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v3)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+9)];
    if (v9<0) or (v9>11) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(v10);
    D.BitField(True);
    v11 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v11)],25);
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(3103); goto B3103 end else begin D.Step(3135); goto B3135 end;
  B3135:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],10);
    v2 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(3090); goto B3090 end;
  B3144:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (10));
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) * (10));
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(12);
    PC := 3158;
    D.Invoke(D.Target(6),5);
    Exit;
  B3158:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B3159, B3181, B3192, B3194, B3200, B3205, B3211, B3215, B3217, B3223, B3227, B3229, B3253, B3258, B3269, B3280, B3284, B3285, B3287, B3298, B3303, B3314, B3339, B3374, B3380, B3383, B3390, B3396, B3399, B3404, B3410, B3413;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3159: goto B3159;
      3181: goto B3181;
      3192: goto B3192;
      3194: goto B3194;
      3200: goto B3200;
      3205: goto B3205;
      3211: goto B3211;
      3215: goto B3215;
      3217: goto B3217;
      3223: goto B3223;
      3227: goto B3227;
      3229: goto B3229;
      3253: goto B3253;
      3258: goto B3258;
      3269: goto B3269;
      3280: goto B3280;
      3284: goto B3284;
      3285: goto B3285;
      3287: goto B3287;
      3298: goto B3298;
      3303: goto B3303;
      3314: goto B3314;
      3339: goto B3339;
      3374: goto B3374;
      3380: goto B3380;
      3383: goto B3383;
      3390: goto B3390;
      3396: goto B3396;
      3399: goto B3399;
      3404: goto B3404;
      3410: goto B3410;
      3413: goto B3413;
    else D.Trap('invalid continuation') end;
  B3159:
    D.Reserve(7);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Pool()+6;
    D.ResultWord(200);
    D.ResultWord(276);
    D.ResultWord(v3);
    D.ResultWord(38);
    PC := 3181;
    D.Enter(15,D.Frame^);
    Exit;
  B3181:
    v1 := D.Pool()+16;
    D.ResultWord(200);
    D.ResultWord(288);
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 3192;
    D.Enter(15,D.Frame^);
    Exit;
  B3192:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(3194); goto B3194 end;
  B3194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 15);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3258); goto B3258 end else begin D.Step(3200); goto B3200 end;
  B3200:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3205;
    D.Invoke(D.Target(7),1);
    Exit;
  B3205:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3215); goto B3215 end end else begin D.Step(3211); goto B3211 end;
  B3211:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(3215); goto B3215 end;
  B3215:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3227); goto B3227 end end else begin D.Step(3217); goto B3217 end;
  B3217:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.Step(3253); goto B3253 end else begin D.Step(3223); goto B3223 end;
  B3223:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(3227); goto B3227 end;
  B3227:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3253); goto B3253 end else begin D.Step(3229); goto B3229 end;
  B3229:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v6)] := Byte(0);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(450);
    D.ResultWord(288);
    D.ResultWord(v7);
    D.ResultWord(15);
    PC := 3253;
    D.Enter(15,D.Frame^);
    Exit;
  B3253:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(3194); goto B3194 end else begin D.Step(3258); goto B3258 end;
  B3258:
    v1 := D.Pool()+23;
    D.ResultWord(200);
    D.ResultWord(276);
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 3269;
    D.Enter(15,D.Frame^);
    Exit;
  B3269:
    v1 := D.Pool()+33;
    D.ResultWord(200);
    D.ResultWord(288);
    D.ResultWord(v1);
    D.ResultWord(40);
    PC := 3280;
    D.Enter(15,D.Frame^);
    Exit;
  B3280:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3285); goto B3285 end else begin D.Step(3284); goto B3284 end;
  B3284:
    D.ReturnFrame();
    Exit;
  B3285:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(3287); goto B3287 end;
  B3287:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Global(14)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(3303); goto B3303 end else begin D.Step(3298); goto B3298 end;
  B3298:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3287); goto B3287 end;
  B3303:
    D.Words[D.Check(D.Frame^+5)] := 9;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 <= 9);
    if v3=0 then begin D.Step(3339); goto B3339 end else begin D.Step(3314); goto B3314 end;
  B3314:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>9) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*5);
    D.ForwardWords(v3,v7,5);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(3314); goto B3314 end else begin D.Step(3339); goto B3339 end;
  B3339:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>9) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*5);
    v8 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Pool()+44;
    D.ForwardWords(v9,v10,3);
    v11 := D.Check(D.Frame^+7);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Pool()+47;
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(255);
    D.ResultWord(v13);
    D.ResultWord(2);
    PC := 3374;
    D.Invoke(D.Target(3),1);
    Exit;
  B3374:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3383); goto B3383 end else begin D.Step(3380); goto B3380 end;
  B3380:
    D.Trap('TRAP 72');
    Exit;
  B3383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(200);
    PC := 3390;
    D.Invoke(D.Target(3),31);
    Exit;
  B3390:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3399); goto B3399 end else begin D.Step(3396); goto B3396 end;
  B3396:
    D.Trap('TRAP 72');
    Exit;
  B3399:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3404;
    D.Invoke(D.Target(3),3);
    Exit;
  B3404:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3413); goto B3413 end else begin D.Step(3410); goto B3410 end;
  B3410:
    D.Trap('TRAP 72');
    Exit;
  B3413:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B3414, B3430, B3454, B3465, B3489, B3499, B3505, B3509, B3530, B3534, B3556, B3560, B3583, B3597, B3606, B3618, B3630, B3640, B3642, B3671, B3682, B3689, B3693, B3697, B3698, B3699, B3701, B3708, B3710, B3718, B3722, B3765, B3777, B3786, B3797, B3801, B3806, B3817, B3822, B3833, B3838, B3847;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3414: goto B3414;
      3430: goto B3430;
      3454: goto B3454;
      3465: goto B3465;
      3489: goto B3489;
      3499: goto B3499;
      3505: goto B3505;
      3509: goto B3509;
      3530: goto B3530;
      3534: goto B3534;
      3556: goto B3556;
      3560: goto B3560;
      3583: goto B3583;
      3597: goto B3597;
      3606: goto B3606;
      3618: goto B3618;
      3630: goto B3630;
      3640: goto B3640;
      3642: goto B3642;
      3671: goto B3671;
      3682: goto B3682;
      3689: goto B3689;
      3693: goto B3693;
      3697: goto B3697;
      3698: goto B3698;
      3699: goto B3699;
      3701: goto B3701;
      3708: goto B3708;
      3710: goto B3710;
      3718: goto B3718;
      3722: goto B3722;
      3765: goto B3765;
      3777: goto B3777;
      3786: goto B3786;
      3797: goto B3797;
      3801: goto B3801;
      3806: goto B3806;
      3817: goto B3817;
      3822: goto B3822;
      3833: goto B3833;
      3838: goto B3838;
      3847: goto B3847;
    else D.Trap('invalid continuation') end;
  B3414:
    D.Reserve(9);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 299;
    begin D.Step(3430); goto B3430 end;
  B3430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v3,v4,24);
    v5 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v5)],25);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(3430); goto B3430 end else begin D.Step(3454); goto B3454 end;
  B3454:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 299;
    begin D.Step(3465); goto B3465 end;
  B3465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v3,v4,24);
    v5 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v5)],25);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(3465); goto B3465 end else begin D.Step(3489); goto B3489 end;
  B3489:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 24;
    begin D.Step(3499); goto B3499 end;
  B3499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 23);
    if v2=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3505); goto B3505 end;
  B3505:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 9;
    begin D.Step(3509); goto B3509 end;
  B3509:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>9) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(3509); goto B3509 end else begin D.Step(3530); goto B3530 end;
  B3530:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 9;
    begin D.Step(3534); goto B3534 end;
  B3534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(290);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.BitField(True);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(500);
    D.ResultWord(10);
    D.ResultWord(v4);
    D.BitField(True);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 > 23);
    if v6=0 then begin D.Step(3583); goto B3583 end else begin D.Step(3556); goto B3556 end;
  B3556:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 9;
    begin D.Step(3560); goto B3560 end;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) * (20));
    v4 := LongInt(Int64(300) + (v3));
    v5 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(20);
    D.ResultWord(v5);
    D.BitField(True);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(3560); goto B3560 end else begin D.Step(3583); goto B3583 end;
  B3583:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],25);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(3534); goto B3534 end else begin D.Step(3597); goto B3597 end;
  B3597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3499); goto B3499 end else begin D.Step(3606); goto B3606 end;
  B3606:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(800);
    D.ResultWord(300);
    PC := 3618;
    D.Invoke(D.Target(6),5);
    Exit;
  B3618:
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(800);
    D.ResultWord(300);
    PC := 3630;
    D.Invoke(D.Target(6),5);
    Exit;
  B3630:
    v1 := D.Pool()+48;
    D.ResultWord(600);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3640;
    D.Enter(15,D.Frame^);
    Exit;
  B3640:
    D.Words[D.Global(14)] := 0;
    begin D.Step(3642); goto B3642 end;
  B3642:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Pool()+50;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3671;
    D.Invoke(D.Target(8),6);
    Exit;
  B3671:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(660);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 3682;
    D.Enter(15,D.Frame^);
    Exit;
  B3682:
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(9)] := 3;
    D.Words[D.Global(10)] := 2;
    PC := 3689;
    D.Enter(1,D.Frame^);
    Exit;
  B3689:
    v1 := D.Argument();
    v2 := KronosDivide(v1,7,kdMod);
    D.Words[D.Global(11)] := v2;
    PC := 3693;
    D.Enter(5,D.Frame^);
    Exit;
  B3693:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3701); goto B3701 end else begin D.Step(3697); goto B3697 end;
  B3697:
    PC := 3698;
    D.Enter(12,D.Frame^);
    Exit;
  B3698:
    PC := 3699;
    D.Enter(13,D.Frame^);
    Exit;
  B3699:
    begin D.Step(3642); goto B3642 end;
  B3701:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3710); goto B3710 end else begin D.Step(3708); goto B3708 end;
  B3708:
    PC := 3710;
    D.Enter(16,D.Frame^);
    Exit;
  B3710:
    v1 := D.Pool()+51;
    D.ResultWord(20);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 3718;
    D.Enter(15,D.Frame^);
    Exit;
  B3718:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 9;
    begin D.Step(3722); goto B3722 end;
  B3722:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Pool()+55;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(8);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>9) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*5);
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Global(15)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if (v11<0) or (v11>9) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*5);
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Words[D.Check(Int64(v6)+1)] := v13;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 3765;
    D.Invoke(D.Target(8),6);
    Exit;
  B3765:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (12));
    v3 := LongInt(Int64(v2) + (14));
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 3777;
    D.Enter(15,D.Frame^);
    Exit;
  B3777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3722); goto B3722 end else begin D.Step(3786); goto B3786 end;
  B3786:
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(200);
    D.ResultWord(300);
    PC := 3797;
    D.Invoke(D.Target(6),5);
    Exit;
  B3797:
    D.ResultWord(0);
    PC := 3801;
    D.Invoke(D.Target(5),5);
    Exit;
  B3801:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 7;
    begin D.Step(3806); goto B3806 end;
  B3806:
    v1 := D.Pool()+58;
    D.ResultWord(300);
    D.ResultWord(280);
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 3817;
    D.Enter(15,D.Frame^);
    Exit;
  B3817:
    D.ResultWord(15);
    D.ResultWord(0);
    PC := 3822;
    D.Invoke(D.Target(5),7);
    Exit;
  B3822:
    v1 := D.Pool()+62;
    D.ResultWord(300);
    D.ResultWord(280);
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 3833;
    D.Enter(15,D.Frame^);
    Exit;
  B3833:
    D.ResultWord(10);
    D.ResultWord(0);
    PC := 3838;
    D.Invoke(D.Target(5),7);
    Exit;
  B3838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3806); goto B3806 end else begin D.Step(3847); goto B3847 end;
  B3847:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3848, B3879, B3885, B3888, B3896, B3902, B3905, B3910, B3916, B3919, B3925, B3929, B3932, B3935, B3940, B3966, B3984, B3990, B3993, B4000, B4006, B4009, B4014, B4020, B4023;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3848: goto B3848;
      3879: goto B3879;
      3885: goto B3885;
      3888: goto B3888;
      3896: goto B3896;
      3902: goto B3902;
      3905: goto B3905;
      3910: goto B3910;
      3916: goto B3916;
      3919: goto B3919;
      3925: goto B3925;
      3929: goto B3929;
      3932: goto B3932;
      3935: goto B3935;
      3940: goto B3940;
      3966: goto B3966;
      3984: goto B3984;
      3990: goto B3990;
      3993: goto B3993;
      4000: goto B4000;
      4006: goto B4006;
      4009: goto B4009;
      4014: goto B4014;
      4020: goto B4020;
      4023: goto B4023;
    else D.Trap('invalid continuation') end;
  B3848:
    D.Reserve(5);
    v1 := D.Reserve(3075);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+66;
    D.ForwardWords(v2,v3,3);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Pool()+69;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 3879;
    D.Invoke(D.Target(3),1);
    Exit;
  B3879:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3888); goto B3888 end else begin D.Step(3885); goto B3885 end;
  B3885:
    D.Trap('TRAP 72');
    Exit;
  B3888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12300);
    PC := 3896;
    D.Invoke(D.Target(3),30);
    Exit;
  B3896:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3905); goto B3905 end else begin D.Step(3902); goto B3902 end;
  B3902:
    D.Trap('TRAP 72');
    Exit;
  B3905:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3910;
    D.Invoke(D.Target(3),3);
    Exit;
  B3910:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3919); goto B3919 end else begin D.Step(3916); goto B3916 end;
  B3916:
    D.Trap('TRAP 72');
    Exit;
  B3919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3929); goto B3929 end end else begin D.Step(3925); goto B3925 end;
  B3925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 12);
    D.ResultWord(v3);
    begin D.Step(3929); goto B3929 end;
  B3929:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3935); goto B3935 end else begin D.Step(3932); goto B3932 end;
  B3932:
    D.Trap('TRAP 72');
    Exit;
  B3935:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 255;
    begin D.Step(3940); goto B3940 end;
  B3940:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*12);
    D.ForwardWords(v3,v7,12);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(3940); goto B3940 end else begin D.Step(3966); goto B3966 end;
  B3966:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+70;
    D.ForwardWords(v1,v2,3);
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+73;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 3984;
    D.Invoke(D.Target(3),1);
    Exit;
  B3984:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3993); goto B3993 end else begin D.Step(3990); goto B3990 end;
  B3990:
    D.Trap('TRAP 72');
    Exit;
  B3993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(200);
    PC := 4000;
    D.Invoke(D.Target(3),30);
    Exit;
  B4000:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4009); goto B4009 end else begin D.Step(4006); goto B4006 end;
  B4006:
    D.Trap('TRAP 72');
    Exit;
  B4009:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 4014;
    D.Invoke(D.Target(3),3);
    Exit;
  B4014:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4023); goto B4023 end else begin D.Step(4020); goto B4020 end;
  B4020:
    D.Trap('TRAP 72');
    Exit;
  B4023:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4024, B4036, B4043, B4073, B4075, B4381, B4392, B4397, B4404, B4415, B4417;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118: LongInt;
  begin
    case PC of
      4024: goto B4024;
      4036: goto B4036;
      4043: goto B4043;
      4073: goto B4073;
      4075: goto B4075;
      4381: goto B4381;
      4392: goto B4392;
      4397: goto B4397;
      4404: goto B4404;
      4415: goto B4415;
      4417: goto B4417;
    else D.Trap('invalid continuation') end;
  B4024:
    D.Words[D.Global(2)] := 30000;
    D.Words[D.Global(3)] := 17000;
    D.ResultWord(0);
    PC := 4036;
    D.Invoke(D.Target(6),1);
    Exit;
  B4036:
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(21)] := 255;
    begin D.Step(4043); goto B4043 end;
  B4043:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v4) * (12));
    if (v5<0) or (v5>3071) then D.Trap('range');
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Global(16)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Global(16)] := v8;
    v9 := D.Words[D.Global(21)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(4043); goto B4043 end else begin D.Step(4073); goto B4073 end;
  B4073:
    PC := 4075;
    D.Enter(18,D.Frame^);
    Exit;
  B4075:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+2)] := 2;
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+4)] := 4;
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v7)+6)] := 6;
    v8 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v8)+7)] := 0;
    v9 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v9)+0)] := 3;
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v10)+1)] := 1;
    v11 := D.Words[D.Global(7)];
    v12 := LongInt(Int64(v11) + (8));
    D.Words[D.Check(Int64(v12)+0)] := 0;
    v13 := D.Words[D.Global(7)];
    v14 := LongInt(Int64(v13) + (8));
    D.Words[D.Check(Int64(v14)+1)] := 0;
    v15 := D.Words[D.Global(7)];
    v16 := LongInt(Int64(v15) + (8));
    D.Words[D.Check(Int64(v16)+2)] := 2;
    v17 := D.Words[D.Global(7)];
    v18 := LongInt(Int64(v17) + (8));
    D.Words[D.Check(Int64(v18)+3)] := 0;
    v19 := D.Words[D.Global(7)];
    v20 := LongInt(Int64(v19) + (8));
    D.Words[D.Check(Int64(v20)+4)] := 4;
    v21 := D.Words[D.Global(7)];
    v22 := LongInt(Int64(v21) + (8));
    D.Words[D.Check(Int64(v22)+5)] := 0;
    v23 := D.Words[D.Global(7)];
    v24 := LongInt(Int64(v23) + (8));
    D.Words[D.Check(Int64(v24)+6)] := 4;
    v25 := D.Words[D.Global(7)];
    v26 := LongInt(Int64(v25) + (8));
    D.Words[D.Check(Int64(v26)+7)] := 2;
    v27 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v27)+2)] := 2;
    v28 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v28)+3)] := 0;
    v29 := D.Words[D.Global(7)];
    v30 := D.Check(Int64(v29)+16);
    D.Words[D.Check(Int64(v30)+0)] := 0;
    v31 := D.Words[D.Global(7)];
    v32 := D.Check(Int64(v31)+16);
    D.Words[D.Check(Int64(v32)+1)] := 0;
    v33 := D.Words[D.Global(7)];
    v34 := D.Check(Int64(v33)+16);
    D.Words[D.Check(Int64(v34)+2)] := 2;
    v35 := D.Words[D.Global(7)];
    v36 := D.Check(Int64(v35)+16);
    D.Words[D.Check(Int64(v36)+3)] := 0;
    v37 := D.Words[D.Global(7)];
    v38 := D.Check(Int64(v37)+16);
    D.Words[D.Check(Int64(v38)+4)] := 4;
    v39 := D.Words[D.Global(7)];
    v40 := D.Check(Int64(v39)+16);
    D.Words[D.Check(Int64(v40)+5)] := 0;
    v41 := D.Words[D.Global(7)];
    v42 := D.Check(Int64(v41)+16);
    D.Words[D.Check(Int64(v42)+6)] := 0;
    v43 := D.Words[D.Global(7)];
    v44 := D.Check(Int64(v43)+16);
    D.Words[D.Check(Int64(v44)+7)] := 2;
    v45 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v45)+4)] := 2;
    v46 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v46)+5)] := 0;
    v47 := D.Words[D.Global(7)];
    v48 := D.Check(Int64(v47)+24);
    D.Words[D.Check(Int64(v48)+0)] := 0;
    v49 := D.Words[D.Global(7)];
    v50 := D.Check(Int64(v49)+24);
    D.Words[D.Check(Int64(v50)+1)] := 0;
    v51 := D.Words[D.Global(7)];
    v52 := D.Check(Int64(v51)+24);
    D.Words[D.Check(Int64(v52)+2)] := 2;
    v53 := D.Words[D.Global(7)];
    v54 := D.Check(Int64(v53)+24);
    D.Words[D.Check(Int64(v54)+3)] := 0;
    v55 := D.Words[D.Global(7)];
    v56 := D.Check(Int64(v55)+24);
    D.Words[D.Check(Int64(v56)+4)] := 4;
    v57 := D.Words[D.Global(7)];
    v58 := D.Check(Int64(v57)+24);
    D.Words[D.Check(Int64(v58)+5)] := 0;
    v59 := D.Words[D.Global(7)];
    v60 := D.Check(Int64(v59)+24);
    D.Words[D.Check(Int64(v60)+6)] := 2;
    v61 := D.Words[D.Global(7)];
    v62 := D.Check(Int64(v61)+24);
    D.Words[D.Check(Int64(v62)+7)] := 2;
    v63 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v63)+6)] := 2;
    v64 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v64)+7)] := 0;
    v65 := D.Words[D.Global(7)];
    v66 := D.Check(Int64(v65)+32);
    D.Words[D.Check(Int64(v66)+0)] := 0;
    v67 := D.Words[D.Global(7)];
    v68 := D.Check(Int64(v67)+32);
    D.Words[D.Check(Int64(v68)+1)] := 0;
    v69 := D.Words[D.Global(7)];
    v70 := D.Check(Int64(v69)+32);
    D.Words[D.Check(Int64(v70)+2)] := 2;
    v71 := D.Words[D.Global(7)];
    v72 := D.Check(Int64(v71)+32);
    D.Words[D.Check(Int64(v72)+3)] := 0;
    v73 := D.Words[D.Global(7)];
    v74 := D.Check(Int64(v73)+32);
    D.Words[D.Check(Int64(v74)+4)] := 0;
    v75 := D.Words[D.Global(7)];
    v76 := D.Check(Int64(v75)+32);
    D.Words[D.Check(Int64(v76)+5)] := 2;
    v77 := D.Words[D.Global(7)];
    v78 := D.Check(Int64(v77)+32);
    D.Words[D.Check(Int64(v78)+6)] := 2;
    v79 := D.Words[D.Global(7)];
    v80 := D.Check(Int64(v79)+32);
    D.Words[D.Check(Int64(v80)+7)] := 2;
    v81 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v81)+8)] := 1;
    v82 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v82)+9)] := 1;
    v83 := D.Words[D.Global(7)];
    v84 := D.Check(Int64(v83)+40);
    D.Words[D.Check(Int64(v84)+0)] := 0;
    v85 := D.Words[D.Global(7)];
    v86 := D.Check(Int64(v85)+40);
    D.Words[D.Check(Int64(v86)+1)] := 0;
    v87 := D.Words[D.Global(7)];
    v88 := D.Check(Int64(v87)+40);
    D.Words[D.Check(Int64(v88)+2)] := 2;
    v89 := D.Words[D.Global(7)];
    v90 := D.Check(Int64(v89)+40);
    D.Words[D.Check(Int64(v90)+3)] := 0;
    v91 := D.Words[D.Global(7)];
    v92 := D.Check(Int64(v91)+40);
    D.Words[D.Check(Int64(v92)+4)] := 2;
    v93 := D.Words[D.Global(7)];
    v94 := D.Check(Int64(v93)+40);
    D.Words[D.Check(Int64(v94)+5)] := 2;
    v95 := D.Words[D.Global(7)];
    v96 := D.Check(Int64(v95)+40);
    D.Words[D.Check(Int64(v96)+6)] := 4;
    v97 := D.Words[D.Global(7)];
    v98 := D.Check(Int64(v97)+40);
    D.Words[D.Check(Int64(v98)+7)] := 2;
    v99 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v99)+10)] := 1;
    v100 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v100)+11)] := 1;
    v101 := D.Words[D.Global(7)];
    v102 := D.Check(Int64(v101)+48);
    D.Words[D.Check(Int64(v102)+0)] := 0;
    v103 := D.Words[D.Global(7)];
    v104 := D.Check(Int64(v103)+48);
    D.Words[D.Check(Int64(v104)+1)] := 2;
    v105 := D.Words[D.Global(7)];
    v106 := D.Check(Int64(v105)+48);
    D.Words[D.Check(Int64(v106)+2)] := 2;
    v107 := D.Words[D.Global(7)];
    v108 := D.Check(Int64(v107)+48);
    D.Words[D.Check(Int64(v108)+3)] := 2;
    v109 := D.Words[D.Global(7)];
    v110 := D.Check(Int64(v109)+48);
    D.Words[D.Check(Int64(v110)+4)] := 2;
    v111 := D.Words[D.Global(7)];
    v112 := D.Check(Int64(v111)+48);
    D.Words[D.Check(Int64(v112)+5)] := 0;
    v113 := D.Words[D.Global(7)];
    v114 := D.Check(Int64(v113)+48);
    D.Words[D.Check(Int64(v114)+6)] := 4;
    v115 := D.Words[D.Global(7)];
    v116 := D.Check(Int64(v115)+48);
    D.Words[D.Check(Int64(v116)+7)] := 0;
    v117 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v117)+12)] := 1;
    v118 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v118)+13)] := 1;
    begin D.Step(4381); goto B4381 end;
  B4381:
    v1 := D.Pool()+74;
    D.ResultWord(300);
    D.ResultWord(280);
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 4392;
    D.Enter(15,D.Frame^);
    Exit;
  B4392:
    v1 := D.Global(20);
    D.ResultWord(v1);
    PC := 4397;
    D.Invoke(D.Target(7),1);
    Exit;
  B4397:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(4392); goto B4392 end else begin D.Step(4404); goto B4404 end;
  B4404:
    v1 := D.Pool()+78;
    D.ResultWord(300);
    D.ResultWord(280);
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 4415;
    D.Enter(15,D.Frame^);
    Exit;
  B4415:
    PC := 4417;
    D.Enter(17,D.Frame^);
    Exit;
  B4417:
    begin D.Step(4381); goto B4381 end;
  end;
begin
  case PC of
    76..110: Routine1;
    116..116: Routine2;
    125..472: Routine3;
    473..539: Routine4;
    541..724: Routine5;
    726..731: Routine6;
    732..1083: Routine7;
    1084..1484: Routine8;
    1488..1888: Routine9;
    1892..2253: Routine10;
    2258..2617: Routine11;
    2622..2746: Routine12;
    2747..2780: Routine14;
    2782..3067: Routine13;
    3068..3158: Routine15;
    3159..3413: Routine16;
    3414..3847: Routine17;
    3848..4023: Routine18;
    4024..4417: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot682_UTK6;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from utk6/UTK6.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init682(var Image: TCodeModule);
procedure Run682(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init682(var Image: TCodeModule);
  const DataBytes: array[0..223] of Byte = (
    85,84,75,54,0,0,0,0,141,1,0,0,141,1,0,0,200,1,0,0,200,1,0,0,87,2,0,0,87,2,0,0,
    42,42,42,42,42,42,42,42,32,115,116,97,116,32,37,123,125,92,110,0,226,210,193,203,32,213,210,207,215,206,197,202,
    32,211,201,199,206,193,204,207,215,46,92,110,0,0,0,0,226,210,193,203,32,215,217,200,207,196,206,217,200,32,211,201,
    199,206,193,204,207,215,46,92,110,0,0,0,37,51,100,32,0,0,0,0,92,110,0,0,207,4,0,0,219,4,0,0,
    231,4,0,0,238,4,0,0,250,4,0,0,25,5,0,0,108,4,0,0,119,4,0,0,188,4,0,0,44,0,0,0,
    82,0,0,0,120,0,0,0,156,0,0,0,229,2,0,0,112,1,0,0,192,0,0,0,7,0,0,0,32,0,0,0,
    6,0,0,0,32,0,0,0,5,0,0,0,32,0,0,0,3,0,0,0,208,7,0,0,2,0,0,0,208,7,0,0);

  begin with Image do begin
    Name := 'UTK6'; Path := Name+'.pas';
    Pool := 35; Procs := 11; Code := Procs;
    Multi := 5; Extra := 4096;
    Globals := 13; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 847;
    Imports[1].Target := 856;
    Imports[2].Target := 846;
    Imports[3].Target := 55;
  end end;

procedure Run682(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B44, B57, B81;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      44: goto B44;
      57: goto B57;
      81: goto B81;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(81); goto B81 end else begin D.Step(57); goto B57 end;
  B57:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(Int64(v3)+(v4))] := v8;
    v9 := D.Global(4);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(57); goto B57 end else begin D.Step(81); goto B81 end;
  B81:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B82, B95, B110, B119;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      82: goto B82;
      95: goto B95;
      110: goto B110;
      119: goto B119;
    else D.Trap('invalid continuation') end;
  B82:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(119); goto B119 end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 1;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(Int64(v3)+(v4))] := v8;
    v9 := D.Global(4);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(95); goto B95 end else begin D.Step(119); goto B119 end;
  B119:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B120, B128, B142;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      120: goto B120;
      128: goto B128;
      142: goto B142;
    else D.Trap('invalid continuation') end;
  B120:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(142); goto B142 end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v3)+(v4))] := v6;
    v7 := D.Global(4);
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  B142:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 3;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v3)+(v4))] := v6;
    v7 := D.Global(4);
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B156, B164, B178;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      156: goto B156;
      164: goto B164;
      178: goto B178;
    else D.Trap('invalid continuation') end;
  B156:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(178); goto B178 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v3)+(v4))] := v6;
    v7 := D.Global(4);
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  B178:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 5;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v3)+(v4))] := v6;
    v7 := D.Global(4);
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B192, B265, B289;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      192: goto B192;
      265: goto B265;
      289: goto B289;
    else D.Trap('invalid continuation') end;
  B192:
    D.Reserve(2);
    D.WritePort(29697,16);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.WritePort(29702,v2);
    D.WritePort(29697,24);
    D.WritePort(29698,30);
    D.WritePort(29698,32);
    D.WritePort(29698,1);
    D.WritePort(29698,64);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (4));
    Inc(D.Words[D.Check(v4)],1);
    D.WritePort(29697,16);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.WritePort(29702,v6);
    D.WritePort(29697,24);
    v7 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 31;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := v3 xor (v6);
    D.Words[D.Check(Int64(v1)+6)] := v7;
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    D.WritePort(29698,v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) - (1));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := Ord(v12 < v13);
    if v14=0 then begin D.Step(265); goto B265 end else begin D.Step(289); goto B289 end;
  B289:
    D.WritePort(29698,0);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := v2 xor (55);
    D.WritePort(29698,v3);
    D.WritePort(29698,0);
    D.WritePort(29698,8);
    D.WritePort(29698,64);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (4));
    Inc(D.Words[D.Check(v5)],1);
    D.WritePort(29697,16);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.WritePort(29702,v7);
    D.WritePort(29697,24);
    D.WritePort(29698,59);
    D.WritePort(29698,0);
    D.WritePort(29698,4);
    D.WritePort(29698,64);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (4));
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B368, B378, B385, B394, B397, B403, B421, B437, B445, B451, B453, B454, B456, B460, B461, B468, B486, B502, B510, B516, B518, B542, B564, B599, B603, B604, B611, B629, B645, B672, B694, B730, B734, B737;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      368: goto B368;
      378: goto B378;
      385: goto B385;
      394: goto B394;
      397: goto B397;
      403: goto B403;
      421: goto B421;
      437: goto B437;
      445: goto B445;
      451: goto B451;
      453: goto B453;
      454: goto B454;
      456: goto B456;
      460: goto B460;
      461: goto B461;
      468: goto B468;
      486: goto B486;
      502: goto B502;
      510: goto B510;
      516: goto B516;
      518: goto B518;
      542: goto B542;
      564: goto B564;
      599: goto B599;
      603: goto B603;
      604: goto B604;
      611: goto B611;
      629: goto B629;
      645: goto B645;
      672: goto B672;
      694: goto B694;
      730: goto B730;
      734: goto B734;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B368:
    D.Reserve(6);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(737); goto B737 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(730); goto B730 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B397:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(421); goto B421 end else begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := KronosDivide(v9,6,kdMod);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v6);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] or (1 shl v10);
    begin D.Step(437); goto B437 end;
  B421:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := KronosDivide(v9,6,kdMod);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v6);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] and not (1 shl v10);
    begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(451); goto B451 end end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(3) shr (v3 and 31)));
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Argument();
    if v1=0 then begin D.Step(397); goto B397 end else begin D.Step(453); goto B453 end;
  B453:
    PC := 454;
    D.Enter(10,D.Frame^);
    Exit;
  B454:
    begin D.Step(378); goto B378 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(461); goto B461 end else begin D.Step(460); goto B460 end;
  B460:
    PC := 461;
    D.Enter(10,D.Frame^);
    Exit;
  B461:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(486); goto B486 end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := KronosDivide(v9,6,kdMod);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v6);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] or (1 shl v10);
    begin D.Step(502); goto B502 end;
  B486:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := KronosDivide(v9,6,kdMod);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v6);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] and not (1 shl v10);
    begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(516); goto B516 end end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(12) shr (v3 and 31)));
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Argument();
    if v1=0 then begin D.Step(461); goto B461 end else begin D.Step(518); goto B518 end;
  B518:
    D.WritePort(29697,16);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.WritePort(29702,v1);
    D.WritePort(29697,24);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := v1 xor (v4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.WritePort(29698,v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(542); goto B542 end else begin D.Step(564); goto B564 end;
  B564:
    D.WritePort(29698,0);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 xor (30);
    D.WritePort(29698,v2);
    D.WritePort(29698,1);
    D.WritePort(29698,32);
    D.WritePort(29698,64);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(378); goto B378 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(604); goto B604 end else begin D.Step(603); goto B603 end;
  B603:
    PC := 604;
    D.Enter(10,D.Frame^);
    Exit;
  B604:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 5);
    if v4=0 then begin D.Step(629); goto B629 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := KronosDivide(v9,6,kdMod);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v6);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] or (1 shl v10);
    begin D.Step(645); goto B645 end;
  B629:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := KronosDivide(v9,6,kdMod);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v6);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] and not (1 shl v10);
    begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    D.WritePort(29697,16);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.WritePort(29702,v2);
    D.WritePort(29697,24);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := v1 xor (v4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.WritePort(29698,v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(672); goto B672 end else begin D.Step(694); goto B694 end;
  B694:
    D.WritePort(29698,0);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 xor (30);
    D.WritePort(29698,v2);
    D.WritePort(29698,1);
    D.WritePort(29698,32);
    D.WritePort(29698,64);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(378); goto B378 end;
  B730:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B734:
    begin D.Step(378); goto B378 end;
  B737:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B741, B746, B751, B773, B788, B842, B864, B907, B917, B922, B933, B949, B951, B964, B971, B982, B984, B989, B1000, B1011, B1027, B1032, B1049, B1063, B1065, B1074, B1084, B1088, B1102, B1112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      741: goto B741;
      746: goto B746;
      751: goto B751;
      773: goto B773;
      788: goto B788;
      842: goto B842;
      864: goto B864;
      907: goto B907;
      917: goto B917;
      922: goto B922;
      933: goto B933;
      949: goto B949;
      951: goto B951;
      964: goto B964;
      971: goto B971;
      982: goto B982;
      984: goto B984;
      989: goto B989;
      1000: goto B1000;
      1011: goto B1011;
      1027: goto B1027;
      1032: goto B1032;
      1049: goto B1049;
      1063: goto B1063;
      1065: goto B1065;
      1074: goto B1074;
      1084: goto B1084;
      1088: goto B1088;
      1102: goto B1102;
      1112: goto B1112;
    else D.Trap('invalid continuation') end;
  B741:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 746;
    D.Enter(9,D.Frame^);
    Exit;
  B746:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1088); goto B1088 end else begin D.Step(751); goto B751 end;
  B751:
    D.WritePort(29697,16);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.WritePort(29702,v1);
    D.WritePort(29697,24);
    D.Words[D.Check(D.Frame^+7)] := 31;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(773); goto B773 end;
  B773:
    D.WritePort(29698,63);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(773); goto B773 end else begin D.Step(788); goto B788 end;
  B788:
    D.WritePort(29698,0);
    D.WritePort(29698,59);
    D.WritePort(29698,0);
    D.WritePort(29698,4);
    D.WritePort(29698,64);
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    D.WritePort(29697,16);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.WritePort(29702,v2);
    D.WritePort(29697,24);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := v1 xor (v4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.WritePort(29698,v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(842); goto B842 end else begin D.Step(864); goto B864 end;
  B864:
    D.WritePort(29698,0);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 xor (14);
    D.WritePort(29698,v2);
    D.WritePort(29698,17);
    D.WritePort(29698,32);
    D.WritePort(29698,64);
    v3 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v3)],1);
    D.WritePort(29697,0);
    D.WritePort(29697,8);
    begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Ports[Word(29699)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(907); goto B907 end else begin D.Step(917); goto B917 end;
  B917:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(951); goto B951 end else begin D.Step(922); goto B922 end;
  B922:
    D.WritePort(29697,27);
    D.Words[D.Check(D.Frame^+7)] := 31;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(933); goto B933 end;
  B933:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Ports[Word(29701)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(933); goto B933 end else begin D.Step(949); goto B949 end;
  B949:
    begin D.Step(1088); goto B1088 end;
  B951:
    v1 := D.Pool()+8;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 964;
    D.Invoke(D.Target(4),1);
    Exit;
  B964:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    if v2=0 then begin D.Step(984); goto B984 end else begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 982;
    D.Invoke(D.Target(4),1);
    Exit;
  B982:
    begin D.Step(1084); goto B1084 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(1084); goto B1084 end else begin D.Step(989); goto B989 end;
  B989:
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1000;
    D.Invoke(D.Target(4),1);
    Exit;
  B1000:
    D.WritePort(29697,27);
    D.Words[D.Check(D.Frame^+7)] := 31;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Ports[Word(29701)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(1011); goto B1011 end else begin D.Step(1027); goto B1027 end;
  B1027:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 191;
    begin D.Step(1032); goto B1032 end;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := KronosDivide(v1,6,kdMod);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := KronosDivide(v8,6,kdDiv);
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := v6 and (v10);
    v12 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v11) shr (v2 and 31)));
    if v12=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Pool()+27;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1063;
    D.Invoke(D.Target(4),1);
    Exit;
  B1063:
    D.Release(1);
    begin D.Step(1065); goto B1065 end;
  B1065:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1032); goto B1032 end else begin D.Step(1074); goto B1074 end;
  B1074:
    v1 := D.Pool()+29;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1084;
    D.Invoke(D.Target(4),1);
    Exit;
  B1084:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1088:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := KronosDivide(v2,6,kdMod);
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := KronosDivide(v5,6,kdDiv);
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v7) shr (v3 and 31)));
    if v8=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := KronosDivide(v1,6,kdMod);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v6) shr (v2 and 31)));
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := KronosDivide(v1,6,kdMod);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := KronosDivide(v8,6,kdDiv);
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := v6 xor (v10);
    v12 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v11) shr (v2 and 31)));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := Ord(v13 <> 0);
    v15 := Ord(v12 = v14);
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1132;
  begin
    case PC of
      1132: goto B1132;
    else D.Trap('invalid continuation') end;
  B1132:
    D.WritePort(29697,14);
    D.WritePort(29697,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1143, B1160, B1173, B1178, B1191, B1196, B1209;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1143: goto B1143;
      1160: goto B1160;
      1173: goto B1173;
      1178: goto B1178;
      1191: goto B1191;
      1196: goto B1196;
      1209: goto B1209;
    else D.Trap('invalid continuation') end;
  B1143:
    D.Reserve(2);
    D.WritePort(29697,14);
    D.WritePort(29697,7);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1160); goto B1160 end else begin D.Step(1173); goto B1173 end;
  B1173:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1191); goto B1191 end;
  B1191:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1209); goto B1209 end;
  B1209:
    D.Words[D.Global(4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1212, B1228, B1231, B1243, B1255, B1262, B1274, B1286, B1290, B1293, B1299;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1212: goto B1212;
      1228: goto B1228;
      1231: goto B1231;
      1243: goto B1243;
      1255: goto B1255;
      1262: goto B1262;
      1274: goto B1274;
      1286: goto B1286;
      1290: goto B1290;
      1293: goto B1293;
      1299: goto B1299;
    else D.Trap('invalid continuation') end;
  B1212:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := Ord((v5>=0) and (v5<=4));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1231:
    D.WritePort(29697,12);
    D.WritePort(29697,3);
    begin D.Step(1290); goto B1290 end;
  B1243:
    D.WritePort(29697,2);
    D.WritePort(29697,12);
    begin D.Step(1290); goto B1290 end;
  B1255:
    D.WritePort(29697,10);
    begin D.Step(1290); goto B1290 end;
  B1262:
    D.WritePort(29697,2);
    D.WritePort(29697,11);
    begin D.Step(1290); goto B1290 end;
  B1274:
    D.WritePort(29697,11);
    D.WritePort(29697,3);
    begin D.Step(1290); goto B1290 end;
  B1286:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1299); goto B1299 end else begin D.Step(1293); goto B1293 end;
  B1293:
    D.WritePort(29697,4);
    D.ReturnFrame();
    Exit;
  B1299:
    D.WritePort(29697,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1305, B1306, B1312;
  var v1: LongInt;
  begin
    case PC of
      1305: goto B1305;
      1306: goto B1306;
      1312: goto B1312;
    else D.Trap('invalid continuation') end;
  B1305:
    PC := 1306;
    D.Enter(2,D.Frame^);
    Exit;
  B1306:
    v1 := D.Token(0,2);
    D.ResultWord(v1);
    PC := 1312;
    D.Invoke(D.Target(3),1);
    Exit;
  B1312:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..81: Routine4;
    82..119: Routine5;
    120..142: Routine6;
    156..178: Routine7;
    192..289: Routine10;
    368..737: Routine9;
    741..1112: Routine8;
    1132..1132: Routine1;
    1143..1209: Routine2;
    1212..1299: Routine3;
    1305..1312: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot551_GPHin;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/GPHin.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init551(var Image: TCodeModule);
procedure Run551(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init551(var Image: TCodeModule);
  const DataBytes: array[0..563] of Byte = (
    71,80,72,105,110,0,0,0,98,108,107,61,37,100,92,114,0,0,0,0,71,80,72,58,32,0,0,0,98,108,107,61,
    37,100,92,114,0,0,0,0,71,80,72,58,32,0,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,
    163,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,
    166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,
    166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,
    166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,164,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,
    166,2,0,0,166,2,0,0,246,0,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,
    166,2,0,0,166,2,0,0,166,2,0,0,166,2,0,0,19,1,0,0,84,1,0,0,199,1,0,0,38,2,0,0,
    166,2,0,0,67,104,105,112,32,116,121,112,101,32,37,115,0,0,0,0,32,110,111,116,32,102,111,117,110,100,32,105,
    110,32,109,111,100,101,108,44,32,101,110,116,101,114,32,102,105,108,101,32,110,97,109,101,58,32,0,0,92,110,0,0,
    37,115,92,110,0,0,0,0,69,110,116,101,114,32,102,105,108,101,32,110,97,109,101,58,32,0,0,0,92,110,0,0,
    22,4,0,0,248,3,0,0,1,4,0,0,9,4,0,0,46,46,102,114,101,101,46,46,0,0,0,0,198,5,0,0,
    31,6,0,0,217,6,0,0,53,7,0,0,255,7,0,0,255,7,0,0,120,6,0,0,46,46,102,114,101,101,46,46,
    0,0,0,0,71,80,72,58,32,0,0,0,71,80,72,58,32,0,0,0,239,194,210,193,194,207,212,193,206,207,32,37,
    100,32,211,201,199,206,193,204,207,215,32,201,32,37,100,32,222,201,208,207,215,46,92,110,0,0,0,0,24,9,0,0,
    196,8,0,0,40,0,0,0,224,0,0,0,170,2,0,0,218,2,0,0,101,3,0,0,29,4,0,0,175,5,0,0,
    3,8,0,0,17,0,0,0,4,0,0,0,14,0,0,0,4,0,0,0,13,0,0,0,4,0,0,0,8,0,0,0,
    0,4,0,0,7,0,0,0,32,0,0,0,2,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'GPHin'; Path := Name+'.pas';
    Pool := 119; Procs := 10; Code := Procs;
    Multi := 6; Extra := 1100;
    Globals := 33; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 553;
    Imports[1].Target := 855;
    Imports[2].Target := 843;
    Imports[3].Target := 844;
    Imports[4].Target := 852;
    Imports[5].Target := 846;
    Imports[6].Target := 559;
    Imports[7].Target := 558;
    Imports[8].Target := 851;
    Imports[9].Target := 850;
    Imports[10].Target := 849;
    Imports[11].Target := 55;
    Imports[12].Target := 556;
  end end;

procedure Run551(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B40, B45, B46, B53, B65, B78, B85, B88, B93, B111, B115, B121, B124, B139, B146, B158, B171, B178, B181, B186, B207, B214, B223;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      40: goto B40;
      45: goto B45;
      46: goto B46;
      53: goto B53;
      65: goto B65;
      78: goto B78;
      85: goto B85;
      88: goto B88;
      93: goto B93;
      111: goto B111;
      115: goto B115;
      121: goto B121;
      124: goto B124;
      139: goto B139;
      146: goto B146;
      158: goto B158;
      171: goto B171;
      178: goto B178;
      181: goto B181;
      186: goto B186;
      207: goto B207;
      214: goto B214;
      223: goto B223;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(3);
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(46); goto B46 end else begin D.Step(45); goto B45 end;
  B45:
    D.ReturnFrame();
    Exit;
  B46:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 4095);
    if v2=0 then begin D.Step(88); goto B88 end else begin D.Step(53); goto B53 end;
  B53:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 65;
    D.Invoke(D.Target(3),12);
    Exit;
  B65:
    D.Release(1);
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 78;
    D.Invoke(D.Target(11),11);
    Exit;
  B78:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 85;
    D.Invoke(D.Target(11),13);
    Exit;
  B85:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(111); goto B111 end else begin D.Step(93); goto B93 end;
  B93:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>4095) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v4);
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Global(10);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(115); goto B115 end;
  B111:
    v1 := D.Words[D.Global(7)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(124); goto B124 end else begin D.Step(121); goto B121 end;
  B121:
    D.Words[D.Global(6)] := 1;
    D.ReturnFrame();
    Exit;
  B124:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(223); goto B223 end else begin D.Step(139); goto B139 end;
  B139:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 4095);
    if v2=0 then begin D.Step(181); goto B181 end else begin D.Step(146); goto B146 end;
  B146:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 158;
    D.Invoke(D.Target(3),12);
    Exit;
  B158:
    D.Release(1);
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 171;
    D.Invoke(D.Target(11),11);
    Exit;
  B171:
    v1 := D.Pool()+10;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 178;
    D.Invoke(D.Target(11),13);
    Exit;
  B178:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(207); goto B207 end else begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(5)];
    if (v4<0) or (v4>4095) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Global(5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Global(10);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(214); goto B214 end;
  B207:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(139); goto B139 end else begin D.Step(223); goto B223 end;
  B223:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B224, B230, B240, B243, B246, B275, B340, B344, B393, B400, B427, B434, B453, B455, B459, B548, B550, B554, B611, B618, B646, B653, B673, B675, B676, B677, B678, B679;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42: LongInt;
  begin
    case PC of
      224: goto B224;
      230: goto B230;
      240: goto B240;
      243: goto B243;
      246: goto B246;
      275: goto B275;
      340: goto B340;
      344: goto B344;
      393: goto B393;
      400: goto B400;
      427: goto B427;
      434: goto B434;
      453: goto B453;
      455: goto B455;
      459: goto B459;
      548: goto B548;
      550: goto B550;
      554: goto B554;
      611: goto B611;
      618: goto B618;
      646: goto B646;
      653: goto B653;
      673: goto B673;
      675: goto B675;
      676: goto B676;
      677: goto B677;
      678: goto B678;
      679: goto B679;
    else D.Trap('invalid continuation') end;
  B224:
    D.Reserve(4);
    v1 := D.Pool()+12;
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord((v2>=0) and (v2<=52));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(677); goto B677 end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B243:
    begin D.Step(678); goto B678 end;
  B246:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Bytes[D.ByteIndex(v2,16)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Bytes[D.ByteIndex(v4,17)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Global(7)];
    v10 := D.Bytes[D.ByteIndex(v9,18)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Bytes[D.ByteIndex(v11,19)];
    v13 := LongInt(Cardinal(v12) shl (8 and 31));
    v14 := LongInt(Int64(v10) + (v13));
    D.Words[D.Check(Int64(v8)+6)] := v14;
    begin D.Step(678); goto B678 end;
  B275:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Bytes[D.ByteIndex(v3,3)];
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.ExternalAddress(D.Target(13),2)] := v6;
    v7 := D.ExternalWord(D.Target(13),3);
    v8 := D.Words[D.Global(7)];
    v9 := D.Bytes[D.ByteIndex(v8,4)];
    v10 := D.Words[D.Global(7)];
    v11 := D.Bytes[D.ByteIndex(v10,5)];
    v12 := LongInt(Cardinal(v11) shl (8 and 31));
    v13 := LongInt(Int64(v9) + (v12));
    D.Words[D.Check(Int64(v7)+0)] := v13;
    v14 := D.ExternalWord(D.Target(13),3);
    v15 := D.Words[D.Global(7)];
    v16 := D.Bytes[D.ByteIndex(v15,6)];
    v17 := D.Words[D.Global(7)];
    v18 := D.Bytes[D.ByteIndex(v17,7)];
    v19 := LongInt(Cardinal(v18) shl (8 and 31));
    v20 := LongInt(Int64(v16) + (v19));
    D.Words[D.Check(Int64(v14)+1)] := v20;
    v21 := D.Words[D.Global(7)];
    v22 := D.Bytes[D.ByteIndex(v21,8)];
    v23 := D.Words[D.Global(7)];
    v24 := D.Bytes[D.ByteIndex(v23,9)];
    v25 := LongInt(Cardinal(v24) shl (8 and 31));
    v26 := LongInt(Int64(v22) + (v25));
    D.Words[D.ExternalAddress(D.Target(13),4)] := v26;
    v27 := D.Words[D.Global(7)];
    v28 := D.Bytes[D.ByteIndex(v27,10)];
    v29 := D.Words[D.Global(7)];
    v30 := D.Bytes[D.ByteIndex(v29,11)];
    v31 := LongInt(Cardinal(v30) shl (8 and 31));
    v32 := LongInt(Int64(v28) + (v31));
    D.Words[D.ExternalAddress(D.Target(13),5)] := v32;
    begin D.Step(678); goto B678 end;
  B340:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(344); goto B344 end;
  B344:
    v1 := D.ExternalWord(D.Target(13),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v6) + (2));
    if (v7<0) or (v7>127) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v7)];
    v9 := D.Words[D.Global(7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v11) + (3));
    if (v12<0) or (v12>127) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v9,v12)];
    v14 := LongInt(Cardinal(v13) shl (8 and 31));
    v15 := LongInt(Int64(v8) + (v14));
    D.Words[D.Check(Int64(v3)+0)] := v15;
    v16 := D.Words[D.Global(7)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v17) + (v17));
    v19 := D.Check(Int64(v18)+34);
    if (v19<0) or (v19>127) then D.Trap('range');
    v20 := D.Bytes[D.ByteIndex(v16,v19)];
    D.Words[D.Check(D.Frame^+5)] := v20;
    v21 := Ord(v20 >= 128);
    if v21=0 then begin D.Step(400); goto B400 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(256);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(400); goto B400 end;
  B400:
    v1 := D.ExternalWord(D.Target(13),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := D.Check(Int64(v7)+35);
    if (v8<0) or (v8>127) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := Ord(v9 >= 128);
    if v10=0 then begin D.Step(434); goto B434 end else begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(256);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(434); goto B434 end;
  B434:
    v1 := D.ExternalWord(D.Target(13),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(344); goto B344 end else begin D.Step(453); goto B453 end;
  B453:
    begin D.Step(678); goto B678 end;
  B455:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.ExternalWord(D.Target(13),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v7) + (2));
    if (v8<0) or (v8>127) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (v11));
    v13 := LongInt(Int64(v12) + (3));
    if (v13<0) or (v13>127) then D.Trap('range');
    v14 := D.Bytes[D.ByteIndex(v10,v13)];
    v15 := LongInt(Cardinal(v14) shl (8 and 31));
    v16 := LongInt(Int64(v9) + (v15));
    D.Words[D.Check(Int64(v4)+0)] := v16;
    v17 := D.ExternalWord(D.Target(13),7);
    v18 := D.Words[D.Check(D.Frame^+4)];
    if (v18<0) or (v18>15) then D.Trap('range');
    v19 := LongInt(Int64(v18) + (v18));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Global(7)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := LongInt(Int64(v22) + (v22));
    v24 := D.Check(Int64(v23)+34);
    if (v24<0) or (v24>127) then D.Trap('range');
    v25 := D.Bytes[D.ByteIndex(v21,v24)];
    v26 := D.Words[D.Global(7)];
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := LongInt(Int64(v27) + (v27));
    v29 := D.Check(Int64(v28)+35);
    if (v29<0) or (v29>127) then D.Trap('range');
    v30 := D.Bytes[D.ByteIndex(v26,v29)];
    v31 := LongInt(Cardinal(v30) shl (8 and 31));
    v32 := LongInt(Int64(v25) + (v31));
    D.Words[D.Check(Int64(v20)+1)] := v32;
    v33 := D.Words[D.Global(7)];
    v34 := D.Bytes[D.ByteIndex(v33,66)];
    v35 := D.Words[D.Global(7)];
    v36 := D.Bytes[D.ByteIndex(v35,67)];
    v37 := LongInt(Cardinal(v36) shl (8 and 31));
    v38 := LongInt(Int64(v34) + (v37));
    D.Words[D.ExternalAddress(D.Target(13),9)] := v38;
    v39 := D.Words[D.Check(D.Frame^+4)];
    v40 := LongInt(Int64(v39) + (1));
    D.Words[D.Check(D.Frame^+4)] := v40;
    v41 := D.Words[D.Check(D.Frame^+7)];
    v42 := Ord(v40 > v41);
    if v42=0 then begin D.Step(459); goto B459 end else begin D.Step(548); goto B548 end;
  B548:
    begin D.Step(678); goto B678 end;
  B550:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(554); goto B554 end;
  B554:
    v1 := D.ExternalWord(D.Target(13),8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (2));
    if (v7<0) or (v7>127) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    v9 := v8 and (15);
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.ExternalWord(D.Target(13),8);
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>15) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v15) + (2));
    if (v16<0) or (v16>127) then D.Trap('range');
    v17 := D.Bytes[D.ByteIndex(v14,v16)];
    v18 := SarLongInt(v17,4 and 31);
    D.Words[D.Check(Int64(v13)+1)] := v18;
    v19 := D.Words[D.Global(7)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(Int64(v20) + (v20));
    v22 := D.Check(Int64(v21)+18);
    if (v22<0) or (v22>127) then D.Trap('range');
    v23 := D.Bytes[D.ByteIndex(v19,v22)];
    D.Words[D.Check(D.Frame^+5)] := v23;
    v24 := Ord(v23 >= 128);
    if v24=0 then begin D.Step(618); goto B618 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(256);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(618); goto B618 end;
  B618:
    v1 := D.ExternalWord(D.Target(13),8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := D.Check(Int64(v8)+19);
    if (v9<0) or (v9>127) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v6,v9)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := Ord(v10 >= 128);
    if v11=0 then begin D.Step(653); goto B653 end else begin D.Step(646); goto B646 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(256);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(653); goto B653 end;
  B653:
    v1 := D.ExternalWord(D.Target(13),8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(554); goto B554 end else begin D.Step(673); goto B673 end;
  B673:
    begin D.Step(678); goto B678 end;
  B675:
    D.ReturnFrame();
    Exit;
  B676:
    D.ReturnFrame();
    Exit;
  B677:
    v1 := D.Argument();
    begin D.Step(678); goto B678 end;
  B678:
    PC := 679;
    D.Enter(2,D.Frame^);
    Exit;
  B679:
    begin D.Step(230); goto B230 end;
  end;
  procedure Routine4;
  label B682, B697, B703, B707, B721, B725, B728;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      682: goto B682;
      697: goto B697;
      703: goto B703;
      707: goto B707;
      721: goto B721;
      725: goto B725;
      728: goto B728;
    else D.Trap('invalid continuation') end;
  B682:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(15);
    D.ResultWord(0);
    PC := 697;
    D.Invoke(D.Target(12),3);
    Exit;
  B697:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(728); goto B728 end else begin D.Step(703); goto B703 end;
  B703:
    D.ResultWord(0);
    PC := 707;
    D.Invoke(D.Target(1),14);
    Exit;
  B707:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 721;
    D.Invoke(D.Target(1),7);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 725;
    D.Invoke(D.Target(12),2);
    Exit;
  B725:
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B730, B744, B751, B754, B766, B778, B788, B792, B796, B801, B805, B819, B831, B841, B843, B848, B854, B858, B866;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      730: goto B730;
      744: goto B744;
      751: goto B751;
      754: goto B754;
      766: goto B766;
      778: goto B778;
      788: goto B788;
      792: goto B792;
      796: goto B796;
      801: goto B801;
      805: goto B805;
      819: goto B819;
      831: goto B831;
      841: goto B841;
      843: goto B843;
      848: goto B848;
      854: goto B854;
      858: goto B858;
      866: goto B866;
    else D.Trap('invalid continuation') end;
  B730:
    D.Reserve(2);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Global(16)] := 2147483520;
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(4);
    PC := 744;
    D.Invoke(D.Target(12),3);
    Exit;
  B744:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(754); goto B754 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B754:
    v1 := D.Pool()+65;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 766;
    D.Invoke(D.Target(3),12);
    Exit;
  B766:
    D.Release(1);
    v1 := D.Pool()+69;
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 778;
    D.Invoke(D.Target(3),35);
    Exit;
  B778:
    v1 := D.Pool()+79;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 788;
    D.Invoke(D.Target(3),12);
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 792;
    D.Invoke(D.Target(4),1);
    Exit;
  B792:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(843); goto B843 end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(805); goto B805 end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 805;
    D.Invoke(D.Target(4),4);
    Exit;
  B805:
    v1 := D.Pool()+80;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 819;
    D.Invoke(D.Target(3),12);
    Exit;
  B819:
    D.Release(1);
    v1 := D.Pool()+82;
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 831;
    D.Invoke(D.Target(3),35);
    Exit;
  B831:
    v1 := D.Pool()+87;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 841;
    D.Invoke(D.Target(3),12);
    Exit;
  B841:
    begin D.Step(788); goto B788 end;
  B843:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 848;
    D.Invoke(D.Target(6),3);
    Exit;
  B848:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    D.ResultWord(v1);
    PC := 854;
    D.Invoke(D.Target(12),2);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 858;
    D.Invoke(D.Target(4),2);
    Exit;
  B858:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(16)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 866;
    D.Invoke(D.Target(1),7);
    Exit;
  B866:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B869, B890, B893, B921, B929, B937, B943, B947, B965, B970, B983, B992, B1011, B1014, B1016, B1025, B1033, B1042, B1046, B1052;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      869: goto B869;
      890: goto B890;
      893: goto B893;
      921: goto B921;
      929: goto B929;
      937: goto B937;
      943: goto B943;
      947: goto B947;
      965: goto B965;
      970: goto B970;
      983: goto B983;
      992: goto B992;
      1011: goto B1011;
      1014: goto B1014;
      1016: goto B1016;
      1025: goto B1025;
      1033: goto B1033;
      1042: goto B1042;
      1046: goto B1046;
      1052: goto B1052;
    else D.Trap('invalid continuation') end;
  B869:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+88;
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Words[D.Global(7)];
    v4 := D.Bytes[D.ByteIndex(v3,1)];
    v5 := Ord(v4 <> 36);
    if v5=0 then begin D.Step(893); goto B893 end else begin D.Step(890); goto B890 end;
  B890:
    D.Trap('TRAP 72');
    Exit;
  B893:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,6)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Bytes[D.ByteIndex(v3,7)];
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Global(7)];
    v8 := D.Bytes[D.ByteIndex(v7,8)];
    v9 := D.Words[D.Global(7)];
    v10 := D.Bytes[D.ByteIndex(v9,9)];
    v11 := LongInt(Cardinal(v10) shl (8 and 31));
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := Ord(v14 <> 2147483520);
    if v15=0 then begin D.Step(1052); goto B1052 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1052); goto B1052 end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 937;
    D.Invoke(D.Target(1),11);
    Exit;
  B937:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(992); goto B992 end else begin D.Step(943); goto B943 end;
  B943:
    D.ResultWord(2);
    PC := 947;
    D.Invoke(D.Target(1),14);
    Exit;
  B947:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+2)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := D.Bytes[D.ByteIndex(v6,4)];
    v8 := v7 and (15);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(970); goto B970 end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    begin D.Step(983); goto B983 end;
  B970:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(13),6);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(Int64(v1)+6)] := v6;
    begin D.Step(983); goto B983 end;
  B983:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 992;
    D.Invoke(D.Target(1),10);
    Exit;
  B992:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+6);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    Dec(D.Words[D.Check(v4)],v6);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := v8 and (3);
    v10 := Ord((v9>=0) and (v9<=3));
    D.ResultWord(v9);
    if v10=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1014:
    begin D.Step(1046); goto B1046 end;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1046); goto B1046 end;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := -(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(1046); goto B1046 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := -(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1046); goto B1046 end;
  B1042:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    begin D.Step(1052); goto B1052 end;
  B1052:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1053, B1059, B1066, B1074, B1075, B1077, B1085, B1086, B1090, B1112, B1120, B1130, B1136, B1145, B1151, B1155, B1177, B1185, B1195, B1201, B1210, B1214, B1224, B1267, B1271, B1275, B1283, B1290, B1298, B1299, B1301, B1309, B1314, B1318, B1322, B1330, B1350, B1354, B1370, B1374, B1446, B1448, B1449, B1451, B1452;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1053: goto B1053;
      1059: goto B1059;
      1066: goto B1066;
      1074: goto B1074;
      1075: goto B1075;
      1077: goto B1077;
      1085: goto B1085;
      1086: goto B1086;
      1090: goto B1090;
      1112: goto B1112;
      1120: goto B1120;
      1130: goto B1130;
      1136: goto B1136;
      1145: goto B1145;
      1151: goto B1151;
      1155: goto B1155;
      1177: goto B1177;
      1185: goto B1185;
      1195: goto B1195;
      1201: goto B1201;
      1210: goto B1210;
      1214: goto B1214;
      1224: goto B1224;
      1267: goto B1267;
      1271: goto B1271;
      1275: goto B1275;
      1283: goto B1283;
      1290: goto B1290;
      1298: goto B1298;
      1299: goto B1299;
      1301: goto B1301;
      1309: goto B1309;
      1314: goto B1314;
      1318: goto B1318;
      1322: goto B1322;
      1330: goto B1330;
      1350: goto B1350;
      1354: goto B1354;
      1370: goto B1370;
      1374: goto B1374;
      1446: goto B1446;
      1448: goto B1448;
      1449: goto B1449;
      1451: goto B1451;
      1452: goto B1452;
    else D.Trap('invalid continuation') end;
  B1053:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1074); goto B1074 end;
  B1074:
    PC := 1075;
    D.Enter(2,D.Frame^);
    Exit;
  B1075:
    begin D.Step(1059); goto B1059 end;
  B1077:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(1086); goto B1086 end else begin D.Step(1085); goto B1085 end;
  B1085:
    D.ReturnFrame();
    Exit;
  B1086:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(1090); goto B1090 end;
  B1090:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1090); goto B1090 end else begin D.Step(1112); goto B1112 end;
  B1112:
    v1 := D.Words[D.Global(13)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 32);
    if v4=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1120); goto B1120 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Global(13)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1151); goto B1151 end;
  B1151:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (10));
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Global(14)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 32);
    if v4=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1210); goto B1210 end;
  B1210:
    D.ResultWord(3);
    PC := 1214;
    D.Invoke(D.Target(1),14);
    Exit;
  B1214:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(13)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(15)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1224;
    D.Enter(5,D.Frame^);
    Exit;
  B1224:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(7)];
    v6 := D.Bytes[D.ByteIndex(v5,20)];
    v7 := D.Words[D.Global(7)];
    v8 := D.Bytes[D.ByteIndex(v7,21)];
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v4)+4)] := v10;
    v11 := D.Words[D.Global(15)];
    v12 := D.Words[D.Global(7)];
    v13 := D.Bytes[D.ByteIndex(v12,22)];
    v14 := D.Words[D.Global(7)];
    v15 := D.Bytes[D.ByteIndex(v14,23)];
    v16 := LongInt(Cardinal(v15) shl (8 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    D.Words[D.Check(Int64(v11)+5)] := v17;
    v18 := D.Words[D.Global(15)];
    v19 := D.Words[D.Global(7)];
    v20 := D.Bytes[D.ByteIndex(v19,18)];
    v21 := v20 and (3);
    D.Words[D.Check(Int64(v18)+6)] := v21;
    v22 := D.Words[D.Global(3)];
    v23 := LongInt(Int64(v22) + (1));
    v24 := D.Words[D.Global(15)];
    D.ResultWord(v23);
    D.ResultWord(v24);
    PC := 1267;
    D.Invoke(D.Target(1),7);
    Exit;
  B1267:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1271;
    D.Invoke(D.Target(12),2);
    Exit;
  B1271:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    PC := 1275;
    D.Enter(2,D.Frame^);
    Exit;
  B1275:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 36);
    if v3=0 then begin D.Step(1301); goto B1301 end else begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(1301); goto B1301 end else begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(1301); goto B1301 end else begin D.Step(1298); goto B1298 end;
  B1298:
    PC := 1299;
    D.Enter(2,D.Frame^);
    Exit;
  B1299:
    begin D.Step(1275); goto B1275 end;
  B1301:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 32);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1314); goto B1314 end end else begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1318); goto B1318 end;
  B1318:
    D.ResultWord(1);
    PC := 1322;
    D.Invoke(D.Target(1),14);
    Exit;
  B1322:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1330;
    D.Invoke(D.Target(1),7);
    Exit;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Bytes[D.ByteIndex(v2,18)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1350;
    D.Invoke(D.Target(1),10);
    Exit;
  B1350:
    v1 := D.Pool()+92;
    D.ResultWord(v1);
    PC := 1354;
    D.Enter(4,D.Frame^);
    Exit;
  B1354:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1370;
    D.Invoke(D.Target(1),7);
    Exit;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1374;
    D.Invoke(D.Target(7),2);
    Exit;
  B1374:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(13),7);
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.ExternalAddress(D.Target(7),6)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Bytes[D.ByteIndex(v10,2)];
    v12 := SarLongInt(v11,4 and 31);
    D.Words[D.ExternalAddress(D.Target(7),7)] := v12;
    D.Words[D.ExternalAddress(D.Target(7),9)] := 1;
    D.Words[D.ExternalAddress(D.Target(7),8)] := 3;
    v13 := D.Words[D.Global(7)];
    v14 := D.Bytes[D.ByteIndex(v13,6)];
    v15 := D.Words[D.Global(7)];
    v16 := D.Bytes[D.ByteIndex(v15,7)];
    v17 := LongInt(Cardinal(v16) shl (8 and 31));
    v18 := LongInt(Int64(v14) + (v17));
    D.Words[D.ExternalAddress(D.Target(7),2)] := v18;
    D.Words[D.ExternalAddress(D.Target(7),3)] := v18;
    v19 := D.Words[D.Global(7)];
    v20 := D.Bytes[D.ByteIndex(v19,8)];
    v21 := D.Words[D.Global(7)];
    v22 := D.Bytes[D.ByteIndex(v21,9)];
    v23 := LongInt(Cardinal(v22) shl (8 and 31));
    v24 := LongInt(Int64(v20) + (v23));
    D.Words[D.ExternalAddress(D.Target(7),4)] := v24;
    D.Words[D.ExternalAddress(D.Target(7),5)] := v24;
    PC := 1446;
    D.Invoke(D.Target(7),4);
    Exit;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1448;
    D.Enter(6,D.Frame^);
    Exit;
  B1448:
    PC := 1449;
    D.Enter(2,D.Frame^);
    Exit;
  B1449:
    begin D.Step(1275); goto B1275 end;
  B1451:
    PC := 1452;
    D.Enter(2,D.Frame^);
    Exit;
  B1452:
    begin D.Step(1059); goto B1059 end;
  end;
  procedure Routine8;
  label B1455, B1475, B1478, B1567, B1656, B1753, B1845, B1849, B1871, B1879, B1889, B1895, B1904, B1910, B1916, B1930, B1936, B1940, B1949, B1962, B1970, B1976, B2046, B2047, B2050;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      1455: goto B1455;
      1475: goto B1475;
      1478: goto B1478;
      1567: goto B1567;
      1656: goto B1656;
      1753: goto B1753;
      1845: goto B1845;
      1849: goto B1849;
      1871: goto B1871;
      1879: goto B1879;
      1889: goto B1889;
      1895: goto B1895;
      1904: goto B1904;
      1910: goto B1910;
      1916: goto B1916;
      1930: goto B1930;
      1936: goto B1936;
      1940: goto B1940;
      1949: goto B1949;
      1962: goto B1962;
      1970: goto B1970;
      1976: goto B1976;
      2046: goto B2046;
      2047: goto B2047;
      2050: goto B2050;
    else D.Trap('invalid continuation') end;
  B1455:
    D.Reserve(6);
    v1 := D.Pool()+95;
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Global(7)];
    v3 := D.Bytes[D.ByteIndex(v2,1)];
    v4 := LongInt(Int64(v3) - (33));
    v5 := Ord((v4>=0) and (v4<=6));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(2046); goto B2046 end else begin D.Step(1475); goto B1475 end;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1478:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.ExternalAddress(D.Target(7),7)] := 0;
    v4 := D.Words[D.Global(7)];
    v5 := D.Bytes[D.ByteIndex(v4,3)];
    v6 := Ord((Cardinal(7)<32) and Odd(Cardinal(v5) shr (7 and 31)));
    D.Words[D.ExternalAddress(D.Target(7),9)] := v6;
    v7 := D.ExternalWord(D.Target(13),6);
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := SarLongInt(v10,1 and 31);
    D.Words[D.ExternalAddress(D.Target(7),6)] := v11;
    D.Words[D.ExternalAddress(D.Target(7),8)] := 0;
    v12 := D.ExternalAddress(D.Target(7),8);
    v13 := D.Words[D.Global(7)];
    v14 := D.Bytes[D.ByteIndex(v13,3)];
    v15 := v14 and (7);
    if (v15<0) or (v15>31) then D.Trap('range');
    v16 := D.Check(v12);
    if Cardinal(v15)>31 then D.Trap('set element');
    D.Words[v16] := D.Words[v16] or (1 shl v15);
    v17 := D.Words[D.Global(7)];
    v18 := D.Bytes[D.ByteIndex(v17,4)];
    v19 := D.Words[D.Global(7)];
    v20 := D.Bytes[D.ByteIndex(v19,5)];
    v21 := LongInt(Cardinal(v20) shl (8 and 31));
    v22 := LongInt(Int64(v18) + (v21));
    D.Words[D.ExternalAddress(D.Target(7),4)] := v22;
    D.Words[D.ExternalAddress(D.Target(7),5)] := v22;
    v23 := D.Words[D.Global(7)];
    v24 := D.Bytes[D.ByteIndex(v23,6)];
    v25 := D.Words[D.Global(7)];
    v26 := D.Bytes[D.ByteIndex(v25,7)];
    v27 := LongInt(Cardinal(v26) shl (8 and 31));
    v28 := LongInt(Int64(v24) + (v27));
    D.Words[D.ExternalAddress(D.Target(7),2)] := v28;
    v29 := D.Words[D.Global(7)];
    v30 := D.Bytes[D.ByteIndex(v29,8)];
    v31 := D.Words[D.Global(7)];
    v32 := D.Bytes[D.ByteIndex(v31,9)];
    v33 := LongInt(Cardinal(v32) shl (8 and 31));
    v34 := LongInt(Int64(v30) + (v33));
    D.Words[D.ExternalAddress(D.Target(7),3)] := v34;
    D.ReturnFrame();
    Exit;
  B1567:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.ExternalAddress(D.Target(7),7)] := 0;
    v4 := D.Words[D.Global(7)];
    v5 := D.Bytes[D.ByteIndex(v4,3)];
    v6 := Ord((Cardinal(7)<32) and Odd(Cardinal(v5) shr (7 and 31)));
    D.Words[D.ExternalAddress(D.Target(7),9)] := v6;
    v7 := D.ExternalWord(D.Target(13),6);
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := SarLongInt(v10,1 and 31);
    D.Words[D.ExternalAddress(D.Target(7),6)] := v11;
    D.Words[D.ExternalAddress(D.Target(7),8)] := 0;
    v12 := D.ExternalAddress(D.Target(7),8);
    v13 := D.Words[D.Global(7)];
    v14 := D.Bytes[D.ByteIndex(v13,3)];
    v15 := v14 and (7);
    if (v15<0) or (v15>31) then D.Trap('range');
    v16 := D.Check(v12);
    if Cardinal(v15)>31 then D.Trap('set element');
    D.Words[v16] := D.Words[v16] or (1 shl v15);
    v17 := D.Words[D.Global(7)];
    v18 := D.Bytes[D.ByteIndex(v17,4)];
    v19 := D.Words[D.Global(7)];
    v20 := D.Bytes[D.ByteIndex(v19,5)];
    v21 := LongInt(Cardinal(v20) shl (8 and 31));
    v22 := LongInt(Int64(v18) + (v21));
    D.Words[D.ExternalAddress(D.Target(7),2)] := v22;
    D.Words[D.ExternalAddress(D.Target(7),3)] := v22;
    v23 := D.Words[D.Global(7)];
    v24 := D.Bytes[D.ByteIndex(v23,6)];
    v25 := D.Words[D.Global(7)];
    v26 := D.Bytes[D.ByteIndex(v25,7)];
    v27 := LongInt(Cardinal(v26) shl (8 and 31));
    v28 := LongInt(Int64(v24) + (v27));
    D.Words[D.ExternalAddress(D.Target(7),4)] := v28;
    v29 := D.Words[D.Global(7)];
    v30 := D.Bytes[D.ByteIndex(v29,8)];
    v31 := D.Words[D.Global(7)];
    v32 := D.Bytes[D.ByteIndex(v31,9)];
    v33 := LongInt(Cardinal(v32) shl (8 and 31));
    v34 := LongInt(Int64(v30) + (v33));
    D.Words[D.ExternalAddress(D.Target(7),5)] := v34;
    D.ReturnFrame();
    Exit;
  B1656:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.ExternalAddress(D.Target(7),7)] := 0;
    v4 := D.Words[D.Global(7)];
    v5 := D.Bytes[D.ByteIndex(v4,3)];
    v6 := Ord((Cardinal(7)<32) and Odd(Cardinal(v5) shr (7 and 31)));
    D.Words[D.ExternalAddress(D.Target(7),9)] := v6;
    v7 := D.ExternalWord(D.Target(13),6);
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := SarLongInt(v10,1 and 31);
    D.Words[D.ExternalAddress(D.Target(7),6)] := v11;
    D.Words[D.ExternalAddress(D.Target(7),8)] := 0;
    v12 := D.ExternalAddress(D.Target(7),8);
    v13 := D.Words[D.Global(7)];
    v14 := D.Bytes[D.ByteIndex(v13,3)];
    v15 := v14 and (7);
    if (v15<0) or (v15>31) then D.Trap('range');
    v16 := D.Check(v12);
    if Cardinal(v15)>31 then D.Trap('set element');
    D.Words[v16] := D.Words[v16] or (1 shl v15);
    v17 := D.Words[D.Global(7)];
    v18 := D.Bytes[D.ByteIndex(v17,6)];
    v19 := D.Words[D.Global(7)];
    v20 := D.Bytes[D.ByteIndex(v19,7)];
    v21 := LongInt(Cardinal(v20) shl (8 and 31));
    v22 := LongInt(Int64(v18) + (v21));
    D.Words[D.ExternalAddress(D.Target(7),4)] := v22;
    v23 := D.Words[D.Global(7)];
    v24 := D.Bytes[D.ByteIndex(v23,10)];
    v25 := D.Words[D.Global(7)];
    v26 := D.Bytes[D.ByteIndex(v25,11)];
    v27 := LongInt(Cardinal(v26) shl (8 and 31));
    v28 := LongInt(Int64(v24) + (v27));
    D.Words[D.ExternalAddress(D.Target(7),5)] := v28;
    v29 := D.Words[D.Global(7)];
    v30 := D.Bytes[D.ByteIndex(v29,4)];
    v31 := D.Words[D.Global(7)];
    v32 := D.Bytes[D.ByteIndex(v31,5)];
    v33 := LongInt(Cardinal(v32) shl (8 and 31));
    v34 := LongInt(Int64(v30) + (v33));
    D.Words[D.ExternalAddress(D.Target(7),2)] := v34;
    v35 := D.Words[D.Global(7)];
    v36 := D.Bytes[D.ByteIndex(v35,8)];
    v37 := D.Words[D.Global(7)];
    v38 := D.Bytes[D.ByteIndex(v37,9)];
    v39 := LongInt(Cardinal(v38) shl (8 and 31));
    v40 := LongInt(Int64(v36) + (v39));
    D.Words[D.ExternalAddress(D.Target(7),3)] := v40;
    D.ReturnFrame();
    Exit;
  B1753:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,3)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Bytes[D.ByteIndex(v4,4)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Bytes[D.ByteIndex(v6,5)];
    v8 := LongInt(Cardinal(v7) shl (8 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    D.Words[D.ExternalAddress(D.Target(7),2)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Bytes[D.ByteIndex(v10,6)];
    v12 := D.Words[D.Global(7)];
    v13 := D.Bytes[D.ByteIndex(v12,7)];
    v14 := LongInt(Cardinal(v13) shl (8 and 31));
    v15 := LongInt(Int64(v11) + (v14));
    D.Words[D.ExternalAddress(D.Target(7),4)] := v15;
    v16 := D.Words[D.Global(7)];
    v17 := D.Bytes[D.ByteIndex(v16,3)];
    v18 := Ord((Cardinal(7)<32) and Odd(Cardinal(v17) shr (7 and 31)));
    D.Words[D.ExternalAddress(D.Target(7),9)] := v18;
    v19 := D.ExternalWord(D.Target(7),2);
    D.Words[D.ExternalAddress(D.Target(7),3)] := v19;
    v20 := D.ExternalWord(D.Target(7),4);
    D.Words[D.ExternalAddress(D.Target(7),5)] := v20;
    v21 := D.ExternalWord(D.Target(13),7);
    v22 := D.ExternalWord(D.Target(13),8);
    v23 := D.Words[D.Check(D.Frame^+5)];
    if (v23<0) or (v23>15) then D.Trap('range');
    v24 := LongInt(Cardinal(v23) shl (2 and 31));
    v25 := LongInt(Int64(v22) + (v24));
    v26 := D.Words[D.Check(Int64(v25)+0)];
    if (v26<0) or (v26>15) then D.Trap('range');
    v27 := LongInt(Int64(v26) + (v26));
    v28 := LongInt(Int64(v21) + (v27));
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := SarLongInt(v29,1 and 31);
    D.Words[D.ExternalAddress(D.Target(7),6)] := v30;
    v31 := D.ExternalWord(D.Target(13),8);
    v32 := D.Words[D.Check(D.Frame^+5)];
    if (v32<0) or (v32>15) then D.Trap('range');
    v33 := LongInt(Cardinal(v32) shl (2 and 31));
    v34 := LongInt(Int64(v31) + (v33));
    v35 := D.Words[D.Check(Int64(v34)+1)];
    D.Words[D.ExternalAddress(D.Target(7),7)] := v35;
    D.Words[D.ExternalAddress(D.Target(7),8)] := 3;
    D.ReturnFrame();
    Exit;
  B1845:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(1849); goto B1849 end;
  B1849:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (10));
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1871); goto B1871 end;
  B1871:
    v1 := D.Words[D.Global(13)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 32);
    if v4=0 then begin D.Step(1895); goto B1895 end else begin D.Step(1889); goto B1889 end;
  B1889:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1895); goto B1895 end;
  B1895:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1879); goto B1879 end else begin D.Step(1904); goto B1904 end;
  B1904:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(3);
    PC := 1910;
    D.Invoke(D.Target(12),3);
    Exit;
  B1910:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,18)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1930;
    D.Invoke(D.Target(1),11);
    Exit;
  B1930:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1962); goto B1962 end else begin D.Step(1936); goto B1936 end;
  B1936:
    D.ResultWord(1);
    PC := 1940;
    D.Invoke(D.Target(1),14);
    Exit;
  B1940:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1949;
    D.Invoke(D.Target(1),10);
    Exit;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1962;
    D.Invoke(D.Target(1),7);
    Exit;
  B1962:
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1970;
    D.Invoke(D.Target(1),7);
    Exit;
  B1970:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 1976;
    D.Enter(6,D.Frame^);
    Exit;
  B1976:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(13),7);
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.ExternalAddress(D.Target(7),6)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Bytes[D.ByteIndex(v10,2)];
    v12 := SarLongInt(v11,4 and 31);
    D.Words[D.ExternalAddress(D.Target(7),7)] := v12;
    D.Words[D.ExternalAddress(D.Target(7),8)] := 3;
    D.Words[D.ExternalAddress(D.Target(7),9)] := 1;
    v13 := D.Words[D.Global(7)];
    v14 := D.Bytes[D.ByteIndex(v13,6)];
    v15 := D.Words[D.Global(7)];
    v16 := D.Bytes[D.ByteIndex(v15,7)];
    v17 := LongInt(Cardinal(v16) shl (8 and 31));
    v18 := LongInt(Int64(v14) + (v17));
    D.Words[D.ExternalAddress(D.Target(7),2)] := v18;
    D.Words[D.ExternalAddress(D.Target(7),3)] := v18;
    v19 := D.Words[D.Global(7)];
    v20 := D.Bytes[D.ByteIndex(v19,8)];
    v21 := D.Words[D.Global(7)];
    v22 := D.Bytes[D.ByteIndex(v21,9)];
    v23 := LongInt(Cardinal(v22) shl (8 and 31));
    v24 := LongInt(Int64(v20) + (v23));
    D.Words[D.ExternalAddress(D.Target(7),4)] := v24;
    D.Words[D.ExternalAddress(D.Target(7),5)] := v24;
    D.ReturnFrame();
    Exit;
  B2046:
    v1 := D.Argument();
    begin D.Step(2047); goto B2047 end;
  B2047:
    D.Trap('TRAP 69');
    Exit;
  B2050:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2051, B2053, B2057, B2065, B2066, B2068, B2071, B2072, B2076, B2099, B2108, B2119, B2126, B2135, B2142, B2149, B2152, B2155, B2160, B2165, B2169, B2177, B2185, B2193, B2201, B2209, B2217, B2218, B2220, B2223, B2229, B2232, B2233, B2236, B2237, B2239, B2242;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2051: goto B2051;
      2053: goto B2053;
      2057: goto B2057;
      2065: goto B2065;
      2066: goto B2066;
      2068: goto B2068;
      2071: goto B2071;
      2072: goto B2072;
      2076: goto B2076;
      2099: goto B2099;
      2108: goto B2108;
      2119: goto B2119;
      2126: goto B2126;
      2135: goto B2135;
      2142: goto B2142;
      2149: goto B2149;
      2152: goto B2152;
      2155: goto B2155;
      2160: goto B2160;
      2165: goto B2165;
      2169: goto B2169;
      2177: goto B2177;
      2185: goto B2185;
      2193: goto B2193;
      2201: goto B2201;
      2209: goto B2209;
      2217: goto B2217;
      2218: goto B2218;
      2220: goto B2220;
      2223: goto B2223;
      2229: goto B2229;
      2232: goto B2232;
      2233: goto B2233;
      2236: goto B2236;
      2237: goto B2237;
      2239: goto B2239;
      2242: goto B2242;
    else D.Trap('invalid continuation') end;
  B2051:
    D.Reserve(2);
    begin D.Step(2053); goto B2053 end;
  B2053:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2068); goto B2068 end else begin D.Step(2057); goto B2057 end;
  B2057:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(2068); goto B2068 end else begin D.Step(2065); goto B2065 end;
  B2065:
    PC := 2066;
    D.Enter(2,D.Frame^);
    Exit;
  B2066:
    begin D.Step(2053); goto B2053 end;
  B2068:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(2072); goto B2072 end else begin D.Step(2071); goto B2071 end;
  B2071:
    D.ReturnFrame();
    Exit;
  B2072:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 7;
    begin D.Step(2076); goto B2076 end;
  B2076:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (4));
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2076); goto B2076 end else begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Words[D.Global(17)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 7;
    begin D.Step(2108); goto B2108 end;
  B2108:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 32);
    if v4=0 then begin D.Step(2126); goto B2126 end else begin D.Step(2119); goto B2119 end;
  B2119:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(2126); goto B2126 end;
  B2126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2108); goto B2108 end else begin D.Step(2135); goto B2135 end;
  B2135:
    v1 := D.Words[D.Global(17)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2149); goto B2149 end else begin D.Step(2142); goto B2142 end;
  B2142:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+102;
    D.ForwardWords(v1,v2,3);
    begin D.Step(2149); goto B2149 end;
  B2149:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 2152;
    D.Enter(4,D.Frame^);
    Exit;
  B2152:
    v1 := D.Argument();
    D.Words[D.Global(18)] := v1;
    PC := 2155;
    D.Enter(2,D.Frame^);
    Exit;
  B2155:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 2160;
    D.Invoke(D.Target(7),2);
    Exit;
  B2160:
    D.ResultWord(200);
    PC := 2165;
    D.Invoke(D.Target(7),7);
    Exit;
  B2165:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2169); goto B2169 end;
  B2169:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2177); goto B2177 end;
  B2177:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 33);
    if v3=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2185); goto B2185 end;
  B2185:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 34);
    if v3=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2193); goto B2193 end;
  B2193:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 35);
    if v3=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2201); goto B2201 end;
  B2201:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 36);
    if v3=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2209); goto B2209 end;
  B2209:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 39);
    if v3=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2217); goto B2217 end;
  B2217:
    PC := 2218;
    D.Enter(2,D.Frame^);
    Exit;
  B2218:
    begin D.Step(2165); goto B2165 end;
  B2220:
    v1 := D.Words[D.Global(6)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2229); goto B2229 end end else begin D.Step(2223); goto B2223 end;
  B2223:
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 32);
    D.ResultWord(v3);
    begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2239); goto B2239 end else begin D.Step(2232); goto B2232 end;
  B2232:
    PC := 2233;
    D.Enter(8,D.Frame^);
    Exit;
  B2233:
    PC := 2236;
    D.Invoke(D.Target(7),4);
    Exit;
  B2236:
    PC := 2237;
    D.Enter(2,D.Frame^);
    Exit;
  B2237:
    begin D.Step(2165); goto B2165 end;
  B2239:
    PC := 2242;
    D.Invoke(D.Target(7),8);
    Exit;
  B2242:
    begin D.Step(2053); goto B2053 end;
  end;
  procedure Routine1;
  label B2244, B2262, B2269, B2276, B2282, B2290, B2296, B2297, B2298, B2299, B2303, B2310, B2325;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2244: goto B2244;
      2262: goto B2262;
      2269: goto B2269;
      2276: goto B2276;
      2282: goto B2282;
      2290: goto B2290;
      2296: goto B2296;
      2297: goto B2297;
      2298: goto B2298;
      2299: goto B2299;
      2303: goto B2303;
      2310: goto B2310;
      2325: goto B2325;
    else D.Trap('invalid continuation') end;
  B2244:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(3)] := v8;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 0;
    PC := 2262;
    D.Invoke(D.Target(11),1);
    Exit;
  B2262:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2269;
    D.Invoke(D.Target(11),4);
    Exit;
  B2269:
    v1 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2276;
    D.Invoke(D.Target(11),13);
    Exit;
  B2276:
    D.Words[D.Global(6)] := 0;
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2282;
    D.Invoke(D.Target(11),9);
    Exit;
  B2282:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    D.Words[D.Global(5)] := 4096;
    D.Words[D.Global(9)] := 0;
    PC := 2290;
    D.Enter(2,D.Frame^);
    Exit;
  B2290:
    D.ResultWord(1000);
    PC := 2296;
    D.Invoke(D.Target(12),1);
    Exit;
  B2296:
    PC := 2297;
    D.Enter(3,D.Frame^);
    Exit;
  B2297:
    PC := 2298;
    D.Enter(7,D.Frame^);
    Exit;
  B2298:
    PC := 2299;
    D.Enter(9,D.Frame^);
    Exit;
  B2299:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2303;
    D.Invoke(D.Target(11),2);
    Exit;
  B2303:
    v1 := D.Pool()+107;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2310;
    D.Invoke(D.Target(11),13);
    Exit;
  B2310:
    v1 := D.Pool()+109;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    v4 := D.Words[D.Global(12)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2325;
    D.Invoke(D.Target(3),12);
    Exit;
  B2325:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2328;
  begin
    case PC of
      2328: goto B2328;
    else D.Trap('invalid continuation') end;
  B2328:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..223: Routine2;
    224..679: Routine3;
    682..728: Routine4;
    730..866: Routine5;
    869..1052: Routine6;
    1053..1452: Routine7;
    1455..2050: Routine8;
    2051..2242: Routine9;
    2244..2325: Routine1;
    2328..2328: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

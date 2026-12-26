unit ExAot412_pedChips;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/pedChips.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init412(var Image: TCodeModule);
procedure Run412(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init412(var Image: TCodeModule);
  const DataBytes: array[0..191] of Byte = (
    112,101,100,67,104,105,112,115,0,0,0,0,143,0,0,0,163,0,0,0,187,0,0,0,215,0,0,0,168,1,0,0,
    210,1,0,0,254,1,0,0,44,2,0,0,147,3,0,0,159,3,0,0,174,3,0,0,188,3,0,0,46,46,102,114,
    101,101,46,46,0,0,0,0,236,6,0,0,243,0,0,0,68,3,0,0,21,4,0,0,40,1,0,0,48,5,0,0,
    60,6,0,0,92,5,0,0,199,4,0,0,152,6,0,0,174,6,0,0,219,6,0,0,104,0,0,0,17,1,0,0,
    88,1,0,0,121,1,0,0,150,1,0,0,134,2,0,0,227,2,0,0,243,2,0,0,150,4,0,0,18,5,0,0,
    150,5,0,0,171,5,0,0,235,5,0,0,196,6,0,0,13,0,0,0,4,0,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pedChips'; Path := Name+'.pas';
    Pool := 18; Procs := 26; Code := Procs;
    Multi := 2; Extra := 8;
    Globals := 26; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 418;
    Imports[1].Target := 408;
    Imports[2].Target := 419;
    Imports[3].Target := 55;
    Imports[4].Target := 417;
    Imports[5].Target := 402;
    Imports[6].Target := 0;
    Imports[7].Target := 407;
    Imports[8].Target := 414;
    Imports[9].Target := 399;
  end end;

procedure Run412(var PC: Integer; const D: TDirectContext);
  procedure Routine12;
  label B104, B119, B120, B126, B130, B132, B133, B140, B143, B162, B163, B186, B187, B214, B215, B238, B239, B240;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      104: goto B104;
      119: goto B119;
      120: goto B120;
      126: goto B126;
      130: goto B130;
      132: goto B132;
      133: goto B133;
      140: goto B140;
      143: goto B143;
      162: goto B162;
      163: goto B163;
      186: goto B186;
      187: goto B187;
      214: goto B214;
      215: goto B215;
      238: goto B238;
      239: goto B239;
      240: goto B240;
    else D.Trap('invalid continuation') end;
  B104:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 <> 3);
    if v6=0 then begin D.Step(120); goto B120 end else begin D.Step(119); goto B119 end;
  B119:
    D.ReturnFrame();
    Exit;
  B120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(130); goto B130 end end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Argument();
    if v1=0 then begin D.Step(133); goto B133 end else begin D.Step(132); goto B132 end;
  B132:
    D.ReturnFrame();
    Exit;
  B133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(239); goto B239 end else begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B143:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.Graphics(0);
    v15 := D.Argument();
    v16 := Ord(v15=0);
    if v16=0 then begin D.Step(240); goto B240 end else begin D.Step(162); goto B162 end;
  B162:
    D.ReturnFrame();
    Exit;
  B163:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v7) - (v10));
    v12 := LongInt(Int64(v5) - (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.ResultWord(v4);
    D.ResultWord(v12);
    D.ResultWord(v15);
    D.ResultWord(v18);
    D.Graphics(0);
    v19 := D.Argument();
    v20 := Ord(v19=0);
    if v20=0 then begin D.Step(240); goto B240 end else begin D.Step(186); goto B186 end;
  B186:
    D.ReturnFrame();
    Exit;
  B187:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v1) - (v7));
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := LongInt(Int64(v11) - (v14));
    v16 := LongInt(Int64(v9) - (v15));
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(Int64(v21)+6)];
    D.ResultWord(v8);
    D.ResultWord(v16);
    D.ResultWord(v19);
    D.ResultWord(v22);
    D.Graphics(0);
    v23 := D.Argument();
    v24 := Ord(v23=0);
    if v24=0 then begin D.Step(240); goto B240 end else begin D.Step(214); goto B214 end;
  B214:
    D.ReturnFrame();
    Exit;
  B215:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v1) - (v7));
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(v15);
    D.ResultWord(v18);
    D.Graphics(0);
    v19 := D.Argument();
    v20 := Ord(v19=0);
    if v20=0 then begin D.Step(240); goto B240 end else begin D.Step(238); goto B238 end;
  B238:
    D.ReturnFrame();
    Exit;
  B239:
    v1 := D.Argument();
    begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B243, B253, B255, B271;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      243: goto B243;
      253: goto B253;
      255: goto B255;
      271: goto B271;
    else D.Trap('invalid continuation') end;
  B243:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(255); goto B255 end else begin D.Step(253); goto B253 end;
  B253:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B255:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Token(0,12);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 271;
    D.Invoke(D.Target(1),5);
    Exit;
  B271:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B273, B284, B285, B293, B295;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      273: goto B273;
      284: goto B284;
      285: goto B285;
      293: goto B293;
      295: goto B295;
    else D.Trap('invalid continuation') end;
  B273:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(285); goto B285 end else begin D.Step(284); goto B284 end;
  B284:
    D.ReturnFrame();
    Exit;
  B285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(3)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(295); goto B295 end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(295); goto B295 end;
  B295:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B296, B310, B316, B318, B320, B342;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      296: goto B296;
      310: goto B310;
      316: goto B316;
      318: goto B318;
      320: goto B320;
      342: goto B342;
    else D.Trap('invalid continuation') end;
  B296:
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
    v9 := Ord(v8 = 2147483520);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(316); goto B316 end end else begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Argument();
    if v1=0 then begin D.Step(320); goto B320 end else begin D.Step(318); goto B318 end;
  B318:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B320:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Token(0,13);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 342;
    D.Invoke(D.Target(1),5);
    Exit;
  B342:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B344, B347, B348, B356, B360, B362, B365, B376;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      344: goto B344;
      347: goto B347;
      348: goto B348;
      356: goto B356;
      360: goto B360;
      362: goto B362;
      365: goto B365;
      376: goto B376;
    else D.Trap('invalid continuation') end;
  B344:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(348); goto B348 end else begin D.Step(347); goto B347 end;
  B347:
    D.ReturnFrame();
    Exit;
  B348:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(360); goto B360 end end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Argument();
    if v1=0 then begin D.Step(365); goto B365 end else begin D.Step(362); goto B362 end;
  B362:
    D.Words[D.Global(8)] := 1;
    D.ReturnFrame();
    Exit;
  B365:
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(7)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ResultWord(v4);
    PC := 376;
    D.Invoke(D.Target(5),9);
    Exit;
  B376:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B377, B383, B386, B393, B396, B405;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      377: goto B377;
      383: goto B383;
      386: goto B386;
      393: goto B393;
      396: goto B396;
      405: goto B405;
    else D.Trap('invalid continuation') end;
  B377:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(386); goto B386 end else begin D.Step(383); goto B383 end;
  B383:
    D.Words[D.Global(8)] := 1;
    D.ReturnFrame();
    Exit;
  B386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(396); goto B396 end else begin D.Step(393); goto B393 end;
  B393:
    D.Trap('TRAP 72');
    Exit;
  B396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(6)] := v2;
    v3 := -(1);
    D.Words[D.Global(7)] := v3;
    D.Words[D.Global(8)] := 0;
    PC := 405;
    D.Enter(14,D.Frame^);
    Exit;
  B405:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B406, B421, B424, B466, B510, B556, B600, B604, B618, B622, B629, B632, B639, B642;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      406: goto B406;
      421: goto B421;
      424: goto B424;
      466: goto B466;
      510: goto B510;
      556: goto B556;
      600: goto B600;
      604: goto B604;
      618: goto B618;
      622: goto B622;
      629: goto B629;
      632: goto B632;
      639: goto B639;
      642: goto B642;
    else D.Trap('invalid continuation') end;
  B406:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+7;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(600); goto B600 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B424:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.ExternalAddress(D.Target(8),4)] := v5;
    v6 := D.ExternalWord(D.Target(5),3);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.ExternalAddress(D.Target(8),2)] := v10;
    v11 := D.ExternalWord(D.Target(5),4);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := LongInt(Int64(v11) + (v14));
    D.Words[D.ExternalAddress(D.Target(8),5)] := v15;
    v16 := D.ExternalWord(D.Target(5),5);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := LongInt(Int64(v16) + (v19));
    D.Words[D.ExternalAddress(D.Target(8),3)] := v20;
    begin D.Step(604); goto B604 end;
  B466:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.ExternalAddress(D.Target(8),4)] := v5;
    v6 := D.ExternalWord(D.Target(5),5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.ExternalAddress(D.Target(8),2)] := v10;
    v11 := D.ExternalWord(D.Target(5),2);
    v12 := -(v11);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.ExternalAddress(D.Target(8),5)] := v16;
    v17 := D.ExternalWord(D.Target(5),3);
    v18 := -(v17);
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := LongInt(Int64(v18) + (v21));
    D.Words[D.ExternalAddress(D.Target(8),3)] := v22;
    begin D.Step(604); goto B604 end;
  B510:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := -(v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.ExternalAddress(D.Target(8),4)] := v6;
    v7 := D.ExternalWord(D.Target(5),3);
    v8 := -(v7);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.ExternalAddress(D.Target(8),2)] := v12;
    v13 := D.ExternalWord(D.Target(5),4);
    v14 := -(v13);
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := LongInt(Int64(v14) + (v17));
    D.Words[D.ExternalAddress(D.Target(8),5)] := v18;
    v19 := D.ExternalWord(D.Target(5),5);
    v20 := -(v19);
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    v24 := LongInt(Int64(v20) + (v23));
    D.Words[D.ExternalAddress(D.Target(8),3)] := v24;
    begin D.Step(604); goto B604 end;
  B556:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := -(v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.ExternalAddress(D.Target(8),4)] := v6;
    v7 := D.ExternalWord(D.Target(5),5);
    v8 := -(v7);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.ExternalAddress(D.Target(8),2)] := v12;
    v13 := D.ExternalWord(D.Target(5),2);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := LongInt(Int64(v13) + (v16));
    D.Words[D.ExternalAddress(D.Target(8),5)] := v17;
    v18 := D.ExternalWord(D.Target(5),3);
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := LongInt(Int64(v18) + (v21));
    D.Words[D.ExternalAddress(D.Target(8),3)] := v22;
    begin D.Step(604); goto B604 end;
  B600:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B604:
    v1 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Global(10)] := v1;
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Global(11)] := v2;
    v3 := D.ExternalWord(D.Target(5),8);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(622); goto B622 end else begin D.Step(618); goto B618 end;
  B618:
    v1 := -(1);
    D.Words[D.Global(9)] := v1;
    D.ReturnFrame();
    Exit;
  B622:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(632); goto B632 end else begin D.Step(629); goto B629 end;
  B629:
    D.Words[D.Global(9)] := 0;
    D.ReturnFrame();
    Exit;
  B632:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(642); goto B642 end else begin D.Step(639); goto B639 end;
  B639:
    D.Words[D.Global(9)] := 1;
    D.ReturnFrame();
    Exit;
  B642:
    v1 := -(1);
    D.Words[D.Global(9)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B646, B654, B657, B667, B668, B670, B674, B677, B682, B691, B700, B703, B713, B715, B718, B721, B731, B733, B734, B735, B737;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      646: goto B646;
      654: goto B654;
      657: goto B657;
      667: goto B667;
      668: goto B668;
      670: goto B670;
      674: goto B674;
      677: goto B677;
      682: goto B682;
      691: goto B691;
      700: goto B700;
      703: goto B703;
      713: goto B713;
      715: goto B715;
      718: goto B718;
      721: goto B721;
      731: goto B731;
      733: goto B733;
      734: goto B734;
      735: goto B735;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B646:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(657); goto B657 end else begin D.Step(654); goto B654 end;
  B654:
    D.Trap('TRAP 72');
    Exit;
  B657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 667;
    D.Invoke(D.Target(1),7);
    Exit;
  B667:
    PC := 668;
    D.Enter(15,D.Frame^);
    Exit;
  B668:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(737); goto B737 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 677;
    D.Enter(16,D.Frame^);
    Exit;
  B677:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(734); goto B734 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(718); goto B718 end else begin D.Step(691); goto B691 end;
  B691:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.ExternalWord(D.Target(8),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(718); goto B718 end else begin D.Step(700); goto B700 end;
  B700:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(715); goto B715 end end else begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Words[D.Global(10)];
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 713;
    D.Invoke(D.Target(8),8);
    Exit;
  B713:
    D.Release(1);
    begin D.Step(715); goto B715 end;
  B715:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(734); goto B734 end;
  B718:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(733); goto B733 end end else begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Global(10)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 731;
    D.Invoke(D.Target(8),6);
    Exit;
  B731:
    D.Release(1);
    begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(734); goto B734 end;
  B734:
    PC := 735;
    D.Enter(14,D.Frame^);
    Exit;
  B735:
    begin D.Step(670); goto B670 end;
  B737:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B739, B753;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      739: goto B739;
      753: goto B753;
    else D.Trap('invalid continuation') end;
  B739:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(Int64(v6)+21)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 753;
    D.Enter(17,D.Frame^);
    Exit;
  B753:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B755, B766, B769, B775, B776, B786, B787, B791, B794, B799, B808, B817, B823, B825, B832, B833, B835;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      755: goto B755;
      766: goto B766;
      769: goto B769;
      775: goto B775;
      776: goto B776;
      786: goto B786;
      787: goto B787;
      791: goto B791;
      794: goto B794;
      799: goto B799;
      808: goto B808;
      817: goto B817;
      823: goto B823;
      825: goto B825;
      832: goto B832;
      833: goto B833;
      835: goto B835;
    else D.Trap('invalid continuation') end;
  B755:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(769); goto B769 end else begin D.Step(766); goto B766 end;
  B766:
    D.Trap('TRAP 72');
    Exit;
  B769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(776); goto B776 end else begin D.Step(775); goto B775 end;
  B775:
    D.ReturnFrame();
    Exit;
  B776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 786;
    D.Invoke(D.Target(1),7);
    Exit;
  B786:
    PC := 787;
    D.Enter(15,D.Frame^);
    Exit;
  B787:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(835); goto B835 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 794;
    D.Enter(16,D.Frame^);
    Exit;
  B794:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(832); goto B832 end else begin D.Step(799); goto B799 end;
  B799:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(825); goto B825 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.ExternalWord(D.Target(8),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(825); goto B825 end else begin D.Step(817); goto B817 end;
  B817:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 823;
    D.Invoke(D.Target(8),9);
    Exit;
  B823:
    begin D.Step(832); goto B832 end;
  B825:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 832;
    D.Invoke(D.Target(8),7);
    Exit;
  B832:
    PC := 833;
    D.Enter(14,D.Frame^);
    Exit;
  B833:
    begin D.Step(787); goto B787 end;
  B835:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B836, B854, B857, B862, B868, B872, B874, B876, B882, B890, B912, B915, B927, B942, B956, B971, B975, B985, B994, B1004, B1006, B1019, B1025, B1032, B1034, B1044;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      836: goto B836;
      854: goto B854;
      857: goto B857;
      862: goto B862;
      868: goto B868;
      872: goto B872;
      874: goto B874;
      876: goto B876;
      882: goto B882;
      890: goto B890;
      912: goto B912;
      915: goto B915;
      927: goto B927;
      942: goto B942;
      956: goto B956;
      971: goto B971;
      975: goto B975;
      985: goto B985;
      994: goto B994;
      1004: goto B1004;
      1006: goto B1006;
      1019: goto B1019;
      1025: goto B1025;
      1032: goto B1032;
      1034: goto B1034;
      1044: goto B1044;
    else D.Trap('invalid continuation') end;
  B836:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := Ord(v6 <> 3);
    if v7=0 then begin D.Step(857); goto B857 end else begin D.Step(854); goto B854 end;
  B854:
    D.Trap('TRAP 72');
    Exit;
  B857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(872); goto B872 end end else begin D.Step(862); goto B862 end;
  B862:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(872); goto B872 end end else begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Argument();
    if v1=0 then begin D.Step(876); goto B876 end else begin D.Step(874); goto B874 end;
  B874:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B876:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 882;
    D.Invoke(D.Target(9),4);
    Exit;
  B882:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(22);
    PC := 890;
    D.Invoke(D.Target(9),4);
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+4)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v7)+20)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := Ord((v9>=0) and (v9<=3));
    D.ResultWord(v9);
    if v10=0 then begin D.Step(971); goto B971 end else begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    begin D.Step(975); goto B975 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    begin D.Step(975); goto B975 end;
  B942:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    begin D.Step(975); goto B975 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := -(v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    begin D.Step(975); goto B975 end;
  B971:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B975:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    PC := 985;
    D.Invoke(D.Target(8),10);
    Exit;
  B985:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),12);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1006); goto B1006 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    PC := 1004;
    D.Invoke(D.Target(8),10);
    Exit;
  B1004:
    D.Release(1);
    begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v2)+20)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v4);
    D.ResultWord(22);
    PC := 1019;
    D.Invoke(D.Target(9),5);
    Exit;
  B1019:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1025;
    D.Invoke(D.Target(9),5);
    Exit;
  B1025:
    v1 := D.ExternalWord(D.Target(5),12);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1034); goto B1034 end else begin D.Step(1032); goto B1032 end;
  B1032:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(5),12);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1044;
    D.Invoke(D.Target(1),7);
    Exit;
  B1044:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1045, B1058, B1070, B1071, B1075, B1079, B1111, B1112, B1114, B1119, B1129, B1130, B1134, B1137, B1170, B1171, B1173;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1045: goto B1045;
      1058: goto B1058;
      1070: goto B1070;
      1071: goto B1071;
      1075: goto B1075;
      1079: goto B1079;
      1111: goto B1111;
      1112: goto B1112;
      1114: goto B1114;
      1119: goto B1119;
      1129: goto B1129;
      1130: goto B1130;
      1134: goto B1134;
      1137: goto B1137;
      1170: goto B1170;
      1171: goto B1171;
      1173: goto B1173;
    else D.Trap('invalid continuation') end;
  B1045:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1070;
    D.Invoke(D.Target(1),7);
    Exit;
  B1070:
    PC := 1071;
    D.Enter(15,D.Frame^);
    Exit;
  B1071:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1079;
    D.Enter(16,D.Frame^);
    Exit;
  B1079:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.ExternalWord(D.Target(8),4);
    D.Words[D.ExternalAddress(D.Target(5),3)] := v2;
    v3 := D.ExternalWord(D.Target(8),3);
    D.Words[D.ExternalAddress(D.Target(5),4)] := v3;
    v4 := D.ExternalWord(D.Target(8),5);
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    D.Words[D.ExternalAddress(D.Target(5),8)] := 4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 1111;
    D.Invoke(D.Target(6),10);
    Exit;
  B1111:
    PC := 1112;
    D.Enter(14,D.Frame^);
    Exit;
  B1112:
    begin D.Step(1071); goto B1071 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1129;
    D.Invoke(D.Target(1),7);
    Exit;
  B1129:
    PC := 1130;
    D.Enter(15,D.Frame^);
    Exit;
  B1130:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1134); goto B1134 end;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1137;
    D.Enter(16,D.Frame^);
    Exit;
  B1137:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.ExternalWord(D.Target(8),4);
    D.Words[D.ExternalAddress(D.Target(5),3)] := v2;
    v3 := D.ExternalWord(D.Target(8),3);
    D.Words[D.ExternalAddress(D.Target(5),4)] := v3;
    v4 := D.ExternalWord(D.Target(8),5);
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    v5 := D.ExternalAddress(D.Target(5),8);
    v6 := D.Check(v5);
    D.Words[v6] := D.Words[v6] or (1 shl 2);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    PC := 1170;
    D.Invoke(D.Target(6),9);
    Exit;
  B1170:
    PC := 1171;
    D.Enter(14,D.Frame^);
    Exit;
  B1171:
    begin D.Step(1130); goto B1130 end;
  B1173:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1174, B1186, B1191, B1194, B1197, B1203, B1204, B1212, B1219;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1174: goto B1174;
      1186: goto B1186;
      1191: goto B1191;
      1194: goto B1194;
      1197: goto B1197;
      1203: goto B1203;
      1204: goto B1204;
      1212: goto B1212;
      1219: goto B1219;
    else D.Trap('invalid continuation') end;
  B1174:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1191); goto B1191 end end else begin D.Step(1186); goto B1186 end;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1194); goto B1194 end;
  B1194:
    D.Trap('TRAP 72');
    Exit;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1204); goto B1204 end else begin D.Step(1203); goto B1203 end;
  B1203:
    D.ReturnFrame();
    Exit;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1212;
    D.Invoke(D.Target(1),4);
    Exit;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1219;
    D.Invoke(D.Target(1),3);
    Exit;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1223, B1235, B1239, B1242, B1245, B1249, B1252, B1258, B1260, B1270, B1277, B1279, B1283, B1285, B1289, B1295, B1296;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1223: goto B1223;
      1235: goto B1235;
      1239: goto B1239;
      1242: goto B1242;
      1245: goto B1245;
      1249: goto B1249;
      1252: goto B1252;
      1258: goto B1258;
      1260: goto B1260;
      1270: goto B1270;
      1277: goto B1277;
      1279: goto B1279;
      1283: goto B1283;
      1285: goto B1285;
      1289: goto B1289;
      1295: goto B1295;
      1296: goto B1296;
    else D.Trap('invalid continuation') end;
  B1223:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1239); goto B1239 end end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1242); goto B1242 end;
  B1242:
    D.Trap('TRAP 72');
    Exit;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1249;
    D.Enter(19,D.Frame^);
    Exit;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1285); goto B1285 end else begin D.Step(1252); goto B1252 end;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1258;
    D.Enter(17,D.Frame^);
    Exit;
  B1258:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1279); goto B1279 end else begin D.Step(1260); goto B1260 end;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1270;
    D.Enter(19,D.Frame^);
    Exit;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1277;
    D.Enter(18,D.Frame^);
    Exit;
  B1277:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1283;
    D.Enter(20,D.Frame^);
    Exit;
  B1283:
    begin D.Step(1296); goto B1296 end;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1289;
    D.Enter(20,D.Frame^);
    Exit;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1295;
    D.Enter(17,D.Frame^);
    Exit;
  B1295:
    v1 := D.Argument();
    begin D.Step(1296); goto B1296 end;
  B1296:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1298, B1314, B1322, B1327;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1298: goto B1298;
      1314: goto B1314;
      1322: goto B1322;
      1327: goto B1327;
    else D.Trap('invalid continuation') end;
  B1298:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1314;
    D.Invoke(D.Target(1),4);
    Exit;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1322;
    D.Invoke(D.Target(1),4);
    Exit;
  B1322:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1327;
    D.Invoke(D.Target(1),11);
    Exit;
  B1327:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1328, B1335, B1345, B1360, B1370;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1328: goto B1328;
      1335: goto B1335;
      1345: goto B1345;
      1360: goto B1360;
      1370: goto B1370;
    else D.Trap('invalid continuation') end;
  B1328:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,19);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1345;
    D.Invoke(D.Target(1),5);
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,18);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1370;
    D.Invoke(D.Target(1),5);
    Exit;
  B1370:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1372, B1382, B1385, B1387, B1389, B1395, B1405, B1415, B1423, B1428;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1372: goto B1372;
      1382: goto B1382;
      1385: goto B1385;
      1387: goto B1387;
      1389: goto B1389;
      1395: goto B1395;
      1405: goto B1405;
      1415: goto B1415;
      1423: goto B1423;
      1428: goto B1428;
    else D.Trap('invalid continuation') end;
  B1372:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1385); goto B1385 end end else begin D.Step(1382); goto B1382 end;
  B1382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1387); goto B1387 end;
  B1387:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,19);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1405;
    D.Invoke(D.Target(1),5);
    Exit;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,21);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1415;
    D.Invoke(D.Target(1),5);
    Exit;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1423;
    D.Invoke(D.Target(1),4);
    Exit;
  B1423:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1428;
    D.Invoke(D.Target(1),11);
    Exit;
  B1428:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1430, B1439, B1440, B1448, B1450;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1430: goto B1430;
      1439: goto B1439;
      1440: goto B1440;
      1448: goto B1448;
      1450: goto B1450;
    else D.Trap('invalid continuation') end;
  B1430:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1439); goto B1439 end;
  B1439:
    D.ReturnFrame();
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(13)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1450); goto B1450 end else begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(12)] := v1;
    begin D.Step(1450); goto B1450 end;
  B1450:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1451, B1482, B1487, B1489, B1493, B1513;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1451: goto B1451;
      1482: goto B1482;
      1487: goto B1487;
      1489: goto B1489;
      1493: goto B1493;
      1513: goto B1513;
    else D.Trap('invalid continuation') end;
  B1451:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Global(13)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v9,v12);
    D.Words[D.Global(12)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Token(0,22);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(0);
    PC := 1482;
    D.Invoke(D.Target(1),5);
    Exit;
  B1482:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1489); goto B1489 end else begin D.Step(1487); goto B1487 end;
  B1487:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1489:
    D.ResultWord(0);
    PC := 1493;
    D.Invoke(D.Target(1),10);
    Exit;
  B1493:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v3,v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Global(12)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1513;
    D.Invoke(D.Target(1),3);
    Exit;
  B1513:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1515, B1530, B1533, B1541, B1547, B1551, B1568, B1576, B1584, B1595;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1515: goto B1515;
      1530: goto B1530;
      1533: goto B1533;
      1541: goto B1541;
      1547: goto B1547;
      1551: goto B1551;
      1568: goto B1568;
      1576: goto B1576;
      1584: goto B1584;
      1595: goto B1595;
    else D.Trap('invalid continuation') end;
  B1515:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1530); goto B1530 end;
  B1530:
    D.Trap('TRAP 72');
    Exit;
  B1533:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1541;
    D.Invoke(D.Target(1),7);
    Exit;
  B1541:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1595); goto B1595 end else begin D.Step(1547); goto B1547 end;
  B1547:
    D.ResultWord(1);
    PC := 1551;
    D.Invoke(D.Target(1),10);
    Exit;
  B1551:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Global(14)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1568;
    D.Invoke(D.Target(1),6);
    Exit;
  B1568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1576;
    D.Invoke(D.Target(1),3);
    Exit;
  B1576:
    v1 := D.Pool()+15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v3);
    PC := 1584;
    D.Enter(23,D.Frame^);
    Exit;
  B1584:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1595;
    D.Invoke(D.Target(1),3);
    Exit;
  B1595:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1596, B1607, B1612, B1618, B1620, B1622, B1629, B1637, B1639, B1645, B1673, B1686;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1596: goto B1596;
      1607: goto B1607;
      1612: goto B1612;
      1618: goto B1618;
      1620: goto B1620;
      1622: goto B1622;
      1629: goto B1629;
      1637: goto B1637;
      1639: goto B1639;
      1645: goto B1645;
      1673: goto B1673;
      1686: goto B1686;
    else D.Trap('invalid continuation') end;
  B1596:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 = 2147483520);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1618); goto B1618 end end else begin D.Step(1607); goto B1607 end;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1618); goto B1618 end end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1622); goto B1622 end else begin D.Step(1620); goto B1620 end;
  B1620:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1629;
    D.Enter(4,D.Frame^);
    Exit;
  B1629:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(1639); goto B1639 end else begin D.Step(1637); goto B1637 end;
  B1637:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(3);
    PC := 1645;
    D.Invoke(D.Target(1),10);
    Exit;
  B1645:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (4));
    v10 := SarLongInt(v9,2 and 31);
    D.ForwardWords(v6,v7,v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) + (1));
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 1673;
    D.Invoke(D.Target(1),3);
    Exit;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Token(0,24);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1686;
    D.Invoke(D.Target(1),5);
    Exit;
  B1686:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1688, B1698, B1708;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1688: goto B1688;
      1698: goto B1698;
      1708: goto B1708;
    else D.Trap('invalid continuation') end;
  B1688:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1708); goto B1708 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,19);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1708;
    D.Invoke(D.Target(1),5);
    Exit;
  B1708:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1710, B1720, B1730;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1710: goto B1710;
      1720: goto B1720;
      1730: goto B1730;
    else D.Trap('invalid continuation') end;
  B1710:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1730); goto B1730 end else begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,18);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1730;
    D.Invoke(D.Target(1),5);
    Exit;
  B1730:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1732, B1743, B1744, B1753;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1732: goto B1732;
      1743: goto B1743;
      1744: goto B1744;
      1753: goto B1753;
    else D.Trap('invalid continuation') end;
  B1732:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1743); goto B1743 end;
  B1743:
    D.ReturnFrame();
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1753;
    D.Enter(5,D.Frame^);
    Exit;
  B1753:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1755, B1770;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1755: goto B1755;
      1770: goto B1770;
    else D.Trap('invalid continuation') end;
  B1755:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Token(0,25);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1770;
    D.Invoke(D.Target(1),5);
    Exit;
  B1770:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1772;
  begin
    case PC of
      1772: goto B1772;
    else D.Trap('invalid continuation') end;
  B1772:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    104..240: Routine12;
    243..271: Routine1;
    273..295: Routine13;
    296..342: Routine4;
    344..376: Routine14;
    377..405: Routine15;
    406..642: Routine16;
    646..737: Routine17;
    739..753: Routine18;
    755..835: Routine19;
    836..1044: Routine2;
    1045..1173: Routine3;
    1174..1219: Routine20;
    1223..1296: Routine8;
    1298..1327: Routine21;
    1328..1370: Routine5;
    1372..1428: Routine7;
    1430..1450: Routine22;
    1451..1513: Routine23;
    1515..1595: Routine24;
    1596..1686: Routine6;
    1688..1708: Routine9;
    1710..1730: Routine10;
    1732..1753: Routine25;
    1755..1770: Routine11;
    1772..1772: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

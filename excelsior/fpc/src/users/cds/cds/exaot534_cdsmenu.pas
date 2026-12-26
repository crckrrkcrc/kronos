unit ExAot534_cdsMenu;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/cdsMenu.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init534(var Image: TCodeModule);
procedure Run534(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init534(var Image: TCodeModule);
  const DataBytes: array[0..171] of Byte = (
    99,100,115,77,101,110,117,0,37,100,0,0,37,100,0,0,37,100,0,0,93,16,0,0,103,16,0,0,113,16,0,0,
    123,16,0,0,133,16,0,0,143,16,0,0,37,100,0,0,37,100,0,0,37,100,0,0,37,100,0,0,37,100,46,37,
    36,50,100,0,42,42,42,42,42,42,42,0,120,49,46,50,53,0,0,0,205,205,0,0,86,23,0,0,192,0,0,0,
    93,1,0,0,99,2,0,0,75,5,0,0,24,7,0,0,107,9,0,0,242,11,0,0,243,18,0,0,218,21,0,0,
    176,13,0,0,156,15,0,0,84,0,0,0,174,1,0,0,255,3,0,0,100,15,0,0,12,16,0,0,10,17,0,0,
    217,17,0,0,205,19,0,0,177,20,0,0);

  begin with Image do begin
    Name := 'cdsMenu'; Path := Name+'.pas';
    Pool := 22; Procs := 21; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 7; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 533;
    Imports[1].Target := 544;
    Imports[2].Target := 34;
    Imports[3].Target := 723;
  end end;

procedure Run534(var PC: Integer; const D: TDirectContext);
  procedure Routine12;
  label B84, B94, B107, B113, B118, B130, B139, B148, B160, B166, B170, B182, B191;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      84: goto B84;
      94: goto B94;
      107: goto B107;
      113: goto B113;
      118: goto B118;
      130: goto B130;
      139: goto B139;
      148: goto B148;
      160: goto B160;
      166: goto B166;
      170: goto B170;
      182: goto B182;
      191: goto B191;
    else D.Trap('invalid continuation') end;
  B84:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := -(1000);
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(107); goto B107 end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := SarLongInt(v6,1 and 31);
    D.Words[D.Check(Int64(v1)+8)] := v7;
    begin D.Step(139); goto B139 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(118); goto B118 end else begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(139); goto B139 end;
  B118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.ExternalWord(D.Target(1),3);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(139); goto B139 end else begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+8)] := v6;
    begin D.Step(139); goto B139 end;
  B139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := -(1000);
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(160); goto B160 end else begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := SarLongInt(v6,1 and 31);
    D.Words[D.Check(Int64(v1)+9)] := v7;
    D.ReturnFrame();
    Exit;
  B160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(170); goto B170 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    D.ReturnFrame();
    Exit;
  B170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.ExternalWord(D.Target(1),3);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(191); goto B191 end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+9)] := v6;
    begin D.Step(191); goto B191 end;
  B191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B192, B204, B210, B216, B237, B243, B249, B270, B276, B299, B307, B313, B320, B348;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      192: goto B192;
      204: goto B204;
      210: goto B210;
      216: goto B216;
      237: goto B237;
      243: goto B243;
      249: goto B249;
      270: goto B270;
      276: goto B276;
      299: goto B299;
      307: goto B307;
      313: goto B313;
      320: goto B320;
      348: goto B348;
    else D.Trap('invalid continuation') end;
  B192:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 204;
    D.Invoke(D.Target(4),4);
    Exit;
  B204:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 210;
    D.Invoke(D.Target(4),2);
    Exit;
  B210:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 216;
    D.Invoke(D.Target(4),1);
    Exit;
  B216:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 237;
    D.Invoke(D.Target(4),11);
    Exit;
  B237:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 243;
    D.Invoke(D.Target(4),2);
    Exit;
  B243:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 249;
    D.Invoke(D.Target(4),1);
    Exit;
  B249:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 270;
    D.Invoke(D.Target(4),10);
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 276;
    D.Invoke(D.Target(4),2);
    Exit;
  B276:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 299;
    D.Invoke(D.Target(4),11);
    Exit;
  B299:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 xor (2);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 307;
    D.Invoke(D.Target(4),2);
    Exit;
  B307:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 313;
    D.Invoke(D.Target(4),1);
    Exit;
  B313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 320;
    D.Invoke(D.Target(4),20);
    Exit;
  B320:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.ExternalWord(D.Target(4),3);
    v13 := LongInt(Int64(v11) - (v12));
    v14 := SarLongInt(v13,1 and 31);
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 348;
    D.Invoke(D.Target(4),17);
    Exit;
  B348:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B349, B359, B364, B380, B385, B390, B406, B411, B429;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      349: goto B349;
      359: goto B359;
      364: goto B364;
      380: goto B380;
      385: goto B385;
      390: goto B390;
      406: goto B406;
      411: goto B411;
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B349:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 359;
    D.Invoke(D.Target(4),2);
    Exit;
  B359:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 364;
    D.Invoke(D.Target(4),1);
    Exit;
  B364:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 380;
    D.Invoke(D.Target(4),11);
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 385;
    D.Invoke(D.Target(4),2);
    Exit;
  B385:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 390;
    D.Invoke(D.Target(4),1);
    Exit;
  B390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 406;
    D.Invoke(D.Target(4),10);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 411;
    D.Invoke(D.Target(4),2);
    Exit;
  B411:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 429;
    D.Invoke(D.Target(4),11);
    Exit;
  B429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B430, B446, B452, B457, B463, B469, B475, B479, B481, B487, B502, B510, B516, B520, B522, B526, B536, B537, B542, B548, B557, B565, B571, B577, B581, B583, B588, B589, B595, B599, B600, B606, B610;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      430: goto B430;
      446: goto B446;
      452: goto B452;
      457: goto B457;
      463: goto B463;
      469: goto B469;
      475: goto B475;
      479: goto B479;
      481: goto B481;
      487: goto B487;
      502: goto B502;
      510: goto B510;
      516: goto B516;
      520: goto B520;
      522: goto B522;
      526: goto B526;
      536: goto B536;
      537: goto B537;
      542: goto B542;
      548: goto B548;
      557: goto B557;
      565: goto B565;
      571: goto B571;
      577: goto B577;
      581: goto B581;
      583: goto B583;
      588: goto B588;
      589: goto B589;
      595: goto B595;
      599: goto B599;
      600: goto B600;
      606: goto B606;
      610: goto B610;
    else D.Trap('invalid continuation') end;
  B430:
    D.SaveValues();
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
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 >= 2);
    if v10=0 then begin D.Step(537); goto B537 end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 17);
    if v2=0 then begin D.Step(537); goto B537 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(537); goto B537 end else begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 17);
    if v2=0 then begin D.Step(537); goto B537 end else begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(479); goto B479 end end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 151);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(479); goto B479 end end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Argument();
    if v1=0 then begin D.Step(537); goto B537 end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(487); goto B487 end;
  B487:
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
    PC := 502;
    D.Invoke(D.Target(1),11);
    Exit;
  B502:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 149);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(520); goto B520 end end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 159);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(520); goto B520 end end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 158);
    D.ResultWord(v2);
    begin D.Step(520); goto B520 end;
  B520:
    v1 := D.Argument();
    if v1=0 then begin D.Step(487); goto B487 end else begin D.Step(522); goto B522 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 526;
    D.Invoke(D.Target(1),6);
    Exit;
  B526:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 536;
    D.Invoke(D.Target(1),5);
    Exit;
  B536:
    D.ReturnFrame();
    Exit;
  B537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(589); goto B589 end else begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 17);
    if v2=0 then begin D.Step(589); goto B589 end else begin D.Step(548); goto B548 end;
  B548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (18));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(589); goto B589 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (3));
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(589); goto B589 end else begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(581); goto B581 end end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 151);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(581); goto B581 end end else begin D.Step(577); goto B577 end;
  B577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(581); goto B581 end;
  B581:
    v1 := D.Argument();
    if v1=0 then begin D.Step(589); goto B589 end else begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 588;
    D.Invoke(D.Target(1),2);
    Exit;
  B588:
    D.ReturnFrame();
    Exit;
  B589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(600); goto B600 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 599;
    D.Invoke(D.Target(1),7);
    Exit;
  B599:
    D.ReturnFrame();
    Exit;
  B600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(610); goto B610 end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 610;
    D.Invoke(D.Target(1),8);
    Exit;
  B610:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B611, B641, B656, B666, B680, B687, B690, B695, B707, B729, B736, B739, B749, B758, B763, B790, B798, B803, B809, B821, B837, B842, B854, B859, B875, B881, B886, B902, B907, B914, B924, B929, B937, B942, B955, B988, B1002, B1018, B1022;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      611: goto B611;
      641: goto B641;
      656: goto B656;
      666: goto B666;
      680: goto B680;
      687: goto B687;
      690: goto B690;
      695: goto B695;
      707: goto B707;
      729: goto B729;
      736: goto B736;
      739: goto B739;
      749: goto B749;
      758: goto B758;
      763: goto B763;
      790: goto B790;
      798: goto B798;
      803: goto B803;
      809: goto B809;
      821: goto B821;
      837: goto B837;
      842: goto B842;
      854: goto B854;
      859: goto B859;
      875: goto B875;
      881: goto B881;
      886: goto B886;
      902: goto B902;
      907: goto B907;
      914: goto B914;
      924: goto B924;
      929: goto B929;
      937: goto B937;
      942: goto B942;
      955: goto B955;
      988: goto B988;
      1002: goto B1002;
      1018: goto B1018;
      1022: goto B1022;
    else D.Trap('invalid continuation') end;
  B611:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 4095;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 641;
    D.Invoke(D.Target(2),4);
    Exit;
  B641:
    D.Release(2);
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 10;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    begin D.Step(656); goto B656 end;
  B656:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(695); goto B695 end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(4095);
    D.ResultWord(v4);
    PC := 680;
    D.Invoke(D.Target(4),20);
    Exit;
  B680:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(690); goto B690 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(763); goto B763 end;
  B695:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 30);
    if v4=0 then begin D.Step(758); goto B758 end else begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(4095);
    D.ResultWord(v6);
    PC := 729;
    D.Invoke(D.Target(4),20);
    Exit;
  B729:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(739); goto B739 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2 > 31);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(763); goto B763 end else begin D.Step(749); goto B749 end;
  B749:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(656); goto B656 end;
  B763:
    v1 := D.ExternalWord(D.Target(4),4);
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.ExternalWord(D.Target(4),5);
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v6) + (8));
    D.Words[D.Check(D.Frame^+15)] := v7;
    v8 := D.ExternalWord(D.Target(4),3);
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(8) + (v10));
    v12 := Ord(v7 < v11);
    if v12=0 then begin D.Step(798); goto B798 end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := LongInt(Int64(8) + (v3));
    D.Words[D.Check(D.Frame^+15)] := v4;
    begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 803;
    D.Invoke(D.Target(1),1);
    Exit;
  B803:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 809;
    D.Invoke(D.Target(4),2);
    Exit;
  B809:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 821;
    D.Invoke(D.Target(4),10);
    Exit;
  B821:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) - (4));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := LongInt(Int64(v6) - (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 837;
    D.Invoke(D.Target(4),10);
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 842;
    D.Invoke(D.Target(4),2);
    Exit;
  B842:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 854;
    D.Invoke(D.Target(4),11);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 859;
    D.Invoke(D.Target(4),1);
    Exit;
  B859:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := LongInt(Int64(v6) - (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 875;
    D.Invoke(D.Target(4),11);
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 881;
    D.Invoke(D.Target(4),2);
    Exit;
  B881:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 886;
    D.Invoke(D.Target(4),1);
    Exit;
  B886:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := LongInt(Int64(v6) - (5));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 902;
    D.Invoke(D.Target(4),11);
    Exit;
  B902:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 907;
    D.Invoke(D.Target(4),2);
    Exit;
  B907:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(4);
    PC := 914;
    D.Invoke(D.Target(4),13);
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v2) - (18));
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 924;
    D.Invoke(D.Target(4),13);
    Exit;
  B924:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 929;
    D.Invoke(D.Target(4),4);
    Exit;
  B929:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := v2 xor (v3);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 937;
    D.Invoke(D.Target(4),2);
    Exit;
  B937:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 942;
    D.Invoke(D.Target(4),1);
    Exit;
  B942:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1002); goto B1002 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := LongInt(Int64(4) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v4) - (4));
    v6 := D.ExternalWord(D.Target(4),3);
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v6) * (v8));
    v10 := LongInt(Int64(v5) - (v9));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+16)];
    if (v13<0) or (v13>31) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    D.ResultWord(v3);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(4095);
    D.ResultWord(v14);
    PC := 988;
    D.Invoke(D.Target(4),18);
    Exit;
  B988:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(955); goto B955 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Token(0,13);
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v7);
    PC := 1018;
    D.Enter(12,D.Frame^);
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 1022;
    D.Invoke(D.Target(1),5);
    Exit;
  B1022:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1023, B1047, B1048, B1054, B1060, B1065, B1072, B1074, B1078, B1090, B1096, B1101, B1106, B1114, B1119, B1124, B1126, B1131, B1159, B1173, B1182, B1185, B1191, B1197, B1201, B1203, B1209, B1213, B1214, B1217, B1220, B1227, B1228, B1233, B1239, B1244, B1250, B1256, B1271, B1279, B1285, B1289, B1291, B1295, B1305, B1306, B1311, B1317, B1326, B1332, B1338, B1343, B1344, B1350, B1354;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1023: goto B1023;
      1047: goto B1047;
      1048: goto B1048;
      1054: goto B1054;
      1060: goto B1060;
      1065: goto B1065;
      1072: goto B1072;
      1074: goto B1074;
      1078: goto B1078;
      1090: goto B1090;
      1096: goto B1096;
      1101: goto B1101;
      1106: goto B1106;
      1114: goto B1114;
      1119: goto B1119;
      1124: goto B1124;
      1126: goto B1126;
      1131: goto B1131;
      1159: goto B1159;
      1173: goto B1173;
      1182: goto B1182;
      1185: goto B1185;
      1191: goto B1191;
      1197: goto B1197;
      1201: goto B1201;
      1203: goto B1203;
      1209: goto B1209;
      1213: goto B1213;
      1214: goto B1214;
      1217: goto B1217;
      1220: goto B1220;
      1227: goto B1227;
      1228: goto B1228;
      1233: goto B1233;
      1239: goto B1239;
      1244: goto B1244;
      1250: goto B1250;
      1256: goto B1256;
      1271: goto B1271;
      1279: goto B1279;
      1285: goto B1285;
      1289: goto B1289;
      1291: goto B1291;
      1295: goto B1295;
      1305: goto B1305;
      1306: goto B1306;
      1311: goto B1311;
      1317: goto B1317;
      1326: goto B1326;
      1332: goto B1332;
      1338: goto B1338;
      1343: goto B1343;
      1344: goto B1344;
      1350: goto B1350;
      1354: goto B1354;
    else D.Trap('invalid continuation') end;
  B1023:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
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
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := Ord(v10 = 2147483520);
    if v11=0 then begin D.Step(1048); goto B1048 end else begin D.Step(1047); goto B1047 end;
  B1047:
    D.ReturnFrame();
    Exit;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 16);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1072); goto B1072 end end else begin D.Step(1054); goto B1054 end;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1072); goto B1072 end end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1072); goto B1072 end end else begin D.Step(1065); goto B1065 end;
  B1065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (16));
    v5 := Ord(v1 >= v4);
    D.ResultWord(v5);
    begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1074); goto B1074 end;
  B1074:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1090); goto B1090 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := SarLongInt(v5,4 and 31);
    D.Words[D.Check(D.Frame^+14)] := v6;
    if Cardinal(v6)>31 then D.Trap('set element');
    v7 := LongInt(Cardinal(1) shl v6);
    D.Words[D.Check(D.Frame^+8)] := v7;
    begin D.Step(1090); goto B1090 end;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1101;
    D.Invoke(D.Target(4),2);
    Exit;
  B1101:
    D.Words[D.Check(D.Frame^+10)] := 1;
    D.Words[D.Check(D.Frame^+15)] := 31;
    begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v2 xor (v4);
    v6 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v5) shr (v1 and 31)));
    if v6=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1124;
    D.Invoke(D.Target(4),1);
    Exit;
  B1124:
    begin D.Step(1131); goto B1131 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1131;
    D.Invoke(D.Target(4),1);
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) - (2));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := LongInt(Cardinal(v14) shl (4 and 31));
    v16 := LongInt(Int64(v13) - (v15));
    v17 := LongInt(Int64(v16) - (2));
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v17);
    PC := 1159;
    D.Invoke(D.Target(4),11);
    Exit;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v2) - (v5));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(16);
    PC := 1173;
    D.Invoke(D.Target(1),3);
    Exit;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1106); goto B1106 end else begin D.Step(1182); goto B1182 end;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1201); goto B1201 end end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 151);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1201); goto B1201 end end else begin D.Step(1197); goto B1197 end;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    D.ResultWord(v2);
    begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1354); goto B1354 end else begin D.Step(1203); goto B1203 end;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(1214); goto B1214 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1213;
    D.Invoke(D.Target(1),8);
    Exit;
  B1213:
    D.ReturnFrame();
    Exit;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1228); goto B1228 end else begin D.Step(1217); goto B1217 end;
  B1217:
    PC := 1220;
    D.Invoke(D.Target(1),12);
    Exit;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1227;
    D.IndirectCall();
    Exit;
  B1227:
    D.ReturnFrame();
    Exit;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1256); goto B1256 end;
  B1256:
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
    PC := 1271;
    D.Invoke(D.Target(1),11);
    Exit;
  B1271:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 149);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1289); goto B1289 end end else begin D.Step(1279); goto B1279 end;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 159);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1289); goto B1289 end end else begin D.Step(1285); goto B1285 end;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 158);
    D.ResultWord(v2);
    begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1295;
    D.Invoke(D.Target(1),6);
    Exit;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 1305;
    D.Invoke(D.Target(1),5);
    Exit;
  B1305:
    D.ReturnFrame();
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1317); goto B1317 end;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (16));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1338;
    D.Invoke(D.Target(3),2);
    Exit;
  B1338:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1343;
    D.Invoke(D.Target(1),2);
    Exit;
  B1343:
    D.ReturnFrame();
    Exit;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(1354); goto B1354 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1354;
    D.Invoke(D.Target(1),7);
    Exit;
  B1354:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1355, B1397, B1412, B1422, B1436, B1452, B1455, B1460, B1472, B1494, B1510, B1513, B1523, B1532, B1537, B1553, B1560, B1581, B1589, B1601, B1614, B1631, B1637, B1643, B1649, B1677, B1691, B1697, B1703, B1730, B1736, B1742, B1781, B1793, B1815;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1355: goto B1355;
      1397: goto B1397;
      1412: goto B1412;
      1422: goto B1422;
      1436: goto B1436;
      1452: goto B1452;
      1455: goto B1455;
      1460: goto B1460;
      1472: goto B1472;
      1494: goto B1494;
      1510: goto B1510;
      1513: goto B1513;
      1523: goto B1523;
      1532: goto B1532;
      1537: goto B1537;
      1553: goto B1553;
      1560: goto B1560;
      1581: goto B1581;
      1589: goto B1589;
      1601: goto B1601;
      1614: goto B1614;
      1631: goto B1631;
      1637: goto B1637;
      1643: goto B1643;
      1649: goto B1649;
      1677: goto B1677;
      1691: goto B1691;
      1697: goto B1697;
      1703: goto B1703;
      1730: goto B1730;
      1736: goto B1736;
      1742: goto B1742;
      1781: goto B1781;
      1793: goto B1793;
      1815: goto B1815;
    else D.Trap('invalid continuation') end;
  B1355:
    D.SaveValues();
    D.Reserve(12);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+11)] := v7;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 4095;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 1397;
    D.Invoke(D.Target(2),4);
    Exit;
  B1397:
    D.Release(2);
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 10;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    begin D.Step(1412); goto B1412 end;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1460); goto B1460 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(4095);
    D.ResultWord(v4);
    PC := 1436;
    D.Invoke(D.Target(4),20);
    Exit;
  B1436:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1455); goto B1455 end;
  B1455:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1537); goto B1537 end;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 30);
    if v4=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(4095);
    D.ResultWord(v6);
    PC := 1494;
    D.Invoke(D.Target(4),20);
    Exit;
  B1494:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v2 > 31);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1412); goto B1412 end;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Check(D.Frame^+20);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 1553;
    D.Invoke(D.Target(3),1);
    Exit;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1560;
    D.Invoke(D.Target(1),1);
    Exit;
  B1560:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v1)+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v6);
    D.ResultWord(15);
    PC := 1581;
    D.Invoke(D.Target(4),2);
    Exit;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1589;
    D.Invoke(D.Target(4),13);
    Exit;
  B1589:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v2) - (16));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 1601;
    D.Invoke(D.Target(4),13);
    Exit;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v2) - (32));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(16);
    D.ResultWord(16);
    D.ResultWord(v3);
    PC := 1614;
    D.Enter(2,D.Frame^);
    Exit;
  B1614:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v4) - (16));
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(16);
    PC := 1631;
    D.Enter(2,D.Frame^);
    Exit;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1637;
    D.Invoke(D.Target(4),2);
    Exit;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1643;
    D.Invoke(D.Target(4),1);
    Exit;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1649;
    D.Invoke(D.Target(4),4);
    Exit;
  B1649:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := SarLongInt(v5,1 and 31);
    v7 := LongInt(Int64(16) + (v6));
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := LongInt(Int64(v8) - (16));
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(4095);
    D.ResultWord(v13);
    PC := 1677;
    D.Invoke(D.Target(4),18);
    Exit;
  B1677:
    D.Release(1);
    D.Words[D.Check(D.Frame^+14)] := 1;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1793); goto B1793 end else begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1697;
    D.Invoke(D.Target(4),1);
    Exit;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1703;
    D.Invoke(D.Target(4),2);
    Exit;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := LongInt(Cardinal(v10) shl (4 and 31));
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) - (1));
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 1730;
    D.Invoke(D.Target(4),11);
    Exit;
  B1730:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1736;
    D.Invoke(D.Target(4),1);
    Exit;
  B1736:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1742;
    D.Invoke(D.Target(4),2);
    Exit;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v2) - (v5));
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(16) + (v7));
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := LongInt(Cardinal(v11) shl (4 and 31));
    v13 := LongInt(Int64(v9) - (v12));
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+14)];
    if (v17<0) or (v17>31) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v16)+(v17))];
    D.ResultWord(v8);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(4095);
    D.ResultWord(v18);
    PC := 1781;
    D.Invoke(D.Target(4),18);
    Exit;
  B1781:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1793); goto B1793 end;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Token(0,14);
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v5)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v7);
    PC := 1815;
    D.Invoke(D.Target(1),5);
    Exit;
  B1815:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1816, B1851, B1866, B1876, B1890, B1896, B1898, B1903, B1915, B1937, B1943, B1945, B1955, B1964, B1969, B1990, B1997, B2012, B2018, B2033, B2039, B2058, B2064, B2070, B2089, B2095, B2101, B2107, B2128, B2142, B2171, B2183, B2195, B2200, B2211, B2226, B2255, B2264, B2269, B2281, B2297, B2304, B2310, B2316, B2325, B2331, B2337, B2339, B2345, B2377, B2387, B2396, B2400, B2405, B2408;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1816: goto B1816;
      1851: goto B1851;
      1866: goto B1866;
      1876: goto B1876;
      1890: goto B1890;
      1896: goto B1896;
      1898: goto B1898;
      1903: goto B1903;
      1915: goto B1915;
      1937: goto B1937;
      1943: goto B1943;
      1945: goto B1945;
      1955: goto B1955;
      1964: goto B1964;
      1969: goto B1969;
      1990: goto B1990;
      1997: goto B1997;
      2012: goto B2012;
      2018: goto B2018;
      2033: goto B2033;
      2039: goto B2039;
      2058: goto B2058;
      2064: goto B2064;
      2070: goto B2070;
      2089: goto B2089;
      2095: goto B2095;
      2101: goto B2101;
      2107: goto B2107;
      2128: goto B2128;
      2142: goto B2142;
      2171: goto B2171;
      2183: goto B2183;
      2195: goto B2195;
      2200: goto B2200;
      2211: goto B2211;
      2226: goto B2226;
      2255: goto B2255;
      2264: goto B2264;
      2269: goto B2269;
      2281: goto B2281;
      2297: goto B2297;
      2304: goto B2304;
      2310: goto B2310;
      2316: goto B2316;
      2325: goto B2325;
      2331: goto B2331;
      2337: goto B2337;
      2339: goto B2339;
      2345: goto B2345;
      2377: goto B2377;
      2387: goto B2387;
      2396: goto B2396;
      2400: goto B2400;
      2405: goto B2405;
      2408: goto B2408;
    else D.Trap('invalid continuation') end;
  B1816:
    D.SaveValues();
    D.Reserve(16);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    v7 := D.Reserve(2);
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    D.Words[D.Check(Int64(v7)+0)] := 4095;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1851;
    D.Invoke(D.Target(2),4);
    Exit;
  B1851:
    D.Release(2);
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 10;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    begin D.Step(1866); goto B1866 end;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1876); goto B1876 end;
  B1876:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(4095);
    D.ResultWord(v4);
    PC := 1890;
    D.Invoke(D.Target(4),20);
    Exit;
  B1890:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1898); goto B1898 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1898); goto B1898 end;
  B1898:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1969); goto B1969 end;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 30);
    if v4=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(4095);
    D.ResultWord(v6);
    PC := 1937;
    D.Invoke(D.Target(4),20);
    Exit;
  B1937:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1945); goto B1945 end else begin D.Step(1943); goto B1943 end;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1945); goto B1945 end;
  B1945:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2 > 31);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1969); goto B1969 end else begin D.Step(1955); goto B1955 end;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(1964); goto B1964 end;
  B1964:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1866); goto B1866 end;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.ExternalWord(D.Target(4),3);
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v5) + (8));
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1990;
    D.Invoke(D.Target(1),1);
    Exit;
  B1990:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1997;
    D.Invoke(D.Target(4),2);
    Exit;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2012;
    D.Invoke(D.Target(4),10);
    Exit;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2018;
    D.Invoke(D.Target(4),2);
    Exit;
  B2018:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2033;
    D.Invoke(D.Target(4),11);
    Exit;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2039;
    D.Invoke(D.Target(4),2);
    Exit;
  B2039:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v4) - (4));
    v6 := D.ExternalWord(D.Target(4),3);
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 2058;
    D.Invoke(D.Target(4),11);
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2064;
    D.Invoke(D.Target(4),2);
    Exit;
  B2064:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2070;
    D.Invoke(D.Target(4),1);
    Exit;
  B2070:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) - (5));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v4) - (4));
    v6 := D.ExternalWord(D.Target(4),3);
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 2089;
    D.Invoke(D.Target(4),11);
    Exit;
  B2089:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2095;
    D.Invoke(D.Target(4),2);
    Exit;
  B2095:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2101;
    D.Invoke(D.Target(4),1);
    Exit;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2107;
    D.Invoke(D.Target(4),4);
    Exit;
  B2107:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4095);
    D.ResultWord(v8);
    PC := 2128;
    D.Invoke(D.Target(4),18);
    Exit;
  B2128:
    D.Release(1);
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(2183); goto B2183 end else begin D.Step(2142); goto B2142 end;
  B2142:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.ExternalWord(D.Target(4),3);
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v2) - (v6));
    v8 := LongInt(Int64(v7) - (4));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.ResultWord(4);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(4095);
    D.ResultWord(v12);
    PC := 2171;
    D.Invoke(D.Target(4),18);
    Exit;
  B2171:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2142); goto B2142 end else begin D.Step(2183); goto B2183 end;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v5);
    PC := 2195;
    D.Enter(12,D.Frame^);
    Exit;
  B2195:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 2200;
    D.Invoke(D.Target(1),5);
    Exit;
  B2200:
    D.Words[D.Check(D.Frame^+23)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+19)] := v2;
    begin D.Step(2211); goto B2211 end;
  B2211:
    D.Store(4);
    v1 := D.Check(D.Frame^+18);
    v2 := D.Check(D.Frame^+19);
    v3 := D.Check(D.Frame^+18);
    v4 := D.Check(D.Frame^+19);
    v5 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2226;
    D.Invoke(D.Target(1),11);
    Exit;
  B2226:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^-1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Check(D.Frame^+22)] := 0;
    D.Words[D.Check(D.Frame^+21)] := 0;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := Ord(v9 >= 4);
    if v10=0 then begin D.Step(2297); goto B2297 end else begin D.Step(2255); goto B2255 end;
  B2255:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) - (5));
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2297); goto B2297 end else begin D.Step(2264); goto B2264 end;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 4);
    if v2=0 then begin D.Step(2297); goto B2297 end else begin D.Step(2269); goto B2269 end;
  B2269:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (5));
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(2297); goto B2297 end else begin D.Step(2281); goto B2281 end;
  B2281:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (5));
    v5 := D.ExternalWord(D.Target(4),3);
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+21)] := v6;
    if Cardinal(v6)>31 then D.Trap('set element');
    v7 := LongInt(Cardinal(1) shl v6);
    D.Words[D.Check(D.Frame^+22)] := v7;
    begin D.Step(2297); goto B2297 end;
  B2297:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+23)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2396); goto B2396 end else begin D.Step(2304); goto B2304 end;
  B2304:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 2310;
    D.Invoke(D.Target(4),2);
    Exit;
  B2310:
    D.Words[D.Check(D.Frame^+13)] := 1;
    D.Words[D.Check(D.Frame^+25)] := 31;
    begin D.Step(2316); goto B2316 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := v2 xor (v3);
    v5 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v4) shr (v1 and 31)));
    if v5=0 then begin D.Step(2377); goto B2377 end else begin D.Step(2325); goto B2325 end;
  B2325:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(2339); goto B2339 end else begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2337;
    D.Invoke(D.Target(4),1);
    Exit;
  B2337:
    begin D.Step(2345); goto B2345 end;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2345;
    D.Invoke(D.Target(4),1);
    Exit;
  B2345:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.ExternalWord(D.Target(4),3);
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v3) - (v7));
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := LongInt(Int64(v9) - (5));
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := LongInt(Int64(v11) - (5));
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.ExternalWord(D.Target(4),3);
    v15 := LongInt(Int64(v13) * (v14));
    v16 := LongInt(Int64(v12) - (v15));
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v16);
    PC := 2377;
    D.Invoke(D.Target(4),11);
    Exit;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2316); goto B2316 end else begin D.Step(2387); goto B2387 end;
  B2387:
    v1 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v2);
    PC := 2396;
    D.Invoke(D.Target(1),4);
    Exit;
  B2396:
    v1 := D.Words[D.Check(D.Frame^+24)];
    if v1=0 then begin D.Step(2211); goto B2211 end else begin D.Step(2400); goto B2400 end;
  B2400:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 2405;
    D.Invoke(D.Target(1),2);
    Exit;
  B2405:
    PC := 2408;
    D.Invoke(D.Target(1),12);
    Exit;
  B2408:
    v1 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2411, B2441, B2445, B2460, B2470, B2474, B2493, B2509, B2522, B2539, B2545, B2558, B2564, B2583, B2589, B2595, B2601, B2614, B2620, B2626, B2632, B2634, B2639, B2646, B2668, B2673, B2676, B2681, B2686, B2689, B2692, B2698, B2704, B2739, B2750, B2753, B2762, B2765, B2800, B2806, B2812, B2819, B2828, B2833, B2835, B2842, B2847, B2849, B2852, B2861, B2880, B2894, B2914, B2924, B2931, B2939, B2944, B2950, B2957, B2962, B2969, B2979, B2986, B2993, B2996, B3002, B3013, B3038, B3043, B3057;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2411: goto B2411;
      2441: goto B2441;
      2445: goto B2445;
      2460: goto B2460;
      2470: goto B2470;
      2474: goto B2474;
      2493: goto B2493;
      2509: goto B2509;
      2522: goto B2522;
      2539: goto B2539;
      2545: goto B2545;
      2558: goto B2558;
      2564: goto B2564;
      2583: goto B2583;
      2589: goto B2589;
      2595: goto B2595;
      2601: goto B2601;
      2614: goto B2614;
      2620: goto B2620;
      2626: goto B2626;
      2632: goto B2632;
      2634: goto B2634;
      2639: goto B2639;
      2646: goto B2646;
      2668: goto B2668;
      2673: goto B2673;
      2676: goto B2676;
      2681: goto B2681;
      2686: goto B2686;
      2689: goto B2689;
      2692: goto B2692;
      2698: goto B2698;
      2704: goto B2704;
      2739: goto B2739;
      2750: goto B2750;
      2753: goto B2753;
      2762: goto B2762;
      2765: goto B2765;
      2800: goto B2800;
      2806: goto B2806;
      2812: goto B2812;
      2819: goto B2819;
      2828: goto B2828;
      2833: goto B2833;
      2835: goto B2835;
      2842: goto B2842;
      2847: goto B2847;
      2849: goto B2849;
      2852: goto B2852;
      2861: goto B2861;
      2880: goto B2880;
      2894: goto B2894;
      2914: goto B2914;
      2924: goto B2924;
      2931: goto B2931;
      2939: goto B2939;
      2944: goto B2944;
      2950: goto B2950;
      2957: goto B2957;
      2962: goto B2962;
      2969: goto B2969;
      2979: goto B2979;
      2986: goto B2986;
      2993: goto B2993;
      2996: goto B2996;
      3002: goto B3002;
      3013: goto B3013;
      3038: goto B3038;
      3043: goto B3043;
      3057: goto B3057;
    else D.Trap('invalid continuation') end;
  B2411:
    D.SaveValues();
    D.Reserve(11);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    v5 := D.ExternalWord(D.Target(1),3);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (8));
    v8 := D.ExternalWord(D.Target(4),2);
    v9 := LongInt(Int64(v8) + (2));
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := Ord(v10 > v12);
    if v13=0 then begin D.Step(2445); goto B2445 end else begin D.Step(2441); goto B2441 end;
  B2441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2445); goto B2445 end;
  B2445:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v1) * (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 2460;
    D.Invoke(D.Target(4),20);
    Exit;
  B2460:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(2474); goto B2474 end else begin D.Step(2470); goto B2470 end;
  B2470:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(2474); goto B2474 end;
  B2474:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.ExternalWord(D.Target(4),3);
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v6) + (14));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2493;
    D.Invoke(D.Target(1),1);
    Exit;
  B2493:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2509;
    D.Invoke(D.Target(4),2);
    Exit;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2522;
    D.Invoke(D.Target(4),10);
    Exit;
  B2522:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.ExternalWord(D.Target(4),3);
    v8 := LongInt(Int64(v7) + (6));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2539;
    D.Invoke(D.Target(4),10);
    Exit;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2545;
    D.Invoke(D.Target(4),2);
    Exit;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2558;
    D.Invoke(D.Target(4),11);
    Exit;
  B2558:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2564;
    D.Invoke(D.Target(4),1);
    Exit;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.ExternalWord(D.Target(4),3);
    v9 := LongInt(Int64(v8) + (6));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2583;
    D.Invoke(D.Target(4),11);
    Exit;
  B2583:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2589;
    D.Invoke(D.Target(4),2);
    Exit;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2595;
    D.Invoke(D.Target(4),1);
    Exit;
  B2595:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2601;
    D.Invoke(D.Target(4),4);
    Exit;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := LongInt(Int64(10) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2614;
    D.Invoke(D.Target(4),17);
    Exit;
  B2614:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2620;
    D.Invoke(D.Target(4),2);
    Exit;
  B2620:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2626;
    D.Invoke(D.Target(4),1);
    Exit;
  B2626:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2632;
    D.Invoke(D.Target(4),4);
    Exit;
  B2632:
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(2634); goto B2634 end;
  B2634:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2673); goto B2673 end else begin D.Step(2639); goto B2639 end;
  B2639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2673); goto B2673 end else begin D.Step(2646); goto B2646 end;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := LongInt(Int64(v5) + (2));
    v7 := LongInt(Int64(v4) * (v6));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v9,v10)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    D.ResultWord(5);
    D.ResultWord(v12);
    PC := 2668;
    D.Invoke(D.Target(4),16);
    Exit;
  B2668:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2634); goto B2634 end;
  B2673:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 2676;
    D.Enter(12,D.Frame^);
    Exit;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 2681;
    D.Invoke(D.Target(1),5);
    Exit;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2686); goto B2686 end;
  B2686:
    v1 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2689); goto B2689 end;
  B2689:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(2692); goto B2692 end;
  B2692:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2698;
    D.Invoke(D.Target(4),1);
    Exit;
  B2698:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2704;
    D.Invoke(D.Target(4),2);
    Exit;
  B2704:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.ExternalWord(D.Target(4),2);
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.ExternalWord(D.Target(4),2);
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.ExternalWord(D.Target(4),3);
    v18 := LongInt(Int64(5) + (v17));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(4);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 2739;
    D.Invoke(D.Target(4),11);
    Exit;
  B2739:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 2750;
    D.Invoke(D.Target(1),3);
    Exit;
  B2750:
    PC := 2753;
    D.Invoke(D.Target(1),15);
    Exit;
  B2753:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Check(D.Frame^+18);
    v3 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2762;
    D.Invoke(D.Target(1),16);
    Exit;
  B2762:
    PC := 2765;
    D.Invoke(D.Target(1),17);
    Exit;
  B2765:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.ExternalWord(D.Target(4),2);
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.ExternalWord(D.Target(4),2);
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.ExternalWord(D.Target(4),3);
    v18 := LongInt(Int64(5) + (v17));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(4);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 2800;
    D.Invoke(D.Target(4),11);
    Exit;
  B2800:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2806;
    D.Invoke(D.Target(4),1);
    Exit;
  B2806:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2812;
    D.Invoke(D.Target(4),2);
    Exit;
  B2812:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 = 13);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3043); goto B3043 end else begin D.Step(2819); goto B2819 end;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2833); goto B2833 end end else begin D.Step(2828); goto B2828 end;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 < 128);
    D.ResultWord(v2);
    begin D.Step(2833); goto B2833 end;
  B2833:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2847); goto B2847 end end else begin D.Step(2835); goto B2835 end;
  B2835:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 192);
    if v2=0 then begin D.Step(2924); goto B2924 end else begin D.Step(2842); goto B2842 end;
  B2842:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2847); goto B2847 end;
  B2847:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2924); goto B2924 end else begin D.Step(2849); goto B2849 end;
  B2849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(2852); goto B2852 end;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(2880); goto B2880 end else begin D.Step(2861); goto B2861 end;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v8);
    v9 := D.Check(D.Frame^+17);
    Dec(D.Words[D.Check(v9)],1);
    begin D.Step(2852); goto B2852 end;
  B2880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(2996); goto B2996 end else begin D.Step(2894); goto B2894 end;
  B2894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+20)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+15)] := v7;
    v8 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 >= v10);
    if v11=0 then begin D.Step(2996); goto B2996 end else begin D.Step(2914); goto B2914 end;
  B2914:
    v1 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(2996); goto B2996 end;
  B2924:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 = 131);
    if v2=0 then begin D.Step(2962); goto B2962 end else begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2962); goto B2962 end else begin D.Step(2939); goto B2939 end;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(2957); goto B2957 end else begin D.Step(2944); goto B2944 end;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2957); goto B2957 end else begin D.Step(2950); goto B2950 end;
  B2950:
    v1 := D.Check(D.Frame^+16);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(2996); goto B2996 end;
  B2957:
    v1 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2996); goto B2996 end;
  B2962:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 = 130);
    if v2=0 then begin D.Step(2996); goto B2996 end else begin D.Step(2969); goto B2969 end;
  B2969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    if v6=0 then begin D.Step(2996); goto B2996 end else begin D.Step(2979); goto B2979 end;
  B2979:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(2993); goto B2993 end else begin D.Step(2986); goto B2986 end;
  B2986:
    v1 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(2996); goto B2996 end;
  B2993:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2996); goto B2996 end;
  B2996:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2692); goto B2692 end else begin D.Step(3002); goto B3002 end;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    if v6=0 then begin D.Step(2692); goto B2692 end else begin D.Step(3013); goto B3013 end;
  B3013:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := LongInt(Int64(v5) + (2));
    v7 := LongInt(Int64(v4) * (v6));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Bytes[D.ByteIndex(v9,v12)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    D.ResultWord(5);
    D.ResultWord(v14);
    PC := 3038;
    D.Invoke(D.Target(4),16);
    Exit;
  B3038:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2996); goto B2996 end;
  B3043:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(0);
    v6 := D.Check(D.Frame^+19);
    D.ResultWord(v6);
    PC := 3057;
    D.Invoke(D.Target(1),2);
    Exit;
  B3057:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3058, B3092, B3107, B3117, B3131, B3138, B3141, B3146, B3158, B3180, B3187, B3190, B3200, B3209, B3214, B3241, B3251, B3256, B3270, B3275, B3287, B3315, B3327, B3332, B3346, B3370, B3378, B3386, B3390, B3405, B3414, B3421, B3426, B3428, B3445, B3454, B3460, B3472, B3477, B3479, B3485, B3497, B3502;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3058: goto B3058;
      3092: goto B3092;
      3107: goto B3107;
      3117: goto B3117;
      3131: goto B3131;
      3138: goto B3138;
      3141: goto B3141;
      3146: goto B3146;
      3158: goto B3158;
      3180: goto B3180;
      3187: goto B3187;
      3190: goto B3190;
      3200: goto B3200;
      3209: goto B3209;
      3214: goto B3214;
      3241: goto B3241;
      3251: goto B3251;
      3256: goto B3256;
      3270: goto B3270;
      3275: goto B3275;
      3287: goto B3287;
      3315: goto B3315;
      3327: goto B3327;
      3332: goto B3332;
      3346: goto B3346;
      3370: goto B3370;
      3378: goto B3378;
      3386: goto B3386;
      3390: goto B3390;
      3405: goto B3405;
      3414: goto B3414;
      3421: goto B3421;
      3426: goto B3426;
      3428: goto B3428;
      3445: goto B3445;
      3454: goto B3454;
      3460: goto B3460;
      3472: goto B3472;
      3477: goto B3477;
      3479: goto B3479;
      3485: goto B3485;
      3497: goto B3497;
      3502: goto B3502;
    else D.Trap('invalid continuation') end;
  B3058:
    D.SaveValues();
    D.Reserve(11);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v7 := D.Reserve(2);
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    D.Words[D.Check(Int64(v7)+0)] := 4095;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 3092;
    D.Invoke(D.Target(2),4);
    Exit;
  B3092:
    D.Release(2);
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 10;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    begin D.Step(3107); goto B3107 end;
  B3107:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3146); goto B3146 end else begin D.Step(3117); goto B3117 end;
  B3117:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(4095);
    D.ResultWord(v4);
    PC := 3131;
    D.Invoke(D.Target(4),20);
    Exit;
  B3131:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3141); goto B3141 end else begin D.Step(3138); goto B3138 end;
  B3138:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(3141); goto B3141 end;
  B3141:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3214); goto B3214 end;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 30);
    if v4=0 then begin D.Step(3209); goto B3209 end else begin D.Step(3158); goto B3158 end;
  B3158:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(4095);
    D.ResultWord(v6);
    PC := 3180;
    D.Invoke(D.Target(4),20);
    Exit;
  B3180:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3190); goto B3190 end else begin D.Step(3187); goto B3187 end;
  B3187:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(3190); goto B3190 end;
  B3190:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2 > 31);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3214); goto B3214 end else begin D.Step(3200); goto B3200 end;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(3209); goto B3209 end;
  B3209:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3107); goto B3107 end;
  B3214:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(4) + (v1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.ExternalWord(D.Target(4),5);
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3241;
    D.Invoke(D.Target(1),1);
    Exit;
  B3241:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v5);
    PC := 3251;
    D.Enter(12,D.Frame^);
    Exit;
  B3251:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3256;
    D.Invoke(D.Target(4),2);
    Exit;
  B3256:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3270;
    D.Invoke(D.Target(4),10);
    Exit;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3275;
    D.Invoke(D.Target(4),4);
    Exit;
  B3275:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3327); goto B3327 end else begin D.Step(3287); goto B3287 end;
  B3287:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v3) * (v5));
    v7 := LongInt(Int64(v2) - (v6));
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+14)];
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.ResultWord(2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(4095);
    D.ResultWord(v12);
    PC := 3315;
    D.Invoke(D.Target(4),18);
    Exit;
  B3315:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3287); goto B3287 end else begin D.Step(3327); goto B3327 end;
  B3327:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3332;
    D.Invoke(D.Target(4),2);
    Exit;
  B3332:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3346;
    D.Invoke(D.Target(4),11);
    Exit;
  B3346:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) - (v3));
    v5 := KronosDivide(v4,3,kdDiv);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.ExternalWord(D.Target(4),4);
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v11);
    D.ResultWord(15);
    PC := 3370;
    D.Invoke(D.Target(4),2);
    Exit;
  B3370:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(32);
    PC := 3378;
    D.Invoke(D.Target(4),13);
    Exit;
  B3378:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(28);
    PC := 3386;
    D.Invoke(D.Target(4),13);
    Exit;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3390;
    D.Invoke(D.Target(1),5);
    Exit;
  B3390:
    D.Store(3);
    v1 := D.Check(D.Frame^-1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^-1);
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3405;
    D.Invoke(D.Target(1),11);
    Exit;
  B3405:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 150);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3426); goto B3426 end end else begin D.Step(3414); goto B3414 end;
  B3414:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 151);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3426); goto B3426 end end else begin D.Step(3421); goto B3421 end;
  B3421:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 141);
    D.ResultWord(v2);
    begin D.Step(3426); goto B3426 end;
  B3426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3390); goto B3390 end else begin D.Step(3428); goto B3428 end;
  B3428:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^-1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 2);
    if v9=0 then begin D.Step(3390); goto B3390 end else begin D.Step(3445); goto B3445 end;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3390); goto B3390 end else begin D.Step(3454); goto B3454 end;
  B3454:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3479); goto B3479 end else begin D.Step(3460); goto B3460 end;
  B3460:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(3479); goto B3479 end else begin D.Step(3472); goto B3472 end;
  B3472:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 3477;
    D.Invoke(D.Target(1),2);
    Exit;
  B3477:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3479:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3390); goto B3390 end else begin D.Step(3485); goto B3485 end;
  B3485:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(3390); goto B3390 end else begin D.Step(3497); goto B3497 end;
  B3497:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 3502;
    D.Invoke(D.Target(1),2);
    Exit;
  B3502:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B3504, B3519, B3526, B3531, B3535, B3549, B3566, B3573, B3582, B3587, B3601, B3616, B3625, B3630, B3632, B3637, B3638, B3647, B3654, B3656, B3667, B3671, B3681, B3691, B3695, B3700, B3705, B3715, B3722, B3726, B3751, B3756, B3764, B3902, B3919, B3933, B3937;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63: LongInt;
  begin
    case PC of
      3504: goto B3504;
      3519: goto B3519;
      3526: goto B3526;
      3531: goto B3531;
      3535: goto B3535;
      3549: goto B3549;
      3566: goto B3566;
      3573: goto B3573;
      3582: goto B3582;
      3587: goto B3587;
      3601: goto B3601;
      3616: goto B3616;
      3625: goto B3625;
      3630: goto B3630;
      3632: goto B3632;
      3637: goto B3637;
      3638: goto B3638;
      3647: goto B3647;
      3654: goto B3654;
      3656: goto B3656;
      3667: goto B3667;
      3671: goto B3671;
      3681: goto B3681;
      3691: goto B3691;
      3695: goto B3695;
      3700: goto B3700;
      3705: goto B3705;
      3715: goto B3715;
      3722: goto B3722;
      3726: goto B3726;
      3751: goto B3751;
      3756: goto B3756;
      3764: goto B3764;
      3902: goto B3902;
      3919: goto B3919;
      3933: goto B3933;
      3937: goto B3937;
    else D.Trap('invalid continuation') end;
  B3504:
    D.Reserve(20);
    v1 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+22)] := 255;
    begin D.Step(3519); goto B3519 end;
  B3519:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+23)] := 7;
    begin D.Step(3526); goto B3526 end;
  B3526:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(3535); goto B3535 end else begin D.Step(3531); goto B3531 end;
  B3531:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (15));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3535); goto B3535 end;
  B3535:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RorDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+23)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3526); goto B3526 end else begin D.Step(3549); goto B3549 end;
  B3549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+22)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(3519); goto B3519 end else begin D.Step(3566); goto B3566 end;
  B3566:
    D.ResultWord(96);
    D.ResultWord(96);
    PC := 3573;
    D.Invoke(D.Target(1),1);
    Exit;
  B3573:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(Int64(v1)+9)] := 250;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    PC := 3582;
    D.Invoke(D.Target(1),5);
    Exit;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 3587;
    D.Invoke(D.Target(4),2);
    Exit;
  B3587:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+17)] := v4;
    begin D.Step(3601); goto B3601 end;
  B3601:
    D.Store(4);
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+16);
    v4 := D.Check(D.Frame^+17);
    v5 := D.Check(D.Frame^+21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3616;
    D.Invoke(D.Target(1),11);
    Exit;
  B3616:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3630); goto B3630 end end else begin D.Step(3625); goto B3625 end;
  B3625:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(3630); goto B3630 end;
  B3630:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3638); goto B3638 end else begin D.Step(3632); goto B3632 end;
  B3632:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 3637;
    D.Invoke(D.Target(1),2);
    Exit;
  B3637:
    D.ReturnFrame();
    Exit;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 > 1);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3654); goto B3654 end end else begin D.Step(3647); goto B3647 end;
  B3647:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 > 1);
    D.ResultWord(v5);
    begin D.Step(3654); goto B3654 end;
  B3654:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3601); goto B3601 end else begin D.Step(3656); goto B3656 end;
  B3656:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v3 < 12);
    if v4=0 then begin D.Step(3671); goto B3671 end else begin D.Step(3667); goto B3667 end;
  B3667:
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(3695); goto B3695 end;
  B3671:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (12));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(3691); goto B3691 end else begin D.Step(3681); goto B3681 end;
  B3681:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (24));
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(3695); goto B3695 end;
  B3691:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (12));
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(3695); goto B3695 end;
  B3695:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 < 12);
    if v2=0 then begin D.Step(3705); goto B3705 end else begin D.Step(3700); goto B3700 end;
  B3700:
    D.Words[D.Check(D.Frame^+15)] := 24;
    begin D.Step(3726); goto B3726 end;
  B3705:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (12));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(3722); goto B3722 end else begin D.Step(3715); goto B3715 end;
  B3715:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(3726); goto B3726 end;
  B3722:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (12));
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(3726); goto B3726 end;
  B3726:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := D.ExternalWord(D.Target(1),3);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.ExternalWord(D.Target(1),3);
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) * (v11));
    v13 := LongInt(Int64(v4) + (v12));
    D.Words[D.Check(D.Frame^+10)] := v13;
    PC := 3751;
    D.Invoke(D.Target(1),12);
    Exit;
  B3751:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+22)] := 3;
    begin D.Step(3756); goto B3756 end;
  B3756:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+23)] := 23;
    begin D.Step(3764); goto B3764 end;
  B3764:
    v1 := D.Check(D.Frame^+9);
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(8);
    D.BitField(False);
    v7 := D.Argument();
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Argument();
    v9 := D.Words[D.Check(Int64(v8)+(v7))];
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := LongInt(Int64(v12) + (8));
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(8);
    D.BitField(False);
    v14 := D.Argument();
    if (v14<0) or (v14>255) then D.Trap('range');
    v15 := D.Argument();
    v16 := D.Words[D.Check(Int64(v15)+(v14))];
    D.Words[D.Check(D.Frame^+19)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Check(Int64(v19)+16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v20);
    D.ResultWord(8);
    D.BitField(False);
    v21 := D.Argument();
    if (v21<0) or (v21>255) then D.Trap('range');
    v22 := D.Argument();
    v23 := D.Words[D.Check(Int64(v22)+(v21))];
    D.Words[D.Check(D.Frame^+20)] := v23;
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v24)+0)] := v25;
    v26 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v26)],1);
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v27)+0)] := v28;
    v29 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+8)];
    v31 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v30)+0)] := v31;
    v32 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v32)],1);
    v33 := D.Words[D.Check(D.Frame^+8)];
    v34 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v33)+0)] := v34;
    v35 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v35)],1);
    v36 := D.Words[D.Check(D.Frame^+8)];
    v37 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v36)+0)] := v37;
    v38 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v38)],1);
    v39 := D.Words[D.Check(D.Frame^+8)];
    v40 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v39)+0)] := v40;
    v41 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v41)],1);
    v42 := D.Words[D.Check(D.Frame^+8)];
    v43 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v42)+0)] := v43;
    v44 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v44)],1);
    v45 := D.Words[D.Check(D.Frame^+8)];
    v46 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v45)+0)] := v46;
    v47 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v47)],1);
    v48 := D.Words[D.Check(D.Frame^+8)];
    v49 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v48)+0)] := v49;
    v50 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v50)],1);
    v51 := D.Words[D.Check(D.Frame^+8)];
    v52 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v51)+0)] := v52;
    v53 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v53)],1);
    v54 := D.Words[D.Check(D.Frame^+8)];
    v55 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v54)+0)] := v55;
    v56 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v56)],1);
    v57 := D.Words[D.Check(D.Frame^+8)];
    v58 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v57)+0)] := v58;
    v59 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v59)],1);
    v60 := D.Words[D.Check(D.Frame^+5)];
    v61 := LongInt(Int64(v60) + (1));
    D.Words[D.Check(D.Frame^+5)] := v61;
    v62 := D.Words[D.Check(D.Frame^+23)];
    v63 := Ord(v61 > v62);
    if v63=0 then begin D.Step(3764); goto B3764 end else begin D.Step(3902); goto B3902 end;
  B3902:
    v1 := D.Check(D.Frame^+10);
    v2 := D.ExternalWord(D.Target(1),3);
    v3 := D.Words[D.Check(Int64(v2)+7)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+22)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(3756); goto B3756 end else begin D.Step(3919); goto B3919 end;
  B3919:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 3933;
    D.Invoke(D.Target(4),10);
    Exit;
  B3933:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 3937;
    D.Invoke(D.Target(1),4);
    Exit;
  B3937:
    begin D.Step(3601); goto B3601 end;
  end;
  procedure Routine15;
  label B3940, B3947, B3954, B3956, B3957, B3963, B3970, B3972, B3973, B3979, B3984, B3985, B3991, B3995;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3940: goto B3940;
      3947: goto B3947;
      3954: goto B3954;
      3956: goto B3956;
      3957: goto B3957;
      3963: goto B3963;
      3970: goto B3970;
      3972: goto B3972;
      3973: goto B3973;
      3979: goto B3979;
      3984: goto B3984;
      3985: goto B3985;
      3991: goto B3991;
      3995: goto B3995;
    else D.Trap('invalid continuation') end;
  B3940:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3954); goto B3954 end end else begin D.Step(3947); goto B3947 end;
  B3947:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 > v6);
    D.ResultWord(v7);
    begin D.Step(3954); goto B3954 end;
  B3954:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3957); goto B3957 end else begin D.Step(3956); goto B3956 end;
  B3956:
    D.ReturnFrame();
    Exit;
  B3957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3970); goto B3970 end end else begin D.Step(3963); goto B3963 end;
  B3963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 > v6);
    D.ResultWord(v7);
    begin D.Step(3970); goto B3970 end;
  B3970:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3973); goto B3973 end else begin D.Step(3972); goto B3972 end;
  B3972:
    D.ReturnFrame();
    Exit;
  B3973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2=0 then begin D.Step(3985); goto B3985 end else begin D.Step(3979); goto B3979 end;
  B3979:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3984;
    D.Invoke(D.Target(1),2);
    Exit;
  B3984:
    D.ReturnFrame();
    Exit;
  B3985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3991); goto B3991 end;
  B3991:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3995;
    D.Invoke(D.Target(1),7);
    Exit;
  B3995:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B3996, B4008, B4013, B4018, B4038, B4047, B4052, B4063, B4067, B4088, B4097, B4107;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3996: goto B3996;
      4008: goto B4008;
      4013: goto B4013;
      4018: goto B4018;
      4038: goto B4038;
      4047: goto B4047;
      4052: goto B4052;
      4063: goto B4063;
      4067: goto B4067;
      4088: goto B4088;
      4097: goto B4097;
      4107: goto B4107;
    else D.Trap('invalid continuation') end;
  B3996:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ResultWord(316);
    D.ResultWord(40);
    PC := 4008;
    D.Invoke(D.Target(1),1);
    Exit;
  B4008:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(4013); goto B4013 end;
  B4013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4018;
    D.Invoke(D.Target(4),2);
    Exit;
  B4018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) * (21));
    v4 := LongInt(Int64(v3) - (20));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) * (21));
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(38);
    PC := 4038;
    D.Invoke(D.Target(4),11);
    Exit;
  B4038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4013); goto B4013 end else begin D.Step(4047); goto B4047 end;
  B4047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4052;
    D.Invoke(D.Target(4),2);
    Exit;
  B4052:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(315);
    D.ResultWord(39);
    PC := 4063;
    D.Invoke(D.Target(4),10);
    Exit;
  B4063:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(4067); goto B4067 end;
  B4067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) * (21));
    v4 := LongInt(Int64(v3) - (21));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) * (21));
    v7 := LongInt(Int64(v6) - (21));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(38);
    PC := 4088;
    D.Invoke(D.Target(4),6);
    Exit;
  B4088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4067); goto B4067 end else begin D.Step(4097); goto B4097 end;
  B4097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,15);
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4107;
    D.Invoke(D.Target(1),5);
    Exit;
  B4107:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B4108, B4121, B4127, B4133, B4134, B4153, B4158, B4168, B4186, B4189, B4194, B4199, B4204, B4209, B4214, B4219, B4224, B4229, B4234, B4239, B4244, B4249, B4250, B4278, B4308, B4338, B4348, B4361;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4108: goto B4108;
      4121: goto B4121;
      4127: goto B4127;
      4133: goto B4133;
      4134: goto B4134;
      4153: goto B4153;
      4158: goto B4158;
      4168: goto B4168;
      4186: goto B4186;
      4189: goto B4189;
      4194: goto B4194;
      4199: goto B4199;
      4204: goto B4204;
      4209: goto B4209;
      4214: goto B4214;
      4219: goto B4219;
      4224: goto B4224;
      4229: goto B4229;
      4234: goto B4234;
      4239: goto B4239;
      4244: goto B4244;
      4249: goto B4249;
      4250: goto B4250;
      4278: goto B4278;
      4308: goto B4308;
      4338: goto B4338;
      4348: goto B4348;
      4361: goto B4361;
    else D.Trap('invalid continuation') end;
  B4108:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 150);
    if v3=0 then begin D.Step(4134); goto B4134 end else begin D.Step(4121); goto B4121 end;
  B4121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 151);
    if v2=0 then begin D.Step(4134); goto B4134 end else begin D.Step(4127); goto B4127 end;
  B4127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 141);
    if v2=0 then begin D.Step(4134); goto B4134 end else begin D.Step(4133); goto B4133 end;
  B4133:
    D.ReturnFrame();
    Exit;
  B4134:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := SarLongInt(v4,4 and 31);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := SarLongInt(v9,4 and 31);
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(4361); goto B4361 end else begin D.Step(4153); goto B4153 end;
  B4153:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(4361); goto B4361 end else begin D.Step(4158); goto B4158 end;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4168;
    D.Invoke(D.Target(1),13);
    Exit;
  B4168:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord((v7>=0) and (v7<=5));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(4249); goto B4249 end else begin D.Step(4186); goto B4186 end;
  B4186:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4189:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4250); goto B4250 end else begin D.Step(4194); goto B4194 end;
  B4194:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4250); goto B4250 end;
  B4199:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(4250); goto B4250 end else begin D.Step(4204); goto B4204 end;
  B4204:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4250); goto B4250 end;
  B4209:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4250); goto B4250 end else begin D.Step(4214); goto B4214 end;
  B4214:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4250); goto B4250 end;
  B4219:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(4250); goto B4250 end else begin D.Step(4224); goto B4224 end;
  B4224:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4250); goto B4250 end;
  B4229:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4250); goto B4250 end else begin D.Step(4234); goto B4234 end;
  B4234:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4250); goto B4250 end;
  B4239:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(4250); goto B4250 end else begin D.Step(4244); goto B4244 end;
  B4244:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4250); goto B4250 end;
  B4249:
    v1 := D.Argument();
    begin D.Step(4250); goto B4250 end;
  B4250:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Pool()+2;
    D.ResultWord(98);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 4278;
    D.Invoke(D.Target(4),19);
    Exit;
  B4278:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Pool()+3;
    D.ResultWord(114);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 4308;
    D.Invoke(D.Target(4),19);
    Exit;
  B4308:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Pool()+4;
    D.ResultWord(130);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 4338;
    D.Invoke(D.Target(4),19);
    Exit;
  B4338:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(96);
    D.ResultWord(48);
    PC := 4348;
    D.Invoke(D.Target(1),3);
    Exit;
  B4348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 4361;
    D.Invoke(D.Target(1),14);
    Exit;
  B4361:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B4362, B4374, B4379, B4389, B4394, B4398, B4410, B4423, B4432, B4462, B4494, B4526, B4533, B4549, B4558, B4568;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4362: goto B4362;
      4374: goto B4374;
      4379: goto B4379;
      4389: goto B4389;
      4394: goto B4394;
      4398: goto B4398;
      4410: goto B4410;
      4423: goto B4423;
      4432: goto B4432;
      4462: goto B4462;
      4494: goto B4494;
      4526: goto B4526;
      4533: goto B4533;
      4549: goto B4549;
      4558: goto B4558;
      4568: goto B4568;
    else D.Trap('invalid continuation') end;
  B4362:
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ResultWord(256);
    D.ResultWord(176);
    PC := 4374;
    D.Invoke(D.Target(1),1);
    Exit;
  B4374:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(4379); goto B4379 end;
  B4379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4389;
    D.Invoke(D.Target(1),13);
    Exit;
  B4389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 4394;
    D.Invoke(D.Target(4),2);
    Exit;
  B4394:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 5;
    begin D.Step(4398); goto B4398 end;
  B4398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(16);
    PC := 4410;
    D.Invoke(D.Target(4),13);
    Exit;
  B4410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := D.Check(Int64(v5)+16);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(12);
    PC := 4423;
    D.Invoke(D.Target(4),13);
    Exit;
  B4423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4398); goto B4398 end else begin D.Step(4432); goto B4432 end;
  B4432:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Pool()+11;
    D.ResultWord(98);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := SarLongInt(v8,2 and 31);
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 4462;
    D.Invoke(D.Target(4),19);
    Exit;
  B4462:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Pool()+12;
    D.ResultWord(114);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := SarLongInt(v8,2 and 31);
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 4494;
    D.Invoke(D.Target(4),19);
    Exit;
  B4494:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Pool()+13;
    D.ResultWord(130);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := SarLongInt(v8,2 and 31);
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 4526;
    D.Invoke(D.Target(4),19);
    Exit;
  B4526:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4533;
    D.Invoke(D.Target(4),2);
    Exit;
  B4533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v5) + (15));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(144);
    D.ResultWord(v6);
    D.ResultWord(175);
    PC := 4549;
    D.Invoke(D.Target(4),11);
    Exit;
  B4549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4379); goto B4379 end else begin D.Step(4558); goto B4558 end;
  B4558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,16);
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4568;
    D.Invoke(D.Target(1),5);
    Exit;
  B4568:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B4569, B4585, B4600, B4608, B4643, B4651, B4659, B4696, B4704, B4739, B4765, B4775, B4787, B4796, B4804, B4814, B4850;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      4569: goto B4569;
      4585: goto B4585;
      4600: goto B4600;
      4608: goto B4608;
      4643: goto B4643;
      4651: goto B4651;
      4659: goto B4659;
      4696: goto B4696;
      4704: goto B4704;
      4739: goto B4739;
      4765: goto B4765;
      4775: goto B4775;
      4787: goto B4787;
      4796: goto B4796;
      4804: goto B4804;
      4814: goto B4814;
      4850: goto B4850;
    else D.Trap('invalid continuation') end;
  B4569:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 4585;
    D.Invoke(D.Target(4),4);
    Exit;
  B4585:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (4));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    D.ResultWord(3);
    PC := 4600;
    D.Invoke(D.Target(4),1);
    Exit;
  B4600:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 4608;
    D.Invoke(D.Target(4),2);
    Exit;
  B4608:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (3));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (3));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v12) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) - (2));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+8)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v17);
    D.ResultWord(v24);
    PC := 4643;
    D.Invoke(D.Target(4),11);
    Exit;
  B4643:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4651;
    D.Invoke(D.Target(4),1);
    Exit;
  B4651:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 4659;
    D.Invoke(D.Target(4),2);
    Exit;
  B4659:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (3));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) - (2));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) - (3));
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v13) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) - (2));
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := D.Words[D.Check(Int64(v22)+8)];
    v24 := LongInt(Int64(v21) + (v23));
    v25 := LongInt(Int64(v24) - (2));
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v18);
    D.ResultWord(v25);
    PC := 4696;
    D.Invoke(D.Target(4),11);
    Exit;
  B4696:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4704;
    D.Invoke(D.Target(4),2);
    Exit;
  B4704:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (3));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (3));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v12) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) - (2));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+8)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v17);
    D.ResultWord(v24);
    PC := 4739;
    D.Invoke(D.Target(4),10);
    Exit;
  B4739:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+14;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4765;
    D.Invoke(D.Target(2),4);
    Exit;
  B4765:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    PC := 4775;
    D.Invoke(D.Target(4),20);
    Exit;
  B4775:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (4));
    v6 := Ord(v1 <= v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4796); goto B4796 end else begin D.Step(4787); goto B4787 end;
  B4787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,10,kdQuot);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(4739); goto B4739 end;
  B4796:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 4804;
    D.Invoke(D.Target(4),1);
    Exit;
  B4804:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 2 xor (v4);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4814;
    D.Invoke(D.Target(4),2);
    Exit;
  B4814:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (3));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := LongInt(Int64(v14) - (2));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+8)];
    v19 := D.ExternalWord(D.Target(4),3);
    v20 := LongInt(Int64(v18) - (v19));
    v21 := SarLongInt(v20,1 and 31);
    v22 := LongInt(Int64(v16) + (v21));
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v13);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(79);
    PC := 4850;
    D.Invoke(D.Target(4),17);
    Exit;
  B4850:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B4851, B4858, B4862, B4863, B4866, B4872, B4876, B4879, B4884, B4892, B4895, B4904, B4907, B4910, B4915, B4919, B4921, B4926, B4932, B4936, B4939, B4944, B4951, B4957, B4964, B4969, B4975, B4979, B4985, B4991, B4996, B5005, B5016, B5025, B5036, B5042, B5047, B5053, B5056, B5060, B5068;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4851: goto B4851;
      4858: goto B4858;
      4862: goto B4862;
      4863: goto B4863;
      4866: goto B4866;
      4872: goto B4872;
      4876: goto B4876;
      4879: goto B4879;
      4884: goto B4884;
      4892: goto B4892;
      4895: goto B4895;
      4904: goto B4904;
      4907: goto B4907;
      4910: goto B4910;
      4915: goto B4915;
      4919: goto B4919;
      4921: goto B4921;
      4926: goto B4926;
      4932: goto B4932;
      4936: goto B4936;
      4939: goto B4939;
      4944: goto B4944;
      4951: goto B4951;
      4957: goto B4957;
      4964: goto B4964;
      4969: goto B4969;
      4975: goto B4975;
      4979: goto B4979;
      4985: goto B4985;
      4991: goto B4991;
      4996: goto B4996;
      5005: goto B5005;
      5016: goto B5016;
      5025: goto B5025;
      5036: goto B5036;
      5042: goto B5042;
      5047: goto B5047;
      5053: goto B5053;
      5056: goto B5056;
      5060: goto B5060;
      5068: goto B5068;
    else D.Trap('invalid continuation') end;
  B4851:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4863); goto B4863 end else begin D.Step(4858); goto B4858 end;
  B4858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4862;
    D.Enter(18,D.Frame^);
    Exit;
  B4862:
    D.ReturnFrame();
    Exit;
  B4863:
    PC := 4866;
    D.Invoke(D.Target(1),12);
    Exit;
  B4866:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(4876); goto B4876 end else begin D.Step(4872); goto B4872 end;
  B4872:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(4879); goto B4879 end;
  B4876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(4879); goto B4879 end;
  B4879:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 4884;
    D.Enter(18,D.Frame^);
    Exit;
  B4884:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4892;
    D.Invoke(D.Target(1),3);
    Exit;
  B4892:
    PC := 4895;
    D.Invoke(D.Target(1),15);
    Exit;
  B4895:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4904;
    D.Invoke(D.Target(1),16);
    Exit;
  B4904:
    PC := 4907;
    D.Invoke(D.Target(1),17);
    Exit;
  B4907:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(4892); goto B4892 end else begin D.Step(4910); goto B4910 end;
  B4910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4919); goto B4919 end end else begin D.Step(4915); goto B4915 end;
  B4915:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 141);
    D.ResultWord(v2);
    begin D.Step(4919); goto B4919 end;
  B4919:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4926); goto B4926 end else begin D.Step(4921); goto B4921 end;
  B4921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5036); goto B5036 end;
  B4926:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4936); goto B4936 end end else begin D.Step(4932); goto B4932 end;
  B4932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(4936); goto B4936 end;
  B4936:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5036); goto B5036 end else begin D.Step(4939); goto B4939 end;
  B4939:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(4951); goto B4951 end else begin D.Step(4944); goto B4944 end;
  B4944:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := KronosDivide(v1,10,kdQuot);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(4879); goto B4879 end;
  B4951:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(4969); goto B4969 end else begin D.Step(4957); goto B4957 end;
  B4957:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4879); goto B4879 end else begin D.Step(4964); goto B4964 end;
  B4964:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(4879); goto B4879 end;
  B4969:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(4979); goto B4979 end else begin D.Step(4975); goto B4975 end;
  B4975:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(4879); goto B4879 end;
  B4979:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(4879); goto B4879 end else begin D.Step(4985); goto B4985 end;
  B4985:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(4879); goto B4879 end else begin D.Step(4991); goto B4991 end;
  B4991:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5016); goto B5016 end else begin D.Step(4996); goto B4996 end;
  B4996:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 214748368);
    if v2=0 then begin D.Step(4879); goto B4879 end else begin D.Step(5005); goto B5005 end;
  B5005:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(4879); goto B4879 end;
  B5016:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > -214748368);
    if v2=0 then begin D.Step(4879); goto B4879 end else begin D.Step(5025); goto B5025 end;
  B5025:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(4879); goto B4879 end;
  B5036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5047); goto B5047 end else begin D.Step(5042); goto B5042 end;
  B5042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5056); goto B5056 end;
  B5047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5056); goto B5056 end else begin D.Step(5053); goto B5053 end;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5056); goto B5056 end;
  B5056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5060;
    D.Enter(18,D.Frame^);
    Exit;
  B5060:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5068;
    D.Invoke(D.Target(1),3);
    Exit;
  B5068:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B5069, B5086, B5101, B5109, B5126, B5134, B5142, B5159, B5167, B5175, B5194, B5204, B5241, B5251, B5258, B5276, B5277, B5296;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5069: goto B5069;
      5086: goto B5086;
      5101: goto B5101;
      5109: goto B5109;
      5126: goto B5126;
      5134: goto B5134;
      5142: goto B5142;
      5159: goto B5159;
      5167: goto B5167;
      5175: goto B5175;
      5194: goto B5194;
      5204: goto B5204;
      5241: goto B5241;
      5251: goto B5251;
      5258: goto B5258;
      5276: goto B5276;
      5277: goto B5277;
      5296: goto B5296;
    else D.Trap('invalid continuation') end;
  B5069:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 5086;
    D.Invoke(D.Target(4),4);
    Exit;
  B5086:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    D.ResultWord(3);
    PC := 5101;
    D.Invoke(D.Target(4),1);
    Exit;
  B5101:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 5109;
    D.Invoke(D.Target(4),2);
    Exit;
  B5109:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(Int64(v7)+74);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v10) + (14));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 5126;
    D.Invoke(D.Target(4),11);
    Exit;
  B5126:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5134;
    D.Invoke(D.Target(4),1);
    Exit;
  B5134:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5142;
    D.Invoke(D.Target(4),2);
    Exit;
  B5142:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(Int64(v7)+74);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v10) + (14));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 5159;
    D.Invoke(D.Target(4),10);
    Exit;
  B5159:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 5167;
    D.Invoke(D.Target(4),1);
    Exit;
  B5167:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 5175;
    D.Invoke(D.Target(4),2);
    Exit;
  B5175:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(Int64(v8)+74);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v11) + (13));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 5194;
    D.Invoke(D.Target(4),11);
    Exit;
  B5194:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 2 xor (v4);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5204;
    D.Invoke(D.Target(4),2);
    Exit;
  B5204:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+15;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := KronosDivide(v6,100,kdQuot);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := KronosDivide(v8,100,kdRem);
    v10 := Abs(v9);
    D.Words[D.Check(Int64(v5)+1)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 5241;
    D.Invoke(D.Target(2),4);
    Exit;
  B5241:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    PC := 5251;
    D.Invoke(D.Target(4),20);
    Exit;
  B5251:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 > 72);
    if v2=0 then begin D.Step(5277); goto B5277 end else begin D.Step(5258); goto B5258 end;
  B5258:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Pool()+17;
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(7);
    PC := 5276;
    D.Invoke(D.Target(4),17);
    Exit;
  B5276:
    D.ReturnFrame();
    Exit;
  B5277:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+73);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(79);
    PC := 5296;
    D.Invoke(D.Target(4),17);
    Exit;
  B5296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B5297, B5306, B5313, B5323, B5326, B5335, B5338, B5341, B5346, B5350, B5352, B5354, B5360, B5364, B5366, B5368, B5373, B5382, B5388, B5396, B5403, B5409, B5414, B5420, B5426, B5439, B5445, B5451, B5454, B5481, B5496, B5511, B5517, B5527, B5554, B5566;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5297: goto B5297;
      5306: goto B5306;
      5313: goto B5313;
      5323: goto B5323;
      5326: goto B5326;
      5335: goto B5335;
      5338: goto B5338;
      5341: goto B5341;
      5346: goto B5346;
      5350: goto B5350;
      5352: goto B5352;
      5354: goto B5354;
      5360: goto B5360;
      5364: goto B5364;
      5366: goto B5366;
      5368: goto B5368;
      5373: goto B5373;
      5382: goto B5382;
      5388: goto B5388;
      5396: goto B5396;
      5403: goto B5403;
      5409: goto B5409;
      5414: goto B5414;
      5420: goto B5420;
      5426: goto B5426;
      5439: goto B5439;
      5445: goto B5445;
      5451: goto B5451;
      5454: goto B5454;
      5481: goto B5481;
      5496: goto B5496;
      5511: goto B5511;
      5517: goto B5517;
      5527: goto B5527;
      5554: goto B5554;
      5566: goto B5566;
    else D.Trap('invalid continuation') end;
  B5297:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    PC := 5306;
    D.Invoke(D.Target(1),12);
    Exit;
  B5306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 5313;
    D.Enter(19,v4);
    Exit;
  B5313:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(15);
    PC := 5323;
    D.Invoke(D.Target(1),3);
    Exit;
  B5323:
    PC := 5326;
    D.Invoke(D.Target(1),15);
    Exit;
  B5326:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5335;
    D.Invoke(D.Target(1),16);
    Exit;
  B5335:
    PC := 5338;
    D.Invoke(D.Target(1),17);
    Exit;
  B5338:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(5323); goto B5323 end else begin D.Step(5341); goto B5341 end;
  B5341:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5350); goto B5350 end end else begin D.Step(5346); goto B5346 end;
  B5346:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 141);
    D.ResultWord(v2);
    begin D.Step(5350); goto B5350 end;
  B5350:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5354); goto B5354 end else begin D.Step(5352); goto B5352 end;
  B5352:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5354:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5364); goto B5364 end end else begin D.Step(5360); goto B5360 end;
  B5360:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(5364); goto B5364 end;
  B5364:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5368); goto B5368 end else begin D.Step(5366); goto B5366 end;
  B5366:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5368:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(5382); goto B5382 end else begin D.Step(5373); goto B5373 end;
  B5373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,10,kdQuot);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(5306); goto B5306 end;
  B5382:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(5403); goto B5403 end else begin D.Step(5388); goto B5388 end;
  B5388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5396); goto B5396 end;
  B5396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(5306); goto B5306 end;
  B5403:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(5414); goto B5414 end else begin D.Step(5409); goto B5409 end;
  B5409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(5306); goto B5306 end;
  B5414:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(5439); goto B5439 end else begin D.Step(5420); goto B5420 end;
  B5420:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+9)] := v2;
    if v2=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5426); goto B5426 end;
  B5426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdQuot);
    v4 := LongInt(Int64(v3) * (100));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(5306); goto B5306 end;
  B5439:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5445); goto B5445 end;
  B5445:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5451); goto B5451 end;
  B5451:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5511); goto B5511 end else begin D.Step(5454); goto B5454 end;
  B5454:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdRem);
    v4 := Abs(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := LongInt(Int64(v4) * (10));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (48));
    v9 := KronosDivide(v8,100,kdRem);
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(5496); goto B5496 end else begin D.Step(5481); goto B5481 end;
  B5481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdQuot);
    v4 := LongInt(Int64(v3) * (100));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    begin D.Step(5306); goto B5306 end;
  B5496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdQuot);
    v4 := LongInt(Int64(v3) * (100));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    begin D.Step(5306); goto B5306 end;
  B5511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5554); goto B5554 end else begin D.Step(5517); goto B5517 end;
  B5517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 1000000);
    if v3=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5527); goto B5527 end;
  B5527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdRem);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := KronosDivide(v5,100,kdQuot);
    v7 := LongInt(Int64(v6) * (10));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) - (48));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) * (100));
    v12 := LongInt(Int64(v3) + (v11));
    D.Words[D.Check(Int64(v1)+0)] := v12;
    begin D.Step(5306); goto B5306 end;
  B5554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    v4 := Ord(v3 < 1000000);
    if v4=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5566); goto B5566 end;
  B5566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdRem);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := KronosDivide(v5,100,kdQuot);
    v7 := LongInt(Int64(v6) * (10));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) - (48));
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) * (100));
    v12 := LongInt(Int64(v3) + (v11));
    D.Words[D.Check(Int64(v1)+0)] := v12;
    begin D.Step(5306); goto B5306 end;
  end;
  procedure Routine9;
  label B5594, B5599, B5601, B5606, B5612, B5618, B5633, B5639, B5645, B5660, B5666, B5672, B5678, B5694, B5710, B5725, B5742, B5744, B5749, B5754, B5756, B5758, B5764, B5772, B5778, B5782, B5788, B5801, B5803, B5809, B5811, B5822, B5837, B5854, B5861, B5863, B5871, B5879, B5885, B5889, B5895, B5908, B5910, B5918, B5920, B5931, B5946, B5963, B5970, B5972;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5594: goto B5594;
      5599: goto B5599;
      5601: goto B5601;
      5606: goto B5606;
      5612: goto B5612;
      5618: goto B5618;
      5633: goto B5633;
      5639: goto B5639;
      5645: goto B5645;
      5660: goto B5660;
      5666: goto B5666;
      5672: goto B5672;
      5678: goto B5678;
      5694: goto B5694;
      5710: goto B5710;
      5725: goto B5725;
      5742: goto B5742;
      5744: goto B5744;
      5749: goto B5749;
      5754: goto B5754;
      5756: goto B5756;
      5758: goto B5758;
      5764: goto B5764;
      5772: goto B5772;
      5778: goto B5778;
      5782: goto B5782;
      5788: goto B5788;
      5801: goto B5801;
      5803: goto B5803;
      5809: goto B5809;
      5811: goto B5811;
      5822: goto B5822;
      5837: goto B5837;
      5854: goto B5854;
      5861: goto B5861;
      5863: goto B5863;
      5871: goto B5871;
      5879: goto B5879;
      5885: goto B5885;
      5889: goto B5889;
      5895: goto B5895;
      5908: goto B5908;
      5910: goto B5910;
      5918: goto B5918;
      5920: goto B5920;
      5931: goto B5931;
      5946: goto B5946;
      5963: goto B5963;
      5970: goto B5970;
      5972: goto B5972;
    else D.Trap('invalid continuation') end;
  B5594:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5601); goto B5601 end else begin D.Step(5599); goto B5599 end;
  B5599:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5601:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5744); goto B5744 end else begin D.Step(5606); goto B5606 end;
  B5606:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 5612;
    D.Invoke(D.Target(4),1);
    Exit;
  B5612:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 5618;
    D.Invoke(D.Target(4),2);
    Exit;
  B5618:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Check(Int64(v4)+219);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (14));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5633;
    D.Invoke(D.Target(4),11);
    Exit;
  B5633:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5639;
    D.Invoke(D.Target(4),1);
    Exit;
  B5639:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5645;
    D.Invoke(D.Target(4),2);
    Exit;
  B5645:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Check(Int64(v4)+219);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (14));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5660;
    D.Invoke(D.Target(4),11);
    Exit;
  B5660:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5666;
    D.Invoke(D.Target(4),1);
    Exit;
  B5666:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5672;
    D.Invoke(D.Target(4),2);
    Exit;
  B5672:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5678;
    D.Invoke(D.Target(4),4);
    Exit;
  B5678:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+76);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    PC := 5694;
    D.Invoke(D.Target(4),17);
    Exit;
  B5694:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+201);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 5710;
    D.Invoke(D.Target(4),17);
    Exit;
  B5710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := LongInt(Int64(v3) + (12));
    v5 := KronosDivide(v4,24,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 5725;
    D.Enter(19,D.Frame^);
    Exit;
  B5725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (125));
    v4 := D.Check(Int64(v3)+24);
    v5 := KronosDivide(v4,48,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Check(Int64(v6)+125);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 5742;
    D.Enter(19,D.Frame^);
    Exit;
  B5742:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5754); goto B5754 end end else begin D.Step(5749); goto B5749 end;
  B5749:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (15));
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(5754); goto B5754 end;
  B5754:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5758); goto B5758 end else begin D.Step(5756); goto B5756 end;
  B5756:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(5863); goto B5863 end else begin D.Step(5764); goto B5764 end;
  B5764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+75);
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5863); goto B5863 end else begin D.Step(5772); goto B5772 end;
  B5772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(5782); goto B5782 end else begin D.Step(5778); goto B5778 end;
  B5778:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(5803); goto B5803 end;
  B5782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(5801); goto B5801 end else begin D.Step(5788); goto B5788 end;
  B5788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := LongInt(Int64(v3) + (12));
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(5803); goto B5803 end;
  B5801:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5803:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5809;
    D.Enter(20,D.Frame^);
    Exit;
  B5809:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5822); goto B5822 end else begin D.Step(5811); goto B5811 end;
  B5811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (24));
    v4 := D.Check(Int64(v3)+25);
    v5 := KronosDivide(v4,50,kdDiv);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(5822); goto B5822 end;
  B5822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := LongInt(Int64(v3) + (12));
    v5 := KronosDivide(v4,24,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 5837;
    D.Enter(19,D.Frame^);
    Exit;
  B5837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (125));
    v4 := D.Check(Int64(v3)+24);
    v5 := KronosDivide(v4,48,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Check(Int64(v6)+125);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 5854;
    D.Enter(19,D.Frame^);
    Exit;
  B5854:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5861;
    D.Invoke(D.Target(1),3);
    Exit;
  B5861:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5863:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+125);
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(5972); goto B5972 end else begin D.Step(5871); goto B5871 end;
  B5871:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+200);
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5972); goto B5972 end else begin D.Step(5879); goto B5879 end;
  B5879:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(5889); goto B5889 end else begin D.Step(5885); goto B5885 end;
  B5885:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(5910); goto B5910 end;
  B5889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(5908); goto B5908 end else begin D.Step(5895); goto B5895 end;
  B5895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (125));
    v4 := D.Check(Int64(v3)+24);
    v5 := KronosDivide(v4,48,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(5910); goto B5910 end;
  B5908:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5910:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+125);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5918;
    D.Enter(20,D.Frame^);
    Exit;
  B5918:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5931); goto B5931 end else begin D.Step(5920); goto B5920 end;
  B5920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (48));
    v4 := D.Check(Int64(v3)+62);
    v5 := KronosDivide(v4,125,kdDiv);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(5931); goto B5931 end;
  B5931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := LongInt(Int64(v3) + (12));
    v5 := KronosDivide(v4,24,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 5946;
    D.Enter(19,D.Frame^);
    Exit;
  B5946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (125));
    v4 := D.Check(Int64(v3)+24);
    v5 := KronosDivide(v4,48,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Check(Int64(v6)+125);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 5963;
    D.Enter(19,D.Frame^);
    Exit;
  B5963:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5970;
    D.Invoke(D.Target(1),3);
    Exit;
  B5970:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5972:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B5974, B5982, B5985, B5993, B5996;
  var v1, v2: LongInt;
  begin
    case PC of
      5974: goto B5974;
      5982: goto B5982;
      5985: goto B5985;
      5993: goto B5993;
      5996: goto B5996;
    else D.Trap('invalid continuation') end;
  B5974:
    v1 := D.ExternalWord(D.Target(4),4);
    v2 := Ord(16 <> v1);
    if v2=0 then begin D.Step(5985); goto B5985 end else begin D.Step(5982); goto B5982 end;
  B5982:
    D.Trap('TRAP 72');
    Exit;
  B5985:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := Ord(16 <> v1);
    if v2=0 then begin D.Step(5996); goto B5996 end else begin D.Step(5993); goto B5993 end;
  B5993:
    D.Trap('TRAP 72');
    Exit;
  B5996:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    84..191: Routine12;
    192..348: Routine1;
    349..429: Routine2;
    430..610: Routine13;
    611..1022: Routine3;
    1023..1354: Routine14;
    1355..1815: Routine4;
    1816..2408: Routine5;
    2411..3057: Routine6;
    3058..3502: Routine7;
    3504..3937: Routine10;
    3940..3995: Routine15;
    3996..4107: Routine11;
    4108..4361: Routine16;
    4362..4568: Routine17;
    4569..4850: Routine18;
    4851..5068: Routine8;
    5069..5296: Routine19;
    5297..5566: Routine20;
    5594..5972: Routine9;
    5974..5996: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

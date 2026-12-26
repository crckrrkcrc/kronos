unit ExAot798_perc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/perc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init798(var Image: TCodeModule);
procedure Run798(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init798(var Image: TCodeModule);
  const DataBytes: array[0..43] of Byte = (
    112,101,114,99,0,0,0,0,218,0,0,0,20,0,0,0,32,0,0,0,53,0,0,0,177,0,0,0,4,0,0,0,
    32,3,0,0,3,0,0,0,25,0,0,0);

  begin with Image do begin
    Name := 'perc'; Path := Name+'.pas';
    Pool := 2; Procs := 5; Code := Procs;
    Multi := 2; Extra := 825;
    Globals := 17; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 845;
    Imports[1].Target := 866;
    Imports[2].Target := 267;
    Imports[3].Target := 864;
  end end;

procedure Run798(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B20, B23;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      20: goto B20;
      23: goto B23;
    else D.Trap('invalid continuation') end;
  B20:
    PC := 23;
    D.Invoke(D.Target(1),1);
    Exit;
  B23:
    v1 := D.Argument();
    v2 := KronosDivide(v1,1000000,kdMod);
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 < v3);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B32;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      32: goto B32;
    else D.Trap('invalid continuation') end;
  B32:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,5 and 31);
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Int64(v4) + (v6));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := v9 and (31);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v8);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] or (1 shl v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B53, B63, B79, B91, B102, B103, B105, B116, B117, B119, B132, B136, B144, B153, B163, B169, B173, B175;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      53: goto B53;
      63: goto B63;
      79: goto B79;
      91: goto B91;
      102: goto B102;
      103: goto B103;
      105: goto B105;
      116: goto B116;
      117: goto B117;
      119: goto B119;
      132: goto B132;
      136: goto B136;
      144: goto B144;
      153: goto B153;
      163: goto B163;
      169: goto B169;
      173: goto B173;
      175: goto B175;
    else D.Trap('invalid continuation') end;
  B53:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 24;
    begin D.Step(63); goto B63 end;
  B63:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(63); goto B63 end else begin D.Step(79); goto B79 end;
  B79:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 798;
    v3 := Ord(v2 <= 798);
    if v3=0 then begin D.Step(153); goto B153 end else begin D.Step(91); goto B91 end;
  B91:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>799) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if v4=0 then begin D.ResultWord(0); begin D.Step(103); goto B103 end end else begin D.Step(102); goto B102 end;
  B102:
    PC := 103;
    D.Enter(1,D.Frame^);
    Exit;
  B103:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(117); goto B117 end end else begin D.Step(105); goto B105 end;
  B105:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>799) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if v4=0 then begin D.Step(136); goto B136 end else begin D.Step(116); goto B116 end;
  B116:
    PC := 117;
    D.Enter(1,D.Frame^);
    Exit;
  B117:
    v1 := D.Argument();
    if v1=0 then begin D.Step(136); goto B136 end else begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>799) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 1;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(24);
    D.ResultWord(v4);
    PC := 132;
    D.Enter(2,D.Frame^);
    Exit;
  B132:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(144); goto B144 end;
  B136:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>799) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(91); goto B91 end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>799) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if v4=0 then begin D.Step(173); goto B173 end else begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(173); goto B173 end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(175); goto B175 end;
  B173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B177, B185, B217;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      177: goto B177;
      185: goto B185;
      217: goto B217;
    else D.Trap('invalid continuation') end;
  B177:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 24;
    begin D.Step(185); goto B185 end;
  B185:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>24) then D.Trap('range');
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>24) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(185); goto B185 end else begin D.Step(217); goto B217 end;
  B217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B218, B223, B225, B230, B235, B237, B241, B250, B258, B274, B280, B297, B310, B323, B332, B341, B346, B373, B382, B386, B388, B396, B403, B408, B411, B413, B416, B419, B421, B426, B428, B435, B440, B445, B448;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      218: goto B218;
      223: goto B223;
      225: goto B225;
      230: goto B230;
      235: goto B235;
      237: goto B237;
      241: goto B241;
      250: goto B250;
      258: goto B258;
      274: goto B274;
      280: goto B280;
      297: goto B297;
      310: goto B310;
      323: goto B323;
      332: goto B332;
      341: goto B341;
      346: goto B346;
      373: goto B373;
      382: goto B382;
      386: goto B386;
      388: goto B388;
      396: goto B396;
      403: goto B403;
      408: goto B408;
      411: goto B411;
      413: goto B413;
      416: goto B416;
      419: goto B419;
      421: goto B421;
      426: goto B426;
      428: goto B428;
      435: goto B435;
      440: goto B440;
      445: goto B445;
      448: goto B448;
    else D.Trap('invalid continuation') end;
  B218:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 223;
    D.Invoke(D.Target(4),7);
    Exit;
  B223:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(235); goto B235 end end else begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(235); goto B235 end end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 10000);
    D.ResultWord(v2);
    begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Argument();
    if v1=0 then begin D.Step(241); goto B241 end else begin D.Step(237); goto B237 end;
  B237:
    D.Words[D.Global(5)] := 6350;
    begin D.Step(241); goto B241 end;
  B241:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) * (100));
    D.Words[D.Global(2)] := v2;
    D.ResultWord(0);
    PC := 250;
    D.Invoke(D.Target(2),1);
    Exit;
  B250:
    D.Words[D.Global(9)] := 250;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 24;
    begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(8)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(258); goto B258 end else begin D.Step(274); goto B274 end;
  B274:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 799;
    begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>799) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(8)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(280); goto B280 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(800) - (v2));
    D.Words[D.Global(10)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(332); goto B332 end else begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>799) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 1;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v3);
    D.ResultWord(24);
    D.ResultWord(v4);
    PC := 323;
    D.Enter(2,D.Frame^);
    Exit;
  B323:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(310); goto B310 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(10)] := 299;
    begin D.Step(341); goto B341 end;
  B341:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(11)] := 24;
    begin D.Step(346); goto B346 end;
  B346:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    v5 := D.Words[D.Global(8)];
    if (v5<0) or (v5>24) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Words[D.Global(8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(8)] := v7;
    v8 := D.Words[D.Global(11)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(346); goto B346 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(341); goto B341 end else begin D.Step(382); goto B382 end;
  B382:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 0;
    begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 388;
    D.Enter(4,D.Frame^);
    Exit;
  B388:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(413); goto B413 end else begin D.Step(396); goto B396 end;
  B396:
    D.Words[D.Global(7)] := 0;
    D.ResultWord(16);
    PC := 403;
    D.Invoke(D.Target(3),1);
    Exit;
  B403:
    v1 := D.Argument();
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(416); goto B416 end else begin D.Step(408); goto B408 end;
  B408:
    D.Finished^ := True;
    Exit;
  B411:
    begin D.Step(416); goto B416 end;
  B413:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 419;
    D.Enter(3,D.Frame^);
    Exit;
  B419:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(426); goto B426 end end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 >= 300);
    D.ResultWord(v2);
    begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(386); goto B386 end else begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 300);
    if v2=0 then begin D.Step(382); goto B382 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 440;
    D.Invoke(D.Target(3),1);
    Exit;
  B440:
    v1 := D.Argument();
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(250); goto B250 end else begin D.Step(445); goto B445 end;
  B445:
    D.Finished^ := True;
    Exit;
  B448:
    begin D.Step(250); goto B250 end;
  end;
begin
  case PC of
    20..23: Routine1;
    32..32: Routine2;
    53..175: Routine3;
    177..217: Routine4;
    218..448: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

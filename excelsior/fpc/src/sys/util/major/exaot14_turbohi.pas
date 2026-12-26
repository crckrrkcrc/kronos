unit ExAot14_turbohi;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/turbohi.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init14(var Image: TCodeModule);
procedure Run14(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init14(var Image: TCodeModule);
  const DataBytes: array[0..235] of Byte = (
    116,117,114,98,111,104,105,0,46,46,46,37,115,0,0,0,66,69,71,73,78,0,0,0,58,37,100,46,37,100,0,0,
    91,37,36,52,35,104,93,0,73,77,80,76,69,77,69,78,84,65,84,73,79,78,0,0,68,69,70,73,78,73,84,73,
    79,78,0,0,77,79,68,85,76,69,0,0,105,108,108,101,103,97,108,32,109,111,100,117,108,101,32,104,101,97,100,101,
    114,32,37,100,46,37,100,0,0,0,0,0,32,34,37,37,115,34,0,0,78,111,32,104,105,115,116,111,114,121,0,0,
    110,111,32,101,110,116,114,105,101,115,32,111,102,32,109,111,100,117,108,101,32,34,37,115,34,32,105,110,32,104,105,115,
    116,111,114,121,0,0,0,0,123,4,0,0,44,0,0,0,147,0,0,0,205,0,0,0,74,2,0,0,228,3,0,0,
    103,2,0,0,134,2,0,0,181,2,0,0,22,3,0,0,35,4,0,0,5,0,0,0,0,1,0,0,3,0,0,0,
    0,1,0,0,2,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'turbohi'; Path := Name+'.pas';
    Pool := 42; Procs := 11; Code := Procs;
    Multi := 3; Extra := 768;
    Globals := 17; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 38;
    Imports[1].Target := 44;
    Imports[2].Target := 34;
    Imports[3].Target := 53;
    Imports[4].Target := 24;
    Imports[5].Target := 46;
  end end;

procedure Run14(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B54, B55, B60, B70, B75, B86, B88, B93, B100, B110, B128, B139, B146;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      44: goto B44;
      54: goto B54;
      55: goto B55;
      60: goto B60;
      70: goto B70;
      75: goto B75;
      86: goto B86;
      88: goto B88;
      93: goto B93;
      100: goto B100;
      110: goto B110;
      128: goto B128;
      139: goto B139;
      146: goto B146;
    else D.Trap('invalid continuation') end;
  B44:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 54;
    D.Invoke(D.Target(4),1);
    Exit;
  B54:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(55); goto B55 end;
  B55:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(75); goto B75 end else begin D.Step(60); goto B60 end;
  B60:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(75); goto B75 end else begin D.Step(70); goto B70 end;
  B70:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(55); goto B55 end;
  B75:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(88); goto B88 end else begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(128); goto B128 end else begin D.Step(93); goto B93 end;
  B93:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(128); goto B128 end else begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(128); goto B128 end else begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(88); goto B88 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(146); goto B146 end else begin D.Step(139); goto B139 end;
  B139:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 146;
    D.Invoke(D.Target(4),7);
    Exit;
  B146:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B147, B158, B163, B173, B188, B195, B204;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      147: goto B147;
      158: goto B158;
      163: goto B163;
      173: goto B173;
      188: goto B188;
      195: goto B195;
      204: goto B204;
    else D.Trap('invalid continuation') end;
  B147:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1023);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 158;
    D.Enter(1,D.Frame^);
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 163;
    D.Invoke(D.Target(4),1);
    Exit;
  B163:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(204); goto B204 end else begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := v4 and (127);
    v6 := Ord(v5 <= 31);
    if v6=0 then begin D.Step(195); goto B195 end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 195;
    D.Invoke(D.Target(4),7);
    Exit;
  B195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(173); goto B173 end else begin D.Step(204); goto B204 end;
  B204:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B205, B220, B224, B230, B235, B246, B248, B252, B254, B282, B290, B292, B304, B310, B312, B316, B324, B328, B331, B335, B343, B351, B363, B371, B379, B401, B405, B410, B413, B427, B430, B441, B451, B453, B466, B471, B480, B491, B496, B526, B530, B557, B559, B573, B581;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      205: goto B205;
      220: goto B220;
      224: goto B224;
      230: goto B230;
      235: goto B235;
      246: goto B246;
      248: goto B248;
      252: goto B252;
      254: goto B254;
      282: goto B282;
      290: goto B290;
      292: goto B292;
      304: goto B304;
      310: goto B310;
      312: goto B312;
      316: goto B316;
      324: goto B324;
      328: goto B328;
      331: goto B331;
      335: goto B335;
      343: goto B343;
      351: goto B351;
      363: goto B363;
      371: goto B371;
      379: goto B379;
      401: goto B401;
      405: goto B405;
      410: goto B410;
      413: goto B413;
      427: goto B427;
      430: goto B430;
      441: goto B441;
      451: goto B451;
      453: goto B453;
      466: goto B466;
      471: goto B471;
      480: goto B480;
      491: goto B491;
      496: goto B496;
      526: goto B526;
      530: goto B530;
      557: goto B557;
      559: goto B559;
      573: goto B573;
      581: goto B581;
    else D.Trap('invalid continuation') end;
  B205:
    D.Reserve(13);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 224;
    D.Enter(2,D.Frame^);
    Exit;
  B224:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 230;
    D.Invoke(D.Target(4),1);
    Exit;
  B230:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(246); goto B246 end end else begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 58);
    D.ResultWord(v5);
    begin D.Step(246); goto B246 end;
  B246:
    v1 := D.Argument();
    if v1=0 then begin D.Step(220); goto B220 end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(254); goto B254 end else begin D.Step(252); goto B252 end;
  B252:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B254:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v4 := D.Pool()+2;
    v5 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    v8 := D.ExternalWord(D.Target(5),16);
    D.Store(v8);
    D.ResultWord(0);
    PC := 282;
    D.IndirectCall();
    Exit;
  B282:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(3)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(292); goto B292 end else begin D.Step(290); goto B290 end;
  B290:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B292:
    v1 := D.ExternalAddress(D.Target(2),5);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(1);
    PC := 304;
    D.Invoke(D.Target(2),3);
    Exit;
  B304:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(312); goto B312 end else begin D.Step(310); goto B310 end;
  B310:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B312:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 316;
    D.Enter(2,D.Frame^);
    Exit;
  B316:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 123);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(328); goto B328 end end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(581); goto B581 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 335;
    D.Enter(2,D.Frame^);
    Exit;
  B335:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 91);
    if v3=0 then begin D.Step(410); goto B410 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 351;
    D.Invoke(D.Target(4),1);
    Exit;
  B351:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Argument();
    v5 := D.Bytes[D.ByteIndex(v4,v3)];
    v6 := Ord(v5 = 93);
    if v6=0 then begin D.Step(410); goto B410 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 371;
    D.Invoke(D.Target(4),7);
    Exit;
  B371:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 379;
    D.Invoke(D.Target(4),1);
    Exit;
  B379:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(0);
    D.Words[D.Check(D.Frame^+15)] := 0;
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Check(D.Frame^+15);
    v8 := D.Check(D.Frame^+12);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 401;
    D.Invoke(D.Target(4),15);
    Exit;
  B401:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(413); goto B413 end else begin D.Step(405); goto B405 end;
  B405:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(413); goto B413 end;
  B410:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(413); goto B413 end;
  B413:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+15);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 427;
    D.Invoke(D.Target(4),15);
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(312); goto B312 end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(453); goto B453 end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 451;
    D.Invoke(D.Target(4),3);
    Exit;
  B451:
    begin D.Step(466); goto B466 end;
  B453:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(Int64(v1)+12)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 466;
    D.Invoke(D.Target(2),7);
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(559); goto B559 end else begin D.Step(471); goto B471 end;
  B471:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(491); goto B491 end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Check(D.Frame^+11);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 491;
    D.Invoke(D.Target(2),6);
    Exit;
  B491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(530); goto B530 end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+6;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 526;
    D.Invoke(D.Target(4),5);
    Exit;
  B526:
    D.Release(4);
    begin D.Step(559); goto B559 end;
  B530:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+8;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 557;
    D.Invoke(D.Target(4),5);
    Exit;
  B557:
    D.Release(3);
    begin D.Step(559); goto B559 end;
  B559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := -(1);
    v5 := D.ExternalWord(D.Target(5),17);
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 573;
    D.IndirectCall();
    Exit;
  B573:
    D.Release(1);
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(312); goto B312 end;
  B581:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B586, B603, B614;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      586: goto B586;
      603: goto B603;
      614: goto B614;
    else D.Trap('invalid continuation') end;
  B586:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 603;
    D.Invoke(D.Target(4),9);
    Exit;
  B603:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 614;
    D.Invoke(D.Target(4),7);
    Exit;
  B614:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B615, B640, B645;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      615: goto B615;
      640: goto B640;
      645: goto B645;
    else D.Trap('invalid continuation') end;
  B615:
    v1 := D.Pool()+19;
    v2 := D.Reserve(2);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v3)+1)] := v7;
    D.RestoreValues(v3);
    v8 := D.ExternalWord(D.Target(5),16);
    D.Store(v8);
    D.ResultWord(1);
    PC := 640;
    D.IndirectCall();
    Exit;
  B640:
    D.Release(2);
    D.Finished^ := True;
    Exit;
  B645:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B646, B649, B660, B663, B670, B682, B692;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      646: goto B646;
      649: goto B649;
      660: goto B660;
      663: goto B663;
      670: goto B670;
      682: goto B682;
      692: goto B692;
    else D.Trap('invalid continuation') end;
  B646:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(663); goto B663 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 663;
    D.Enter(6,v1);
    Exit;
  B663:
    v1 := D.ExternalWord(D.Target(5),4);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 670;
    D.IndirectCall();
    Exit;
  B670:
    v1 := D.ExternalWord(D.Target(5),6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (10));
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v5);
    PC := 682;
    D.IndirectCall();
    Exit;
  B682:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(649); goto B649 end else begin D.Step(692); goto B692 end;
  B692:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B693, B695, B702, B705, B720, B727, B742, B748, B754, B761, B776, B784;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      693: goto B693;
      695: goto B695;
      702: goto B702;
      705: goto B705;
      720: goto B720;
      727: goto B727;
      742: goto B742;
      748: goto B748;
      754: goto B754;
      761: goto B761;
      776: goto B776;
      784: goto B784;
    else D.Trap('invalid continuation') end;
  B693:
    D.Reserve(1);
    begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(705); goto B705 end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 705;
    D.Enter(7,v1);
    Exit;
  B705:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := Ord(v5 = 42);
    if v6=0 then begin D.Step(748); goto B748 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(784); goto B784 end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v5)];
    v7 := Ord(v6 = 41);
    if v7=0 then begin D.Step(784); goto B784 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],2);
    D.ReturnFrame();
    Exit;
  B748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 40);
    if v2=0 then begin D.Step(784); goto B784 end else begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(784); goto B784 end else begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v5)];
    v7 := Ord(v6 = 42);
    if v7=0 then begin D.Step(784); goto B784 end else begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],2);
    v3 := D.Words[D.Check(D.Frame^)];
    PC := 784;
    D.Enter(8,v3);
    Exit;
  B784:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(695); goto B695 end;
  end;
  procedure Routine9;
  label B790, B808, B820, B827, B830, B832, B847, B858, B861, B874, B877, B879, B882, B884, B890, B894, B896, B902, B905, B907, B913, B924, B927, B940, B947, B949, B952, B954, B961, B970, B981, B984, B989;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      790: goto B790;
      808: goto B808;
      820: goto B820;
      827: goto B827;
      830: goto B830;
      832: goto B832;
      847: goto B847;
      858: goto B858;
      861: goto B861;
      874: goto B874;
      877: goto B877;
      879: goto B879;
      882: goto B882;
      884: goto B884;
      890: goto B890;
      894: goto B894;
      896: goto B896;
      902: goto B902;
      905: goto B905;
      907: goto B907;
      913: goto B913;
      924: goto B924;
      927: goto B927;
      940: goto B940;
      947: goto B947;
      949: goto B949;
      952: goto B952;
      954: goto B954;
      961: goto B961;
      970: goto B970;
      981: goto B981;
      984: goto B984;
      989: goto B989;
    else D.Trap('invalid continuation') end;
  B790:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+26;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := LongInt(Int64(0) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ForwardWords(v3,v4,v7);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(32);
    PC := 820;
    D.Invoke(D.Target(4),12);
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(832); goto B832 end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 830;
    D.Enter(7,v1);
    Exit;
  B830:
    begin D.Step(808); goto B808 end;
  B832:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5 = 45);
    if v6=0 then begin D.Step(884); goto B884 end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(861); goto B861 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 861;
    D.Enter(6,v1);
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := Ord(v5 <> 45);
    if v6=0 then begin D.Step(879); goto B879 end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 877;
    D.Enter(6,v1);
    Exit;
  B877:
    begin D.Step(970); goto B970 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 882;
    D.Enter(7,v1);
    Exit;
  B882:
    begin D.Step(984); goto B984 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 59);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(894); goto B894 end end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 91);
    D.ResultWord(v2);
    begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Argument();
    if v1=0 then begin D.Step(907); goto B907 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(984); goto B984 end else begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 905;
    D.Enter(6,v1);
    Exit;
  B905:
    begin D.Step(970); goto B970 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 40);
    if v2=0 then begin D.Step(954); goto B954 end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(927); goto B927 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 927;
    D.Enter(6,v1);
    Exit;
  B927:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := Ord(v5 = 42);
    if v6=0 then begin D.Step(949); goto B949 end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    PC := 947;
    D.Enter(8,v3);
    Exit;
  B947:
    begin D.Step(984); goto B984 end;
  B949:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 952;
    D.Enter(6,v1);
    Exit;
  B952:
    begin D.Step(970); goto B970 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 32);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(984); goto B984 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(832); goto B832 end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 984;
    D.Enter(7,v1);
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(808); goto B808 end else begin D.Step(989); goto B989 end;
  B989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B996, B1021, B1026, B1034, B1040, B1042, B1046, B1054, B1055, B1058;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      996: goto B996;
      1021: goto B1021;
      1026: goto B1026;
      1034: goto B1034;
      1040: goto B1040;
      1042: goto B1042;
      1046: goto B1046;
      1054: goto B1054;
      1055: goto B1055;
      1058: goto B1058;
    else D.Trap('invalid continuation') end;
  B996:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.ExternalWord(D.Target(5),3);
    D.Store(v7);
    PC := 1021;
    D.IndirectCall();
    Exit;
  B1021:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 1026;
    D.Enter(9,D.Frame^);
    Exit;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+14;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1040); goto B1040 end end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+10;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1046;
    D.Enter(9,D.Frame^);
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+17;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1055); goto B1055 end else begin D.Step(1054); goto B1054 end;
  B1054:
    PC := 1055;
    D.Enter(6,D.Frame^);
    Exit;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1058;
    D.Enter(9,D.Frame^);
    Exit;
  B1058:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1059, B1072, B1075, B1083, B1091, B1093, B1100, B1101, B1112, B1116, B1117, B1136, B1146;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1059: goto B1059;
      1072: goto B1072;
      1075: goto B1075;
      1083: goto B1083;
      1091: goto B1091;
      1093: goto B1093;
      1100: goto B1100;
      1101: goto B1101;
      1112: goto B1112;
      1116: goto B1116;
      1117: goto B1117;
      1136: goto B1136;
      1146: goto B1146;
    else D.Trap('invalid continuation') end;
  B1059:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1072;
    D.Invoke(D.Target(4),1);
    Exit;
  B1072:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1091); goto B1091 end end else begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 91);
    D.ResultWord(v5);
    begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1075); goto B1075 end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1100); goto B1100 end;
  B1100:
    D.ReturnFrame();
    Exit;
  B1101:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1112;
    D.Invoke(D.Target(4),15);
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1116); goto B1116 end;
  B1116:
    D.ReturnFrame();
    Exit;
  B1117:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Pool()+27;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1136;
    D.Invoke(D.Target(6),6);
    Exit;
  B1136:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 1146;
    D.Invoke(D.Target(4),2);
    Exit;
  B1146:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1147, B1163, B1169, B1182, B1185, B1194, B1201, B1204, B1209, B1221, B1226, B1242, B1249, B1258, B1267, B1281, B1283, B1284, B1286, B1290, B1310, B1312;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1147: goto B1147;
      1163: goto B1163;
      1169: goto B1169;
      1182: goto B1182;
      1185: goto B1185;
      1194: goto B1194;
      1201: goto B1201;
      1204: goto B1204;
      1209: goto B1209;
      1221: goto B1221;
      1226: goto B1226;
      1242: goto B1242;
      1249: goto B1249;
      1258: goto B1258;
      1267: goto B1267;
      1281: goto B1281;
      1283: goto B1283;
      1284: goto B1284;
      1286: goto B1286;
      1290: goto B1290;
      1310: goto B1310;
      1312: goto B1312;
    else D.Trap('invalid continuation') end;
  B1147:
    D.Words[D.Global(8)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(9)] := v1;
    v2 := D.ExternalWord(D.Target(1),1);
    v3 := D.Check(Int64(v2)+40);
    v4 := D.Global(8);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    PC := 1163;
    D.Invoke(D.Target(1),1);
    Exit;
  B1163:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Pool()+29;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(5),16);
    D.Store(v3);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1182;
    D.IndirectCall();
    Exit;
  B1182:
    D.Finished^ := True;
    Exit;
  B1185:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1194;
    D.Invoke(D.Target(4),3);
    Exit;
  B1194:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    PC := 1201;
    D.Invoke(D.Target(4),1);
    Exit;
  B1201:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.Words[D.Global(6)] := 1;
    begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1226); goto B1226 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 35);
    if v4=0 then begin D.Step(1226); goto B1226 end else begin D.Step(1221); goto B1221 end;
  B1221:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1204); goto B1204 end;
  B1226:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 1023;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1023);
    PC := 1242;
    D.Enter(4,D.Frame^);
    Exit;
  B1242:
    D.Release(2);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    PC := 1249;
    D.Enter(10,D.Frame^);
    Exit;
  B1249:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1258;
    D.Invoke(D.Target(4),7);
    Exit;
  B1258:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(1023);
    PC := 1267;
    D.Invoke(D.Target(4),1);
    Exit;
  B1267:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(0);
    v5 := D.Words[D.Global(3)];
    D.ResultWord(v5);
    D.ResultWord(1023);
    PC := 1281;
    D.Enter(5,D.Frame^);
    Exit;
  B1281:
    D.Words[D.Global(4)] := 0;
    begin D.Step(1283); goto B1283 end;
  B1283:
    PC := 1284;
    D.Enter(3,D.Frame^);
    Exit;
  B1284:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1283); goto B1283 end else begin D.Step(1286); goto B1286 end;
  B1286:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Pool()+32;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    v5 := D.ExternalWord(D.Target(5),16);
    D.Store(v5);
    D.ResultWord(0);
    PC := 1310;
    D.IndirectCall();
    Exit;
  B1310:
    D.Release(1);
    begin D.Step(1312); goto B1312 end;
  B1312:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..146: Routine1;
    147..204: Routine2;
    205..581: Routine3;
    586..614: Routine4;
    615..645: Routine6;
    646..692: Routine7;
    693..784: Routine8;
    790..989: Routine9;
    996..1058: Routine5;
    1059..1146: Routine10;
    1147..1312: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

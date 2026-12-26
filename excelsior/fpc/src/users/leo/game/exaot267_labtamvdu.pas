unit ExAot267_LabtamVDU;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/LabtamVDU.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init267(var Image: TCodeModule);
procedure Run267(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init267(var Image: TCodeModule);
  const DataBytes: array[0..75] of Byte = (
    76,97,98,116,97,109,86,68,85,0,0,0,13,10,0,0,129,4,0,0,56,4,0,0,5,3,0,0,72,3,0,0,
    70,3,0,0,125,3,0,0,10,4,0,0,6,4,0,0,92,0,0,0,52,0,0,0,221,2,0,0,36,4,0,0,
    88,4,0,0,2,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'LabtamVDU'; Path := Name+'.pas';
    Pool := 4; Procs := 13; Code := Procs;
    Multi := 1; Extra := 2;
    Globals := 14; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 7;
    Imports[2].Target := 0;
    Imports[3].Target := 55;
  end end;

procedure Run267(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B52, B65, B91;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      52: goto B52;
      65: goto B65;
      91: goto B91;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(91); goto B91 end else begin D.Step(65); goto B65 end;
  B65:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (5));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(65); goto B65 end else begin D.Step(91); goto B91 end;
  B91:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B92, B122, B135, B145, B162, B176, B186, B200, B217, B231, B248, B262, B279, B293, B303, B329, B349, B362, B376, B402, B416, B430, B443, B457, B483, B506, B530, B544, B558, B585, B605, B615, B635, B651, B665, B679, B706, B720, B730;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      92: goto B92;
      122: goto B122;
      135: goto B135;
      145: goto B145;
      162: goto B162;
      176: goto B176;
      186: goto B186;
      200: goto B200;
      217: goto B217;
      231: goto B231;
      248: goto B248;
      262: goto B262;
      279: goto B279;
      293: goto B293;
      303: goto B303;
      329: goto B329;
      349: goto B349;
      362: goto B362;
      376: goto B376;
      402: goto B402;
      416: goto B416;
      430: goto B430;
      443: goto B443;
      457: goto B457;
      483: goto B483;
      506: goto B506;
      530: goto B530;
      544: goto B544;
      558: goto B558;
      585: goto B585;
      605: goto B605;
      615: goto B615;
      635: goto B635;
      651: goto B651;
      665: goto B665;
      679: goto B679;
      706: goto B706;
      720: goto B720;
      730: goto B730;
    else D.Trap('invalid continuation') end;
  B92:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v3) + (15728640));
    D.Words[D.Global(4)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v5 := D.Reserve(3);
    D.Words[D.Check(Int64(v5)+0)] := 186;
    D.Words[D.Check(Int64(v5)+1)] := 0;
    D.Words[D.Check(Int64(v5)+2)] := 242;
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 122;
    D.Enter(9,D.Frame^);
    Exit;
  B122:
    D.Release(3);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 176;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 135;
    D.Enter(9,D.Frame^);
    Exit;
  B135:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 238;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 145;
    D.Enter(9,D.Frame^);
    Exit;
  B145:
    D.Release(1);
    v1 := D.Reserve(3);
    D.Words[D.Check(Int64(v1)+0)] := 186;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 244;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 162;
    D.Enter(9,D.Frame^);
    Exit;
  B162:
    D.Release(3);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 176;
    D.Words[D.Check(Int64(v1)+1)] := 128;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 176;
    D.Enter(9,D.Frame^);
    Exit;
  B176:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 238;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 186;
    D.Enter(9,D.Frame^);
    Exit;
  B186:
    D.Release(1);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 140;
    D.Words[D.Check(Int64(v1)+1)] := 211;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 200;
    D.Enter(9,D.Frame^);
    Exit;
  B200:
    D.Release(2);
    v1 := D.Reserve(3);
    D.Words[D.Check(Int64(v1)+0)] := 184;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 144;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 217;
    D.Enter(9,D.Frame^);
    Exit;
  B217:
    D.Release(3);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 142;
    D.Words[D.Check(Int64(v1)+1)] := 208;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 231;
    D.Enter(9,D.Frame^);
    Exit;
  B231:
    D.Release(2);
    v1 := D.Reserve(3);
    D.Words[D.Check(Int64(v1)+0)] := 184;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 128;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 248;
    D.Enter(9,D.Frame^);
    Exit;
  B248:
    D.Release(3);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 142;
    D.Words[D.Check(Int64(v1)+1)] := 216;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 262;
    D.Enter(9,D.Frame^);
    Exit;
  B262:
    D.Release(2);
    v1 := D.Reserve(3);
    D.Words[D.Check(Int64(v1)+0)] := 184;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 16;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 279;
    D.Enter(9,D.Frame^);
    Exit;
  B279:
    D.Release(3);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 142;
    D.Words[D.Check(Int64(v1)+1)] := 192;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 293;
    D.Enter(9,D.Frame^);
    Exit;
  B293:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 252;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 303;
    D.Enter(9,D.Frame^);
    Exit;
  B303:
    D.Release(1);
    v1 := D.Reserve(6);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 198;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.Words[D.Check(Int64(v1)+5)] := 0;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 329;
    D.Enter(9,D.Frame^);
    Exit;
  B329:
    D.Release(6);
    v1 := D.Reserve(4);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 160;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 349;
    D.Enter(9,D.Frame^);
    Exit;
  B349:
    D.Release(4);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 60;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 362;
    D.Enter(9,D.Frame^);
    Exit;
  B362:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 116;
    D.Words[D.Check(Int64(v1)+1)] := 248;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 376;
    D.Enter(9,D.Frame^);
    Exit;
  B376:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 198;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.Words[D.Check(Int64(v1)+5)] := 3;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 402;
    D.Enter(9,D.Frame^);
    Exit;
  B402:
    D.Release(6);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 60;
    D.Words[D.Check(Int64(v1)+1)] := 255;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 416;
    D.Enter(9,D.Frame^);
    Exit;
  B416:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 116;
    D.Words[D.Check(Int64(v1)+1)] := 46;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 430;
    D.Enter(9,D.Frame^);
    Exit;
  B430:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 60;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 443;
    D.Enter(9,D.Frame^);
    Exit;
  B443:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 117;
    D.Words[D.Check(Int64(v1)+1)] := 234;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 457;
    D.Enter(9,D.Frame^);
    Exit;
  B457:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 198;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.Words[D.Check(Int64(v1)+5)] := 2;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 483;
    D.Enter(9,D.Frame^);
    Exit;
  B483:
    D.Release(6);
    v1 := D.Reserve(5);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 139;
    D.Words[D.Check(Int64(v1)+2)] := 14;
    D.Words[D.Check(Int64(v1)+3)] := 4;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 506;
    D.Enter(9,D.Frame^);
    Exit;
  B506:
    D.Release(5);
    v1 := D.Reserve(5);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 139;
    D.Words[D.Check(Int64(v1)+2)] := 62;
    D.Words[D.Check(Int64(v1)+3)] := 12;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 530;
    D.Enter(9,D.Frame^);
    Exit;
  B530:
    D.Release(5);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 139;
    D.Words[D.Check(Int64(v1)+1)] := 247;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 544;
    D.Enter(9,D.Frame^);
    Exit;
  B544:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 243;
    D.Words[D.Check(Int64(v1)+1)] := 165;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 558;
    D.Enter(9,D.Frame^);
    Exit;
  B558:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 131;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    D.Words[D.Check(Int64(v1)+3)] := 12;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.Words[D.Check(Int64(v1)+5)] := 100;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 585;
    D.Enter(9,D.Frame^);
    Exit;
  B585:
    D.Release(6);
    v1 := D.Reserve(4);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 161;
    D.Words[D.Check(Int64(v1)+2)] := 8;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 605;
    D.Enter(9,D.Frame^);
    Exit;
  B605:
    D.Release(4);
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 72;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 615;
    D.Enter(9,D.Frame^);
    Exit;
  B615:
    D.Release(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 163;
    D.Words[D.Check(Int64(v1)+2)] := 8;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 635;
    D.Enter(9,D.Frame^);
    Exit;
  B635:
    D.Release(4);
    v1 := D.Reserve(3);
    D.Words[D.Check(Int64(v1)+0)] := 61;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 651;
    D.Enter(9,D.Frame^);
    Exit;
  B651:
    D.Release(3);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 117;
    D.Words[D.Check(Int64(v1)+1)] := 222;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 665;
    D.Enter(9,D.Frame^);
    Exit;
  B665:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 235;
    D.Words[D.Check(Int64(v1)+1)] := 170;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 679;
    D.Enter(9,D.Frame^);
    Exit;
  B679:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(Int64(v1)+0)] := 54;
    D.Words[D.Check(Int64(v1)+1)] := 198;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.Words[D.Check(Int64(v1)+5)] := 189;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 706;
    D.Enter(9,D.Frame^);
    Exit;
  B706:
    D.Release(6);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 142;
    D.Words[D.Check(Int64(v1)+1)] := 211;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 720;
    D.Enter(9,D.Frame^);
    Exit;
  B720:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 203;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 730;
    D.Enter(9,D.Frame^);
    Exit;
  B730:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B733, B759, B762;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      733: goto B733;
      759: goto B759;
      762: goto B762;
    else D.Trap('invalid continuation') end;
  B733:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 15974400;
    D.Words[D.Check(D.Frame^+4)] := 15982604;
    v1 := D.Words[D.Check(Int64(15982604)+0)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (3);
    if v4=0 then begin D.Step(762); goto B762 end else begin D.Step(759); goto B759 end;
  B759:
    D.Trap('TRAP 72');
    Exit;
  B762:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Global(5)] := v4;
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Global(6)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B773, B808, B815, B821, B826, B828, B835, B837;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      773: goto B773;
      808: goto B808;
      815: goto B815;
      821: goto B821;
      826: goto B826;
      828: goto B828;
      835: goto B835;
      837: goto B837;
    else D.Trap('invalid continuation') end;
  B773:
    D.Reserve(2);
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (15728640));
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (65535);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := SarLongInt(v7,16 and 31);
    v9 := LongInt(RolDWord(Cardinal(v8),28 and 31));
    v10 := v6 or (v9);
    D.Words[D.Check(Int64(v4)+0)] := v10;
    v11 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v11,0)] := Byte(1);
    D.Words[D.Check(D.Frame^+5)] := 10000;
    begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(826); goto B826 end end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(808); goto B808 end else begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Argument();
    if v1=0 then begin D.Step(808); goto B808 end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then begin D.Step(837); goto B837 end else begin D.Step(835); goto B835 end;
  B835:
    D.Words[D.Global(7)] := 1;
    begin D.Step(837); goto B837 end;
  B837:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B838;
  var v1: LongInt;
  begin
    case PC of
      838: goto B838;
    else D.Trap('invalid continuation') end;
  B838:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B840, B844, B852, B859, B864, B866, B873, B875, B879, B886, B890, B892;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      840: goto B840;
      844: goto B844;
      852: goto B852;
      859: goto B859;
      864: goto B864;
      866: goto B866;
      873: goto B873;
      875: goto B875;
      879: goto B879;
      886: goto B886;
      890: goto B890;
      892: goto B892;
    else D.Trap('invalid continuation') end;
  B840:
    D.Reserve(1);
    D.ResultWord(0);
    PC := 844;
    D.Enter(1,D.Frame^);
    Exit;
  B844:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 255;
    D.Words[D.Check(D.Frame^+4)] := 5000;
    begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(864); goto B864 end end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 189);
    D.ResultWord(v3);
    begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Argument();
    if v1=0 then begin D.Step(852); goto B852 end else begin D.Step(866); goto B866 end;
  B866:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 189);
    if v3=0 then begin D.Step(875); goto B875 end else begin D.Step(873); goto B873 end;
  B873:
    D.Words[D.Global(7)] := 0;
    begin D.Step(875); goto B875 end;
  B875:
    D.Words[D.Check(D.Frame^+4)] := 1000;
    begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(890); goto B890 end end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Argument();
    if v1=0 then begin D.Step(879); goto B879 end else begin D.Step(892); goto B892 end;
  B892:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B893, B897, B898, B903, B906, B911, B914, B920, B923, B928, B937, B940, B943, B948, B957, B960, B963, B989, B992, B996, B1004, B1006, B1008, B1012, B1013;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      893: goto B893;
      897: goto B897;
      898: goto B898;
      903: goto B903;
      906: goto B906;
      911: goto B911;
      914: goto B914;
      920: goto B920;
      923: goto B923;
      928: goto B928;
      937: goto B937;
      940: goto B940;
      943: goto B943;
      948: goto B948;
      957: goto B957;
      960: goto B960;
      963: goto B963;
      989: goto B989;
      992: goto B992;
      996: goto B996;
      1004: goto B1004;
      1006: goto B1006;
      1008: goto B1008;
      1012: goto B1012;
      1013: goto B1013;
    else D.Trap('invalid continuation') end;
  B893:
    D.SaveValues();
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(898); goto B898 end else begin D.Step(897); goto B897 end;
  B897:
    D.ReturnFrame();
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(906); goto B906 end else begin D.Step(903); goto B903 end;
  B903:
    D.Trap('TRAP 74');
    Exit;
  B906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(914); goto B914 end else begin D.Step(911); goto B911 end;
  B911:
    D.Trap('TRAP 74');
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(923); goto B923 end else begin D.Step(920); goto B920 end;
  B920:
    D.Trap('TRAP 74');
    Exit;
  B923:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(937); goto B937 end end else begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v4 <= 799);
    D.ResultWord(v5);
    begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(943); goto B943 end else begin D.Step(940); goto B940 end;
  B940:
    D.Trap('TRAP 74');
    Exit;
  B943:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(957); goto B957 end end else begin D.Step(948); goto B948 end;
  B948:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v4 <= 299);
    D.ResultWord(v5);
    begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(963); goto B963 end else begin D.Step(960); goto B960 end;
  B960:
    D.Trap('TRAP 74');
    Exit;
  B963:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := SarLongInt(v1,4 and 31);
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Cardinal(v4) shl (15 and 31));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) * (100));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := SarLongInt(v9,3 and 31);
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := v12 and not (65535);
    if v13=0 then begin D.Step(992); goto B992 end else begin D.Step(989); goto B989 end;
  B989:
    D.Trap('TRAP 72');
    Exit;
  B992:
    D.Words[D.Check(D.Frame^+9)] := 50000;
    begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1006); goto B1006 end end else begin D.Step(1004); goto B1004 end;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Argument();
    if v1=0 then begin D.Step(996); goto B996 end else begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1013); goto B1013 end else begin D.Step(1012); goto B1012 end;
  B1012:
    D.ReturnFrame();
    Exit;
  B1013:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,4 and 31);
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v9)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1030;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1030: goto B1030;
    else D.Trap('invalid continuation') end;
  B1030:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1034, B1043, B1047, B1055, B1057, B1059;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1034: goto B1034;
      1043: goto B1043;
      1047: goto B1047;
      1055: goto B1055;
      1057: goto B1057;
      1059: goto B1059;
    else D.Trap('invalid continuation') end;
  B1034:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 50000;
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(1047); goto B1047 end else begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1057); goto B1057 end end else begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1047); goto B1047 end else begin D.Step(1059); goto B1059 end;
  B1059:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1060, B1064, B1065;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1060: goto B1060;
      1064: goto B1064;
      1065: goto B1065;
    else D.Trap('invalid continuation') end;
  B1060:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1064); goto B1064 end;
  B1064:
    D.ReturnFrame();
    Exit;
  B1065:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := 32768;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+2)] := 1;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1080, B1084, B1087, B1088, B1091, B1092, B1093, B1099, B1103, B1109;
  var v1, v2: LongInt;
  begin
    case PC of
      1080: goto B1080;
      1084: goto B1084;
      1087: goto B1087;
      1088: goto B1088;
      1091: goto B1091;
      1092: goto B1092;
      1093: goto B1093;
      1099: goto B1099;
      1103: goto B1103;
      1109: goto B1109;
    else D.Trap('invalid continuation') end;
  B1080:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    if v2=0 then begin D.Step(1088); goto B1088 end else begin D.Step(1084); goto B1084 end;
  B1084:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1088); goto B1088 end else begin D.Step(1087); goto B1087 end;
  B1087:
    D.ReturnFrame();
    Exit;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1103); goto B1103 end else begin D.Step(1091); goto B1091 end;
  B1091:
    PC := 1092;
    D.Enter(6,D.Frame^);
    Exit;
  B1092:
    PC := 1093;
    D.Enter(11,D.Frame^);
    Exit;
  B1093:
    v1 := D.Token(0,11);
    D.ResultWord(v1);
    PC := 1099;
    D.Invoke(D.Target(2),22);
    Exit;
  B1099:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(8)] := v2;
    begin D.Step(1109); goto B1109 end;
  B1103:
    v1 := D.Token(0,11);
    D.ResultWord(v1);
    PC := 1109;
    D.Invoke(D.Target(2),23);
    Exit;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1112, B1116, B1117, B1119, B1120, B1121, B1125, B1131, B1138, B1142, B1148, B1152;
  var v1, v2: LongInt;
  begin
    case PC of
      1112: goto B1112;
      1116: goto B1116;
      1117: goto B1117;
      1119: goto B1119;
      1120: goto B1120;
      1121: goto B1121;
      1125: goto B1125;
      1131: goto B1131;
      1138: goto B1138;
      1142: goto B1142;
      1148: goto B1148;
      1152: goto B1152;
    else D.Trap('invalid continuation') end;
  B1112:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1116); goto B1116 end;
  B1116:
    D.ReturnFrame();
    Exit;
  B1117:
    D.ResultWord(0);
    PC := 1119;
    D.Enter(1,D.Frame^);
    Exit;
  B1119:
    PC := 1120;
    D.Enter(6,D.Frame^);
    Exit;
  B1120:
    PC := 1121;
    D.Enter(3,D.Frame^);
    Exit;
  B1121:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1120); goto B1120 end else begin D.Step(1125); goto B1125 end;
  B1125:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1131;
    D.Invoke(D.Target(3),8);
    Exit;
  B1131:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1138;
    D.Invoke(D.Target(3),2);
    Exit;
  B1138:
    D.ResultWord(2);
    PC := 1142;
    D.Invoke(D.Target(3),12);
    Exit;
  B1142:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 1148;
    D.Invoke(D.Target(3),8);
    Exit;
  B1148:
    D.ResultWord(1);
    PC := 1152;
    D.Invoke(D.Target(3),27);
    Exit;
  B1152:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1153, B1164, B1170, B1196, B1200, B1204, B1233, B1234, B1235, B1237;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1153: goto B1153;
      1164: goto B1164;
      1170: goto B1170;
      1196: goto B1196;
      1200: goto B1200;
      1204: goto B1204;
      1233: goto B1233;
      1234: goto B1234;
      1235: goto B1235;
      1237: goto B1237;
    else D.Trap('invalid continuation') end;
  B1153:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(8)] := 0;
    PC := 1164;
    D.Enter(10,D.Frame^);
    Exit;
  B1164:
    D.ResultWord(589856);
    PC := 1170;
    D.Enter(8,D.Frame^);
    Exit;
  B1170:
    D.Words[D.Global(3)] := 15876096;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 15859712;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+1)] := 15867904;
    v3 := D.Token(0,12);
    D.ResultWord(v3);
    PC := 1196;
    D.Invoke(D.Target(4),6);
    Exit;
  B1196:
    D.ResultWord(2);
    PC := 1200;
    D.Invoke(D.Target(3),12);
    Exit;
  B1200:
    D.ResultWord(0);
    PC := 1204;
    D.Invoke(D.Target(3),27);
    Exit;
  B1204:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.ForwardWords(v7,v9,7499);
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Global(2)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.ForwardWords(v12,v14,7499);
    PC := 1233;
    D.Enter(2,D.Frame^);
    Exit;
  B1233:
    PC := 1234;
    D.Enter(3,D.Frame^);
    Exit;
  B1234:
    PC := 1235;
    D.Enter(2,D.Frame^);
    Exit;
  B1235:
    D.ResultWord(1);
    PC := 1237;
    D.Enter(1,D.Frame^);
    Exit;
  B1237:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..91: Routine9;
    92..730: Routine8;
    733..762: Routine10;
    773..837: Routine2;
    838..838: Routine4;
    840..892: Routine3;
    893..1013: Routine5;
    1030..1030: Routine7;
    1034..1059: Routine6;
    1060..1065: Routine11;
    1080..1109: Routine1;
    1112..1152: Routine12;
    1153..1237: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

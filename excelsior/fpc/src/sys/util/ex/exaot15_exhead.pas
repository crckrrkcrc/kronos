unit ExAot15_exHead;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ex/exHead.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init15(var Image: TCodeModule);
procedure Run15(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init15(var Image: TCodeModule);
  const DataBytes: array[0..127] of Byte = (
    101,120,72,101,97,100,0,0,0,0,0,0,62,62,62,32,0,0,0,0,37,45,42,46,42,115,0,0,32,80,82,69,
    83,83,32,65,78,89,32,75,69,89,0,0,92,114,0,0,60,60,60,32,37,115,0,0,92,114,0,0,60,60,60,32,
    37,115,0,0,37,115,0,0,37,115,0,0,92,114,0,0,37,115,0,0,217,1,0,0,28,0,0,0,85,0,0,0,
    4,1,0,0,64,1,0,0,174,1,0,0,207,1,0,0,4,0,0,0,32,0,0,0,3,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'exHead'; Path := Name+'.pas';
    Pool := 21; Procs := 7; Code := Procs;
    Multi := 2; Extra := 40;
    Globals := 15; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 17;
    Imports[1].Target := 6;
    Imports[2].Target := 34;
    Imports[3].Target := 8;
    Imports[4].Target := 7;
  end end;

procedure Run15(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B69, B78, B84;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      28: goto B28;
      69: goto B69;
      78: goto B78;
      84: goto B84;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(1);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 127;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Global(8)];
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v9,0)] := Byte(27);
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 69;
    D.Invoke(D.Target(2),2);
    Exit;
  B69:
    D.Release(6);
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(84); goto B84 end else begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(84); goto B84 end;
  B84:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B85, B95, B104, B122, B139, B143, B153, B161, B163, B171, B186, B208, B214, B217, B224, B234, B239, B249, B253, B256, B259;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      85: goto B85;
      95: goto B95;
      104: goto B104;
      122: goto B122;
      139: goto B139;
      143: goto B143;
      153: goto B153;
      161: goto B161;
      163: goto B163;
      171: goto B171;
      186: goto B186;
      208: goto B208;
      214: goto B214;
      217: goto B217;
      224: goto B224;
      234: goto B234;
      239: goto B239;
      249: goto B249;
      253: goto B253;
      256: goto B256;
      259: goto B259;
    else D.Trap('invalid continuation') end;
  B85:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 95;
    D.Invoke(D.Target(5),66);
    Exit;
  B95:
    v1 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 104;
    D.Invoke(D.Target(1),8);
    Exit;
  B104:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Pool()+3;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 122;
    D.Invoke(D.Target(3),4);
    Exit;
  B122:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 139;
    D.Invoke(D.Target(3),5);
    Exit;
  B139:
    D.Release(2);
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(143); goto B143 end;
  B143:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 10);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(161); goto B161 end end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 13);
    D.ResultWord(v4);
    begin D.Step(161); goto B161 end;
  B161:
    v1 := D.Argument();
    if v1=0 then begin D.Step(171); goto B171 end else begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(92);
    begin D.Step(171); goto B171 end;
  B171:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(143); goto B143 end else begin D.Step(186); goto B186 end;
  B186:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Pool()+5;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v7);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 208;
    D.Invoke(D.Target(1),5);
    Exit;
  B208:
    D.Release(3);
    D.ResultWord(0);
    PC := 214;
    D.Invoke(D.Target(1),13);
    Exit;
  B214:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(256); goto B256 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (14));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 224;
    D.Invoke(D.Target(1),8);
    Exit;
  B224:
    v1 := D.Pool()+7;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 234;
    D.Invoke(D.Target(1),5);
    Exit;
  B234:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 239;
    D.Invoke(D.Target(4),1);
    Exit;
  B239:
    v1 := D.Pool()+11;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 249;
    D.Invoke(D.Target(1),5);
    Exit;
  B249:
    D.ResultWord(0);
    PC := 253;
    D.Invoke(D.Target(1),13);
    Exit;
  B253:
    PC := 256;
    D.Invoke(D.Target(5),64);
    Exit;
  B256:
    PC := 259;
    D.Invoke(D.Target(5),29);
    Exit;
  B259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B260, B267, B271, B283, B289, B293, B298, B308, B312, B315, B318;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      260: goto B260;
      267: goto B267;
      271: goto B271;
      283: goto B283;
      289: goto B289;
      293: goto B293;
      298: goto B298;
      308: goto B308;
      312: goto B312;
      315: goto B315;
      318: goto B318;
    else D.Trap('invalid continuation') end;
  B260:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 267;
    D.Invoke(D.Target(5),66);
    Exit;
  B267:
    D.ResultWord(1);
    PC := 271;
    D.Invoke(D.Target(1),37);
    Exit;
  B271:
    v1 := D.Pool()+12;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 283;
    D.Invoke(D.Target(1),5);
    Exit;
  B283:
    D.Release(1);
    D.ResultWord(0);
    PC := 289;
    D.Invoke(D.Target(1),37);
    Exit;
  B289:
    D.ResultWord(0);
    PC := 293;
    D.Invoke(D.Target(1),13);
    Exit;
  B293:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 298;
    D.Invoke(D.Target(4),1);
    Exit;
  B298:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 308;
    D.Invoke(D.Target(1),5);
    Exit;
  B308:
    D.ResultWord(0);
    PC := 312;
    D.Invoke(D.Target(1),13);
    Exit;
  B312:
    PC := 315;
    D.Invoke(D.Target(5),64);
    Exit;
  B315:
    PC := 318;
    D.Invoke(D.Target(5),29);
    Exit;
  B318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B320, B324, B349, B376, B383, B407, B419, B423, B426, B429;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      320: goto B320;
      324: goto B324;
      349: goto B349;
      376: goto B376;
      383: goto B383;
      407: goto B407;
      419: goto B419;
      423: goto B423;
      426: goto B426;
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B320:
    D.SaveValues();
    PC := 324;
    D.Invoke(D.Target(5),65);
    Exit;
  B324:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+15;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 349;
    D.Invoke(D.Target(3),4);
    Exit;
  B349:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+17;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 376;
    D.Invoke(D.Target(3),4);
    Exit;
  B376:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Global(2)] := v1;
    PC := 383;
    D.Enter(1,D.Frame^);
    Exit;
  B383:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+18;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 407;
    D.Invoke(D.Target(3),4);
    Exit;
  B407:
    D.Release(3);
    v1 := D.Pool()+19;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 419;
    D.Invoke(D.Target(1),5);
    Exit;
  B419:
    D.ResultWord(0);
    PC := 423;
    D.Invoke(D.Target(1),13);
    Exit;
  B423:
    PC := 426;
    D.Invoke(D.Target(5),64);
    Exit;
  B426:
    PC := 429;
    D.Invoke(D.Target(5),29);
    Exit;
  B429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B430, B441, B453, B459, B462;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      430: goto B430;
      441: goto B441;
      453: goto B453;
      459: goto B459;
      462: goto B462;
    else D.Trap('invalid continuation') end;
  B430:
    D.Reserve(2);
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
    PC := 441;
    D.Invoke(D.Target(5),66);
    Exit;
  B441:
    v1 := D.Pool()+20;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 453;
    D.Invoke(D.Target(1),5);
    Exit;
  B453:
    D.Release(1);
    D.ResultWord(0);
    PC := 459;
    D.Invoke(D.Target(1),13);
    Exit;
  B459:
    PC := 462;
    D.Invoke(D.Target(5),29);
    Exit;
  B462:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B463, B466, B469, B472;
  begin
    case PC of
      463: goto B463;
      466: goto B466;
      469: goto B469;
      472: goto B472;
    else D.Trap('invalid continuation') end;
  B463:
    PC := 466;
    D.Invoke(D.Target(5),66);
    Exit;
  B466:
    PC := 469;
    D.Invoke(D.Target(5),64);
    Exit;
  B469:
    PC := 472;
    D.Invoke(D.Target(5),29);
    Exit;
  B472:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B473, B499;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      473: goto B473;
      499: goto B499;
    else D.Trap('invalid continuation') end;
  B473:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(6)] := 0;
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(2)] := v3;
    v4 := D.ExternalWord(D.Target(1),5);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v5) - (16));
    D.Words[D.Global(5)] := v6;
    v7 := D.Global(8);
    D.ResultWord(v7);
    D.ResultWord(16);
    PC := 499;
    D.Invoke(D.Target(2),3);
    Exit;
  B499:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..84: Routine1;
    85..259: Routine2;
    260..318: Routine3;
    320..429: Routine4;
    430..462: Routine5;
    463..472: Routine6;
    473..499: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

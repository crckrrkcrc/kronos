unit ExAot541_pedModel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedModel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init541(var Image: TCodeModule);
procedure Run541(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init541(var Image: TCodeModule);
  const DataBytes: array[0..383] of Byte = (
    112,101,100,77,111,100,101,108,0,0,0,0,46,46,46,46,46,0,0,0,46,112,99,98,0,0,0,0,238,197,32,200,
    215,193,212,201,204,207,32,208,193,205,209,212,201,46,92,110,250,193,208,210,207,211,32,37,100,32,98,0,116,109,112,0,
    238,197,32,205,207,199,213,32,208,210,207,222,197,211,212,216,32,205,207,196,197,204,216,32,201,218,32,198,193,202,204,193,
    32,34,37,115,34,46,92,110,230,193,202,204,32,211,207,196,197,210,214,201,212,32,206,197,203,207,210,210,197,203,212,206,
    217,197,32,196,193,206,206,217,197,46,0,0,114,0,0,0,114,101,97,100,32,37,100,32,116,121,112,101,115,92,110,0,
    114,101,97,100,32,37,100,32,115,105,103,110,97,108,115,92,110,0,0,0,114,101,97,100,32,37,100,32,99,104,105,112,
    115,92,110,0,114,119,0,0,119,0,0,0,114,0,0,0,247,32,198,193,202,204,197,32,34,37,115,34,32,206,197,32,
    206,193,202,196,197,206,32,220,204,197,205,197,206,212,32,34,37,115,34,46,0,0,0,0,202,11,0,0,244,8,0,0,
    60,9,0,0,81,9,0,0,161,9,0,0,30,10,0,0,166,10,0,0,171,10,0,0,58,11,0,0,132,5,0,0,
    182,8,0,0,89,7,0,0,112,0,0,0,131,0,0,0,164,0,0,0,225,0,0,0,234,0,0,0,106,1,0,0,
    163,1,0,0,212,1,0,0,13,2,0,0,44,2,0,0,74,2,0,0,190,2,0,0,90,2,0,0,138,2,0,0,
    206,5,0,0,126,7,0,0,7,0,0,0,78,0,0,0,4,0,0,0,0,4,0,0,3,0,0,0,20,0,0,0);

  begin with Image do begin
    Name := 'pedModel'; Path := Name+'.pas';
    Pool := 62; Procs := 28; Code := Procs;
    Multi := 3; Extra := 1122;
    Globals := 15; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 0;
    Imports[2].Target := 543;
    Imports[3].Target := 542;
    Imports[4].Target := 36;
    Imports[5].Target := 544;
  end end;

procedure Run541(var PC: Integer; const D: TDirectContext);
  procedure Routine12;
  label B112, B128;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      112: goto B112;
      128: goto B128;
    else D.Trap('invalid continuation') end;
  B112:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Pool()+7;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 128;
    D.Invoke(D.Target(4),3);
    Exit;
  B128:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B131, B140, B143, B150, B155, B161, B163;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      131: goto B131;
      140: goto B140;
      143: goto B143;
      150: goto B150;
      155: goto B155;
      161: goto B161;
      163: goto B163;
    else D.Trap('invalid continuation') end;
  B131:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(143); goto B143 end else begin D.Step(140); goto B140 end;
  B140:
    D.Trap('TRAP 72');
    Exit;
  B143:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 150;
    D.Invoke(D.Target(1),5);
    Exit;
  B150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(163); goto B163 end else begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(163); goto B163 end else begin D.Step(161); goto B161 end;
  B161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 163;
    D.Enter(12,D.Frame^);
    Exit;
  B163:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B164, B178, B181, B187, B194, B199, B205, B207, B209, B214, B217, B219;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      164: goto B164;
      178: goto B178;
      181: goto B181;
      187: goto B187;
      194: goto B194;
      199: goto B199;
      205: goto B205;
      207: goto B207;
      209: goto B209;
      214: goto B214;
      217: goto B217;
      219: goto B219;
    else D.Trap('invalid continuation') end;
  B164:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := LongInt(Int64(v3) + (3));
    v5 := SarLongInt(v4,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(181); goto B181 end else begin D.Step(178); goto B178 end;
  B178:
    D.Trap('TRAP 72');
    Exit;
  B181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(209); goto B209 end else begin D.Step(187); goto B187 end;
  B187:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 194;
    D.Invoke(D.Target(1),5);
    Exit;
  B194:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(219); goto B219 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(219); goto B219 end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 207;
    D.Enter(12,D.Frame^);
    Exit;
  B207:
    begin D.Step(219); goto B219 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 214;
    D.Invoke(D.Target(1),9);
    Exit;
  B214:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(219); goto B219 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 219;
    D.Enter(12,D.Frame^);
    Exit;
  B219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B225, B233;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      225: goto B225;
      233: goto B233;
    else D.Trap('invalid continuation') end;
  B225:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 233;
    D.Invoke(D.Target(1),7);
    Exit;
  B233:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B234, B244, B249, B259, B269, B275, B291, B295, B303, B305, B314, B335, B345, B361;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      234: goto B234;
      244: goto B244;
      249: goto B249;
      259: goto B259;
      269: goto B269;
      275: goto B275;
      291: goto B291;
      295: goto B295;
      303: goto B303;
      305: goto B305;
      314: goto B314;
      335: goto B335;
      345: goto B345;
      361: goto B361;
    else D.Trap('invalid continuation') end;
  B234:
    D.Reserve(5);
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
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(291); goto B291 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 > 32);
    if v5=0 then begin D.Step(291); goto B291 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(291); goto B291 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 74);
    if v2=0 then begin D.Step(291); goto B291 end else begin D.Step(275); goto B275 end;
  B275:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(244); goto B244 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(303); goto B303 end else begin D.Step(295); goto B295 end;
  B295:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+15;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(303); goto B303 end;
  B303:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Pool()+5;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(335); goto B335 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Pool()+5;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(305); goto B305 end;
  B335:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 79;
    v2 := Ord(v1 <= 79);
    if v2=0 then begin D.Step(361); goto B361 end else begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(345); goto B345 end else begin D.Step(361); goto B361 end;
  B361:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B362, B377, B384, B394, B418;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      362: goto B362;
      377: goto B377;
      384: goto B384;
      394: goto B394;
      418: goto B418;
    else D.Trap('invalid continuation') end;
  B362:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(418); goto B418 end else begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 1024);
    if v2=0 then begin D.Step(394); goto B394 end else begin D.Step(384); goto B384 end;
  B384:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 394;
    D.Invoke(D.Target(3),10);
    Exit;
  B394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(377); goto B377 end else begin D.Step(418); goto B418 end;
  B418:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B419, B431, B445, B452, B459, B467;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      419: goto B419;
      431: goto B431;
      445: goto B445;
      452: goto B452;
      459: goto B459;
      467: goto B467;
    else D.Trap('invalid continuation') end;
  B419:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(5);
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v4 > 1024);
    if v5=0 then begin D.Step(467); goto B467 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Global(5);
    Dec(D.Words[D.Check(v1)],1024);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(4096);
    D.ResultWord(1);
    PC := 445;
    D.Invoke(D.Target(3),9);
    Exit;
  B445:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 <= 1024);
    if v2=0 then begin D.Step(431); goto B431 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 1024);
    if v2=0 then begin D.Step(467); goto B467 end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 467;
    D.Invoke(D.Target(3),10);
    Exit;
  B467:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B468, B483, B490, B498, B500, B524;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      468: goto B468;
      483: goto B483;
      490: goto B490;
      498: goto B498;
      500: goto B500;
      524: goto B524;
    else D.Trap('invalid continuation') end;
  B468:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(524); goto B524 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 1024);
    if v2=0 then begin D.Step(500); goto B500 end else begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 498;
    D.Invoke(D.Target(3),11);
    Exit;
  B498:
    D.Words[D.Global(5)] := 0;
    begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(483); goto B483 end else begin D.Step(524); goto B524 end;
  B524:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B525, B533, B543;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      525: goto B525;
      533: goto B533;
      543: goto B543;
    else D.Trap('invalid continuation') end;
  B525:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2 = 1024);
    if v3=0 then begin D.Step(543); goto B543 end else begin D.Step(533); goto B533 end;
  B533:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 543;
    D.Invoke(D.Target(3),10);
    Exit;
  B543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B556, B564, B572, B574;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      556: goto B556;
      564: goto B564;
      572: goto B572;
      574: goto B574;
    else D.Trap('invalid continuation') end;
  B556:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2 = 1024);
    if v3=0 then begin D.Step(574); goto B574 end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 572;
    D.Invoke(D.Target(3),11);
    Exit;
  B572:
    D.Words[D.Global(5)] := 0;
    begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(5);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B586, B599;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      586: goto B586;
      599: goto B599;
    else D.Trap('invalid continuation') end;
  B586:
    v1 := D.Pool()+16;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 599;
    D.Invoke(D.Target(4),3);
    Exit;
  B599:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B602, B617, B628, B635, B644, B646, B649;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      602: goto B602;
      617: goto B617;
      628: goto B628;
      635: goto B635;
      644: goto B644;
      646: goto B646;
      649: goto B649;
    else D.Trap('invalid continuation') end;
  B602:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(644); goto B644 end else begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(635); goto B635 end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(617); goto B617 end else begin D.Step(644); goto B644 end;
  B644:
    PC := 646;
    D.Enter(22,D.Frame^);
    Exit;
  B646:
    D.Trap('TRAP 70');
    Exit;
  B649:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B650, B665, B678, B687, B696, B698, B701;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      650: goto B650;
      665: goto B665;
      678: goto B678;
      687: goto B687;
      696: goto B696;
      698: goto B698;
      701: goto B701;
    else D.Trap('invalid continuation') end;
  B650:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(696); goto B696 end else begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(687); goto B687 end else begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(665); goto B665 end else begin D.Step(696); goto B696 end;
  B696:
    PC := 698;
    D.Enter(22,D.Frame^);
    Exit;
  B698:
    D.Trap('TRAP 70');
    Exit;
  B701:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B702, B721, B733, B741, B748, B750, B755, B766, B772, B778, B784, B788, B794, B796, B800, B814, B826, B840, B844, B858, B861, B866, B871, B876, B881, B885, B899, B913, B916, B921, B926, B930, B943, B953, B967, B977, B981, B988, B990, B994, B1006, B1019, B1033, B1037, B1049, B1054, B1059, B1067, B1071, B1084, B1094, B1104, B1108, B1115, B1117, B1121, B1135, B1147, B1161, B1165, B1179, B1183, B1188, B1195, B1200, B1205, B1209, B1222, B1236, B1246, B1251, B1272, B1282, B1287, B1299, B1321, B1335, B1347, B1366, B1401, B1411;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      702: goto B702;
      721: goto B721;
      733: goto B733;
      741: goto B741;
      748: goto B748;
      750: goto B750;
      755: goto B755;
      766: goto B766;
      772: goto B772;
      778: goto B778;
      784: goto B784;
      788: goto B788;
      794: goto B794;
      796: goto B796;
      800: goto B800;
      814: goto B814;
      826: goto B826;
      840: goto B840;
      844: goto B844;
      858: goto B858;
      861: goto B861;
      866: goto B866;
      871: goto B871;
      876: goto B876;
      881: goto B881;
      885: goto B885;
      899: goto B899;
      913: goto B913;
      916: goto B916;
      921: goto B921;
      926: goto B926;
      930: goto B930;
      943: goto B943;
      953: goto B953;
      967: goto B967;
      977: goto B977;
      981: goto B981;
      988: goto B988;
      990: goto B990;
      994: goto B994;
      1006: goto B1006;
      1019: goto B1019;
      1033: goto B1033;
      1037: goto B1037;
      1049: goto B1049;
      1054: goto B1054;
      1059: goto B1059;
      1067: goto B1067;
      1071: goto B1071;
      1084: goto B1084;
      1094: goto B1094;
      1104: goto B1104;
      1108: goto B1108;
      1115: goto B1115;
      1117: goto B1117;
      1121: goto B1121;
      1135: goto B1135;
      1147: goto B1147;
      1161: goto B1161;
      1165: goto B1165;
      1179: goto B1179;
      1183: goto B1183;
      1188: goto B1188;
      1195: goto B1195;
      1200: goto B1200;
      1205: goto B1205;
      1209: goto B1209;
      1222: goto B1222;
      1236: goto B1236;
      1246: goto B1246;
      1251: goto B1251;
      1272: goto B1272;
      1282: goto B1282;
      1287: goto B1287;
      1299: goto B1299;
      1321: goto B1321;
      1335: goto B1335;
      1347: goto B1347;
      1366: goto B1366;
      1401: goto B1401;
      1411: goto B1411;
    else D.Trap('invalid continuation') end;
  B702:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 721;
    D.Enter(16,D.Frame^);
    Exit;
  B721:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+35;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 733;
    D.Invoke(D.Target(3),1);
    Exit;
  B733:
    D.Words[D.Global(5)] := 1024;
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 741;
    D.Enter(20,D.Frame^);
    Exit;
  B741:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 334);
    if v2=0 then begin D.Step(750); goto B750 end else begin D.Step(748); goto B748 end;
  B748:
    PC := 750;
    D.Enter(22,D.Frame^);
    Exit;
  B750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 755;
    D.Invoke(D.Target(1),1);
    Exit;
  B755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+13)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (6));
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 766;
    D.Enter(17,D.Frame^);
    Exit;
  B766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (10));
    D.ResultWord(v3);
    PC := 772;
    D.Enter(20,D.Frame^);
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v3);
    PC := 778;
    D.Enter(20,D.Frame^);
    Exit;
  B778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (12));
    D.ResultWord(v3);
    PC := 784;
    D.Enter(20,D.Frame^);
    Exit;
  B784:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 788;
    D.Enter(20,D.Frame^);
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 145);
    if v2=0 then begin D.Step(796); goto B796 end else begin D.Step(794); goto B794 end;
  B794:
    PC := 796;
    D.Enter(22,D.Frame^);
    Exit;
  B796:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 800;
    D.Enter(20,D.Frame^);
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 814;
    D.Enter(14,D.Frame^);
    Exit;
  B814:
    v1 := D.Pool()+36;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 826;
    D.Invoke(D.Target(6),5);
    Exit;
  B826:
    D.Release(1);
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(977); goto B977 end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 844;
    D.Enter(13,D.Frame^);
    Exit;
  B844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) + (3));
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 858;
    D.Enter(17,D.Frame^);
    Exit;
  B858:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 861;
    D.Enter(20,D.Frame^);
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 866;
    D.Enter(20,D.Frame^);
    Exit;
  B866:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 871;
    D.Enter(20,D.Frame^);
    Exit;
  B871:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 876;
    D.Enter(20,D.Frame^);
    Exit;
  B876:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 881;
    D.Enter(20,D.Frame^);
    Exit;
  B881:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 885;
    D.Enter(20,D.Frame^);
    Exit;
  B885:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(20);
    PC := 899;
    D.Enter(14,D.Frame^);
    Exit;
  B899:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(967); goto B967 end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 916;
    D.Enter(20,D.Frame^);
    Exit;
  B916:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 921;
    D.Enter(20,D.Frame^);
    Exit;
  B921:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 926;
    D.Enter(20,D.Frame^);
    Exit;
  B926:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 930;
    D.Enter(20,D.Frame^);
    Exit;
  B930:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 943;
    D.Enter(14,D.Frame^);
    Exit;
  B943:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) * (3));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 953;
    D.Enter(17,D.Frame^);
    Exit;
  B953:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(913); goto B913 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(840); goto B840 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 981;
    D.Enter(20,D.Frame^);
    Exit;
  B981:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 789);
    if v2=0 then begin D.Step(990); goto B990 end else begin D.Step(988); goto B988 end;
  B988:
    PC := 990;
    D.Enter(22,D.Frame^);
    Exit;
  B990:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 994;
    D.Enter(20,D.Frame^);
    Exit;
  B994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1006;
    D.Enter(14,D.Frame^);
    Exit;
  B1006:
    v1 := D.Pool()+40;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1019;
    D.Invoke(D.Target(6),5);
    Exit;
  B1019:
    D.Release(1);
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1037;
    D.Enter(13,D.Frame^);
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+(v3))] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (7));
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 1049;
    D.Enter(17,D.Frame^);
    Exit;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1054;
    D.Enter(20,D.Frame^);
    Exit;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 1059;
    D.Enter(20,D.Frame^);
    Exit;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 1067;
    D.Enter(20,D.Frame^);
    Exit;
  B1067:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 1071;
    D.Enter(20,D.Frame^);
    Exit;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 1084;
    D.Enter(14,D.Frame^);
    Exit;
  B1084:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) * (3));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 1094;
    D.Enter(17,D.Frame^);
    Exit;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 1108;
    D.Enter(20,D.Frame^);
    Exit;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 666);
    if v2=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1115); goto B1115 end;
  B1115:
    PC := 1117;
    D.Enter(22,D.Frame^);
    Exit;
  B1117:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 1121;
    D.Enter(20,D.Frame^);
    Exit;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1135;
    D.Enter(14,D.Frame^);
    Exit;
  B1135:
    v1 := D.Pool()+45;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1147;
    D.Invoke(D.Target(6),5);
    Exit;
  B1147:
    D.Release(1);
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1165;
    D.Enter(13,D.Frame^);
    Exit;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v8) + (4));
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 1179;
    D.Enter(17,D.Frame^);
    Exit;
  B1179:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 1183;
    D.Enter(20,D.Frame^);
    Exit;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 1188;
    D.Enter(25,D.Frame^);
    Exit;
  B1188:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    PC := 1195;
    D.Enter(20,D.Frame^);
    Exit;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1200;
    D.Enter(20,D.Frame^);
    Exit;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 1205;
    D.Enter(20,D.Frame^);
    Exit;
  B1205:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 1209;
    D.Enter(20,D.Frame^);
    Exit;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 1222;
    D.Enter(14,D.Frame^);
    Exit;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+15);
    D.ResultWord(v5);
    PC := 1246;
    D.Enter(20,D.Frame^);
    Exit;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 1251;
    D.Enter(24,D.Frame^);
    Exit;
  B1251:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (1));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (3));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1161); goto B1161 end else begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1287;
    D.Invoke(D.Target(3),3);
    Exit;
  B1287:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1335); goto B1335 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(4);
    PC := 1321;
    D.Enter(14,D.Frame^);
    Exit;
  B1321:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1299); goto B1299 end else begin D.Step(1335); goto B1335 end;
  B1335:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.Words[D.Check(D.Frame^+11)] := v7;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Words[D.Check(D.Frame^+17)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := LongInt(Int64(v11) + (8));
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Check(v12);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := D.Check(Int64(v15)+Int64(v13)*3);
    D.Words[D.Check(Int64(v10)+(v8))] := v16;
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := LongInt(Int64(v17) + (5));
    Inc(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := LongInt(Int64(v19) + (1));
    D.Words[D.Check(D.Frame^+13)] := v20;
    v21 := D.Words[D.Check(D.Frame^+17)];
    v22 := Ord(v20 > v21);
    if v22=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1347); goto B1347 end else begin D.Step(1411); goto B1411 end;
  B1411:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1412, B1423, B1426, B1431, B1434, B1440, B1442, B1447, B1452, B1457, B1462, B1466, B1472, B1480, B1484;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1412: goto B1412;
      1423: goto B1423;
      1426: goto B1426;
      1431: goto B1431;
      1434: goto B1434;
      1440: goto B1440;
      1442: goto B1442;
      1447: goto B1447;
      1452: goto B1452;
      1457: goto B1457;
      1462: goto B1462;
      1466: goto B1466;
      1472: goto B1472;
      1480: goto B1480;
      1484: goto B1484;
    else D.Trap('invalid continuation') end;
  B1412:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1423); goto B1423 end;
  B1423:
    D.Trap('TRAP 72');
    Exit;
  B1426:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1434); goto B1434 end else begin D.Step(1431); goto B1431 end;
  B1431:
    D.Trap('TRAP 72');
    Exit;
  B1434:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1440;
    D.Invoke(D.Target(4),1);
    Exit;
  B1440:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1466); goto B1466 end else begin D.Step(1442); goto B1442 end;
  B1442:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1447); goto B1447 end;
  B1447:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1452;
    D.Invoke(D.Target(3),3);
    Exit;
  B1452:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 1457;
    D.Invoke(D.Target(1),8);
    Exit;
  B1457:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1462;
    D.Invoke(D.Target(1),7);
    Exit;
  B1462:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1466;
    D.Invoke(D.Target(4),4);
    Exit;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1472;
    D.Enter(23,D.Frame^);
    Exit;
  B1472:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (13));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1480;
    D.Invoke(D.Target(1),12);
    Exit;
  B1480:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1484;
    D.Invoke(D.Target(4),2);
    Exit;
  B1484:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1486, B1505, B1517, B1523, B1537, B1539, B1546, B1552, B1556, B1560, B1564, B1568, B1574, B1584, B1597, B1600, B1604, B1608, B1612, B1616, B1622, B1636, B1640, B1644, B1648, B1654, B1664, B1678, B1687, B1692, B1698, B1708, B1719, B1723, B1726, B1730, B1736, B1746, B1755, B1760, B1766, B1776, B1789, B1793, B1797, B1801, B1805, B1811, B1825, B1829, B1843, B1852, B1857, B1865, B1871, B1875, B1880;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1486: goto B1486;
      1505: goto B1505;
      1517: goto B1517;
      1523: goto B1523;
      1537: goto B1537;
      1539: goto B1539;
      1546: goto B1546;
      1552: goto B1552;
      1556: goto B1556;
      1560: goto B1560;
      1564: goto B1564;
      1568: goto B1568;
      1574: goto B1574;
      1584: goto B1584;
      1597: goto B1597;
      1600: goto B1600;
      1604: goto B1604;
      1608: goto B1608;
      1612: goto B1612;
      1616: goto B1616;
      1622: goto B1622;
      1636: goto B1636;
      1640: goto B1640;
      1644: goto B1644;
      1648: goto B1648;
      1654: goto B1654;
      1664: goto B1664;
      1678: goto B1678;
      1687: goto B1687;
      1692: goto B1692;
      1698: goto B1698;
      1708: goto B1708;
      1719: goto B1719;
      1723: goto B1723;
      1726: goto B1726;
      1730: goto B1730;
      1736: goto B1736;
      1746: goto B1746;
      1755: goto B1755;
      1760: goto B1760;
      1766: goto B1766;
      1776: goto B1776;
      1789: goto B1789;
      1793: goto B1793;
      1797: goto B1797;
      1801: goto B1801;
      1805: goto B1805;
      1811: goto B1811;
      1825: goto B1825;
      1829: goto B1829;
      1843: goto B1843;
      1852: goto B1852;
      1857: goto B1857;
      1865: goto B1865;
      1871: goto B1871;
      1875: goto B1875;
      1880: goto B1880;
    else D.Trap('invalid continuation') end;
  B1486:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1505;
    D.Enter(16,D.Frame^);
    Exit;
  B1505:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1517;
    D.Invoke(D.Target(2),1);
    Exit;
  B1517:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Global(2);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+50;
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1537;
    D.Invoke(D.Target(3),2);
    Exit;
  B1537:
    D.Release(1);
    begin D.Step(1539); goto B1539 end;
  B1539:
    D.Words[D.Global(5)] := 0;
    D.ResultWord(334);
    PC := 1546;
    D.Enter(21,D.Frame^);
    Exit;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1552;
    D.Enter(19,D.Frame^);
    Exit;
  B1552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 1556;
    D.Enter(21,D.Frame^);
    Exit;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 1560;
    D.Enter(21,D.Frame^);
    Exit;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(v2);
    PC := 1564;
    D.Enter(21,D.Frame^);
    Exit;
  B1564:
    D.ResultWord(145);
    PC := 1568;
    D.Enter(21,D.Frame^);
    Exit;
  B1568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1574;
    D.Enter(21,D.Frame^);
    Exit;
  B1574:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := LongInt(Int64(v6) + (3));
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1597;
    D.Enter(19,D.Frame^);
    Exit;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1600;
    D.Enter(21,D.Frame^);
    Exit;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1604;
    D.Enter(21,D.Frame^);
    Exit;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1608;
    D.Enter(21,D.Frame^);
    Exit;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1612;
    D.Enter(21,D.Frame^);
    Exit;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 1616;
    D.Enter(21,D.Frame^);
    Exit;
  B1616:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1622;
    D.Enter(21,D.Frame^);
    Exit;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1678); goto B1678 end else begin D.Step(1636); goto B1636 end;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1640;
    D.Enter(21,D.Frame^);
    Exit;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1644;
    D.Enter(21,D.Frame^);
    Exit;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1648;
    D.Enter(21,D.Frame^);
    Exit;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1654;
    D.Enter(21,D.Frame^);
    Exit;
  B1654:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) * (3));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 1664;
    D.Enter(19,D.Frame^);
    Exit;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1636); goto B1636 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1584); goto B1584 end else begin D.Step(1687); goto B1687 end;
  B1687:
    D.ResultWord(789);
    PC := 1692;
    D.Enter(21,D.Frame^);
    Exit;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1698;
    D.Enter(21,D.Frame^);
    Exit;
  B1698:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1755); goto B1755 end else begin D.Step(1708); goto B1708 end;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1719;
    D.Enter(19,D.Frame^);
    Exit;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1723;
    D.Enter(21,D.Frame^);
    Exit;
  B1723:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1726;
    D.Enter(21,D.Frame^);
    Exit;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1730;
    D.Enter(21,D.Frame^);
    Exit;
  B1730:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1736;
    D.Enter(21,D.Frame^);
    Exit;
  B1736:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) * (3));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 1746;
    D.Enter(19,D.Frame^);
    Exit;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1708); goto B1708 end else begin D.Step(1755); goto B1755 end;
  B1755:
    D.ResultWord(666);
    PC := 1760;
    D.Enter(21,D.Frame^);
    Exit;
  B1760:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1766;
    D.Enter(21,D.Frame^);
    Exit;
  B1766:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1776); goto B1776 end;
  B1776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1789;
    D.Enter(19,D.Frame^);
    Exit;
  B1789:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1793;
    D.Enter(21,D.Frame^);
    Exit;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1797;
    D.Enter(21,D.Frame^);
    Exit;
  B1797:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1801;
    D.Enter(21,D.Frame^);
    Exit;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1805;
    D.Enter(21,D.Frame^);
    Exit;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1811;
    D.Enter(21,D.Frame^);
    Exit;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1825); goto B1825 end;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1829;
    D.Enter(21,D.Frame^);
    Exit;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1825); goto B1825 end else begin D.Step(1843); goto B1843 end;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1865); goto B1865 end else begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 1865;
    D.Invoke(D.Target(3),11);
    Exit;
  B1865:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    PC := 1871;
    D.Invoke(D.Target(2),17);
    Exit;
  B1871:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1875;
    D.Invoke(D.Target(3),6);
    Exit;
  B1875:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1880;
    D.Invoke(D.Target(3),3);
    Exit;
  B1880:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1881, B1892, B1894, B1899, B1904, B1908, B1913, B1917;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1881: goto B1881;
      1892: goto B1892;
      1894: goto B1894;
      1899: goto B1899;
      1904: goto B1904;
      1908: goto B1908;
      1913: goto B1913;
      1917: goto B1917;
    else D.Trap('invalid continuation') end;
  B1881:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(2)] := 2147483520;
    v4 := D.Words[D.Global(7)];
    D.ResultWord(v4);
    PC := 1892;
    D.Invoke(D.Target(4),1);
    Exit;
  B1892:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1908); goto B1908 end else begin D.Step(1894); goto B1894 end;
  B1894:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1899); goto B1899 end;
  B1899:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1904;
    D.Invoke(D.Target(3),3);
    Exit;
  B1904:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1908;
    D.Invoke(D.Target(4),4);
    Exit;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1913;
    D.Enter(26,D.Frame^);
    Exit;
  B1913:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1917;
    D.Invoke(D.Target(4),2);
    Exit;
  B1917:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1918, B1935, B1947, B1954, B1958, B1965, B1967, B1970, B1974, B1980, B1982, B1986, B1997, B2004, B2013, B2017, B2023, B2029, B2035, B2041, B2045, B2060, B2076, B2079, B2084, B2089, B2093, B2106, B2116, B2130, B2135, B2147, B2157, B2160, B2164, B2176, B2179, B2183, B2188, B2198, B2207, B2212, B2227;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1918: goto B1918;
      1935: goto B1935;
      1947: goto B1947;
      1954: goto B1954;
      1958: goto B1958;
      1965: goto B1965;
      1967: goto B1967;
      1970: goto B1970;
      1974: goto B1974;
      1980: goto B1980;
      1982: goto B1982;
      1986: goto B1986;
      1997: goto B1997;
      2004: goto B2004;
      2013: goto B2013;
      2017: goto B2017;
      2023: goto B2023;
      2029: goto B2029;
      2035: goto B2035;
      2041: goto B2041;
      2045: goto B2045;
      2060: goto B2060;
      2076: goto B2076;
      2079: goto B2079;
      2084: goto B2084;
      2089: goto B2089;
      2093: goto B2093;
      2106: goto B2106;
      2116: goto B2116;
      2130: goto B2130;
      2135: goto B2135;
      2147: goto B2147;
      2157: goto B2157;
      2160: goto B2160;
      2164: goto B2164;
      2176: goto B2176;
      2179: goto B2179;
      2183: goto B2183;
      2188: goto B2188;
      2198: goto B2198;
      2207: goto B2207;
      2212: goto B2212;
      2227: goto B2227;
    else D.Trap('invalid continuation') end;
  B1918:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := 3+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v5,v6);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1935;
    D.Enter(16,D.Frame^);
    Exit;
  B1935:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1947;
    D.Invoke(D.Target(3),1);
    Exit;
  B1947:
    D.Words[D.Global(5)] := 1024;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1954;
    D.Enter(13,D.Frame^);
    Exit;
  B1954:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 1958;
    D.Enter(20,D.Frame^);
    Exit;
  B1958:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 334);
    if v2=0 then begin D.Step(1967); goto B1967 end else begin D.Step(1965); goto B1965 end;
  B1965:
    PC := 1967;
    D.Enter(22,D.Frame^);
    Exit;
  B1967:
    D.ResultWord(7);
    PC := 1970;
    D.Enter(18,D.Frame^);
    Exit;
  B1970:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 1974;
    D.Enter(20,D.Frame^);
    Exit;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 145);
    if v2=0 then begin D.Step(1982); goto B1982 end else begin D.Step(1980); goto B1980 end;
  B1980:
    PC := 1982;
    D.Enter(22,D.Frame^);
    Exit;
  B1982:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 1986;
    D.Enter(20,D.Frame^);
    Exit;
  B1986:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2207); goto B2207 end else begin D.Step(1997); goto B1997 end;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2004;
    D.Enter(17,D.Frame^);
    Exit;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(2157); goto B2157 end else begin D.Step(2013); goto B2013 end;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2017;
    D.Enter(20,D.Frame^);
    Exit;
  B2017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 2023;
    D.Enter(20,D.Frame^);
    Exit;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 2029;
    D.Enter(20,D.Frame^);
    Exit;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    D.ResultWord(v3);
    PC := 2035;
    D.Enter(20,D.Frame^);
    Exit;
  B2035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    D.ResultWord(v3);
    PC := 2041;
    D.Enter(20,D.Frame^);
    Exit;
  B2041:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 2045;
    D.Enter(20,D.Frame^);
    Exit;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(20);
    PC := 2060;
    D.Enter(14,D.Frame^);
    Exit;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(D.Frame^+16)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2130); goto B2130 end else begin D.Step(2076); goto B2076 end;
  B2076:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2079;
    D.Enter(20,D.Frame^);
    Exit;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2084;
    D.Enter(20,D.Frame^);
    Exit;
  B2084:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2089;
    D.Enter(20,D.Frame^);
    Exit;
  B2089:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 2093;
    D.Enter(20,D.Frame^);
    Exit;
  B2093:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 2106;
    D.Enter(14,D.Frame^);
    Exit;
  B2106:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) * (3));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2116;
    D.Enter(17,D.Frame^);
    Exit;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2076); goto B2076 end else begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 2135;
    D.Invoke(D.Target(3),3);
    Exit;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 2147;
    D.Enter(14,D.Frame^);
    Exit;
  B2147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+(v4))] := v8;
    D.ReturnFrame();
    Exit;
  B2157:
    D.ResultWord(5);
    PC := 2160;
    D.Enter(18,D.Frame^);
    Exit;
  B2160:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 2164;
    D.Enter(20,D.Frame^);
    Exit;
  B2164:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2198); goto B2198 end else begin D.Step(2176); goto B2176 end;
  B2176:
    D.ResultWord(3);
    PC := 2179;
    D.Enter(18,D.Frame^);
    Exit;
  B2179:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 2183;
    D.Enter(20,D.Frame^);
    Exit;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) * (3));
    D.ResultWord(v2);
    PC := 2188;
    D.Enter(18,D.Frame^);
    Exit;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2198); goto B2198 end;
  B2198:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1997); goto B1997 end else begin D.Step(2207); goto B2207 end;
  B2207:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 2212;
    D.Invoke(D.Target(3),3);
    Exit;
  B2212:
    v1 := D.Pool()+52;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2227;
    D.Invoke(D.Target(4),3);
    Exit;
  B2227:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2230, B2249, B2251, B2256, B2261, B2266, B2270, B2278, B2286, B2290;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2230: goto B2230;
      2249: goto B2249;
      2251: goto B2251;
      2256: goto B2256;
      2261: goto B2261;
      2266: goto B2266;
      2270: goto B2270;
      2278: goto B2278;
      2286: goto B2286;
      2290: goto B2290;
    else D.Trap('invalid continuation') end;
  B2230:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := 3+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v5,v6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    v8 := D.Words[D.Global(7)];
    D.ResultWord(v8);
    PC := 2249;
    D.Invoke(D.Target(4),1);
    Exit;
  B2249:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2270); goto B2270 end else begin D.Step(2251); goto B2251 end;
  B2251:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2261); goto B2261 end else begin D.Step(2256); goto B2256 end;
  B2256:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 2261;
    D.Invoke(D.Target(3),3);
    Exit;
  B2261:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 2266;
    D.Invoke(D.Target(1),8);
    Exit;
  B2266:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2270;
    D.Invoke(D.Target(4),4);
    Exit;
  B2270:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2278;
    D.Enter(27,D.Frame^);
    Exit;
  B2278:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (13));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2286;
    D.Invoke(D.Target(1),12);
    Exit;
  B2286:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2290;
    D.Invoke(D.Target(4),2);
    Exit;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2292, B2298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      2292: goto B2292;
      2298: goto B2298;
    else D.Trap('invalid continuation') end;
  B2292:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 2298;
    D.Invoke(D.Target(1),1);
    Exit;
  B2298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v11) + (4));
    v13 := LongInt(Int64(v12) + (1));
    v14 := -(1);
    D.Words[D.Check(Int64(v13)+0)] := v14;
    D.Words[D.Check(Int64(v12)+0)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v16)+10)] := 0;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v18)+11)] := 0;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    D.Words[D.Check(Int64(v20)+12)] := 0;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(Int64(v22) + (6));
    v24 := D.Pool()+3;
    D.ForwardWords(v23,v24,2);
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.Words[D.Check(Int64(v26)+13)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2364, B2371, B2372, B2379, B2384;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2364: goto B2364;
      2371: goto B2371;
      2372: goto B2372;
      2379: goto B2379;
      2384: goto B2384;
    else D.Trap('invalid continuation') end;
  B2364:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2372); goto B2372 end else begin D.Step(2371); goto B2371 end;
  B2371:
    D.ReturnFrame();
    Exit;
  B2372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (13));
    D.ResultWord(v3);
    PC := 2379;
    D.Invoke(D.Target(1),8);
    Exit;
  B2379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 2384;
    D.Invoke(D.Target(1),2);
    Exit;
  B2384:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2385, B2392, B2449, B2464;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      2385: goto B2385;
      2392: goto B2392;
      2449: goto B2449;
      2464: goto B2464;
    else D.Trap('invalid continuation') end;
  B2385:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 2392;
    D.Enter(13,D.Frame^);
    Exit;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v11)+4)] := 0;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v13)+5)] := 0;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v15)+6)] := 0;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v17) + (7));
    v19 := D.Pool()+3;
    D.ForwardWords(v18,v19,2);
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(Int64(v20) + (1));
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(Int64(v23) + (2));
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v24);
    D.ResultWord(4);
    PC := 2449;
    D.Enter(14,D.Frame^);
    Exit;
  B2449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+(v3))] := v7;
    v8 := D.Global(6);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (13));
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 2464;
    D.Invoke(D.Target(1),12);
    Exit;
  B2464:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2465, B2481, B2492, B2505, B2508, B2513, B2525, B2540, B2548, B2550, B2559, B2564, B2581, B2589;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2465: goto B2465;
      2481: goto B2481;
      2492: goto B2492;
      2505: goto B2505;
      2508: goto B2508;
      2513: goto B2513;
      2525: goto B2525;
      2540: goto B2540;
      2548: goto B2548;
      2550: goto B2550;
      2559: goto B2559;
      2564: goto B2564;
      2581: goto B2581;
      2589: goto B2589;
    else D.Trap('invalid continuation') end;
  B2465:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 2481;
    D.Enter(14,D.Frame^);
    Exit;
  B2481:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2492); goto B2492 end;
  B2492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v8 <> v10);
    if v11=0 then begin D.Step(2508); goto B2508 end else begin D.Step(2505); goto B2505 end;
  B2505:
    D.Trap('TRAP 72');
    Exit;
  B2508:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2513;
    D.Enter(3,D.Frame^);
    Exit;
  B2513:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 2525;
    D.Enter(14,D.Frame^);
    Exit;
  B2525:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+(0))] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2492); goto B2492 end else begin D.Step(2540); goto B2540 end;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2548;
    D.Enter(14,D.Frame^);
    Exit;
  B2548:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2550); goto B2550 end;
  B2550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(2564); goto B2564 end else begin D.Step(2559); goto B2559 end;
  B2559:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2550); goto B2550 end;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Check(v5);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(Int64(v4)+(v2))] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(4);
    PC := 2581;
    D.Enter(14,D.Frame^);
    Exit;
  B2581:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (13));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2589;
    D.Invoke(D.Target(1),12);
    Exit;
  B2589:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2590, B2603, B2639, B2649, B2680, B2685, B2694, B2706, B2722;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2590: goto B2590;
      2603: goto B2603;
      2639: goto B2639;
      2649: goto B2649;
      2680: goto B2680;
      2685: goto B2685;
      2694: goto B2694;
      2706: goto B2706;
      2722: goto B2722;
    else D.Trap('invalid continuation') end;
  B2590:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v4);
    D.ResultWord(10);
    PC := 2603;
    D.Enter(13,D.Frame^);
    Exit;
  B2603:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+3)] := 0;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Pool()+3;
    D.ForwardWords(v7,v8,2);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) + (8));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+10)];
    v15 := LongInt(Int64(v14) + (1));
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(12);
    PC := 2639;
    D.Enter(14,D.Frame^);
    Exit;
  B2639:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2694); goto B2694 end else begin D.Step(2649); goto B2649 end;
  B2649:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Check(Int64(v12)+Int64(v10)*3);
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v13)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v15) + (8));
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Check(Int64(v19)+Int64(v17)*3);
    D.Words[D.Check(Int64(v20)+1)] := 2147483520;
    v21 := D.Check(D.Frame^+7);
    v22 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v21);
    D.ResultWord(v22);
    PC := 2680;
    D.Enter(3,D.Frame^);
    Exit;
  B2680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2685;
    D.Enter(8,D.Frame^);
    Exit;
  B2685:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2649); goto B2649 end else begin D.Step(2694); goto B2694 end;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 2706;
    D.Enter(14,D.Frame^);
    Exit;
  B2706:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+(v4))] := v7;
    v8 := D.Global(6);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (13));
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 2722;
    D.Invoke(D.Target(1),12);
    Exit;
  B2722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2726;
  var v1, v2: LongInt;
  begin
    case PC of
      2726: goto B2726;
    else D.Trap('invalid continuation') end;
  B2726:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2731, B2742, B2776, B2788, B2807, B2818, B2873;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      2731: goto B2731;
      2742: goto B2742;
      2776: goto B2776;
      2788: goto B2788;
      2807: goto B2807;
      2818: goto B2818;
      2873: goto B2873;
    else D.Trap('invalid continuation') end;
  B2731:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 2742;
    D.Enter(13,D.Frame^);
    Exit;
  B2742:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Pool()+3;
    D.ForwardWords(v4,v5,2);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+8)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (9));
    v10 := LongInt(Int64(v9) + (1));
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(20);
    PC := 2776;
    D.Enter(14,D.Frame^);
    Exit;
  B2776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 2788;
    D.Enter(14,D.Frame^);
    Exit;
  B2788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Global(6);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (13));
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2807;
    D.Invoke(D.Target(1),12);
    Exit;
  B2807:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2873); goto B2873 end else begin D.Step(2818); goto B2818 end;
  B2818:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*5);
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (9));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Check(Int64(v11)+Int64(v9)*5);
    D.Words[D.Check(Int64(v12)+1)] := 0;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v13) + (9));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Check(v14);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    v18 := D.Check(Int64(v17)+Int64(v15)*5);
    v19 := LongInt(Int64(v18) + (2));
    v20 := LongInt(Int64(v19) + (1));
    v21 := -(1);
    D.Words[D.Check(Int64(v20)+0)] := v21;
    D.Words[D.Check(Int64(v19)+0)] := 2147483520;
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := LongInt(Int64(v22) + (9));
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Check(v23);
    if (v24<0) or (v24>D.Words[D.Check(v25+1)]) then D.Trap('dynamic array range');
    v26 := D.Words[v25];
    v27 := D.Check(Int64(v26)+Int64(v24)*5);
    D.Words[D.Check(Int64(v27)+4)] := 0;
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := LongInt(Int64(v28) + (1));
    D.Words[D.Check(D.Frame^+7)] := v29;
    v30 := D.Words[D.Check(D.Frame^+9)];
    v31 := Ord(v29 > v30);
    if v31=0 then begin D.Step(2818); goto B2818 end else begin D.Step(2873); goto B2873 end;
  B2873:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B2874, B2886, B2889, B2895, B2898, B2912, B2915, B2921, B2924, B2932, B2937, B2938, B2940, B2948, B2953, B2970, B2976, B2986, B2990, B3003, B3017;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2874: goto B2874;
      2886: goto B2886;
      2889: goto B2889;
      2895: goto B2895;
      2898: goto B2898;
      2912: goto B2912;
      2915: goto B2915;
      2921: goto B2921;
      2924: goto B2924;
      2932: goto B2932;
      2937: goto B2937;
      2938: goto B2938;
      2940: goto B2940;
      2948: goto B2948;
      2953: goto B2953;
      2970: goto B2970;
      2976: goto B2976;
      2986: goto B2986;
      2990: goto B2990;
      3003: goto B3003;
      3017: goto B3017;
    else D.Trap('invalid continuation') end;
  B2874:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2889); goto B2889 end else begin D.Step(2886); goto B2886 end;
  B2886:
    D.Trap('TRAP 72');
    Exit;
  B2889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2898); goto B2898 end else begin D.Step(2895); goto B2895 end;
  B2895:
    D.Trap('TRAP 72');
    Exit;
  B2898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 <> v9);
    if v10=0 then begin D.Step(2915); goto B2915 end else begin D.Step(2912); goto B2912 end;
  B2912:
    D.Trap('TRAP 72');
    Exit;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2924); goto B2924 end else begin D.Step(2921); goto B2921 end;
  B2921:
    D.Trap('TRAP 72');
    Exit;
  B2924:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2990); goto B2990 end else begin D.Step(2932); goto B2932 end;
  B2932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2938); goto B2938 end else begin D.Step(2937); goto B2937 end;
  B2937:
    D.ReturnFrame();
    Exit;
  B2938:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2940); goto B2940 end;
  B2940:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(2953); goto B2953 end else begin D.Step(2948); goto B2948 end;
  B2948:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2940); goto B2940 end;
  B2953:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Check(v5);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(Int64(v4)+(v2))] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(4);
    PC := 2970;
    D.Enter(14,D.Frame^);
    Exit;
  B2970:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2990); goto B2990 end else begin D.Step(2976); goto B2976 end;
  B2976:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Pool()+3;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2990); goto B2990 end else begin D.Step(2986); goto B2986 end;
  B2986:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2990;
    D.Enter(4,D.Frame^);
    Exit;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 3003;
    D.Enter(14,D.Frame^);
    Exit;
  B3003:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+(v3))] := v6;
    v7 := D.Global(6);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (13));
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 3017;
    D.Invoke(D.Target(1),12);
    Exit;
  B3017:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3018;
  begin
    case PC of
      3018: goto B3018;
    else D.Trap('invalid continuation') end;
  B3018:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    112..128: Routine12;
    131..163: Routine13;
    164..219: Routine14;
    225..233: Routine15;
    234..361: Routine16;
    362..418: Routine17;
    419..467: Routine18;
    468..524: Routine19;
    525..543: Routine20;
    556..574: Routine21;
    586..599: Routine22;
    602..649: Routine24;
    650..701: Routine25;
    702..1411: Routine23;
    1412..1484: Routine9;
    1486..1880: Routine26;
    1881..1917: Routine11;
    1918..2227: Routine27;
    2230..2290: Routine10;
    2292..2298: Routine1;
    2364..2384: Routine2;
    2385..2464: Routine3;
    2465..2589: Routine4;
    2590..2722: Routine5;
    2726..2726: Routine6;
    2731..2873: Routine7;
    2874..3017: Routine8;
    3018..3018: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot596_link;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ns/link.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init596(var Image: TCodeModule);
procedure Run596(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init596(var Image: TCodeModule);
  const DataBytes: array[0..103] of Byte = (
    108,105,110,107,0,0,0,0,34,37,115,34,58,32,37,37,115,46,92,110,0,0,0,0,37,115,46,111,98,106,0,0,
    114,0,0,0,37,115,46,101,120,101,0,0,119,0,0,0,226,0,0,0,16,0,0,0,79,0,0,0,194,0,0,0,
    8,0,0,0,64,0,0,0,7,0,0,0,64,0,0,0,6,0,0,0,7,0,0,0,5,0,0,0,7,0,0,0,
    4,0,0,0,7,0,0,0);

  begin with Image do begin
    Name := 'link'; Path := Name+'.pas';
    Pool := 12; Procs := 4; Code := Procs;
    Multi := 5; Extra := 149;
    Globals := 21; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 369;
    Imports[1].Target := 597;
    Imports[2].Target := 234;
    Imports[3].Target := 231;
    Imports[4].Target := 226;
    Imports[5].Target := 34;
    Imports[6].Target := 45;
    Imports[7].Target := 7;
    Imports[8].Target := 36;
  end end;

procedure Run596(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B16;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      16: goto B16;
    else D.Trap('invalid continuation') end;
  B16:
    D.Reserve(1);
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+6)] := 0;
    v7 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+4)] := v7;
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+5)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+6)] := 0;
    v13 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v13;
    D.Words[D.Check(Int64(v13)+0)] := 10;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+1)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+2)] := 0;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+3)] := 0;
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+5)] := 0;
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B79, B101, B118, B127, B140, B144, B149, B153, B161, B165, B167, B171, B178, B182, B186;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      79: goto B79;
      101: goto B101;
      118: goto B118;
      127: goto B127;
      140: goto B140;
      144: goto B144;
      149: goto B149;
      153: goto B153;
      161: goto B161;
      165: goto B165;
      167: goto B167;
      171: goto B171;
      178: goto B178;
      182: goto B182;
      186: goto B186;
    else D.Trap('invalid continuation') end;
  B79:
    D.Reserve(5);
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.ExternalAddress(D.Target(8),4)] := 0;
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v5);
    D.ResultWord(15);
    D.ResultWord(4);
    PC := 101;
    D.Invoke(D.Target(8),44);
    Exit;
  B101:
    D.Words[D.Check(D.Frame^+6)] := 4152;
    D.Words[D.Check(D.Frame^+5)] := 4160;
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(4);
    PC := 118;
    D.Invoke(D.Target(8),43);
    Exit;
  B118:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(4);
    PC := 127;
    D.Invoke(D.Target(8),43);
    Exit;
  B127:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(64) + (v1));
    v3 := D.ExternalWord(D.Target(8),4);
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.ResultWord(2);
    PC := 140;
    D.Invoke(D.Target(8),2);
    Exit;
  B140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 144;
    D.Invoke(D.Target(8),4);
    Exit;
  B144:
    D.ResultWord(18);
    PC := 149;
    D.Invoke(D.Target(8),2);
    Exit;
  B149:
    D.ResultWord(0);
    PC := 153;
    D.Invoke(D.Target(8),2);
    Exit;
  B153:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := Ord(v1 < 56);
    if v2=0 then begin D.Step(167); goto B167 end else begin D.Step(161); goto B161 end;
  B161:
    D.ResultWord(0);
    PC := 165;
    D.Invoke(D.Target(8),2);
    Exit;
  B165:
    begin D.Step(153); goto B153 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 171;
    D.Invoke(D.Target(8),3);
    Exit;
  B171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 178;
    D.Invoke(D.Target(8),3);
    Exit;
  B178:
    D.ResultWord(0);
    PC := 182;
    D.Invoke(D.Target(8),3);
    Exit;
  B182:
    D.ResultWord(0);
    PC := 186;
    D.Invoke(D.Target(8),3);
    Exit;
  B186:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(64) + (v1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Global(3)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B194, B200, B219, B225;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      194: goto B194;
      200: goto B200;
      219: goto B219;
      225: goto B225;
    else D.Trap('invalid continuation') end;
  B194:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(225); goto B225 end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+2;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 219;
    D.Invoke(D.Target(2),7);
    Exit;
  B219:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B226, B237, B240, B261, B286, B300, B301, B305, B321, B329, B330, B335, B336, B337, B338, B363, B379, B382, B390, B391, B396, B397;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      226: goto B226;
      237: goto B237;
      240: goto B240;
      261: goto B261;
      286: goto B286;
      300: goto B300;
      301: goto B301;
      305: goto B305;
      321: goto B321;
      329: goto B329;
      330: goto B330;
      335: goto B335;
      336: goto B336;
      337: goto B337;
      338: goto B338;
      363: goto B363;
      379: goto B379;
      382: goto B382;
      390: goto B390;
      391: goto B391;
      396: goto B396;
      397: goto B397;
    else D.Trap('invalid continuation') end;
  B226:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(240); goto B240 end else begin D.Step(237); goto B237 end;
  B237:
    D.Finished^ := True;
    Exit;
  B240:
    v1 := D.Words[D.Global(7)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.ExternalWord(D.Target(3),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 261;
    D.Invoke(D.Target(4),3);
    Exit;
  B261:
    v1 := D.Reserve(1);
    D.Words[D.Global(10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+6;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 286;
    D.Invoke(D.Target(4),4);
    Exit;
  B286:
    D.Release(3);
    v1 := D.Global(9);
    v2 := D.Words[D.Global(8)];
    v3 := D.Pool()+8;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 300;
    D.Invoke(D.Target(1),1);
    Exit;
  B300:
    PC := 301;
    D.Enter(3,D.Frame^);
    Exit;
  B301:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 305;
    D.Invoke(D.Target(1),18);
    Exit;
  B305:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := D.ExternalAddress(D.Target(8),2);
    v3 := D.ExternalAddress(D.Target(8),3);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 321;
    D.Invoke(D.Target(5),10);
    Exit;
  B321:
    v1 := D.Words[D.Global(9)];
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 329;
    D.Invoke(D.Target(1),30);
    Exit;
  B329:
    PC := 330;
    D.Enter(3,D.Frame^);
    Exit;
  B330:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 335;
    D.Invoke(D.Target(1),3);
    Exit;
  B335:
    PC := 336;
    D.Enter(3,D.Frame^);
    Exit;
  B336:
    PC := 337;
    D.Enter(1,D.Frame^);
    Exit;
  B337:
    PC := 338;
    D.Enter(2,D.Frame^);
    Exit;
  B338:
    v1 := D.Reserve(1);
    D.Words[D.Global(10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+9;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 363;
    D.Invoke(D.Target(4),4);
    Exit;
  B363:
    D.Release(3);
    v1 := D.Global(9);
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Pool()+11;
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 379;
    D.Invoke(D.Target(1),2);
    Exit;
  B379:
    D.Release(1);
    PC := 382;
    D.Enter(3,D.Frame^);
    Exit;
  B382:
    v1 := D.Words[D.Global(9)];
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 390;
    D.Invoke(D.Target(1),31);
    Exit;
  B390:
    PC := 391;
    D.Enter(3,D.Frame^);
    Exit;
  B391:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 396;
    D.Invoke(D.Target(1),3);
    Exit;
  B396:
    PC := 397;
    D.Enter(3,D.Frame^);
    Exit;
  B397:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    16..16: Routine1;
    79..186: Routine2;
    194..225: Routine3;
    226..397: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot560_Points;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/Points.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init560(var Image: TCodeModule);
procedure Run560(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init560(var Image: TCodeModule);
  const DataBytes: array[0..83] of Byte = (
    80,111,105,110,116,115,0,0,37,52,100,0,185,3,0,0,89,0,0,0,87,1,0,0,123,1,0,0,220,1,0,0,
    51,2,0,0,156,2,0,0,236,2,0,0,79,3,0,0,143,3,0,0,67,3,0,0,48,0,0,0,10,0,0,0,
    232,3,0,0,6,0,0,0,100,0,0,0,2,0,0,0,100,0,0,0);

  begin with Image do begin
    Name := 'Points'; Path := Name+'.pas';
    Pool := 3; Procs := 12; Code := Procs;
    Multi := 3; Extra := 1200;
    Globals := 22; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 729;
    Imports[2].Target := 854;
    Imports[3].Target := 567;
    Imports[4].Target := 55;
    Imports[5].Target := 556;
    Imports[6].Target := 550;
  end end;

procedure Run560(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B48, B79, B88;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      48: goto B48;
      79: goto B79;
      88: goto B88;
    else D.Trap('invalid continuation') end;
  B48:
    D.Reserve(2);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 79;
    v5 := D.Pool()+2;
    D.ResultWord(v5);
    D.ResultWord(3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 79;
    D.Invoke(D.Target(7),1);
    Exit;
  B79:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 88;
    D.Invoke(D.Target(6),5);
    Exit;
  B88:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B89, B104, B112, B118, B124, B127, B130, B136, B139, B144, B148, B151, B154, B168, B169, B174, B180, B183, B191, B197, B216, B223, B264, B270, B275, B289, B301, B310, B321;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      89: goto B89;
      104: goto B104;
      112: goto B112;
      118: goto B118;
      124: goto B124;
      127: goto B127;
      130: goto B130;
      136: goto B136;
      139: goto B139;
      144: goto B144;
      148: goto B148;
      151: goto B151;
      154: goto B154;
      168: goto B168;
      169: goto B169;
      174: goto B174;
      180: goto B180;
      183: goto B183;
      191: goto B191;
      197: goto B197;
      216: goto B216;
      223: goto B223;
      264: goto B264;
      270: goto B270;
      275: goto B275;
      289: goto B289;
      301: goto B301;
      310: goto B310;
      321: goto B321;
    else D.Trap('invalid continuation') end;
  B89:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(124); goto B124 end end else begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(124); goto B124 end end else begin D.Step(112); goto B112 end;
  B112:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(124); goto B124 end end else begin D.Step(118); goto B118 end;
  B118:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(124); goto B124 end;
  B124:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(130); goto B130 end else begin D.Step(127); goto B127 end;
  B127:
    D.Trap('TRAP 72');
    Exit;
  B130:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(139); goto B139 end else begin D.Step(136); goto B136 end;
  B136:
    D.Trap('TRAP 72');
    Exit;
  B139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(148); goto B148 end end else begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 99);
    D.ResultWord(v2);
    begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(154); goto B154 end else begin D.Step(151); goto B151 end;
  B151:
    D.Trap('TRAP 72');
    Exit;
  B154:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(3);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(4)];
    v4 := v3 and (511);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(169); goto B169 end else begin D.Step(168); goto B168 end;
  B168:
    PC := 169;
    D.Enter(11,D.Frame^);
    Exit;
  B169:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(223); goto B223 end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 > 99);
    if v2=0 then begin D.Step(183); goto B183 end else begin D.Step(180); goto B180 end;
  B180:
    D.Trap('TRAP 72');
    Exit;
  B183:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(6000);
    PC := 191;
    D.Invoke(D.Target(5),1);
    Exit;
  B191:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 499;
    begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(Int64(v1)+Int64(v2)*12);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(197); goto B197 end else begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(7);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(223); goto B223 end;
  B223:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Global(8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v16)+6)] := 0;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+7)] := v18;
    v19 := D.Words[D.Check(D.Frame^-2)];
    v20 := D.Words[D.Check(D.Frame^-1)];
    v21 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 264;
    D.Invoke(D.Target(1),3);
    Exit;
  B264:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(275); goto B275 end else begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(Int64(v1)+10)] := v3;
    begin D.Step(275); goto B275 end;
  B275:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.ExternalWord(D.Target(1),3);
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 289;
    D.Invoke(D.Target(1),4);
    Exit;
  B289:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 301;
    D.Invoke(D.Target(1),5);
    Exit;
  B301:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(321); goto B321 end else begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+9)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    D.ReturnFrame();
    Exit;
  B321:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+11)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Global(2)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    D.Words[D.Check(Int64(v12)+11)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B343, B350, B357, B362, B364, B366, B375, B378;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      343: goto B343;
      350: goto B350;
      357: goto B357;
      362: goto B362;
      364: goto B364;
      366: goto B366;
      375: goto B375;
      378: goto B378;
    else D.Trap('invalid continuation') end;
  B343:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 99;
    begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(366); goto B366 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(364); goto B364 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v1;
    begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(350); goto B350 end else begin D.Step(375); goto B375 end;
  B375:
    D.Trap('TRAP 70');
    Exit;
  B378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B379, B387, B394, B399, B406, B411, B415, B418, B421, B429, B430, B435, B441, B447, B453, B457, B459, B466, B469, B474;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      379: goto B379;
      387: goto B387;
      394: goto B394;
      399: goto B399;
      406: goto B406;
      411: goto B411;
      415: goto B415;
      418: goto B418;
      421: goto B421;
      429: goto B429;
      430: goto B430;
      435: goto B435;
      441: goto B441;
      447: goto B447;
      453: goto B453;
      457: goto B457;
      459: goto B459;
      466: goto B466;
      469: goto B469;
      474: goto B474;
    else D.Trap('invalid continuation') end;
  B379:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(415); goto B415 end end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(415); goto B415 end end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(415); goto B415 end end else begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(415); goto B415 end end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(415); goto B415 end end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 99);
    D.ResultWord(v2);
    begin D.Step(415); goto B415 end;
  B415:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(421); goto B421 end else begin D.Step(418); goto B418 end;
  B418:
    D.Trap('TRAP 72');
    Exit;
  B421:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 429;
    D.Invoke(D.Target(1),3);
    Exit;
  B429:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(474); goto B474 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(457); goto B457 end end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(457); goto B457 end end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(457); goto B457 end end else begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Argument();
    if v1=0 then begin D.Step(474); goto B474 end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(3) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(469); goto B469 end else begin D.Step(466); goto B466 end;
  B466:
    D.Trap('TRAP 72');
    Exit;
  B469:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(430); goto B430 end;
  B474:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B476, B484, B491, B496, B503, B508, B512, B515, B518, B526, B527, B532, B538, B544, B550, B554, B556, B561;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      476: goto B476;
      484: goto B484;
      491: goto B491;
      496: goto B496;
      503: goto B503;
      508: goto B508;
      512: goto B512;
      515: goto B515;
      518: goto B518;
      526: goto B526;
      527: goto B527;
      532: goto B532;
      538: goto B538;
      544: goto B544;
      550: goto B550;
      554: goto B554;
      556: goto B556;
      561: goto B561;
    else D.Trap('invalid continuation') end;
  B476:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(512); goto B512 end end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(512); goto B512 end end else begin D.Step(491); goto B491 end;
  B491:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(512); goto B512 end end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(512); goto B512 end end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(512); goto B512 end end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 99);
    D.ResultWord(v2);
    begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(518); goto B518 end else begin D.Step(515); goto B515 end;
  B515:
    D.Trap('TRAP 72');
    Exit;
  B518:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 526;
    D.Invoke(D.Target(1),3);
    Exit;
  B526:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(561); goto B561 end else begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(554); goto B554 end end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(554); goto B554 end end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(554); goto B554 end end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Argument();
    if v1=0 then begin D.Step(561); goto B561 end else begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(527); goto B527 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B563, B574, B583, B596, B603, B609, B615, B620, B626, B635, B642, B649, B657, B666;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      563: goto B563;
      574: goto B574;
      583: goto B583;
      596: goto B596;
      603: goto B603;
      609: goto B609;
      615: goto B615;
      620: goto B620;
      626: goto B626;
      635: goto B635;
      642: goto B642;
      649: goto B649;
      657: goto B657;
      666: goto B666;
    else D.Trap('invalid continuation') end;
  B563:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(583); goto B583 end else begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Global(11);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Global(9)] := v4;
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B583:
    D.Words[D.Check(D.Frame^+6)] := 1000000000;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 99;
    begin D.Step(596); goto B596 end;
  B596:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(657); goto B657 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(649); goto B649 end else begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(649); goto B649 end else begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(635); goto B635 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(9)] := v3;
    D.Words[D.Global(11)] := 0;
    begin D.Step(649); goto B649 end;
  B635:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 <= 999);
    if v2=0 then begin D.Step(649); goto B649 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(11);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(609); goto B609 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(596); goto B596 end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B668, B681, B682, B693, B698, B723, B728, B735, B740;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      668: goto B668;
      681: goto B681;
      682: goto B682;
      693: goto B693;
      698: goto B698;
      723: goto B723;
      728: goto B728;
      735: goto B735;
      740: goto B740;
    else D.Trap('invalid continuation') end;
  B668:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(682); goto B682 end else begin D.Step(681); goto B681 end;
  B681:
    D.ReturnFrame();
    Exit;
  B682:
    v1 := D.Global(3);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(698); goto B698 end else begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(Int64(v2)+10)] := v4;
    begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+11)] := v12;
    v13 := D.Words[D.Global(2)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(Int64(v13)+(v15))];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := Ord(v16 = v17);
    if v18=0 then begin D.Step(740); goto B740 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(735); goto B735 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    begin D.Step(740); goto B740 end;
  B735:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+(v3))] := 2147483520;
    begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Global(9)];
    D.Words[D.Global(8)] := v3;
    D.Words[D.Global(9)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B748, B769, B772, B774, B785, B797, B800, B824, B834;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      748: goto B748;
      769: goto B769;
      772: goto B772;
      774: goto B774;
      785: goto B785;
      797: goto B797;
      800: goto B800;
      824: goto B824;
      834: goto B834;
    else D.Trap('invalid continuation') end;
  B748:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(772); goto B772 end else begin D.Step(769); goto B769 end;
  B769:
    D.Trap('TRAP 72');
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(774); goto B774 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(800); goto B800 end else begin D.Step(797); goto B797 end;
  B797:
    D.Trap('TRAP 72');
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+(v4))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Global(5)];
    v15 := Ord(v13 = v14);
    if v15=0 then begin D.Step(834); goto B834 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Global(5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(824); goto B824 end else begin D.Step(834); goto B834 end;
  B834:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B835, B846;
  begin
    case PC of
      835: goto B835;
      846: goto B846;
    else D.Trap('invalid continuation') end;
  B835:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Trap('TRAP 72');
    Exit;
  B846:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B847, B860, B871, B886, B890, B899;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      847: goto B847;
      860: goto B860;
      871: goto B871;
      886: goto B886;
      890: goto B890;
      899: goto B899;
    else D.Trap('invalid continuation') end;
  B847:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 99;
    begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(890); goto B890 end else begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(871); goto B871 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(860); goto B860 end else begin D.Step(899); goto B899 end;
  B899:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 0;
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(9)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B911, B916, B927, B939, B948;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      911: goto B911;
      916: goto B916;
      927: goto B927;
      939: goto B939;
      948: goto B948;
    else D.Trap('invalid continuation') end;
  B911:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 916;
    D.Enter(8,D.Frame^);
    Exit;
  B916:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(948); goto B948 end else begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(6000);
    PC := 939;
    D.Invoke(D.Target(5),3);
    Exit;
  B939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(927); goto B927 end else begin D.Step(948); goto B948 end;
  B948:
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(8)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B953, B977, B990;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      953: goto B953;
      977: goto B977;
      990: goto B990;
    else D.Trap('invalid continuation') end;
  B953:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 0;
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(13)] := 99;
    begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(12)] := v4;
    v5 := D.Words[D.Global(13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(977); goto B977 end else begin D.Step(990); goto B990 end;
  B990:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..88: Routine11;
    89..321: Routine1;
    343..378: Routine2;
    379..474: Routine3;
    476..561: Routine4;
    563..666: Routine5;
    668..740: Routine6;
    748..834: Routine7;
    835..846: Routine10;
    847..899: Routine8;
    911..948: Routine9;
    953..990: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

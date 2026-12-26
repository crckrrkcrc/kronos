unit ExAot612_Points;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/Points.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init612(var Image: TCodeModule);
procedure Run612(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init612(var Image: TCodeModule);
  const DataBytes: array[0..127] of Byte = (
    80,111,105,110,116,115,0,0,80,111,105,110,116,115,32,116,97,98,108,101,32,111,118,101,114,102,108,111,119,0,0,0,
    37,52,100,0,161,3,0,0,196,0,0,0,148,1,0,0,185,1,0,0,230,1,0,0,19,2,0,0,95,2,0,0,
    178,2,0,0,248,2,0,0,75,3,0,0,158,3,0,0,63,3,0,0,60,0,0,0,145,0,0,0,157,0,0,0,
    10,0,0,0,128,0,0,0,8,0,0,0,13,0,0,0,5,0,0,0,144,1,0,0,2,0,0,0,100,0,0,0);

  begin with Image do begin
    Name := 'Points'; Path := Name+'.pas';
    Pool := 9; Procs := 15; Code := Procs;
    Multi := 4; Extra := 641;
    Globals := 29; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 606;
    Imports[1].Target := 408;
    Imports[2].Target := 403;
    Imports[3].Target := 417;
    Imports[4].Target := 846;
    Imports[5].Target := 420;
    Imports[6].Target := 847;
    Imports[7].Target := 0;
    Imports[8].Target := 407;
    Imports[9].Target := 399;
    Imports[10].Target := 414;
  end end;

procedure Run612(var PC: Integer; const D: TDirectContext);
  procedure Routine12;
  label B60, B70, B76, B88, B96, B112, B138;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      60: goto B60;
      70: goto B70;
      76: goto B76;
      88: goto B88;
      96: goto B96;
      112: goto B112;
      138: goto B138;
    else D.Trap('invalid continuation') end;
  B60:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(138); goto B138 end else begin D.Step(70); goto B70 end;
  B70:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 > 99);
    if v2=0 then begin D.Step(88); goto B88 end else begin D.Step(76); goto B76 end;
  B76:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,6);
    D.ResultWord(3);
    PC := 88;
    D.Invoke(D.Target(9),4);
    Exit;
  B88:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(7000);
    PC := 96;
    D.Invoke(D.Target(10),4);
    Exit;
  B96:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(3);
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 499;
    begin D.Step(112); goto B112 end;
  B112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>499) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*14);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v6)+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Global(4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(112); goto B112 end else begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(4)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B145;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      145: goto B145;
    else D.Trap('invalid continuation') end;
  B145:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Global(4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B157, B170, B182, B191;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      157: goto B157;
      170: goto B170;
      182: goto B182;
      191: goto B191;
    else D.Trap('invalid continuation') end;
  B157:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(191); goto B191 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ResultWord(7000);
    PC := 182;
    D.Invoke(D.Target(10),5);
    Exit;
  B182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(170); goto B170 end else begin D.Step(191); goto B191 end;
  B191:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B196, B217, B237, B239, B242, B278, B284, B289, B300, B309, B318, B330, B349, B361, B373, B392, B400, B403;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      196: goto B196;
      217: goto B217;
      237: goto B237;
      239: goto B239;
      242: goto B242;
      278: goto B278;
      284: goto B284;
      289: goto B289;
      300: goto B300;
      309: goto B309;
      318: goto B318;
      330: goto B330;
      349: goto B349;
      361: goto B361;
      373: goto B373;
      392: goto B392;
      400: goto B400;
      403: goto B403;
    else D.Trap('invalid continuation') end;
  B196:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    v4 := v3 and (511);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(239); goto B239 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Pool()+8;
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 237;
    D.Invoke(D.Target(8),7);
    Exit;
  B237:
    D.Release(2);
    begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 242;
    D.Enter(12,D.Frame^);
    Exit;
  B242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+6)] := 0;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^-3)];
    v18 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 278;
    D.Invoke(D.Target(11),3);
    Exit;
  B278:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(289); goto B289 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(Int64(v1)+12)] := v3;
    begin D.Step(289); goto B289 end;
  B289:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 300;
    D.Invoke(D.Target(11),4);
    Exit;
  B300:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 309;
    D.Invoke(D.Target(11),5);
    Exit;
  B309:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+12)] := v2;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(330); goto B330 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+9)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    begin D.Step(349); goto B349 end;
  B330:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Check(Int64(v1)+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    D.Words[D.Check(Int64(v6)+13)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+13)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+9)] := v15;
    begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (127);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(373); goto B373 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+11)] := v5;
    begin D.Step(392); goto B392 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Words[D.Check(Int64(v1)+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Global(10)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    D.Words[D.Check(Int64(v6)+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+11)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+10)] := v15;
    begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 >= 127);
    if v4=0 then begin D.Step(403); goto B403 end else begin D.Step(400); goto B400 end;
  B400:
    D.Trap('TRAP 72');
    Exit;
  B403:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B404, B412, B419, B424, B426, B428, B437, B440;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      404: goto B404;
      412: goto B412;
      419: goto B419;
      424: goto B424;
      426: goto B426;
      428: goto B428;
      437: goto B437;
      440: goto B440;
    else D.Trap('invalid continuation') end;
  B404:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 399;
    begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(428); goto B428 end else begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(426); goto B426 end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v1;
    begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(412); goto B412 end else begin D.Step(437); goto B437 end;
  B437:
    D.Trap('TRAP 70');
    Exit;
  B440:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B441, B449, B450, B455, B461, B467, B473, B477, B479, B484;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      441: goto B441;
      449: goto B449;
      450: goto B450;
      455: goto B455;
      461: goto B461;
      467: goto B467;
      473: goto B473;
      477: goto B477;
      479: goto B479;
      484: goto B484;
    else D.Trap('invalid continuation') end;
  B441:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 449;
    D.Invoke(D.Target(11),3);
    Exit;
  B449:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(484); goto B484 end else begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(477); goto B477 end end else begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(477); goto B477 end end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(477); goto B477 end end else begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Argument();
    if v1=0 then begin D.Step(484); goto B484 end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(450); goto B450 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B486, B494, B495, B500, B506, B512, B518, B522, B524, B529;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      486: goto B486;
      494: goto B494;
      495: goto B495;
      500: goto B500;
      506: goto B506;
      512: goto B512;
      518: goto B518;
      522: goto B522;
      524: goto B524;
      529: goto B529;
    else D.Trap('invalid continuation') end;
  B486:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 494;
    D.Invoke(D.Target(11),3);
    Exit;
  B494:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(529); goto B529 end else begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(522); goto B522 end end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(522); goto B522 end end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(522); goto B522 end end else begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(522); goto B522 end;
  B522:
    v1 := D.Argument();
    if v1=0 then begin D.Step(529); goto B529 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(495); goto B495 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B531, B538, B545, B555, B561, B582, B587, B603;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      531: goto B531;
      538: goto B538;
      545: goto B545;
      555: goto B555;
      561: goto B561;
      582: goto B582;
      587: goto B587;
      603: goto B603;
    else D.Trap('invalid continuation') end;
  B531:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 127;
    begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(587); goto B587 end else begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(14)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Global(14)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(561); goto B561 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    begin D.Step(582); goto B582 end;
  B561:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Global(14)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    D.Words[D.Check(Int64(v6)+11)] := v8;
    v9 := D.Words[D.Global(14)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    v11 := D.Words[D.Global(14)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    D.Words[D.Check(Int64(v10)+10)] := v12;
    v13 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v13)+10)] := v13;
    v14 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v14)+11)] := v14;
    begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Words[D.Global(14)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B587:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (127);
    D.Words[D.Global(11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(538); goto B538 end else begin D.Step(603); goto B603 end;
  B603:
    D.Words[D.Global(14)] := 2147483520;
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B607, B623, B629, B644, B659, B670;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      607: goto B607;
      623: goto B623;
      629: goto B629;
      644: goto B644;
      659: goto B659;
      670: goto B670;
    else D.Trap('invalid continuation') end;
  B607:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := v4 and (127);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(629); goto B629 end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    begin D.Step(644); goto B644 end;
  B629:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    D.Words[D.Check(Int64(v6)+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    D.Words[D.Check(Int64(v10)+10)] := v12;
    begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(670); goto B670 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+11)] := v5;
    D.ReturnFrame();
    Exit;
  B670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Words[D.Check(Int64(v1)+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(10)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    D.Words[D.Check(Int64(v6)+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+11)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+10)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B690, B699, B700, B711, B716, B727, B734, B756, B759;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      690: goto B690;
      699: goto B699;
      700: goto B700;
      711: goto B711;
      716: goto B716;
      727: goto B727;
      734: goto B734;
      756: goto B756;
      759: goto B759;
    else D.Trap('invalid continuation') end;
  B690:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(700); goto B700 end else begin D.Step(699); goto B699 end;
  B699:
    D.ReturnFrame();
    Exit;
  B700:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(716); goto B716 end else begin D.Step(711); goto B711 end;
  B711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Words[D.Check(Int64(v2)+12)] := v4;
    begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(734); goto B734 end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+(v3))] := 2147483520;
    begin D.Step(756); goto B756 end;
  B734:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    D.Words[D.Check(Int64(v7)+13)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+13)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+9)];
    D.Words[D.Check(Int64(v11)+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+13)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+9)] := v15;
    begin D.Step(756); goto B756 end;
  B756:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 759;
    D.Enter(13,D.Frame^);
    Exit;
  B759:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B760, B778, B789, B820, B830;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      760: goto B760;
      778: goto B778;
      789: goto B789;
      820: goto B820;
      830: goto B830;
    else D.Trap('invalid continuation') end;
  B760:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(778); goto B778 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+13)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v13)+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v15)+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Global(9)];
    v19 := Ord(v17 = v18);
    if v19=0 then begin D.Step(830); goto B830 end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(820); goto B820 end else begin D.Step(830); goto B830 end;
  B830:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B831, B842;
  begin
    case PC of
      831: goto B831;
      842: goto B842;
    else D.Trap('invalid continuation') end;
  B831:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Trap('TRAP 72');
    Exit;
  B842:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B843, B856, B869, B875, B886, B892, B899, B903, B912;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      843: goto B843;
      856: goto B856;
      869: goto B869;
      875: goto B875;
      886: goto B886;
      892: goto B892;
      899: goto B899;
      903: goto B903;
      912: goto B912;
    else D.Trap('invalid continuation') end;
  B843:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 127;
    begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(856); goto B856 end else begin D.Step(869); goto B869 end;
  B869:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 399;
    begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(903); goto B903 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    PC := 892;
    D.Enter(13,D.Frame^);
    Exit;
  B892:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(886); goto B886 end else begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(875); goto B875 end else begin D.Step(912); goto B912 end;
  B912:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 0;
    v1 := -(1);
    D.Words[D.Global(9)] := v1;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(14)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B926, B927, B928;
  begin
    case PC of
      926: goto B926;
      927: goto B927;
      928: goto B928;
    else D.Trap('invalid continuation') end;
  B926:
    PC := 927;
    D.Enter(9,D.Frame^);
    Exit;
  B927:
    PC := 928;
    D.Enter(14,D.Frame^);
    Exit;
  B928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B929, B959, B973, B979, B993;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      929: goto B929;
      959: goto B959;
      973: goto B973;
      979: goto B979;
      993: goto B993;
    else D.Trap('invalid continuation') end;
  B929:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 0;
    v1 := -(1);
    D.Words[D.Global(9)] := v1;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 399;
    begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(15)] := v4;
    v5 := D.Words[D.Global(16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(959); goto B959 end else begin D.Step(973); goto B973 end;
  B973:
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 127;
    begin D.Step(979); goto B979 end;
  B979:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(15)] := v4;
    v5 := D.Words[D.Global(16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(979); goto B979 end else begin D.Step(993); goto B993 end;
  B993:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..138: Routine12;
    145..145: Routine13;
    157..191: Routine14;
    196..403: Routine1;
    404..440: Routine2;
    441..484: Routine3;
    486..529: Routine4;
    531..603: Routine5;
    607..670: Routine6;
    690..759: Routine7;
    760..830: Routine8;
    831..842: Routine11;
    843..912: Routine9;
    926..928: Routine10;
    929..993: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

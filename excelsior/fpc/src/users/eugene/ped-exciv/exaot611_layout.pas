unit ExAot611_Layout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/Layout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init611(var Image: TCodeModule);
procedure Run611(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init611(var Image: TCodeModule);
  const DataBytes: array[0..287] of Byte = (
    76,97,121,111,117,116,0,0,115,1,0,0,212,1,0,0,212,1,0,0,212,1,0,0,119,1,0,0,127,1,0,0,
    138,1,0,0,146,1,0,0,157,1,0,0,165,1,0,0,176,1,0,0,184,1,0,0,203,1,0,0,195,1,0,0,
    104,6,0,0,184,5,0,0,184,5,0,0,184,5,0,0,121,5,0,0,126,5,0,0,134,5,0,0,139,5,0,0,
    147,5,0,0,152,5,0,0,160,5,0,0,165,5,0,0,178,5,0,0,173,5,0,0,75,5,0,0,254,4,0,0,
    254,4,0,0,254,4,0,0,191,4,0,0,196,4,0,0,204,4,0,0,209,4,0,0,217,4,0,0,222,4,0,0,
    230,4,0,0,235,4,0,0,248,4,0,0,243,4,0,0,67,114,101,97,116,105,110,103,32,102,114,111,110,116,46,46,
    46,0,0,0,76,97,121,111,117,116,105,110,103,46,46,46,0,0,0,0,67,111,109,101,32,98,97,99,107,46,46,46,
    0,0,0,0,50,8,0,0,143,7,0,0,52,0,0,0,136,0,0,0,172,0,0,0,38,1,0,0,10,2,0,0,
    92,3,0,0,98,3,0,0,210,3,0,0,133,4,0,0,145,6,0,0,111,6,0,0,4,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'Layout'; Path := Name+'.pas';
    Pool := 57; Procs := 13; Code := Procs;
    Multi := 1; Extra := 32;
    Globals := 47; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 409;
    Imports[1].Target := 402;
    Imports[2].Target := 403;
    Imports[3].Target := 606;
    Imports[4].Target := 612;
    Imports[5].Target := 419;
    Imports[6].Target := 418;
    Imports[7].Target := 851;
    Imports[8].Target := 417;
    Imports[9].Target := 846;
    Imports[10].Target := 847;
    Imports[11].Target := 0;
    Imports[12].Target := 407;
    Imports[13].Target := 414;
    Imports[14].Target := 399;
  end end;

procedure Run611(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B52, B58, B65, B75, B89, B94, B100, B107, B112, B114, B121, B127, B129, B134;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      52: goto B52;
      58: goto B58;
      65: goto B65;
      75: goto B75;
      89: goto B89;
      94: goto B94;
      100: goto B100;
      107: goto B107;
      112: goto B112;
      114: goto B114;
      121: goto B121;
      127: goto B127;
      129: goto B129;
      134: goto B134;
    else D.Trap('invalid continuation') end;
  B52:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(75); goto B75 end else begin D.Step(58); goto B58 end;
  B58:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(8160) shr (v1 and 31)));
    if v2=0 then begin D.Step(75); goto B75 end else begin D.Step(65); goto B65 end;
  B65:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := LongInt(Int64(10) - (v2));
    v4 := v3 and (7);
    v5 := LongInt(Int64(v4) + (5));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(75); goto B75 end;
  B75:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(2176) shr (v4 and 31)));
    if v5=0 then begin D.Step(100); goto B100 end else begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(100); goto B100 end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(4) - (v2));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(24576) shr (v1 and 31)));
    if v2=0 then begin D.Step(121); goto B121 end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 112;
    D.Invoke(D.Target(12),7);
    Exit;
  B112:
    v1 := D.Argument();
    if v1=0 then begin D.Step(134); goto B134 end else begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],100);
    begin D.Step(134); goto B134 end;
  B121:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 127;
    D.Invoke(D.Target(12),6);
    Exit;
  B127:
    v1 := D.Argument();
    if v1=0 then begin D.Step(134); goto B134 end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],100);
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B136, B147, B151, B157, B159, B168, B170, B171;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      136: goto B136;
      147: goto B147;
      151: goto B151;
      157: goto B157;
      159: goto B159;
      168: goto B168;
      170: goto B170;
      171: goto B171;
    else D.Trap('invalid continuation') end;
  B136:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 147;
    D.Invoke(D.Target(12),1);
    Exit;
  B147:
    v1 := D.Argument();
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(13) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(171); goto B171 end end else begin D.Step(151); goto B151 end;
  B151:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 157;
    D.Invoke(D.Target(12),6);
    Exit;
  B157:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(170); goto B170 end end else begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(2) + (v1));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 168;
    D.Invoke(D.Target(12),8);
    Exit;
  B168:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    D.ResultWord(v4);
    begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(171); goto B171 end;
  B171:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B172, B183, B188, B190, B197, B201, B202, B209, B220, B226, B245, B253, B256, B263, B264, B271, B272, B278, B282, B285, B290, B293;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      172: goto B172;
      183: goto B183;
      188: goto B188;
      190: goto B190;
      197: goto B197;
      201: goto B201;
      202: goto B202;
      209: goto B209;
      220: goto B220;
      226: goto B226;
      245: goto B245;
      253: goto B253;
      256: goto B256;
      263: goto B263;
      264: goto B264;
      271: goto B271;
      272: goto B272;
      278: goto B278;
      282: goto B282;
      285: goto B285;
      290: goto B290;
      293: goto B293;
    else D.Trap('invalid continuation') end;
  B172:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(23)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(202); goto B202 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 188;
    D.Invoke(D.Target(12),7);
    Exit;
  B188:
    v1 := D.Argument();
    if v1=0 then begin D.Step(202); goto B202 end else begin D.Step(190); goto B190 end;
  B190:
    D.ResultWord(1);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 197;
    D.Invoke(D.Target(12),8);
    Exit;
  B197:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(202); goto B202 end else begin D.Step(201); goto B201 end;
  B201:
    D.ReturnFrame();
    Exit;
  B202:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 209;
    D.Enter(2,D.Frame^);
    Exit;
  B209:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(25)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 220;
    D.Invoke(D.Target(11),3);
    Exit;
  B220:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(272); goto B272 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(25)];
    v8 := D.Words[D.Global(13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 245;
    D.Invoke(D.Target(11),1);
    Exit;
  B245:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 253;
    D.Invoke(D.Target(12),1);
    Exit;
  B253:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(264); goto B264 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 263;
    D.Invoke(D.Target(12),2);
    Exit;
  B263:
    D.ReturnFrame();
    Exit;
  B264:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 271;
    D.Invoke(D.Target(12),2);
    Exit;
  B271:
    D.ReturnFrame();
    Exit;
  B272:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(293); goto B293 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(285); goto B285 end else begin D.Step(282); goto B282 end;
  B282:
    D.Trap('TRAP 72');
    Exit;
  B285:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 290;
    D.Invoke(D.Target(11),6);
    Exit;
  B290:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(293); goto B293 end;
  B293:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B294, B307, B310, B313, B316, B356, B360, B368, B371, B375, B383, B394, B402, B413, B421, B432, B440, B451, B459, B467, B468, B471, B480, B486, B497, B503, B506, B509, B520;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      294: goto B294;
      307: goto B307;
      310: goto B310;
      313: goto B313;
      316: goto B316;
      356: goto B356;
      360: goto B360;
      368: goto B368;
      371: goto B371;
      375: goto B375;
      383: goto B383;
      394: goto B394;
      402: goto B402;
      413: goto B413;
      421: goto B421;
      432: goto B432;
      440: goto B440;
      451: goto B451;
      459: goto B459;
      467: goto B467;
      468: goto B468;
      471: goto B471;
      480: goto B480;
      486: goto B486;
      497: goto B497;
      503: goto B503;
      506: goto B506;
      509: goto B509;
      520: goto B520;
    else D.Trap('invalid continuation') end;
  B294:
    D.Reserve(3);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.ResultWord(0); begin D.Step(310); goto B310 end end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(316); goto B316 end else begin D.Step(313); goto B313 end;
  B313:
    D.Trap('TRAP 72');
    Exit;
  B316:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(21)] := v4;
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(22)] := v6;
    v7 := D.Words[D.Global(17)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Global(23)] := v8;
    v9 := D.Words[D.Global(17)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Global(24)] := v10;
    v11 := D.Words[D.Global(18)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Global(25)] := v12;
    v13 := D.Words[D.Global(21)];
    v14 := D.Words[D.Global(22)];
    v15 := D.Words[D.Global(23)];
    v16 := D.Words[D.Global(24)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 356;
    D.Invoke(D.Target(12),2);
    Exit;
  B356:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(467); goto B467 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B371:
    v1 := D.Global(15);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B375:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(24)] := 9;
    begin D.Step(471); goto B471 end;
  B383:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Dec(D.Words[D.Check(v2)],1);
    D.Words[D.Global(24)] := 10;
    begin D.Step(471); goto B471 end;
  B394:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(24)] := 11;
    begin D.Step(471); goto B471 end;
  B402:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Dec(D.Words[D.Check(v2)],1);
    D.Words[D.Global(24)] := 12;
    begin D.Step(471); goto B471 end;
  B413:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(24)] := 5;
    begin D.Step(471); goto B471 end;
  B421:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Global(24)] := 6;
    begin D.Step(471); goto B471 end;
  B432:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(24)] := 7;
    begin D.Step(471); goto B471 end;
  B440:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Global(24)] := 8;
    begin D.Step(471); goto B471 end;
  B451:
    v1 := D.Global(23);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(24)] := 13;
    begin D.Step(471); goto B471 end;
  B459:
    v1 := D.Global(23);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(24)] := 14;
    begin D.Step(471); goto B471 end;
  B467:
    v1 := D.Argument();
    begin D.Step(468); goto B468 end;
  B468:
    D.Trap('TRAP 69');
    Exit;
  B471:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 480;
    D.Invoke(D.Target(12),1);
    Exit;
  B480:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(509); goto B509 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 497;
    D.Invoke(D.Target(11),3);
    Exit;
  B497:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(506); goto B506 end else begin D.Step(503); goto B503 end;
  B503:
    D.Trap('TRAP 72');
    Exit;
  B506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 520;
    D.Invoke(D.Target(12),2);
    Exit;
  B520:
    begin D.Step(360); goto B360 end;
  end;
  procedure Routine6;
  label B522, B550, B553, B558, B563, B571, B573, B574, B575, B580, B581, B613, B617, B628, B634, B637, B641, B652, B656, B658, B670, B680, B686, B692, B695, B698, B709, B730, B739, B741, B751, B760, B762, B772, B781, B783, B793, B802, B804, B814, B820, B826, B828, B835, B841, B847, B850, B857;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      522: goto B522;
      550: goto B550;
      553: goto B553;
      558: goto B558;
      563: goto B563;
      571: goto B571;
      573: goto B573;
      574: goto B574;
      575: goto B575;
      580: goto B580;
      581: goto B581;
      613: goto B613;
      617: goto B617;
      628: goto B628;
      634: goto B634;
      637: goto B637;
      641: goto B641;
      652: goto B652;
      656: goto B656;
      658: goto B658;
      670: goto B670;
      680: goto B680;
      686: goto B686;
      692: goto B692;
      695: goto B695;
      698: goto B698;
      709: goto B709;
      730: goto B730;
      739: goto B739;
      741: goto B741;
      751: goto B751;
      760: goto B760;
      762: goto B762;
      772: goto B772;
      781: goto B781;
      783: goto B783;
      793: goto B793;
      802: goto B802;
      804: goto B804;
      814: goto B814;
      820: goto B820;
      826: goto B826;
      828: goto B828;
      835: goto B835;
      841: goto B841;
      847: goto B847;
      850: goto B850;
      857: goto B857;
    else D.Trap('invalid continuation') end;
  B522:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(20)] := 100000000;
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(12),3);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(550); goto B550 end;
  B550:
    PC := 553;
    D.Invoke(D.Target(11),5);
    Exit;
  B553:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(16)];
    if v2=0 then begin D.Step(575); goto B575 end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(571); goto B571 end end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v1 < v5);
    D.ResultWord(v6);
    begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Argument();
    if v1=0 then begin D.Step(575); goto B575 end else begin D.Step(573); goto B573 end;
  B573:
    PC := 574;
    D.Enter(5,D.Frame^);
    Exit;
  B574:
    D.ReturnFrame();
    Exit;
  B575:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(581); goto B581 end else begin D.Step(580); goto B580 end;
  B580:
    D.ReturnFrame();
    Exit;
  B581:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Global(23)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Global(12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Global(25)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Global(24)] := v12;
    v13 := D.Words[D.Global(21)];
    v14 := D.Words[D.Global(22)];
    v15 := D.Words[D.Global(23)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 613;
    D.Invoke(D.Target(12),1);
    Exit;
  B613:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(686); goto B686 end else begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 628;
    D.Invoke(D.Target(11),4);
    Exit;
  B628:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(637); goto B637 end else begin D.Step(634); goto B634 end;
  B634:
    D.Trap('TRAP 72');
    Exit;
  B637:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(670); goto B670 end else begin D.Step(641); goto B641 end;
  B641:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(16)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(656); goto B656 end end else begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(19)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(656); goto B656 end;
  B656:
    v1 := D.Argument();
    if v1=0 then begin D.Step(670); goto B670 end else begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(19)] := v3;
    D.Words[D.Global(16)] := 1;
    begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(709); goto B709 end else begin D.Step(680); goto B680 end;
  B680:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(20)] := v2;
    begin D.Step(709); goto B709 end;
  B686:
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(695); goto B695 end else begin D.Step(692); goto B692 end;
  B692:
    D.Trap('TRAP 72');
    Exit;
  B695:
    PC := 698;
    D.Invoke(D.Target(11),7);
    Exit;
  B698:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 709;
    D.Invoke(D.Target(12),2);
    Exit;
  B709:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 > 0);
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 < v4);
    v6 := v2 and (v5);
    v7 := D.Words[D.Global(22)];
    v8 := Ord(v7 > 0);
    v9 := v6 and (v8);
    v10 := D.Words[D.Global(22)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v10 < v11);
    v13 := v9 and (v12);
    if v13=0 then begin D.Step(550); goto B550 end else begin D.Step(730); goto B730 end;
  B730:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 739;
    D.Enter(3,D.Frame^);
    Exit;
  B739:
    v1 := D.Argument();
    if v1=0 then begin D.Step(751); goto B751 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(9);
    PC := 751;
    D.Enter(4,D.Frame^);
    Exit;
  B751:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 760;
    D.Enter(3,D.Frame^);
    Exit;
  B760:
    v1 := D.Argument();
    if v1=0 then begin D.Step(772); goto B772 end else begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 772;
    D.Enter(4,D.Frame^);
    Exit;
  B772:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 781;
    D.Enter(3,D.Frame^);
    Exit;
  B781:
    v1 := D.Argument();
    if v1=0 then begin D.Step(793); goto B793 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 793;
    D.Enter(4,D.Frame^);
    Exit;
  B793:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 802;
    D.Enter(3,D.Frame^);
    Exit;
  B802:
    v1 := D.Argument();
    if v1=0 then begin D.Step(814); goto B814 end else begin D.Step(804); goto B804 end;
  B804:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 814;
    D.Enter(4,D.Frame^);
    Exit;
  B814:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(835); goto B835 end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 826;
    D.Enter(3,D.Frame^);
    Exit;
  B826:
    v1 := D.Argument();
    if v1=0 then begin D.Step(835); goto B835 end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(13);
    PC := 835;
    D.Enter(4,D.Frame^);
    Exit;
  B835:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(550); goto B550 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 847;
    D.Enter(3,D.Frame^);
    Exit;
  B847:
    v1 := D.Argument();
    if v1=0 then begin D.Step(550); goto B550 end else begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(14);
    PC := 857;
    D.Enter(4,D.Frame^);
    Exit;
  B857:
    begin D.Step(550); goto B550 end;
  end;
  procedure Routine7;
  label B860;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      860: goto B860;
    else D.Trap('invalid continuation') end;
  B860:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B866, B873, B882, B902, B918, B920, B922, B940, B944, B948, B954, B965;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      866: goto B866;
      873: goto B873;
      882: goto B882;
      902: goto B902;
      918: goto B918;
      920: goto B920;
      922: goto B922;
      940: goto B940;
      944: goto B944;
      948: goto B948;
      954: goto B954;
      965: goto B965;
    else D.Trap('invalid continuation') end;
  B866:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(14),9);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(918); goto B918 end end else begin D.Step(873); goto B873 end;
  B873:
    v1 := D.ExternalWord(D.Target(14),8);
    v2 := D.Words[D.Global(27)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(918); goto B918 end end else begin D.Step(882); goto B882 end;
  B882:
    v1 := D.ExternalWord(D.Target(14),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(14),4);
    v3 := D.ExternalWord(D.Target(14),3);
    v4 := D.ExternalWord(D.Target(14),5);
    v5 := D.Words[D.Global(28)];
    v6 := D.Words[D.Global(29)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 902;
    D.Invoke(D.Target(10),13);
    Exit;
  B902:
    D.Release(1);
    v1 := D.Words[D.Global(26)];
    v2 := D.ExternalWord(D.Target(14),6);
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(26)];
    v5 := D.ExternalWord(D.Target(14),6);
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Argument();
    v9 := Ord(v8 > v7);
    D.ResultWord(v9);
    begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Argument();
    if v1=0 then begin D.Step(922); goto B922 end else begin D.Step(920); goto B920 end;
  B920:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B922:
    v1 := D.ExternalWord(D.Target(14),12);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(14),11);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.ExternalWord(D.Target(14),12);
    v5 := D.Token(0,7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 940;
    D.Invoke(D.Target(12),12);
    Exit;
  B940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 944;
    D.Invoke(D.Target(14),5);
    Exit;
  B944:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 948;
    D.Invoke(D.Target(10),2);
    Exit;
  B948:
    v1 := D.Global(30);
    Inc(D.Words[D.Check(v1)],1);
    PC := 954;
    D.Invoke(D.Target(12),13);
    Exit;
  B954:
    v1 := D.ExternalWord(D.Target(14),12);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(14),12);
    v3 := D.Words[D.Global(13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 965;
    D.Invoke(D.Target(10),12);
    Exit;
  B965:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Global(2);
    v5 := D.ExternalWord(D.Target(14),12);
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    Inc(D.Words[D.Check(v4)],v8);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B978, B992, B1050, B1107, B1156;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      978: goto B978;
      992: goto B992;
      1050: goto B1050;
      1107: goto B1107;
      1156: goto B1156;
    else D.Trap('invalid continuation') end;
  B978:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (8));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1050); goto B1050 end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.ExternalWord(D.Target(9),2);
    v4 := D.Words[D.Global(5)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.ExternalAddress(D.Target(10),2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) * (24));
    v11 := D.ExternalWord(D.Target(9),2);
    v12 := D.Words[D.Global(5)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.ExternalAddress(D.Target(10),3)] := v16;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v17 := D.ExternalWord(D.Target(9),2);
    v18 := D.Words[D.Global(5)];
    if (v18<0) or (v18>31) then D.Trap('range');
    v19 := LongInt(Cardinal(v18) shl (3 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (8));
    v23 := LongInt(Int64(v22) + (2));
    D.Words[D.Check(D.Frame^+7)] := v23;
    begin D.Step(1107); goto B1107 end;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.ExternalWord(D.Target(9),2);
    v4 := D.Words[D.Global(5)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.ExternalAddress(D.Target(10),2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) * (24));
    v11 := D.ExternalWord(D.Target(9),2);
    v12 := D.Words[D.Global(5)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.ExternalAddress(D.Target(10),3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v17)>31 then D.Trap('set element');
    v18 := LongInt(Cardinal(1) shl v17);
    D.Words[D.Check(D.Frame^+8)] := v18;
    v19 := D.ExternalWord(D.Target(9),2);
    v20 := D.Words[D.Global(5)];
    if (v20<0) or (v20>31) then D.Trap('range');
    v21 := LongInt(Cardinal(v20) shl (3 and 31));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v23) + (8));
    v25 := LongInt(Int64(v24) + (2));
    D.Words[D.Check(D.Frame^+7)] := v25;
    begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.ExternalWord(D.Target(10),2);
    D.Words[D.Global(28)] := v1;
    v2 := D.ExternalWord(D.Target(10),3);
    D.Words[D.Global(29)] := v2;
    v3 := D.ExternalWord(D.Target(10),2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.ExternalAddress(D.Target(10),4)] := v5;
    v6 := D.ExternalWord(D.Target(10),3);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.ExternalAddress(D.Target(10),5)] := v8;
    v9 := D.ExternalAddress(D.Target(10),2);
    v10 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v9)],v10);
    v11 := D.ExternalAddress(D.Target(10),3);
    v12 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v11)],v12);
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(27)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(26)] := v14;
    v15 := D.Words[D.Global(13)];
    v16 := D.Token(0,8);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1156;
    D.Invoke(D.Target(10),11);
    Exit;
  B1156:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1157, B1186, B1202, B1210, B1213, B1215, B1220, B1228, B1233, B1241, B1246, B1254, B1259, B1267, B1272, B1277, B1278, B1281, B1290, B1296, B1306, B1310, B1317, B1324, B1326, B1333, B1342, B1344, B1351, B1355, B1361, B1363, B1387, B1388, B1396, B1399, B1401, B1406, B1414, B1419, B1427, B1432, B1440, B1445, B1453, B1458, B1463, B1464, B1467, B1476, B1482, B1492, B1496, B1501, B1543, B1579, B1583, B1585, B1621, B1624, B1636, B1640;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1157: goto B1157;
      1186: goto B1186;
      1202: goto B1202;
      1210: goto B1210;
      1213: goto B1213;
      1215: goto B1215;
      1220: goto B1220;
      1228: goto B1228;
      1233: goto B1233;
      1241: goto B1241;
      1246: goto B1246;
      1254: goto B1254;
      1259: goto B1259;
      1267: goto B1267;
      1272: goto B1272;
      1277: goto B1277;
      1278: goto B1278;
      1281: goto B1281;
      1290: goto B1290;
      1296: goto B1296;
      1306: goto B1306;
      1310: goto B1310;
      1317: goto B1317;
      1324: goto B1324;
      1326: goto B1326;
      1333: goto B1333;
      1342: goto B1342;
      1344: goto B1344;
      1351: goto B1351;
      1355: goto B1355;
      1361: goto B1361;
      1363: goto B1363;
      1387: goto B1387;
      1388: goto B1388;
      1396: goto B1396;
      1399: goto B1399;
      1401: goto B1401;
      1406: goto B1406;
      1414: goto B1414;
      1419: goto B1419;
      1427: goto B1427;
      1432: goto B1432;
      1440: goto B1440;
      1445: goto B1445;
      1453: goto B1453;
      1458: goto B1458;
      1463: goto B1463;
      1464: goto B1464;
      1467: goto B1467;
      1476: goto B1476;
      1482: goto B1482;
      1492: goto B1492;
      1496: goto B1496;
      1501: goto B1501;
      1543: goto B1543;
      1579: goto B1579;
      1583: goto B1583;
      1585: goto B1585;
      1621: goto B1621;
      1624: goto B1624;
      1636: goto B1636;
      1640: goto B1640;
    else D.Trap('invalid continuation') end;
  B1157:
    D.Reserve(9);
    v1 := D.Pool()+16;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 1);
    D.Words[D.Global(30)] := 0;
    v6 := D.Words[D.Global(21)];
    v7 := D.Words[D.Global(22)];
    v8 := D.Words[D.Global(23)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1186;
    D.Invoke(D.Target(12),1);
    Exit;
  B1186:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) * (24));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := LongInt(Int64(v4) * (24));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1210); goto B1210 end;
  B1210:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1213:
    begin D.Step(1355); goto B1355 end;
  B1215:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1281); goto B1281 end;
  B1220:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1281); goto B1281 end;
  B1228:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1281); goto B1281 end;
  B1233:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1281); goto B1281 end;
  B1241:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1281); goto B1281 end;
  B1246:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1281); goto B1281 end;
  B1254:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1281); goto B1281 end;
  B1259:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1281); goto B1281 end;
  B1267:
    v1 := D.Global(23);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1281); goto B1281 end;
  B1272:
    v1 := D.Global(23);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1281); goto B1281 end;
  B1277:
    v1 := D.Argument();
    begin D.Step(1278); goto B1278 end;
  B1278:
    D.Trap('TRAP 69');
    Exit;
  B1281:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1290;
    D.Invoke(D.Target(12),1);
    Exit;
  B1290:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1310); goto B1310 end else begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1306;
    D.Invoke(D.Target(11),3);
    Exit;
  B1306:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1310); goto B1310 end;
  B1310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(24576) shr (v1 and 31)));
    if v2=0 then begin D.Step(1333); goto B1333 end else begin D.Step(1317); goto B1317 end;
  B1317:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1324;
    D.Invoke(D.Target(12),7);
    Exit;
  B1324:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1333); goto B1333 end else begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1333;
    D.Enter(9,D.Frame^);
    Exit;
  B1333:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1342;
    D.Invoke(D.Target(12),6);
    Exit;
  B1342:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1351;
    D.Enter(9,D.Frame^);
    Exit;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1202); goto B1202 end;
  B1355:
    v1 := D.Words[D.Global(30)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1361); goto B1361 end;
  B1361:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := KronosDivide(v1,24,kdDiv);
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Global(22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(23)] := v5;
    v6 := D.Words[D.Global(21)];
    v7 := D.Words[D.Global(22)];
    v8 := D.Words[D.Global(23)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1387;
    D.Invoke(D.Target(12),1);
    Exit;
  B1387:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1463); goto B1463 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1399:
    begin D.Step(1640); goto B1640 end;
  B1401:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1467); goto B1467 end;
  B1406:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1467); goto B1467 end;
  B1414:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1467); goto B1467 end;
  B1419:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1467); goto B1467 end;
  B1427:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1467); goto B1467 end;
  B1432:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1467); goto B1467 end;
  B1440:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1467); goto B1467 end;
  B1445:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(22);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1467); goto B1467 end;
  B1453:
    v1 := D.Global(23);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1467); goto B1467 end;
  B1458:
    v1 := D.Global(23);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1467); goto B1467 end;
  B1463:
    v1 := D.Argument();
    begin D.Step(1464); goto B1464 end;
  B1464:
    D.Trap('TRAP 69');
    Exit;
  B1467:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1476;
    D.Invoke(D.Target(12),1);
    Exit;
  B1476:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1492;
    D.Invoke(D.Target(11),3);
    Exit;
  B1492:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1636); goto B1636 end else begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(10),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(10),3)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Int64(v3) * (24));
    D.Words[D.ExternalAddress(D.Target(10),4)] := v4;
    v5 := D.Words[D.Global(22)];
    v6 := LongInt(Int64(v5) * (24));
    D.Words[D.ExternalAddress(D.Target(10),5)] := v6;
    v7 := D.ExternalWord(D.Target(9),2);
    v8 := D.Words[D.Global(5)];
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := Ord((Cardinal(v11)<32) and Odd(Cardinal(24576) shr (v11 and 31)));
    if v12=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.ExternalAddress(D.Target(10),2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalAddress(D.Target(10),4);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.ExternalAddress(D.Target(10),3);
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    Inc(D.Words[D.Check(v7)],v9);
    v10 := D.ExternalAddress(D.Target(10),5);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    Inc(D.Words[D.Check(v10)],v12);
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Store(v14);
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Global(13)];
    v18 := D.Words[D.Global(7)];
    D.ResultWord(v16);
    D.ResultWord(0);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(1);
    PC := 1579;
    D.Invoke(D.Target(10),8);
    Exit;
  B1579:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1624); goto B1624 end else begin D.Step(1583); goto B1583 end;
  B1583:
    begin D.Step(1624); goto B1624 end;
  B1585:
    v1 := D.ExternalAddress(D.Target(10),2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalAddress(D.Target(10),4);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.ExternalAddress(D.Target(10),3);
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    Inc(D.Words[D.Check(v7)],v9);
    v10 := D.ExternalAddress(D.Target(10),5);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    Inc(D.Words[D.Check(v10)],v12);
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Store(v14);
    v15 := D.Words[D.Global(23)];
    v16 := D.Words[D.Global(13)];
    v17 := D.Words[D.Global(7)];
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(1);
    PC := 1621;
    D.Invoke(D.Target(10),6);
    Exit;
  B1621:
    D.Release(1);
    v1 := D.Argument();
    begin D.Step(1624); goto B1624 end;
  B1624:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (24));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) * (24));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1636); goto B1636 end;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1388); goto B1388 end;
  B1640:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1647, B1661, B1667, B1668, B1674;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1647: goto B1647;
      1661: goto B1661;
      1667: goto B1667;
      1668: goto B1668;
      1674: goto B1674;
    else D.Trap('invalid continuation') end;
  B1647:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(14)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1661;
    D.Invoke(D.Target(11),4);
    Exit;
  B1661:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1668); goto B1668 end else begin D.Step(1667); goto B1667 end;
  B1667:
    D.ReturnFrame();
    Exit;
  B1668:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1674;
    D.Invoke(D.Target(11),8);
    Exit;
  B1674:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Global(15);
    Dec(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1681, B1711, B1714, B1736, B1745, B1755, B1759, B1767, B1775, B1779, B1785, B1795, B1799, B1807, B1815, B1819, B1825, B1833, B1837, B1843, B1853, B1857, B1865, B1873, B1877, B1883, B1893, B1897, B1905, B1913, B1917, B1924, B1928, B1934;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1681: goto B1681;
      1711: goto B1711;
      1714: goto B1714;
      1736: goto B1736;
      1745: goto B1745;
      1755: goto B1755;
      1759: goto B1759;
      1767: goto B1767;
      1775: goto B1775;
      1779: goto B1779;
      1785: goto B1785;
      1795: goto B1795;
      1799: goto B1799;
      1807: goto B1807;
      1815: goto B1815;
      1819: goto B1819;
      1825: goto B1825;
      1833: goto B1833;
      1837: goto B1837;
      1843: goto B1843;
      1853: goto B1853;
      1857: goto B1857;
      1865: goto B1865;
      1873: goto B1873;
      1877: goto B1877;
      1883: goto B1883;
      1893: goto B1893;
      1897: goto B1897;
      1905: goto B1905;
      1913: goto B1913;
      1917: goto B1917;
      1924: goto B1924;
      1928: goto B1928;
      1934: goto B1934;
    else D.Trap('invalid continuation') end;
  B1681:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 > 0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(12),2);
    v8 := LongInt(Int64(v7) - (1));
    v9 := Ord(v6 < v8);
    v10 := v5 and (v9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := Ord(v11 > 0);
    v13 := v10 and (v12);
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.ExternalWord(D.Target(12),3);
    v16 := LongInt(Int64(v15) - (1));
    v17 := Ord(v14 < v16);
    v18 := v13 and (v17);
    if v18=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1711); goto B1711 end;
  B1711:
    PC := 1714;
    D.Invoke(D.Target(11),2);
    Exit;
  B1714:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    v2 := D.Global(15);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Reserve(3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Global(14)];
    v8 := D.Words[D.Global(13)];
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 1736;
    D.Invoke(D.Target(11),1);
    Exit;
  B1736:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1745;
    D.Invoke(D.Target(12),2);
    Exit;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1755;
    D.Invoke(D.Target(12),1);
    Exit;
  B1755:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1767); goto B1767 end else begin D.Step(1759); goto B1759 end;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1767;
    D.Enter(12,D.Frame^);
    Exit;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1775;
    D.Invoke(D.Target(12),1);
    Exit;
  B1775:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1785); goto B1785 end else begin D.Step(1779); goto B1779 end;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1785;
    D.Enter(12,D.Frame^);
    Exit;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1795;
    D.Invoke(D.Target(12),1);
    Exit;
  B1795:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1807); goto B1807 end else begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1807;
    D.Enter(12,D.Frame^);
    Exit;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1815;
    D.Invoke(D.Target(12),1);
    Exit;
  B1815:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1825); goto B1825 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1825;
    D.Enter(12,D.Frame^);
    Exit;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1833;
    D.Invoke(D.Target(12),1);
    Exit;
  B1833:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1837); goto B1837 end;
  B1837:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1843;
    D.Enter(12,D.Frame^);
    Exit;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1853;
    D.Invoke(D.Target(12),1);
    Exit;
  B1853:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1865); goto B1865 end else begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1865;
    D.Enter(12,D.Frame^);
    Exit;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1873;
    D.Invoke(D.Target(12),1);
    Exit;
  B1873:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1883); goto B1883 end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1883;
    D.Enter(12,D.Frame^);
    Exit;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1893;
    D.Invoke(D.Target(12),1);
    Exit;
  B1893:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1897); goto B1897 end;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1905;
    D.Enter(12,D.Frame^);
    Exit;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(1) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1913;
    D.Invoke(D.Target(12),1);
    Exit;
  B1913:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1917); goto B1917 end;
  B1917:
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1924;
    D.Invoke(D.Target(12),8);
    Exit;
  B1924:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(1) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1934;
    D.Enter(12,D.Frame^);
    Exit;
  B1934:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1935, B1949, B1950, B1974, B1985, B1992, B2007, B2013, B2017, B2022, B2026, B2028, B2031, B2033, B2034, B2038, B2043, B2056, B2059, B2065, B2072, B2084, B2087, B2091, B2097;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1935: goto B1935;
      1949: goto B1949;
      1950: goto B1950;
      1974: goto B1974;
      1985: goto B1985;
      1992: goto B1992;
      2007: goto B2007;
      2013: goto B2013;
      2017: goto B2017;
      2022: goto B2022;
      2026: goto B2026;
      2028: goto B2028;
      2031: goto B2031;
      2033: goto B2033;
      2034: goto B2034;
      2038: goto B2038;
      2043: goto B2043;
      2056: goto B2056;
      2059: goto B2059;
      2065: goto B2065;
      2072: goto B2072;
      2084: goto B2084;
      2087: goto B2087;
      2091: goto B2091;
      2097: goto B2097;
    else D.Trap('invalid continuation') end;
  B1935:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1950); goto B1950 end else begin D.Step(1949); goto B1949 end;
  B1949:
    D.ReturnFrame();
    Exit;
  B1950:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(5)] := v6;
    v7 := D.Words[D.Global(13)];
    D.Store(v7);
    v8 := D.Pool()+44;
    v9 := -(1);
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 1974;
    D.Invoke(D.Target(7),7);
    Exit;
  B1974:
    D.Release(1);
    D.Words[D.Global(15)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := D.Token(0,11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1985;
    D.Invoke(D.Target(12),12);
    Exit;
  B1985:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(2065); goto B2065 end else begin D.Step(1992); goto B1992 end;
  B1992:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(13)];
    D.Store(v2);
    v3 := D.Pool()+49;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2007;
    D.Invoke(D.Target(7),7);
    Exit;
  B2007:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2013;
    D.Invoke(D.Target(13),1);
    Exit;
  B2013:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(2033); goto B2033 end else begin D.Step(2017); goto B2017 end;
  B2017:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(2028); goto B2028 end else begin D.Step(2022); goto B2022 end;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2026;
    D.Invoke(D.Target(13),4);
    Exit;
  B2026:
    begin D.Step(2038); goto B2038 end;
  B2028:
    PC := 2031;
    D.Invoke(D.Target(11),10);
    Exit;
  B2031:
    begin D.Step(2038); goto B2038 end;
  B2033:
    PC := 2034;
    D.Enter(6,D.Frame^);
    Exit;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2038;
    D.Invoke(D.Target(13),2);
    Exit;
  B2038:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2065); goto B2065 end else begin D.Step(2043); goto B2043 end;
  B2043:
    v1 := D.Words[D.Global(13)];
    D.Store(v1);
    v2 := D.Pool()+53;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2056;
    D.Invoke(D.Target(7),7);
    Exit;
  B2056:
    D.Release(1);
    PC := 2059;
    D.Enter(10,D.Frame^);
    Exit;
  B2059:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2065;
    D.Invoke(D.Target(15),3);
    Exit;
  B2065:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2072;
    D.Invoke(D.Target(10),12);
    Exit;
  B2072:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Global(2);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v5) - (v7));
    Dec(D.Words[D.Check(v4)],v8);
    PC := 2084;
    D.Invoke(D.Target(11),9);
    Exit;
  B2084:
    PC := 2087;
    D.Invoke(D.Target(12),13);
    Exit;
  B2087:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2097); goto B2097 end else begin D.Step(2091); goto B2091 end;
  B2091:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2097;
    D.Enter(1,D.Frame^);
    Exit;
  B2097:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2098;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2098: goto B2098;
    else D.Trap('invalid continuation') end;
  B2098:
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+5)] := 1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+6)] := 31;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+7)] := 8;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v4)+8)] := 31;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+9)] := 1;
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v6)+10)] := 31;
    v7 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v7)+11)] := 8;
    v8 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v8)+12)] := 31;
    v9 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v9)+14)] := 20;
    v10 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v10)+13)] := 20;
    D.Words[D.Global(6)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..134: Routine2;
    136..171: Routine3;
    172..293: Routine4;
    294..520: Routine5;
    522..857: Routine6;
    860..860: Routine7;
    866..965: Routine8;
    978..1156: Routine9;
    1157..1640: Routine10;
    1647..1674: Routine12;
    1681..1934: Routine11;
    1935..2097: Routine1;
    2098..2098: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

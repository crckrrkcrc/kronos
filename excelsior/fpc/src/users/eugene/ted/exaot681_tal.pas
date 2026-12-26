unit ExAot681_tal;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ted/tal.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init681(var Image: TCodeModule);
procedure Run681(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init681(var Image: TCodeModule);
  const DataBytes: array[0..139] of Byte = (
    116,97,108,0,57,9,0,0,187,3,0,0,228,7,0,0,57,8,0,0,91,0,0,0,64,0,0,0,84,0,0,0,
    172,0,0,0,223,0,0,0,72,1,0,0,183,1,0,0,32,2,0,0,143,2,0,0,174,3,0,0,161,7,0,0,
    202,8,0,0,13,0,0,0,88,0,0,0,11,0,0,0,144,1,0,0,10,0,0,0,144,1,0,0,9,0,0,0,
    144,1,0,0,8,0,0,0,144,1,0,0,7,0,0,0,144,1,0,0,6,0,0,0,144,1,0,0,5,0,0,0,
    144,1,0,0,4,0,0,0,144,1,0,0);

  begin with Image do begin
    Name := 'tal'; Path := Name+'.pas';
    Pool := 1; Procs := 16; Code := Procs;
    Multi := 9; Extra := 3288;
    Globals := 19; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 847;
    Imports[1].Target := 857;
    Imports[2].Target := 37;
  end end;

procedure Run681(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B64, B70, B75, B76;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      64: goto B64;
      70: goto B70;
      75: goto B75;
      76: goto B76;
    else D.Trap('invalid continuation') end;
  B64:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(76); goto B76 end else begin D.Step(70); goto B70 end;
  B70:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 75;
    D.Invoke(D.Target(1),1);
    Exit;
  B75:
    D.ReturnFrame();
    Exit;
  B76:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(3)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B84;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      84: goto B84;
    else D.Trap('invalid continuation') end;
  B84:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B91, B116, B126, B129, B131, B135, B137, B142, B149, B153, B157, B164, B171;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      91: goto B91;
      116: goto B116;
      126: goto B126;
      129: goto B129;
      131: goto B131;
      135: goto B135;
      137: goto B137;
      142: goto B142;
      149: goto B149;
      153: goto B153;
      157: goto B157;
      164: goto B164;
      171: goto B171;
    else D.Trap('invalid continuation') end;
  B91:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(D.Frame^+8)] := v13;
    D.ResultWord(1);
    PC := 116;
    D.Invoke(D.Target(2),3);
    Exit;
  B116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = -65536);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(129); goto B129 end end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Argument();
    if v1=0 then begin D.Step(137); goto B137 end else begin D.Step(131); goto B131 end;
  B131:
    D.ResultWord(0);
    PC := 135;
    D.Invoke(D.Target(2),2);
    Exit;
  B135:
    begin D.Step(142); goto B142 end;
  B137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 142;
    D.Invoke(D.Target(2),2);
    Exit;
  B142:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 149;
    D.Invoke(D.Target(2),10);
    Exit;
  B149:
    D.ResultWord(0);
    PC := 153;
    D.Invoke(D.Target(2),3);
    Exit;
  B153:
    D.ResultWord(3);
    PC := 157;
    D.Invoke(D.Target(2),2);
    Exit;
  B157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 164;
    D.Invoke(D.Target(2),6);
    Exit;
  B164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 171;
    D.Invoke(D.Target(2),6);
    Exit;
  B171:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B172, B176, B183, B188, B194, B199, B205, B210, B217, B222;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      172: goto B172;
      176: goto B176;
      183: goto B183;
      188: goto B188;
      194: goto B194;
      199: goto B199;
      205: goto B205;
      210: goto B210;
      217: goto B217;
      222: goto B222;
    else D.Trap('invalid continuation') end;
  B172:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(188); goto B188 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(176); goto B176 end;
  B188:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(199); goto B199 end else begin D.Step(194); goto B194 end;
  B194:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(176); goto B176 end;
  B199:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(210); goto B210 end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(176); goto B176 end;
  B210:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(222); goto B222 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(176); goto B176 end;
  B222:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B223, B237, B238, B241, B257, B264, B269, B272, B281, B289, B292, B298, B306, B312, B319, B327;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      223: goto B223;
      237: goto B237;
      238: goto B238;
      241: goto B241;
      257: goto B257;
      264: goto B264;
      269: goto B269;
      272: goto B272;
      281: goto B281;
      289: goto B289;
      292: goto B292;
      298: goto B298;
      306: goto B306;
      312: goto B312;
      319: goto B319;
      327: goto B327;
    else D.Trap('invalid continuation') end;
  B223:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(238); goto B238 end else begin D.Step(237); goto B237 end;
  B237:
    D.ReturnFrame();
    Exit;
  B238:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 241;
    D.Enter(5,D.Frame^);
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+6)] := v10;
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(269); goto B269 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(257); goto B257 end;
  B269:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(289); goto B289 end else begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(272); goto B272 end;
  B289:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(306); goto B306 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(292); goto B292 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(327); goto B327 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(312); goto B312 end;
  B327:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B328, B345, B348, B357, B360, B367, B370, B381, B390, B398, B401, B408, B416, B419, B426, B434, B436;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      328: goto B328;
      345: goto B345;
      348: goto B348;
      357: goto B357;
      360: goto B360;
      367: goto B367;
      370: goto B370;
      381: goto B381;
      390: goto B390;
      398: goto B398;
      401: goto B401;
      408: goto B408;
      416: goto B416;
      419: goto B419;
      426: goto B426;
      434: goto B434;
      436: goto B436;
    else D.Trap('invalid continuation') end;
  B328:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(348); goto B348 end else begin D.Step(345); goto B345 end;
  B345:
    D.Trap('TRAP 72');
    Exit;
  B348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(360); goto B360 end else begin D.Step(357); goto B357 end;
  B357:
    D.Trap('TRAP 72');
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(370); goto B370 end else begin D.Step(367); goto B367 end;
  B367:
    D.Trap('TRAP 72');
    Exit;
  B370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(398); goto B398 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(381); goto B381 end;
  B398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(416); goto B416 end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(401); goto B401 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(434); goto B434 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(419); goto B419 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 436;
    D.Enter(6,D.Frame^);
    Exit;
  B436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B439, B453, B454, B457, B473, B480, B485, B488, B497, B505, B508, B514, B522, B528, B535, B543;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      439: goto B439;
      453: goto B453;
      454: goto B454;
      457: goto B457;
      473: goto B473;
      480: goto B480;
      485: goto B485;
      488: goto B488;
      497: goto B497;
      505: goto B505;
      508: goto B508;
      514: goto B514;
      522: goto B522;
      528: goto B528;
      535: goto B535;
      543: goto B543;
    else D.Trap('invalid continuation') end;
  B439:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(454); goto B454 end else begin D.Step(453); goto B453 end;
  B453:
    D.ReturnFrame();
    Exit;
  B454:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 457;
    D.Enter(5,D.Frame^);
    Exit;
  B457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(D.Frame^+6)] := v10;
    begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(485); goto B485 end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(473); goto B473 end;
  B485:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(505); goto B505 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(488); goto B488 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(522); goto B522 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(508); goto B508 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(543); goto B543 end else begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(528); goto B528 end;
  B543:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B544, B561, B564, B571, B574, B583, B586, B597, B606, B614, B617, B624, B632, B635, B642, B650, B652;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      544: goto B544;
      561: goto B561;
      564: goto B564;
      571: goto B571;
      574: goto B574;
      583: goto B583;
      586: goto B586;
      597: goto B597;
      606: goto B606;
      614: goto B614;
      617: goto B617;
      624: goto B624;
      632: goto B632;
      635: goto B635;
      642: goto B642;
      650: goto B650;
      652: goto B652;
    else D.Trap('invalid continuation') end;
  B544:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(564); goto B564 end else begin D.Step(561); goto B561 end;
  B561:
    D.Trap('TRAP 72');
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(574); goto B574 end else begin D.Step(571); goto B571 end;
  B571:
    D.Trap('TRAP 72');
    Exit;
  B574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(586); goto B586 end else begin D.Step(583); goto B583 end;
  B583:
    D.Trap('TRAP 72');
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(614); goto B614 end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(597); goto B597 end;
  B614:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(632); goto B632 end else begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(617); goto B617 end;
  B632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(650); goto B650 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(635); goto B635 end;
  B650:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 652;
    D.Enter(6,D.Frame^);
    Exit;
  B652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B655, B667, B668, B678, B688, B695, B700, B710, B717, B729, B737, B749, B757, B760, B762, B772, B782, B789, B794, B804, B811, B823, B831, B843, B851, B859, B861, B871, B881, B893, B896, B898, B908, B918, B930, B938, B941;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      655: goto B655;
      667: goto B667;
      668: goto B668;
      678: goto B678;
      688: goto B688;
      695: goto B695;
      700: goto B700;
      710: goto B710;
      717: goto B717;
      729: goto B729;
      737: goto B737;
      749: goto B749;
      757: goto B757;
      760: goto B760;
      762: goto B762;
      772: goto B772;
      782: goto B782;
      789: goto B789;
      794: goto B794;
      804: goto B804;
      811: goto B811;
      823: goto B823;
      831: goto B831;
      843: goto B843;
      851: goto B851;
      859: goto B859;
      861: goto B861;
      871: goto B871;
      881: goto B881;
      893: goto B893;
      896: goto B896;
      898: goto B898;
      908: goto B908;
      918: goto B918;
      930: goto B930;
      938: goto B938;
      941: goto B941;
    else D.Trap('invalid continuation') end;
  B655:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = -65536);
    if v5=0 then begin D.Step(668); goto B668 end else begin D.Step(667); goto B667 end;
  B667:
    D.ReturnFrame();
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(762); goto B762 end else begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v3 < v7);
    if v8=0 then begin D.Step(700); goto B700 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 695;
    D.Enter(8,D.Frame^);
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(700); goto B700 end;
  B700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v3 > v7);
    if v8=0 then begin D.Step(717); goto B717 end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 717;
    D.Enter(8,D.Frame^);
    Exit;
  B717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := Ord(v4 > v9);
    if v10=0 then begin D.Step(737); goto B737 end else begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 737;
    D.Enter(8,D.Frame^);
    Exit;
  B737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := Ord(v4 < v9);
    if v10=0 then begin D.Step(757); goto B757 end else begin D.Step(749); goto B749 end;
  B749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 757;
    D.Enter(8,D.Frame^);
    Exit;
  B757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 760;
    D.Enter(11,D.Frame^);
    Exit;
  B760:
    begin D.Step(668); goto B668 end;
  B762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(861); goto B861 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v3 < v7);
    if v8=0 then begin D.Step(794); goto B794 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 789;
    D.Enter(8,D.Frame^);
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v3 > v7);
    if v8=0 then begin D.Step(811); goto B811 end else begin D.Step(804); goto B804 end;
  B804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 811;
    D.Enter(8,D.Frame^);
    Exit;
  B811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := Ord(v4 > v9);
    if v10=0 then begin D.Step(831); goto B831 end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 831;
    D.Enter(8,D.Frame^);
    Exit;
  B831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := Ord(v4 < v9);
    if v10=0 then begin D.Step(851); goto B851 end else begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 851;
    D.Enter(8,D.Frame^);
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 859;
    D.Enter(11,D.Frame^);
    Exit;
  B859:
    begin D.Step(668); goto B668 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(898); goto B898 end else begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v3 = v7);
    if v8=0 then begin D.Step(898); goto B898 end else begin D.Step(881); goto B881 end;
  B881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := Ord(v4 = v9);
    if v10=0 then begin D.Step(898); goto B898 end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 896;
    D.Enter(9,D.Frame^);
    Exit;
  B896:
    begin D.Step(668); goto B668 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(941); goto B941 end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v3 = v7);
    if v8=0 then begin D.Step(941); goto B941 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := Ord(v4 = v9);
    if v10=0 then begin D.Step(941); goto B941 end else begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 938;
    D.Enter(9,D.Frame^);
    Exit;
  B938:
    begin D.Step(668); goto B668 end;
  B941:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B942;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      942: goto B942;
    else D.Trap('invalid continuation') end;
  B942:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(12)];
    if (v3<0) or (v3>399) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Global(12);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B955, B982, B985, B1020, B1036, B1045, B1051, B1058, B1061, B1063, B1066, B1074, B1083, B1088, B1091, B1097, B1104, B1110, B1117, B1120, B1122, B1125, B1133, B1142, B1147, B1150, B1156, B1165, B1170, B1173, B1179, B1188, B1193, B1196, B1213, B1225, B1303, B1312, B1318, B1326, B1336, B1342, B1350, B1359, B1365, B1373, B1383, B1389, B1396, B1404, B1413, B1421, B1428, B1434, B1441, B1449, B1458, B1466, B1472, B1477, B1483, B1489, B1492, B1503, B1509, B1514, B1524, B1530, B1536, B1539, B1550, B1556, B1561, B1571, B1580, B1589, B1592, B1603, B1612, B1617, B1637, B1646, B1655, B1658, B1669, B1678, B1683, B1703, B1711, B1721, B1732, B1749, B1751, B1753, B1807, B1816;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      955: goto B955;
      982: goto B982;
      985: goto B985;
      1020: goto B1020;
      1036: goto B1036;
      1045: goto B1045;
      1051: goto B1051;
      1058: goto B1058;
      1061: goto B1061;
      1063: goto B1063;
      1066: goto B1066;
      1074: goto B1074;
      1083: goto B1083;
      1088: goto B1088;
      1091: goto B1091;
      1097: goto B1097;
      1104: goto B1104;
      1110: goto B1110;
      1117: goto B1117;
      1120: goto B1120;
      1122: goto B1122;
      1125: goto B1125;
      1133: goto B1133;
      1142: goto B1142;
      1147: goto B1147;
      1150: goto B1150;
      1156: goto B1156;
      1165: goto B1165;
      1170: goto B1170;
      1173: goto B1173;
      1179: goto B1179;
      1188: goto B1188;
      1193: goto B1193;
      1196: goto B1196;
      1213: goto B1213;
      1225: goto B1225;
      1303: goto B1303;
      1312: goto B1312;
      1318: goto B1318;
      1326: goto B1326;
      1336: goto B1336;
      1342: goto B1342;
      1350: goto B1350;
      1359: goto B1359;
      1365: goto B1365;
      1373: goto B1373;
      1383: goto B1383;
      1389: goto B1389;
      1396: goto B1396;
      1404: goto B1404;
      1413: goto B1413;
      1421: goto B1421;
      1428: goto B1428;
      1434: goto B1434;
      1441: goto B1441;
      1449: goto B1449;
      1458: goto B1458;
      1466: goto B1466;
      1472: goto B1472;
      1477: goto B1477;
      1483: goto B1483;
      1489: goto B1489;
      1492: goto B1492;
      1503: goto B1503;
      1509: goto B1509;
      1514: goto B1514;
      1524: goto B1524;
      1530: goto B1530;
      1536: goto B1536;
      1539: goto B1539;
      1550: goto B1550;
      1556: goto B1556;
      1561: goto B1561;
      1571: goto B1571;
      1580: goto B1580;
      1589: goto B1589;
      1592: goto B1592;
      1603: goto B1603;
      1612: goto B1612;
      1617: goto B1617;
      1637: goto B1637;
      1646: goto B1646;
      1655: goto B1655;
      1658: goto B1658;
      1669: goto B1669;
      1678: goto B1678;
      1683: goto B1683;
      1703: goto B1703;
      1711: goto B1711;
      1721: goto B1721;
      1732: goto B1732;
      1749: goto B1749;
      1751: goto B1751;
      1753: goto B1753;
      1807: goto B1807;
      1816: goto B1816;
    else D.Trap('invalid continuation') end;
  B955:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Token(0,13);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 982;
    D.Enter(2,D.Frame^);
    Exit;
  B982:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 985;
    D.Enter(5,D.Frame^);
    Exit;
  B985:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+3)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+1)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+6)] := 0;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v12 := D.Words[D.Global(12)];
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(D.Frame^+13)] := v13;
    v14 := Ord(v13 >= 0);
    if v14=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := Ord(v4 < v7);
    if v8=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1045); goto B1045 end;
  B1045:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1061;
    D.Enter(8,D.Frame^);
    Exit;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1063;
    D.Enter(13,D.Frame^);
    Exit;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1074); goto B1074 end;
  B1074:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1088;
    D.Enter(8,D.Frame^);
    Exit;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1091;
    D.Enter(13,D.Frame^);
    Exit;
  B1091:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1150); goto B1150 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1150); goto B1150 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1120;
    D.Enter(8,D.Frame^);
    Exit;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1122;
    D.Enter(13,D.Frame^);
    Exit;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(1150); goto B1150 end else begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(1150); goto B1150 end else begin D.Step(1142); goto B1142 end;
  B1142:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1147;
    D.Enter(8,D.Frame^);
    Exit;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1150;
    D.Enter(13,D.Frame^);
    Exit;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1170;
    D.Enter(8,D.Frame^);
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1173;
    D.Enter(13,D.Frame^);
    Exit;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1188); goto B1188 end;
  B1188:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1193;
    D.Enter(10,D.Frame^);
    Exit;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1196;
    D.Enter(13,D.Frame^);
    Exit;
  B1196:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1020); goto B1020 end else begin D.Step(1213); goto B1213 end;
  B1213:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>399) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    if (v7<0) or (v7>399) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v6)+(v7))] := v9;
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    if (v11<0) or (v11>399) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v10)+(v11))] := v13;
    v14 := D.Words[D.Global(6)];
    v15 := D.Words[D.Check(D.Frame^+12)];
    if (v15<0) or (v15>399) then D.Trap('range');
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    D.Words[D.Check(Int64(v14)+(v15))] := v17;
    v18 := D.Words[D.Global(5)];
    v19 := D.Words[D.Check(D.Frame^+12)];
    if (v19<0) or (v19>399) then D.Trap('range');
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    D.Words[D.Check(Int64(v18)+(v19))] := v21;
    v22 := D.Words[D.Global(9)];
    v23 := D.Words[D.Check(D.Frame^+12)];
    if (v23<0) or (v23>399) then D.Trap('range');
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(Int64(v24)+4)];
    D.Words[D.Check(Int64(v22)+(v23))] := v25;
    v26 := D.Words[D.Global(10)];
    v27 := D.Words[D.Check(D.Frame^+12)];
    if (v27<0) or (v27>399) then D.Trap('range');
    v28 := D.Words[D.Check(D.Frame^+10)];
    v29 := D.Words[D.Check(Int64(v28)+5)];
    D.Words[D.Check(Int64(v26)+(v27))] := v29;
    v30 := D.Words[D.Check(D.Frame^+10)];
    v31 := D.Words[D.Check(Int64(v30)+4)];
    v32 := D.Words[D.Check(D.Frame^+8)];
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := LongInt(Int64(v32) + (v33));
    v35 := Ord(v31 = v34);
    if v35=0 then begin D.Step(1342); goto B1342 end else begin D.Step(1303); goto B1303 end;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1326); goto B1326 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 >= v6);
    if v7=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1711); goto B1711 end;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1359); goto B1359 end;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    begin D.Step(1373); goto B1373 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 >= v6);
    if v7=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1711); goto B1711 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1434); goto B1434 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1711); goto B1711 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(1466); goto B1466 end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(1711); goto B1711 end;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1524); goto B1524 end else begin D.Step(1483); goto B1483 end;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1492); goto B1492 end else begin D.Step(1489); goto B1489 end;
  B1489:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1514); goto B1514 end else begin D.Step(1509); goto B1509 end;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1503); goto B1503 end;
  B1514:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    begin D.Step(1711); goto B1711 end;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1530); goto B1530 end;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1556); goto B1556 end;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1550); goto B1550 end;
  B1561:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    begin D.Step(1711); goto B1711 end;
  B1571:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(1637); goto B1637 end else begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1592); goto B1592 end else begin D.Step(1589); goto B1589 end;
  B1589:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1592); goto B1592 end;
  B1592:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(1617); goto B1617 end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1603); goto B1603 end;
  B1617:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>399) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    begin D.Step(1711); goto B1711 end;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1655); goto B1655 end;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1658); goto B1658 end;
  B1658:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(1683); goto B1683 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1669); goto B1669 end;
  B1683:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>399) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    begin D.Step(1711); goto B1711 end;
  B1703:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 1;
    begin D.Step(1711); goto B1711 end;
  B1711:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1721); goto B1721 end;
  B1721:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1816); goto B1816 end else begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>399) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>399) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    if v6=0 then begin D.Step(1753); goto B1753 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1751;
    D.Enter(6,D.Frame^);
    Exit;
  B1751:
    begin D.Step(1807); goto B1807 end;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>399) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    if (v7<0) or (v7>399) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Global(6)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    if (v11<0) or (v11>399) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.Words[D.Check(Int64(v9)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Global(5)];
    v15 := D.Words[D.Check(D.Frame^+12)];
    if (v15<0) or (v15>399) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v14)+(v15))];
    D.Words[D.Check(Int64(v13)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Global(9)];
    v19 := D.Words[D.Check(D.Frame^+12)];
    if (v19<0) or (v19>399) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v18)+(v19))];
    D.Words[D.Check(Int64(v17)+4)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Global(10)];
    v23 := D.Words[D.Check(D.Frame^+12)];
    if (v23<0) or (v23>399) then D.Trap('range');
    v24 := D.Words[D.Check(Int64(v22)+(v23))];
    D.Words[D.Check(Int64(v21)+5)] := v24;
    begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin PC := 1825; Exit end else begin PC := 1822; Exit end;
  end;
  procedure Routine1_1;
  label B1822, B1825, B1831, B1834, B1840, B1843, B1849, B1852, B1859, B1861, B1869, B1872, B1877, B1886, B1888, B1895, B1898, B1903, B1908, B1910, B1918, B1921, B1926, B1935, B1937, B1944, B1947, B1952;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1822: goto B1822;
      1825: goto B1825;
      1831: goto B1831;
      1834: goto B1834;
      1840: goto B1840;
      1843: goto B1843;
      1849: goto B1849;
      1852: goto B1852;
      1859: goto B1859;
      1861: goto B1861;
      1869: goto B1869;
      1872: goto B1872;
      1877: goto B1877;
      1886: goto B1886;
      1888: goto B1888;
      1895: goto B1895;
      1898: goto B1898;
      1903: goto B1903;
      1908: goto B1908;
      1910: goto B1910;
      1918: goto B1918;
      1921: goto B1921;
      1926: goto B1926;
      1935: goto B1935;
      1937: goto B1937;
      1944: goto B1944;
      1947: goto B1947;
      1952: goto B1952;
    else D.Trap('invalid continuation') end;
  B1822:
    D.Trap('TRAP 72');
    Exit;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1834); goto B1834 end else begin D.Step(1831); goto B1831 end;
  B1831:
    D.Trap('TRAP 72');
    Exit;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1840); goto B1840 end;
  B1840:
    D.Trap('TRAP 72');
    Exit;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1849); goto B1849 end;
  B1849:
    D.Trap('TRAP 72');
    Exit;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1859;
    D.Enter(7,D.Frame^);
    Exit;
  B1859:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1861); goto B1861 end;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1869); goto B1869 end;
  B1869:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 1872;
    D.Enter(12,D.Frame^);
    Exit;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1861); goto B1861 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 1886;
    D.Enter(7,D.Frame^);
    Exit;
  B1886:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1895); goto B1895 end;
  B1895:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 1898;
    D.Enter(12,D.Frame^);
    Exit;
  B1898:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1888); goto B1888 end;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1908;
    D.Enter(7,D.Frame^);
    Exit;
  B1908:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1910); goto B1910 end;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 1921;
    D.Enter(12,D.Frame^);
    Exit;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1910); goto B1910 end;
  B1926:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 1935;
    D.Enter(7,D.Frame^);
    Exit;
  B1935:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1937); goto B1937 end;
  B1937:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1952); goto B1952 end else begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 1947;
    D.Enter(12,D.Frame^);
    Exit;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1937); goto B1937 end;
  B1952:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1953, B1972, B1973, B1979, B1984, B1994, B1999, B2005, B2009, B2014, B2019;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1953: goto B1953;
      1972: goto B1972;
      1973: goto B1973;
      1979: goto B1979;
      1984: goto B1984;
      1994: goto B1994;
      1999: goto B1999;
      2005: goto B2005;
      2009: goto B2009;
      2014: goto B2014;
      2019: goto B2019;
    else D.Trap('invalid continuation') end;
  B1953:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := Ord(v6 >= v11);
    if v12=0 then begin D.Step(1973); goto B1973 end else begin D.Step(1972); goto B1972 end;
  B1972:
    D.ReturnFrame();
    Exit;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1984); goto B1984 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    if v8=0 then begin D.Step(1999); goto B1999 end else begin D.Step(1994); goto B1994 end;
  B1994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1984); goto B1984 end;
  B1999:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2009;
    D.Enter(14,v2);
    Exit;
  B2009:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2014;
    D.IndirectCall();
    Exit;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1999); goto B1999 end;
  B2019:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2020, B2030, B2034, B2038, B2041, B2049, B2055, B2060, B2062, B2066, B2071, B2074, B2082, B2088, B2093, B2095, B2099, B2104;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2020: goto B2020;
      2030: goto B2030;
      2034: goto B2034;
      2038: goto B2038;
      2041: goto B2041;
      2049: goto B2049;
      2055: goto B2055;
      2060: goto B2060;
      2062: goto B2062;
      2066: goto B2066;
      2071: goto B2071;
      2074: goto B2074;
      2082: goto B2082;
      2088: goto B2088;
      2093: goto B2093;
      2095: goto B2095;
      2099: goto B2099;
      2104: goto B2104;
    else D.Trap('invalid continuation') end;
  B2020:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2030;
    D.Enter(7,D.Frame^);
    Exit;
  B2030:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    PC := 2034;
    D.Enter(14,D.Frame^);
    Exit;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 2038;
    D.IndirectCall();
    Exit;
  B2038:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(2071); goto B2071 end else begin D.Step(2049); goto B2049 end;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2060); goto B2060 end else begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2049); goto B2049 end;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2062;
    D.Enter(14,D.Frame^);
    Exit;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    PC := 2066;
    D.IndirectCall();
    Exit;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2041); goto B2041 end;
  B2071:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2074); goto B2074 end;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2082); goto B2082 end;
  B2082:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2093); goto B2093 end else begin D.Step(2088); goto B2088 end;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2082); goto B2082 end;
  B2093:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2095;
    D.Enter(14,D.Frame^);
    Exit;
  B2095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    PC := 2099;
    D.IndirectCall();
    Exit;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2074); goto B2074 end;
  B2104:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2105, B2121, B2129, B2132, B2140, B2145, B2149, B2160, B2163, B2167, B2178, B2190, B2200, B2203, B2211, B2216, B2220, B2231, B2234, B2238, B2249;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2105: goto B2105;
      2121: goto B2121;
      2129: goto B2129;
      2132: goto B2132;
      2140: goto B2140;
      2145: goto B2145;
      2149: goto B2149;
      2160: goto B2160;
      2163: goto B2163;
      2167: goto B2167;
      2178: goto B2178;
      2190: goto B2190;
      2200: goto B2200;
      2203: goto B2203;
      2211: goto B2211;
      2216: goto B2216;
      2220: goto B2220;
      2231: goto B2231;
      2234: goto B2234;
      2238: goto B2238;
      2249: goto B2249;
    else D.Trap('invalid continuation') end;
  B2105:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(2145); goto B2145 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(2145); goto B2145 end else begin D.Step(2129); goto B2129 end;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2132); goto B2132 end;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(2145); goto B2145 end else begin D.Step(2140); goto B2140 end;
  B2140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2132); goto B2132 end;
  B2145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 2149;
    D.IndirectCall();
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(2145); goto B2145 end else begin D.Step(2160); goto B2160 end;
  B2160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2163); goto B2163 end;
  B2163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 2167;
    D.IndirectCall();
    Exit;
  B2167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(2163); goto B2163 end else begin D.Step(2178); goto B2178 end;
  B2178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2190); goto B2190 end;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v4 = v7);
    if v8=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2200); goto B2200 end;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2203); goto B2203 end;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v2 > v5);
    if v6=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2211); goto B2211 end;
  B2211:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2203); goto B2203 end;
  B2216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 2220;
    D.IndirectCall();
    Exit;
  B2220:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2234); goto B2234 end;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 2238;
    D.IndirectCall();
    Exit;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(2234); goto B2234 end else begin D.Step(2249); goto B2249 end;
  B2249:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2250;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50: LongInt;
  begin
    case PC of
      2250: goto B2250;
    else D.Trap('invalid continuation') end;
  B2250:
    D.SaveValues();
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>10) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    if (v7<0) or (v7>10) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    v11 := D.Words[D.Global(13)];
    v12 := D.Words[D.Check(D.Frame^-2)];
    if (v12<0) or (v12>10) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Global(13)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    if (v16<0) or (v16>10) then D.Trap('range');
    v17 := LongInt(Cardinal(v16) shl (3 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(Int64(v14)+2)] := v18;
    v19 := D.Words[D.Global(13)];
    v20 := D.Words[D.Check(D.Frame^-2)];
    if (v20<0) or (v20>10) then D.Trap('range');
    v21 := LongInt(Cardinal(v20) shl (3 and 31));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Global(13)];
    v24 := D.Words[D.Check(D.Frame^+5)];
    if (v24<0) or (v24>10) then D.Trap('range');
    v25 := LongInt(Cardinal(v24) shl (3 and 31));
    v26 := LongInt(Int64(v23) + (v25));
    D.Words[D.Check(Int64(v22)+3)] := v26;
    v27 := D.Words[D.Global(13)];
    v28 := D.Words[D.Check(D.Frame^-2)];
    if (v28<0) or (v28>10) then D.Trap('range');
    v29 := LongInt(Cardinal(v28) shl (3 and 31));
    v30 := LongInt(Int64(v27) + (v29));
    v31 := D.Words[D.Global(13)];
    v32 := D.Words[D.Check(D.Frame^+6)];
    if (v32<0) or (v32>10) then D.Trap('range');
    v33 := LongInt(Cardinal(v32) shl (3 and 31));
    v34 := LongInt(Int64(v31) + (v33));
    D.Words[D.Check(Int64(v30)+1)] := v34;
    v35 := D.Words[D.Global(13)];
    v36 := D.Words[D.Check(D.Frame^-2)];
    if (v36<0) or (v36>10) then D.Trap('range');
    v37 := LongInt(Cardinal(v36) shl (3 and 31));
    v38 := LongInt(Int64(v35) + (v37));
    v39 := D.Words[D.Global(13)];
    v40 := D.Words[D.Check(D.Frame^+4)];
    if (v40<0) or (v40>10) then D.Trap('range');
    v41 := LongInt(Cardinal(v40) shl (3 and 31));
    v42 := LongInt(Int64(v39) + (v41));
    D.Words[D.Check(Int64(v38)+0)] := v42;
    v43 := D.Words[D.Global(13)];
    v44 := D.Words[D.Check(D.Frame^-2)];
    if (v44<0) or (v44>10) then D.Trap('range');
    v45 := LongInt(Cardinal(v44) shl (3 and 31));
    v46 := LongInt(Int64(v43) + (v45));
    D.Words[D.Check(Int64(v46)+6)] := 0;
    v47 := D.Words[D.Global(13)];
    v48 := D.Words[D.Check(D.Frame^-2)];
    if (v48<0) or (v48>10) then D.Trap('range');
    v49 := LongInt(Cardinal(v48) shl (3 and 31));
    v50 := LongInt(Int64(v47) + (v49));
    D.Words[D.Check(Int64(v50)+7)] := -65536;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2361, B2386, B2408, B2429, B2451, B2472, B2492, B2513, B2533, B2552, B2575, B2598;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2361: goto B2361;
      2386: goto B2386;
      2408: goto B2408;
      2429: goto B2429;
      2451: goto B2451;
      2472: goto B2472;
      2492: goto B2492;
      2513: goto B2513;
      2533: goto B2533;
      2552: goto B2552;
      2575: goto B2575;
      2598: goto B2598;
    else D.Trap('invalid continuation') end;
  B2361:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(Int64(v1)+1)] := -65536;
    D.ResultWord(-65536);
    D.ResultWord(9);
    D.ResultWord(10);
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 2386;
    D.Enter(15,D.Frame^);
    Exit;
  B2386:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := -(65535);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ResultWord(-65536);
    D.ResultWord(0);
    D.ResultWord(10);
    D.ResultWord(2);
    D.ResultWord(4);
    PC := 2408;
    D.Enter(15,D.Frame^);
    Exit;
  B2408:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(Int64(v1)+1)] := 65535;
    D.ResultWord(-65536);
    D.ResultWord(1);
    D.ResultWord(10);
    D.ResultWord(9);
    D.ResultWord(5);
    PC := 2429;
    D.Enter(15,D.Frame^);
    Exit;
  B2429:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.Words[D.Check(Int64(v1)+1)] := -65536;
    v2 := -(65535);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(0);
    D.ResultWord(4);
    D.ResultWord(6);
    PC := 2451;
    D.Enter(15,D.Frame^);
    Exit;
  B2451:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := -(65535);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := -(65535);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(1);
    D.ResultWord(5);
    D.ResultWord(7);
    PC := 2472;
    D.Enter(15,D.Frame^);
    Exit;
  B2472:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 5;
    D.Words[D.Check(Int64(v1)+1)] := 65535;
    v2 := -(65535);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2);
    D.ResultWord(9);
    D.ResultWord(8);
    PC := 2492;
    D.Enter(15,D.Frame^);
    Exit;
  B2492:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.Words[D.Check(Int64(v1)+1)] := -65536;
    D.ResultWord(65535);
    D.ResultWord(9);
    D.ResultWord(3);
    D.ResultWord(7);
    D.ResultWord(10);
    PC := 2513;
    D.Enter(15,D.Frame^);
    Exit;
  B2513:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := -(65535);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ResultWord(65535);
    D.ResultWord(6);
    D.ResultWord(4);
    D.ResultWord(8);
    D.ResultWord(10);
    PC := 2533;
    D.Enter(15,D.Frame^);
    Exit;
  B2533:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.Words[D.Check(Int64(v1)+1)] := 65535;
    D.ResultWord(65535);
    D.ResultWord(7);
    D.ResultWord(5);
    D.ResultWord(9);
    D.ResultWord(10);
    PC := 2552;
    D.Enter(15,D.Frame^);
    Exit;
  B2552:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 9;
    D.Words[D.Check(Int64(v1)+1)] := 65536;
    D.ResultWord(-65536);
    D.ResultWord(2);
    D.ResultWord(10);
    D.ResultWord(6);
    D.ResultWord(10);
    PC := 2575;
    D.Enter(15,D.Frame^);
    Exit;
  B2575:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 10;
    D.Words[D.Check(Int64(v1)+1)] := -65536;
    D.ResultWord(65536);
    D.ResultWord(10);
    D.ResultWord(6);
    D.ResultWord(10);
    D.ResultWord(9);
    PC := 2598;
    D.Enter(15,D.Frame^);
    Exit;
  B2598:
    D.Release(2);
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+39)] := 0;
    v2 := D.Words[D.Global(13)];
    v3 := D.Check(Int64(v2)+32);
    D.Words[D.Global(2)] := v3;
    D.Words[D.Global(3)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..76: Routine5;
    84..84: Routine6;
    91..171: Routine4;
    172..222: Routine7;
    223..327: Routine8;
    328..436: Routine9;
    439..543: Routine10;
    544..652: Routine11;
    655..941: Routine12;
    942..942: Routine13;
    955..1816: Routine1;
    1822..1952: Routine1_1;
    1953..2019: Routine14;
    2020..2104: Routine2;
    2105..2249: Routine3;
    2250..2250: Routine15;
    2361..2598: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

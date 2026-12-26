unit ExAot549_Chain;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/Chain.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init549(var Image: TCodeModule);
procedure Run549(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init549(var Image: TCodeModule);
  const DataBytes: array[0..839] of Byte = (
    67,104,97,105,110,0,0,0,32,32,42,42,42,42,42,32,76,105,110,101,32,37,51,100,32,37,50,100,46,32,37,115,
    92,110,0,0,37,115,92,110,0,0,0,0,69,114,114,111,114,32,114,101,97,100,105,110,103,32,99,111,109,109,97,110,
    100,32,102,105,108,101,46,0,37,52,100,92,114,0,0,0,78,101,115,116,105,110,103,32,109,97,99,114,111,46,0,0,
    78,101,115,116,105,110,103,32,109,97,99,114,111,46,0,0,85,110,107,110,111,119,110,32,99,104,97,114,46,0,0,0,
    76,2,0,0,132,2,0,0,70,2,0,0,9,3,0,0,9,3,0,0,9,3,0,0,9,3,0,0,9,3,0,0,
    9,3,0,0,9,3,0,0,70,2,0,0,70,2,0,0,9,3,0,0,9,3,0,0,9,3,0,0,9,3,0,0,
    9,3,0,0,9,3,0,0,9,3,0,0,9,3,0,0,9,3,0,0,9,3,0,0,9,3,0,0,9,3,0,0,
    70,2,0,0,70,2,0,0,9,3,0,0,70,2,0,0,68,97,110,103,101,58,32,105,108,108,101,103,97,108,32,100,
    97,116,97,32,105,110,32,109,111,100,101,108,46,0,0,0,32,42,42,42,32,32,67,114,101,97,116,101,100,32,110,101,
    119,32,115,105,103,110,97,108,58,32,0,0,67,104,105,112,32,116,121,112,101,32,0,0,32,110,111,116,32,102,111,117,
    110,100,32,105,110,32,109,111,100,101,108,44,32,101,110,116,101,114,32,102,105,108,101,32,110,97,109,101,58,32,0,0,
    69,110,116,101,114,32,102,105,108,101,32,110,97,109,101,58,32,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,
    32,42,42,42,32,32,67,114,101,97,116,101,100,32,110,101,119,32,99,104,105,112,58,32,0,0,0,0,67,104,105,112,
    32,110,97,109,101,32,32,32,32,32,32,32,80,105,110,32,32,83,105,103,110,97,108,32,110,97,109,101,0,0,0,0,
    37,45,49,53,115,32,37,51,100,32,32,37,115,92,110,0,73,108,108,101,103,97,108,32,99,104,105,112,32,110,97,109,
    101,46,0,0,73,108,108,101,103,97,108,32,99,104,105,112,32,116,121,112,101,46,0,0,73,108,108,101,103,97,108,32,
    99,111,45,111,100,105,110,97,116,101,115,46,0,0,0,0,73,108,108,101,103,97,108,32,99,111,45,111,100,105,110,97,
    116,101,115,46,0,0,0,0,73,108,108,101,103,97,108,32,114,111,116,97,116,105,111,110,46,0,0,0,73,108,108,101,
    103,97,108,32,118,97,108,117,101,46,0,0,77,117,115,116,32,98,101,32,112,105,110,32,110,117,109,98,101,114,46,0,
    77,117,115,116,32,98,101,32,45,32,46,0,77,117,115,116,32,98,101,32,115,105,103,110,97,108,32,110,97,109,101,46,
    0,0,0,0,73,108,108,101,103,97,108,32,112,105,110,32,110,111,46,0,133,7,0,0,148,7,0,0,148,7,0,0,
    126,7,0,0,140,7,0,0,73,108,108,101,103,97,108,32,99,111,45,111,100,105,110,97,116,101,115,46,0,0,0,0,
    73,108,108,101,103,97,108,32,99,111,45,111,100,105,110,97,116,101,115,46,0,0,0,0,136,8,0,0,149,7,0,0,
    64,0,0,0,118,0,0,0,221,0,0,0,250,0,0,0,38,2,0,0,234,1,0,0,133,3,0,0,170,3,0,0,
    247,3,0,0,121,4,0,0,190,4,0,0,91,5,0,0,222,5,0,0,107,7,0,0,22,0,0,0,4,0,0,0,
    20,0,0,0,4,0,0,0,11,0,0,0,210,0,0,0,10,0,0,0,251,0,0,0,5,0,0,0,64,0,0,0,
    2,0,0,0,88,1,0,0);

  begin with Image do begin
    Name := 'Chain'; Path := Name+'.pas';
    Pool := 182; Procs := 16; Code := Procs;
    Multi := 6; Extra := 877;
    Globals := 46; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 845;
    Imports[1].Target := 32;
    Imports[2].Target := 558;
    Imports[3].Target := 852;
    Imports[4].Target := 851;
    Imports[5].Target := 850;
    Imports[6].Target := 849;
    Imports[7].Target := 55;
    Imports[8].Target := 556;
  end end;

procedure Run549(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B64, B77, B93, B103, B110, B114, B117;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      64: goto B64;
      77: goto B77;
      93: goto B93;
      103: goto B103;
      110: goto B110;
      114: goto B114;
      117: goto B117;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(3);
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
    v7 := D.Words[D.Global(3)];
    v8 := Ord(v7 <= 7);
    if v8=0 then begin D.Step(117); goto B117 end else begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 93;
    D.Invoke(D.Target(6),2);
    Exit;
  B93:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+23);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 103;
    D.Invoke(D.Target(6),3);
    Exit;
  B103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Global(7)];
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+1)] := v1;
    D.Words[D.Global(4)] := 1;
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(117); goto B117 end;
  B117:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B118, B131, B134, B163, B171, B174, B184, B209, B220;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      118: goto B118;
      131: goto B131;
      134: goto B134;
      163: goto B163;
      171: goto B171;
      174: goto B174;
      184: goto B184;
      209: goto B209;
      220: goto B220;
    else D.Trap('invalid continuation') end;
  B118:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(220); goto B220 end else begin D.Step(131); goto B131 end;
  B131:
    PC := 134;
    D.Invoke(D.Target(3),14);
    Exit;
  B134:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+2;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Check(Int64(v10)+23);
    D.Store(v11);
    D.ResultWord(v4);
    D.ResultWord(26);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 163;
    D.Invoke(D.Target(3),12);
    Exit;
  B163:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(174); goto B174 end else begin D.Step(171); goto B171 end;
  B171:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v4);
    PC := 184;
    D.Invoke(D.Target(6),8);
    Exit;
  B184:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(36);
    v5 := D.Pool()+9;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (3));
    D.Store(v8);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 209;
    D.Invoke(D.Target(3),12);
    Exit;
  B209:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(131); goto B131 end else begin D.Step(220); goto B220 end;
  B220:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B221, B227, B229, B242, B246, B249;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      221: goto B221;
      227: goto B227;
      229: goto B229;
      242: goto B242;
      246: goto B246;
      249: goto B249;
    else D.Trap('invalid continuation') end;
  B221:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(229); goto B229 end else begin D.Step(227); goto B227 end;
  B227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B229:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(27);
    PC := 242;
    D.Invoke(D.Target(6),3);
    Exit;
  B242:
    D.ResultWord(4);
    PC := 246;
    D.Invoke(D.Target(4),4);
    Exit;
  B246:
    D.Trap('TRAP 70');
    Exit;
  B249:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B250, B259, B262, B280, B292, B304, B321, B330, B332, B336, B341, B344, B353, B365, B367, B373, B397, B401, B418, B423, B430, B431, B440, B447, B453, B462, B470, B471, B474, B478;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      250: goto B250;
      259: goto B259;
      262: goto B262;
      280: goto B280;
      292: goto B292;
      304: goto B304;
      321: goto B321;
      330: goto B330;
      332: goto B332;
      336: goto B336;
      341: goto B341;
      344: goto B344;
      353: goto B353;
      365: goto B365;
      367: goto B367;
      373: goto B373;
      397: goto B397;
      401: goto B401;
      418: goto B418;
      423: goto B423;
      430: goto B430;
      431: goto B431;
      440: goto B440;
      447: goto B447;
      453: goto B453;
      462: goto B462;
      470: goto B470;
      471: goto B471;
      474: goto B474;
      478: goto B478;
    else D.Trap('invalid continuation') end;
  B250:
    D.Reserve(2);
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(367); goto B367 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(332); goto B332 end else begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(330); goto B330 end else begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(321); goto B321 end else begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(321); goto B321 end else begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Global(5)];
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 321;
    D.Invoke(D.Target(6),3);
    Exit;
  B321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(280); goto B280 end else begin D.Step(330); goto B330 end;
  B330:
    D.Words[D.Global(4)] := 0;
    begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(341); goto B341 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(344); goto B344 end;
  B341:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(344); goto B344 end;
  B344:
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := v2 and (15);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(367); goto B367 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Pool()+18;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 365;
    D.Invoke(D.Target(3),12);
    Exit;
  B365:
    D.Release(1);
    begin D.Step(367); goto B367 end;
  B367:
    D.Words[D.Global(18)] := 0;
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(397); goto B397 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Global(13)];
    if (v4<0) or (v4>80) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Global(18)] := v5;
    v6 := D.Global(13);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(18)];
    v8 := Ord(v7 <> 0);
    D.Words[D.Global(15)] := v8;
    begin D.Step(474); goto B474 end;
  B397:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(462); goto B462 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(18)] := v3;
    v4 := D.Global(14);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(18)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(423); goto B423 end else begin D.Step(418); goto B418 end;
  B418:
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(7)] := 0;
    begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(474); goto B474 end else begin D.Step(430); goto B430 end;
  B430:
    PC := 431;
    D.Enter(5,D.Frame^);
    Exit;
  B431:
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(453); goto B453 end else begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(453); goto B453 end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Global(12)] := v2;
    begin D.Step(453); goto B453 end;
  B453:
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 1;
    begin D.Step(474); goto B474 end;
  B462:
    v1 := D.Words[D.Global(17)];
    v2 := D.Global(18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 470;
    D.Invoke(D.Target(3),6);
    Exit;
  B470:
    PC := 471;
    D.Enter(4,D.Frame^);
    Exit;
  B471:
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(367); goto B367 end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B490, B497, B501, B503, B509, B513, B515, B521, B525, B527, B533, B539, B545, B549;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      490: goto B490;
      497: goto B497;
      501: goto B501;
      503: goto B503;
      509: goto B509;
      513: goto B513;
      515: goto B515;
      521: goto B521;
      525: goto B525;
      527: goto B527;
      533: goto B533;
      539: goto B539;
      545: goto B545;
      549: goto B549;
    else D.Trap('invalid continuation') end;
  B490:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 65);
    if v3=0 then begin D.ResultWord(0); begin D.Step(501); goto B501 end end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(549); goto B549 end end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(513); goto B513 end end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(549); goto B549 end end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 192);
    if v2=0 then begin D.ResultWord(0); begin D.Step(525); goto B525 end end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(549); goto B549 end end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 46);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(549); goto B549 end end else begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 42);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(549); goto B549 end end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(549); goto B549 end end else begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 94);
    D.ResultWord(v2);
    begin D.Step(549); goto B549 end;
  B549:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B550, B556, B563, B564, B566, B579, B582, B587, B588, B592, B597, B600, B607, B620, B622, B642, B644, B648, B653, B657, B664, B665, B667, B674, B679, B686, B693, B711, B713, B726, B733, B734, B736, B747, B768, B774, B776, B777, B780, B782, B787, B792, B803, B804, B807, B809, B816, B821, B824, B832, B839, B846, B852, B865, B872, B877, B880, B881, B888, B889, B892, B897, B898;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      550: goto B550;
      556: goto B556;
      563: goto B563;
      564: goto B564;
      566: goto B566;
      579: goto B579;
      582: goto B582;
      587: goto B587;
      588: goto B588;
      592: goto B592;
      597: goto B597;
      600: goto B600;
      607: goto B607;
      620: goto B620;
      622: goto B622;
      642: goto B642;
      644: goto B644;
      648: goto B648;
      653: goto B653;
      657: goto B657;
      664: goto B664;
      665: goto B665;
      667: goto B667;
      674: goto B674;
      679: goto B679;
      686: goto B686;
      693: goto B693;
      711: goto B711;
      713: goto B713;
      726: goto B726;
      733: goto B733;
      734: goto B734;
      736: goto B736;
      747: goto B747;
      768: goto B768;
      774: goto B774;
      776: goto B776;
      777: goto B777;
      780: goto B780;
      782: goto B782;
      787: goto B787;
      792: goto B792;
      803: goto B803;
      804: goto B804;
      807: goto B807;
      809: goto B809;
      816: goto B816;
      821: goto B821;
      824: goto B824;
      832: goto B832;
      839: goto B839;
      846: goto B846;
      852: goto B852;
      865: goto B865;
      872: goto B872;
      877: goto B877;
      880: goto B880;
      881: goto B881;
      888: goto B888;
      889: goto B889;
      892: goto B892;
      897: goto B897;
      898: goto B898;
    else D.Trap('invalid continuation') end;
  B550:
    D.Reserve(4);
    v1 := D.Pool()+32;
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(566); goto B566 end else begin D.Step(563); goto B563 end;
  B563:
    PC := 564;
    D.Enter(5,D.Frame^);
    Exit;
  B564:
    begin D.Step(556); goto B556 end;
  B566:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := LongInt(Int64(v2) - (34));
    v4 := Ord((v3>=0) and (v3<=27));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(776); goto B776 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B582:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Global(19)] := v1;
    PC := 587;
    D.Enter(5,D.Frame^);
    Exit;
  B587:
    D.ReturnFrame();
    Exit;
  B588:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(597); goto B597 end else begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Pool()+20;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 597;
    D.Enter(2,D.Frame^);
    Exit;
  B597:
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 600;
    D.Enter(5,D.Frame^);
    Exit;
  B600:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 34);
    if v2=0 then begin D.Step(622); goto B622 end else begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    PC := 620;
    D.Enter(5,D.Frame^);
    Exit;
  B620:
    begin D.Step(600); goto B600 end;
  B622:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(0);
    PC := 642;
    D.Enter(5,D.Frame^);
    Exit;
  B642:
    begin D.Step(556); goto B556 end;
  B644:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(653); goto B653 end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 653;
    D.Enter(2,D.Frame^);
    Exit;
  B653:
    v1 := -(1);
    D.Words[D.Global(12)] := v1;
    PC := 657;
    D.Enter(5,D.Frame^);
    Exit;
  B657:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(667); goto B667 end else begin D.Step(664); goto B664 end;
  B664:
    PC := 665;
    D.Enter(5,D.Frame^);
    Exit;
  B665:
    begin D.Step(657); goto B657 end;
  B667:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(736); goto B736 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(713); goto B713 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(713); goto B713 end else begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>80) then D.Trap('range');
    v5 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    PC := 711;
    D.Enter(5,D.Frame^);
    Exit;
  B711:
    begin D.Step(679); goto B679 end;
  B713:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>80) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    begin D.Step(726); goto B726 end;
  B726:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(667); goto B667 end else begin D.Step(733); goto B733 end;
  B733:
    PC := 734;
    D.Enter(5,D.Frame^);
    Exit;
  B734:
    begin D.Step(726); goto B726 end;
  B736:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 9;
    v3 := Ord(v2 <= 9);
    if v3=0 then begin D.Step(768); goto B768 end else begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Global(12)];
    if (v3<0) or (v3>9) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*21);
    D.Bytes[D.ByteIndex(v4,0)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(747); goto B747 end else begin D.Step(768); goto B768 end;
  B768:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 1;
    PC := 774;
    D.Enter(5,D.Frame^);
    Exit;
  B774:
    begin D.Step(556); goto B556 end;
  B776:
    v1 := D.Argument();
    begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 780;
    D.Enter(7,D.Frame^);
    Exit;
  B780:
    v1 := D.Argument();
    if v1=0 then begin D.Step(832); goto B832 end else begin D.Step(782); goto B782 end;
  B782:
    D.Words[D.Global(19)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(803); goto B803 end else begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(803); goto B803 end;
  B803:
    PC := 804;
    D.Enter(5,D.Frame^);
    Exit;
  B804:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 807;
    D.Enter(7,D.Frame^);
    Exit;
  B807:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(821); goto B821 end end else begin D.Step(809); goto B809 end;
  B809:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(821); goto B821 end end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(787); goto B787 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B832:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(881); goto B881 end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(881); goto B881 end else begin D.Step(846); goto B846 end;
  B846:
    D.Words[D.Global(19)] := 2;
    D.Words[D.Global(21)] := 0;
    begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(18)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Global(21)] := v5;
    PC := 865;
    D.Enter(5,D.Frame^);
    Exit;
  B865:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(877); goto B877 end end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(852); goto B852 end else begin D.Step(880); goto B880 end;
  B880:
    D.ReturnFrame();
    Exit;
  B881:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(892); goto B892 end else begin D.Step(888); goto B888 end;
  B888:
    PC := 889;
    D.Enter(5,D.Frame^);
    Exit;
  B889:
    begin D.Step(556); goto B556 end;
  B892:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 897;
    D.Enter(2,D.Frame^);
    Exit;
  B897:
    PC := 898;
    D.Enter(5,D.Frame^);
    Exit;
  B898:
    begin D.Step(556); goto B556 end;
  end;
  procedure Routine8;
  label B901, B911, B917, B930, B934, B937;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      901: goto B901;
      911: goto B911;
      917: goto B917;
      930: goto B930;
      934: goto B934;
      937: goto B937;
    else D.Trap('invalid continuation') end;
  B901:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Global(22)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(937); goto B937 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(934); goto B934 end else begin D.Step(917); goto B917 end;
  B917:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(29);
    PC := 930;
    D.Invoke(D.Target(6),3);
    Exit;
  B930:
    D.ResultWord(6);
    PC := 934;
    D.Invoke(D.Target(4),4);
    Exit;
  B934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(23)] := v1;
    begin D.Step(937); goto B937 end;
  B937:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B938, B959, B965, B968, B972, B987, B996, B1004, B1009;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      938: goto B938;
      959: goto B959;
      965: goto B965;
      968: goto B968;
      972: goto B972;
      987: goto B987;
      996: goto B996;
      1004: goto B1004;
      1009: goto B1009;
    else D.Trap('invalid continuation') end;
  B938:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Global(22)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v5,v6,4);
    D.Words[D.Global(23)] := 2147483520;
    v7 := D.Global(26);
    v8 := D.Token(0,8);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 959;
    D.Invoke(D.Target(1),9);
    Exit;
  B959:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B968:
    D.ResultWord(0);
    PC := 972;
    D.Invoke(D.Target(1),14);
    Exit;
  B972:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Global(26);
    v5 := D.Words[D.Global(23)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 987;
    D.Invoke(D.Target(1),7);
    Exit;
  B987:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 996;
    D.Invoke(D.Target(1),7);
    Exit;
  B996:
    v1 := D.Pool()+68;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 1004;
    D.Invoke(D.Target(3),15);
    Exit;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1009;
    D.Invoke(D.Target(3),16);
    Exit;
  B1009:
    D.Words[D.Global(31)] := 0;
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1015, B1041, B1047, B1050, B1057, B1062, B1072, B1075, B1079, B1083, B1088, B1092, B1100, B1110, B1113, B1115, B1120, B1126, B1133, B1142;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1015: goto B1015;
      1041: goto B1041;
      1047: goto B1047;
      1050: goto B1050;
      1057: goto B1057;
      1062: goto B1062;
      1072: goto B1072;
      1075: goto B1075;
      1079: goto B1079;
      1083: goto B1083;
      1088: goto B1088;
      1092: goto B1092;
      1100: goto B1100;
      1110: goto B1110;
      1113: goto B1113;
      1115: goto B1115;
      1120: goto B1120;
      1126: goto B1126;
      1133: goto B1133;
      1142: goto B1142;
    else D.Trap('invalid continuation') end;
  B1015:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v6,v7,4);
    D.Words[D.Global(23)] := 2147483520;
    v8 := D.Global(28);
    v9 := D.Token(0,8);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1041;
    D.Invoke(D.Target(1),9);
    Exit;
  B1041:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1050:
    v1 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1057;
    D.Invoke(D.Target(3),15);
    Exit;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1062;
    D.Invoke(D.Target(3),15);
    Exit;
  B1062:
    v1 := D.Pool()+78;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1072;
    D.Invoke(D.Target(3),35);
    Exit;
  B1072:
    PC := 1075;
    D.Invoke(D.Target(3),14);
    Exit;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1079;
    D.Invoke(D.Target(4),1);
    Exit;
  B1079:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1115); goto B1115 end else begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1092;
    D.Invoke(D.Target(4),4);
    Exit;
  B1092:
    v1 := D.ExternalWord(D.Target(4),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 1100;
    D.Invoke(D.Target(3),16);
    Exit;
  B1100:
    v1 := D.Pool()+88;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1110;
    D.Invoke(D.Target(3),35);
    Exit;
  B1110:
    PC := 1113;
    D.Invoke(D.Target(3),14);
    Exit;
  B1113:
    begin D.Step(1075); goto B1075 end;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1120;
    D.Invoke(D.Target(7),3);
    Exit;
  B1120:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1126;
    D.Invoke(D.Target(4),2);
    Exit;
  B1126:
    v1 := D.Global(28);
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1133;
    D.Invoke(D.Target(1),7);
    Exit;
  B1133:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1142;
    D.Invoke(D.Target(1),7);
    Exit;
  B1142:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1145, B1161, B1167, B1171, B1190, B1198, B1202, B1213;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1145: goto B1145;
      1161: goto B1161;
      1167: goto B1167;
      1171: goto B1171;
      1190: goto B1190;
      1198: goto B1198;
      1202: goto B1202;
      1213: goto B1213;
    else D.Trap('invalid continuation') end;
  B1145:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(35)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1161;
    D.Invoke(D.Target(1),11);
    Exit;
  B1161:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1167); goto B1167 end;
  B1167:
    D.ResultWord(1);
    PC := 1171;
    D.Invoke(D.Target(1),14);
    Exit;
  B1171:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(35)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Global(35)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1190;
    D.Invoke(D.Target(1),10);
    Exit;
  B1190:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1198;
    D.Invoke(D.Target(1),7);
    Exit;
  B1198:
    v1 := D.Pool()+93;
    D.ResultWord(v1);
    PC := 1202;
    D.Enter(9,D.Frame^);
    Exit;
  B1202:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1213;
    D.Invoke(D.Target(1),7);
    Exit;
  B1213:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1214, B1246, B1254, B1260, B1267, B1269, B1271, B1276, B1278, B1281, B1283, B1288, B1293, B1296, B1298, B1302, B1321, B1330, B1343, B1352, B1360, B1365;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1214: goto B1214;
      1246: goto B1246;
      1254: goto B1254;
      1260: goto B1260;
      1267: goto B1267;
      1269: goto B1269;
      1271: goto B1271;
      1276: goto B1276;
      1278: goto B1278;
      1281: goto B1281;
      1283: goto B1283;
      1288: goto B1288;
      1293: goto B1293;
      1296: goto B1296;
      1298: goto B1298;
      1302: goto B1302;
      1321: goto B1321;
      1330: goto B1330;
      1343: goto B1343;
      1352: goto B1352;
      1360: goto B1360;
      1365: goto B1365;
    else D.Trap('invalid continuation') end;
  B1214:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 3+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v9 := D.Words[D.Global(22)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v9,v10,4);
    D.Words[D.Global(23)] := 2147483520;
    v11 := D.Global(24);
    v12 := D.Token(0,8);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1246;
    D.Invoke(D.Target(1),9);
    Exit;
  B1246:
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1271); goto B1271 end else begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1267); goto B1267 end end else begin D.Step(1260); goto B1260 end;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    D.ResultWord(v7);
    begin D.Step(1267); goto B1267 end;
  B1267:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1271); goto B1271 end else begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1276); goto B1276 end;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1278;
    D.Enter(10,D.Frame^);
    Exit;
  B1278:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1283); goto B1283 end;
  B1281:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1288); goto B1288 end;
  B1288:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1298:
    D.ResultWord(3);
    PC := 1302;
    D.Invoke(D.Target(1),14);
    Exit;
  B1302:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(23)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Global(24);
    v7 := D.Words[D.Global(23)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1321;
    D.Invoke(D.Target(1),7);
    Exit;
  B1321:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1330;
    D.Invoke(D.Target(1),7);
    Exit;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(34)] := v1;
    v2 := D.Words[D.Global(23)];
    D.Words[D.Global(35)] := v2;
    v3 := D.Words[D.Global(34)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1343); goto B1343 end;
  B1343:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Token(0,11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1352;
    D.Invoke(D.Target(1),9);
    Exit;
  B1352:
    v1 := D.Pool()+96;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 1360;
    D.Invoke(D.Target(3),15);
    Exit;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1365;
    D.Invoke(D.Target(3),16);
    Exit;
  B1365:
    D.Words[D.Global(31)] := 0;
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1371, B1385, B1386, B1393, B1399, B1403, B1418, B1426, B1434, B1439, B1440, B1447, B1454, B1462, B1465, B1473, B1476, B1499;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1371: goto B1371;
      1385: goto B1385;
      1386: goto B1386;
      1393: goto B1393;
      1399: goto B1399;
      1403: goto B1403;
      1418: goto B1418;
      1426: goto B1426;
      1434: goto B1434;
      1439: goto B1439;
      1440: goto B1440;
      1447: goto B1447;
      1454: goto B1454;
      1462: goto B1462;
      1465: goto B1465;
      1473: goto B1473;
      1476: goto B1476;
      1499: goto B1499;
    else D.Trap('invalid continuation') end;
  B1371:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1386); goto B1386 end else begin D.Step(1385); goto B1385 end;
  B1385:
    D.ReturnFrame();
    Exit;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1393;
    D.Invoke(D.Target(1),11);
    Exit;
  B1393:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1399); goto B1399 end;
  B1399:
    D.ResultWord(1);
    PC := 1403;
    D.Invoke(D.Target(1),14);
    Exit;
  B1403:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1418;
    D.Invoke(D.Target(1),10);
    Exit;
  B1418:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1426;
    D.Invoke(D.Target(1),7);
    Exit;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1439); goto B1439 end;
  B1439:
    D.ReturnFrame();
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1447;
    D.Invoke(D.Target(1),8);
    Exit;
  B1447:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1454;
    D.Invoke(D.Target(1),7);
    Exit;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1476); goto B1476 end else begin D.Step(1462); goto B1462 end;
  B1462:
    PC := 1465;
    D.Invoke(D.Target(3),14);
    Exit;
  B1465:
    v1 := D.Pool()+103;
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 1473;
    D.Invoke(D.Target(3),16);
    Exit;
  B1473:
    D.Words[D.Global(31)] := 1;
    begin D.Step(1476); goto B1476 end;
  B1476:
    v1 := D.Pool()+112;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (1));
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (11));
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1499;
    D.Invoke(D.Target(3),12);
    Exit;
  B1499:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1502, B1523, B1529, B1530, B1531, B1537, B1555, B1562, B1569, B1574, B1576, B1583, B1584, B1590, B1596, B1598, B1603, B1604, B1606, B1613, B1614, B1620, B1626, B1628, B1639, B1640, B1646, B1652, B1654, B1665, B1666, B1672, B1678, B1680, B1683, B1684, B1686, B1693, B1694, B1700, B1705, B1707, B1710, B1711, B1713, B1717, B1720, B1726, B1737, B1739, B1747, B1752, B1763, B1765, B1773, B1778, B1781, B1786, B1789, B1796, B1803, B1804, B1810, B1816, B1820, B1823, B1824, B1831, B1836, B1842, B1843, B1845, B1846, B1852, B1858, B1864, B1869, B1870, B1874, B1876, B1882, B1887, B1889, B1895, B1897, B1898;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1502: goto B1502;
      1523: goto B1523;
      1529: goto B1529;
      1530: goto B1530;
      1531: goto B1531;
      1537: goto B1537;
      1555: goto B1555;
      1562: goto B1562;
      1569: goto B1569;
      1574: goto B1574;
      1576: goto B1576;
      1583: goto B1583;
      1584: goto B1584;
      1590: goto B1590;
      1596: goto B1596;
      1598: goto B1598;
      1603: goto B1603;
      1604: goto B1604;
      1606: goto B1606;
      1613: goto B1613;
      1614: goto B1614;
      1620: goto B1620;
      1626: goto B1626;
      1628: goto B1628;
      1639: goto B1639;
      1640: goto B1640;
      1646: goto B1646;
      1652: goto B1652;
      1654: goto B1654;
      1665: goto B1665;
      1666: goto B1666;
      1672: goto B1672;
      1678: goto B1678;
      1680: goto B1680;
      1683: goto B1683;
      1684: goto B1684;
      1686: goto B1686;
      1693: goto B1693;
      1694: goto B1694;
      1700: goto B1700;
      1705: goto B1705;
      1707: goto B1707;
      1710: goto B1710;
      1711: goto B1711;
      1713: goto B1713;
      1717: goto B1717;
      1720: goto B1720;
      1726: goto B1726;
      1737: goto B1737;
      1739: goto B1739;
      1747: goto B1747;
      1752: goto B1752;
      1763: goto B1763;
      1765: goto B1765;
      1773: goto B1773;
      1778: goto B1778;
      1781: goto B1781;
      1786: goto B1786;
      1789: goto B1789;
      1796: goto B1796;
      1803: goto B1803;
      1804: goto B1804;
      1810: goto B1810;
      1816: goto B1816;
      1820: goto B1820;
      1823: goto B1823;
      1824: goto B1824;
      1831: goto B1831;
      1836: goto B1836;
      1842: goto B1842;
      1843: goto B1843;
      1845: goto B1845;
      1846: goto B1846;
      1852: goto B1852;
      1858: goto B1858;
      1864: goto B1864;
      1869: goto B1869;
      1870: goto B1870;
      1874: goto B1874;
      1876: goto B1876;
      1882: goto B1882;
      1887: goto B1887;
      1889: goto B1889;
      1895: goto B1895;
      1897: goto B1897;
      1898: goto B1898;
    else D.Trap('invalid continuation') end;
  B1502:
    D.Reserve(10);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Global(19)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(1531); goto B1531 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Pool()+116;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1529;
    D.Enter(2,D.Frame^);
    Exit;
  B1529:
    PC := 1530;
    D.Enter(6,D.Frame^);
    Exit;
  B1530:
    D.ReturnFrame();
    Exit;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    PC := 1537;
    D.Enter(6,D.Frame^);
    Exit;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1574); goto B1574 end end else begin D.Step(1562); goto B1562 end;
  B1562:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 45);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1574); goto B1574 end end else begin D.Step(1569); goto B1569 end;
  B1569:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 61);
    D.ResultWord(v2);
    begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1576); goto B1576 end;
  B1576:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1606); goto B1606 end else begin D.Step(1583); goto B1583 end;
  B1583:
    PC := 1584;
    D.Enter(6,D.Frame^);
    Exit;
  B1584:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1598); goto B1598 end else begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Pool()+121;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1596;
    D.Enter(2,D.Frame^);
    Exit;
  B1596:
    begin D.Step(1603); goto B1603 end;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(1603); goto B1603 end;
  B1603:
    PC := 1604;
    D.Enter(6,D.Frame^);
    Exit;
  B1604:
    begin D.Step(1555); goto B1555 end;
  B1606:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1686); goto B1686 end else begin D.Step(1613); goto B1613 end;
  B1613:
    PC := 1614;
    D.Enter(6,D.Frame^);
    Exit;
  B1614:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1620); goto B1620 end;
  B1620:
    v1 := D.Pool()+126;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1626;
    D.Enter(2,D.Frame^);
    Exit;
  B1626:
    begin D.Step(1639); goto B1639 end;
  B1628:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1639); goto B1639 end;
  B1639:
    PC := 1640;
    D.Enter(6,D.Frame^);
    Exit;
  B1640:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1654); goto B1654 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Pool()+132;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1652;
    D.Enter(2,D.Frame^);
    Exit;
  B1652:
    begin D.Step(1665); goto B1665 end;
  B1654:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(1665); goto B1665 end;
  B1665:
    PC := 1666;
    D.Enter(6,D.Frame^);
    Exit;
  B1666:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1680); goto B1680 end else begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Pool()+138;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 1678;
    D.Enter(2,D.Frame^);
    Exit;
  B1678:
    begin D.Step(1683); goto B1683 end;
  B1680:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1683); goto B1683 end;
  B1683:
    PC := 1684;
    D.Enter(6,D.Frame^);
    Exit;
  B1684:
    begin D.Step(1555); goto B1555 end;
  B1686:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1693); goto B1693 end;
  B1693:
    PC := 1694;
    D.Enter(6,D.Frame^);
    Exit;
  B1694:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1707); goto B1707 end else begin D.Step(1700); goto B1700 end;
  B1700:
    v1 := D.Pool()+143;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 1705;
    D.Enter(2,D.Frame^);
    Exit;
  B1705:
    begin D.Step(1710); goto B1710 end;
  B1707:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1710); goto B1710 end;
  B1710:
    PC := 1711;
    D.Enter(6,D.Frame^);
    Exit;
  B1711:
    begin D.Step(1555); goto B1555 end;
  B1713:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1720;
    D.Enter(12,D.Frame^);
    Exit;
  B1720:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1747); goto B1747 end else begin D.Step(1726); goto B1726 end;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Global(32)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    D.ResultWord(120);
    PC := 1737;
    D.Invoke(D.Target(9),4);
    Exit;
  B1737:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1747); goto B1747 end else begin D.Step(1739); goto B1739 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+4)] := v6;
    begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Global(33)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+5)] := v4;
    D.ResultWord(121);
    PC := 1763;
    D.Invoke(D.Target(9),4);
    Exit;
  B1763:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+5)] := v6;
    begin D.Step(1773); goto B1773 end;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(1781); goto B1781 end;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1786); goto B1786 end;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    begin D.Step(1789); goto B1789 end;
  B1789:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 59);
    if v2=0 then begin D.Step(1897); goto B1897 end else begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(1804); goto B1804 end else begin D.Step(1803); goto B1803 end;
  B1803:
    PC := 1804;
    D.Enter(6,D.Frame^);
    Exit;
  B1804:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1820); goto B1820 end else begin D.Step(1810); goto B1810 end;
  B1810:
    v1 := D.Pool()+147;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1816;
    D.Enter(2,D.Frame^);
    Exit;
  B1816:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1823); goto B1823 end;
  B1820:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1823); goto B1823 end;
  B1823:
    PC := 1824;
    D.Enter(6,D.Frame^);
    Exit;
  B1824:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 45);
    if v2=0 then begin D.Step(1845); goto B1845 end else begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1836;
    D.Enter(2,D.Frame^);
    Exit;
  B1836:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1846); goto B1846 end else begin D.Step(1842); goto B1842 end;
  B1842:
    PC := 1843;
    D.Enter(6,D.Frame^);
    Exit;
  B1843:
    begin D.Step(1846); goto B1846 end;
  B1845:
    PC := 1846;
    D.Enter(6,D.Frame^);
    Exit;
  B1846:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1864); goto B1864 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Pool()+155;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1858;
    D.Enter(2,D.Frame^);
    Exit;
  B1858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    begin D.Step(1869); goto B1869 end;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(1869); goto B1869 end;
  B1869:
    PC := 1870;
    D.Enter(6,D.Frame^);
    Exit;
  B1870:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1874); goto B1874 end;
  B1874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1876;
    D.Enter(9,D.Frame^);
    Exit;
  B1876:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(1889); goto B1889 end else begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Pool()+161;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1887;
    D.Enter(2,D.Frame^);
    Exit;
  B1887:
    begin D.Step(1789); goto B1789 end;
  B1889:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1895;
    D.Enter(13,D.Frame^);
    Exit;
  B1895:
    begin D.Step(1789); goto B1789 end;
  B1897:
    PC := 1898;
    D.Enter(6,D.Frame^);
    Exit;
  B1898:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1899, B1910, B1915, B1918, B1924, B1925, B1931, B1932, B1938, B1939, B1940;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1899: goto B1899;
      1910: goto B1910;
      1915: goto B1915;
      1918: goto B1918;
      1924: goto B1924;
      1925: goto B1925;
      1931: goto B1931;
      1932: goto B1932;
      1938: goto B1938;
      1939: goto B1939;
      1940: goto B1940;
    else D.Trap('invalid continuation') end;
  B1899:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+165;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1910;
    D.Invoke(D.Target(1),1);
    Exit;
  B1910:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1918:
    v1 := D.Global(24);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1924;
    D.Invoke(D.Target(1),7);
    Exit;
  B1924:
    D.ReturnFrame();
    Exit;
  B1925:
    v1 := D.Global(26);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1931;
    D.Invoke(D.Target(1),7);
    Exit;
  B1931:
    D.ReturnFrame();
    Exit;
  B1932:
    v1 := D.Global(28);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1938;
    D.Invoke(D.Target(1),7);
    Exit;
  B1938:
    D.ReturnFrame();
    Exit;
  B1939:
    v1 := D.Argument();
    begin D.Step(1940); goto B1940 end;
  B1940:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1941, B1957, B1959, B1964, B1976, B1983, B1985, B1990, B2002, B2010, B2015, B2020, B2030, B2048, B2049, B2064, B2065, B2075, B2076, B2082, B2088, B2090, B2103, B2104, B2110, B2116, B2118, B2131, B2132, B2139, B2140, B2147, B2152, B2153, B2155, B2156, B2158, B2163, B2164, B2171, B2176, B2181, B2182;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1941: goto B1941;
      1957: goto B1957;
      1959: goto B1959;
      1964: goto B1964;
      1976: goto B1976;
      1983: goto B1983;
      1985: goto B1985;
      1990: goto B1990;
      2002: goto B2002;
      2010: goto B2010;
      2015: goto B2015;
      2020: goto B2020;
      2030: goto B2030;
      2048: goto B2048;
      2049: goto B2049;
      2064: goto B2064;
      2065: goto B2065;
      2075: goto B2075;
      2076: goto B2076;
      2082: goto B2082;
      2088: goto B2088;
      2090: goto B2090;
      2103: goto B2103;
      2104: goto B2104;
      2110: goto B2110;
      2116: goto B2116;
      2118: goto B2118;
      2131: goto B2131;
      2132: goto B2132;
      2139: goto B2139;
      2140: goto B2140;
      2147: goto B2147;
      2152: goto B2152;
      2153: goto B2153;
      2155: goto B2155;
      2156: goto B2156;
      2158: goto B2158;
      2163: goto B2163;
      2164: goto B2164;
      2171: goto B2171;
      2176: goto B2176;
      2181: goto B2181;
      2182: goto B2182;
    else D.Trap('invalid continuation') end;
  B1941:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Global(32);
    D.ResultWord(120);
    D.ResultWord(v8);
    PC := 1957;
    D.Invoke(D.Target(9),5);
    Exit;
  B1957:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1959); goto B1959 end;
  B1959:
    D.Words[D.Global(32)] := 0;
    begin D.Step(1976); goto B1976 end;
  B1964:
    v1 := D.Words[D.Global(32)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Global(32)] := v3;
    begin D.Step(1976); goto B1976 end;
  B1976:
    v1 := D.Global(33);
    D.ResultWord(121);
    D.ResultWord(v1);
    PC := 1983;
    D.Invoke(D.Target(9),5);
    Exit;
  B1983:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1990); goto B1990 end else begin D.Step(1985); goto B1985 end;
  B1985:
    D.Words[D.Global(33)] := 0;
    begin D.Step(2002); goto B2002 end;
  B1990:
    v1 := D.Words[D.Global(33)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Global(33)] := v3;
    begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(30)] := v1;
    v2 := D.Global(24);
    D.ResultWord(v2);
    PC := 2010;
    D.Invoke(D.Target(1),5);
    Exit;
  B2010:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 2015;
    D.Invoke(D.Target(1),5);
    Exit;
  B2015:
    v1 := D.Global(28);
    D.ResultWord(v1);
    PC := 2020;
    D.Invoke(D.Target(1),5);
    Exit;
  B2020:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2030;
    D.Invoke(D.Target(1),9);
    Exit;
  B2030:
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(15)] := 0;
    v1 := D.Words[D.Global(10)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2048;
    D.Invoke(D.Target(3),1);
    Exit;
  B2048:
    PC := 2049;
    D.Enter(4,D.Frame^);
    Exit;
  B2049:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(7)] := 0;
    v2 := -(1);
    D.Words[D.Global(8)] := v2;
    D.Words[D.Global(3)] := 0;
    PC := 2064;
    D.Enter(5,D.Frame^);
    Exit;
  B2064:
    PC := 2065;
    D.Enter(6,D.Frame^);
    Exit;
  B2065:
    D.Words[D.Global(31)] := 0;
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(2140); goto B2140 end else begin D.Step(2075); goto B2075 end;
  B2075:
    PC := 2076;
    D.Enter(6,D.Frame^);
    Exit;
  B2076:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2082); goto B2082 end;
  B2082:
    v1 := D.Pool()+170;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 2088;
    D.Enter(2,D.Frame^);
    Exit;
  B2088:
    begin D.Step(2103); goto B2103 end;
  B2090:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) * (960));
    v4 := KronosDivide(v3,25000,kdDiv);
    D.Words[D.Check(Int64(v1)+5)] := v4;
    begin D.Step(2103); goto B2103 end;
  B2103:
    PC := 2104;
    D.Enter(6,D.Frame^);
    Exit;
  B2104:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2110); goto B2110 end;
  B2110:
    v1 := D.Pool()+176;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 2116;
    D.Enter(2,D.Frame^);
    Exit;
  B2116:
    begin D.Step(2131); goto B2131 end;
  B2118:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) * (960));
    v4 := KronosDivide(v3,25000,kdDiv);
    D.Words[D.Check(Int64(v1)+6)] := v4;
    begin D.Step(2131); goto B2131 end;
  B2131:
    PC := 2132;
    D.Enter(6,D.Frame^);
    Exit;
  B2132:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(2140); goto B2140 end else begin D.Step(2139); goto B2139 end;
  B2139:
    PC := 2140;
    D.Enter(6,D.Frame^);
    Exit;
  B2140:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(2158); goto B2158 end else begin D.Step(2147); goto B2147 end;
  B2147:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <= 7);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2153); goto B2153 end end else begin D.Step(2152); goto B2152 end;
  B2152:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    begin D.Step(2153); goto B2153 end;
  B2153:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2158); goto B2158 end else begin D.Step(2155); goto B2155 end;
  B2155:
    PC := 2156;
    D.Enter(14,D.Frame^);
    Exit;
  B2156:
    begin D.Step(2140); goto B2140 end;
  B2158:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 2163;
    D.Invoke(D.Target(3),4);
    Exit;
  B2163:
    PC := 2164;
    D.Enter(4,D.Frame^);
    Exit;
  B2164:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Global(24);
    D.ResultWord(v2);
    PC := 2171;
    D.Invoke(D.Target(1),6);
    Exit;
  B2171:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 2176;
    D.Invoke(D.Target(1),6);
    Exit;
  B2176:
    v1 := D.Global(28);
    D.ResultWord(v1);
    PC := 2181;
    D.Invoke(D.Target(1),6);
    Exit;
  B2181:
    PC := 2182;
    D.Enter(3,D.Frame^);
    Exit;
  B2182:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2184;
  begin
    case PC of
      2184: goto B2184;
    else D.Trap('invalid continuation') end;
  B2184:
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(30)] := 2147483520;
    D.Words[D.Global(34)] := 2147483520;
    D.Words[D.Global(35)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..117: Routine2;
    118..220: Routine3;
    221..249: Routine4;
    250..478: Routine5;
    490..549: Routine7;
    550..898: Routine6;
    901..937: Routine8;
    938..1009: Routine9;
    1015..1142: Routine10;
    1145..1213: Routine11;
    1214..1365: Routine12;
    1371..1499: Routine13;
    1502..1898: Routine14;
    1899..1940: Routine15;
    1941..2182: Routine1;
    2184..2184: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

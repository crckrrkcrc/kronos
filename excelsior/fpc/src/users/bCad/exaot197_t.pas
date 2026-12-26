unit ExAot197_t;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bCad/t.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init197(var Image: TCodeModule);
procedure Run197(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init197(var Image: TCodeModule);
  const DataBytes: array[0..527] of Byte = (
    116,0,0,0,51,68,32,86,105,101,119,0,37,100,32,37,100,32,92,110,0,0,0,0,131,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,175,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,172,1,0,0,
    172,1,0,0,166,1,0,0,160,1,0,0,155,1,0,0,149,1,0,0,61,0,0,0,12,0,0,0,42,0,0,0,
    9,0,0,0,10,0,0,0,7,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 't'; Path := Name+'.pas';
    Pool := 125; Procs := 3; Code := Procs;
    Multi := 2; Extra := 14;
    Globals := 24; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 72;
    Imports[2].Target := 6;
    Imports[3].Target := 183;
    Imports[4].Target := 187;
    Imports[5].Target := 36;
    Imports[6].Target := 189;
    Imports[7].Target := 131;
    Imports[8].Target := 67;
    Imports[9].Target := 68;
    Imports[10].Target := 134;
  end end;

procedure Run197(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B12, B37, B41;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      12: goto B12;
      37: goto B37;
      41: goto B41;
    else D.Trap('invalid continuation') end;
  B12:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) * (v9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) * (v11));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := Ord(v13 <= 2500);
    if v14=0 then begin D.Step(41); goto B41 end else begin D.Step(37); goto B37 end;
  B37:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(3)] := v2;
    begin D.Step(41); goto B41 end;
  B41:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B42, B58;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      42: goto B42;
      58: goto B58;
    else D.Trap('invalid continuation') end;
  B42:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Check(Int64(v3)+75);
    v5 := D.Words[D.Global(3)];
    v6 := D.Check(Int64(v5)+75);
    D.ResultWord(v2);
    D.ResultWord(75);
    D.ResultWord(75);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 58;
    D.Invoke(D.Target(1),34);
    Exit;
  B58:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B61, B88, B96, B104, B111, B116, B138, B149, B163, B179, B197, B208, B222, B238, B268, B285, B302, B316, B335, B336, B341, B349, B353, B356, B358, B361, B363, B372, B373, B382, B385, B387, B401, B405, B409, B411, B414, B416, B420, B422, B425, B427, B428, B431, B446, B447;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      61: goto B61;
      88: goto B88;
      96: goto B96;
      104: goto B104;
      111: goto B111;
      116: goto B116;
      138: goto B138;
      149: goto B149;
      163: goto B163;
      179: goto B179;
      197: goto B197;
      208: goto B208;
      222: goto B222;
      238: goto B238;
      268: goto B268;
      285: goto B285;
      302: goto B302;
      316: goto B316;
      335: goto B335;
      336: goto B336;
      341: goto B341;
      349: goto B349;
      353: goto B353;
      356: goto B356;
      358: goto B358;
      361: goto B361;
      363: goto B363;
      372: goto B372;
      373: goto B373;
      382: goto B382;
      385: goto B385;
      387: goto B387;
      401: goto B401;
      405: goto B405;
      409: goto B409;
      411: goto B411;
      414: goto B414;
      416: goto B416;
      420: goto B420;
      422: goto B422;
      425: goto B425;
      427: goto B427;
      428: goto B428;
      431: goto B431;
      446: goto B446;
      447: goto B447;
    else D.Trap('invalid continuation') end;
  B61:
    v1 := D.Pool()+6;
    D.Words[D.Global(11)] := v1;
    D.Words[D.Global(6)] := 2147483520;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Global(10)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v4)+2)] := 250;
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+3)] := 150;
    v6 := D.Global(6);
    D.ResultWord(v6);
    PC := 88;
    D.Invoke(D.Target(1),1);
    Exit;
  B88:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 96;
    D.Invoke(D.Target(1),6);
    Exit;
  B96:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(100);
    D.ResultWord(100);
    PC := 104;
    D.Invoke(D.Target(1),5);
    Exit;
  B104:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 111;
    D.Invoke(D.Target(5),1);
    Exit;
  B111:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) + (15));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(10);
    begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Argument();
    D.ForwardWords(v3,v2,v1);
    v4 := D.Words[D.Global(9)];
    v5 := D.ExternalWord(D.Target(5),10);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Global(9)];
    v7 := D.ExternalWord(D.Target(5),11);
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Global(9)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(75);
    D.ResultWord(75);
    D.ResultWord(50);
    PC := 138;
    D.Invoke(D.Target(1),45);
    Exit;
  B138:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(75);
    D.ResultWord(75);
    D.ResultWord(25);
    PC := 149;
    D.Invoke(D.Target(1),45);
    Exit;
  B149:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(75);
    D.ResultWord(20);
    D.ResultWord(75);
    D.ResultWord(130);
    PC := 163;
    D.Invoke(D.Target(1),34);
    Exit;
  B163:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(75);
    D.ResultWord(131);
    D.ResultWord(75);
    PC := 179;
    D.Invoke(D.Target(1),34);
    Exit;
  B179:
    D.Release(1);
    v1 := D.Words[D.Global(9)];
    v2 := D.ExternalWord(D.Target(5),8);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(74);
    D.ResultWord(76);
    D.ResultWord(50);
    PC := 197;
    D.Invoke(D.Target(1),45);
    Exit;
  B197:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(74);
    D.ResultWord(76);
    D.ResultWord(25);
    PC := 208;
    D.Invoke(D.Target(1),45);
    Exit;
  B208:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(74);
    D.ResultWord(20);
    D.ResultWord(74);
    D.ResultWord(130);
    PC := 222;
    D.Invoke(D.Target(1),34);
    Exit;
  B222:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(76);
    D.ResultWord(130);
    D.ResultWord(76);
    PC := 238;
    D.Invoke(D.Target(1),34);
    Exit;
  B238:
    D.Release(1);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 110;
    D.Words[D.Check(Int64(v1)+3)] := 135;
    v4 := D.ExternalWord(D.Target(5),17);
    v5 := D.Pool()+1;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 268;
    D.Invoke(D.Target(1),47);
    Exit;
  B268:
    D.Release(4);
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.ExternalWord(D.Target(5),17);
    D.ResultWord(v2);
    D.ResultWord(132);
    D.ResultWord(70);
    D.ResultWord(v3);
    D.ResultWord(88);
    PC := 285;
    D.Invoke(D.Target(1),51);
    Exit;
  B285:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.ExternalWord(D.Target(5),17);
    D.ResultWord(v2);
    D.ResultWord(71);
    D.ResultWord(132);
    D.ResultWord(v3);
    D.ResultWord(89);
    PC := 302;
    D.Invoke(D.Target(1),51);
    Exit;
  B302:
    D.Release(1);
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Global(9)];
    v3 := D.ExternalWord(D.Target(5),11);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    PC := 316;
    D.Invoke(D.Target(1),3);
    Exit;
  B316:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(Int64(v1)+75);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(3)];
    v7 := D.Check(Int64(v6)+75);
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) + (v9));
    D.ResultWord(v5);
    D.ResultWord(v10);
    PC := 335;
    D.Invoke(D.Target(4),4);
    Exit;
  B335:
    PC := 336;
    D.Enter(2,D.Frame^);
    Exit;
  B336:
    v1 := -(4);
    D.ResultWord(v1);
    PC := 341;
    D.Invoke(D.Target(4),3);
    Exit;
  B341:
    v1 := -(4);
    v2 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 349;
    D.Invoke(D.Target(4),7);
    Exit;
  B349:
    D.ResultWord(1);
    PC := 353;
    D.Invoke(D.Target(4),5);
    Exit;
  B353:
    PC := 356;
    D.Invoke(D.Target(9),5);
    Exit;
  B356:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(361); goto B361 end end else begin D.Step(358); goto B358 end;
  B358:
    PC := 361;
    D.Invoke(D.Target(10),2);
    Exit;
  B361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(353); goto B353 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Global(8);
    v2 := D.Global(4);
    v3 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 372;
    D.Invoke(D.Target(5),90);
    Exit;
  B372:
    PC := 373;
    D.Enter(2,D.Frame^);
    Exit;
  B373:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=118));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(427); goto B427 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Global(11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B385:
    begin D.Step(431); goto B431 end;
  B387:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    v4 := D.Words[D.Global(3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 401;
    D.Invoke(D.Target(11),5);
    Exit;
  B401:
    D.Release(2);
    begin D.Step(431); goto B431 end;
  B405:
    v1 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 409;
    D.Enter(1,D.Frame^);
    Exit;
  B409:
    begin D.Step(431); goto B431 end;
  B411:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 414;
    D.Enter(1,D.Frame^);
    Exit;
  B414:
    begin D.Step(431); goto B431 end;
  B416:
    v1 := -(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 420;
    D.Enter(1,D.Frame^);
    Exit;
  B420:
    begin D.Step(431); goto B431 end;
  B422:
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 425;
    D.Enter(1,D.Frame^);
    Exit;
  B425:
    begin D.Step(431); goto B431 end;
  B427:
    v1 := D.Argument();
    begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 431;
    D.Enter(1,D.Frame^);
    Exit;
  B431:
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(Int64(v1)+75);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(3)];
    v7 := D.Check(Int64(v6)+75);
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) + (v9));
    D.ResultWord(v5);
    D.ResultWord(v10);
    PC := 446;
    D.Invoke(D.Target(4),4);
    Exit;
  B446:
    PC := 447;
    D.Enter(2,D.Frame^);
    Exit;
  B447:
    begin D.Step(353); goto B353 end;
  end;
begin
  case PC of
    12..41: Routine1;
    42..58: Routine2;
    61..447: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

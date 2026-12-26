unit ExAot571_tn;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/tn.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init571(var Image: TCodeModule);
procedure Run571(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init571(var Image: TCodeModule);
  const DataBytes: array[0..763] of Byte = (
    116,110,0,0,247,32,211,201,199,206,193,204,197,32,37,115,32,206,193,202,196,197,206,207,32,37,100,32,210,193,218,210,
    217,215,207,215,92,110,0,0,247,32,211,201,199,206,193,204,197,32,37,115,32,206,193,202,196,197,206,32,32,37,100,32,
    210,193,218,210,217,215,92,110,0,0,0,0,247,32,211,201,199,206,193,204,197,32,37,115,32,206,193,202,196,197,206,207,
    32,37,100,32,210,193,218,210,217,215,193,92,110,0,0,0,243,197,199,205,197,206,212,32,40,37,100,44,37,100,45,37,
    100,44,37,100,41,32,37,115,32,218,193,205,217,203,193,197,212,32,206,193,32,211,201,199,206,193,204,32,37,115,92,110,
    0,0,0,0,247,215,197,196,201,212,197,32,206,207,215,207,197,32,201,205,209,32,196,204,209,32,195,197,208,201,32,37,
    115,58,0,0,0,0,0,0,92,110,0,0,247,215,197,196,201,212,197,32,206,207,215,207,197,32,201,205,209,32,196,204,
    209,32,195,197,208,201,32,37,115,58,0,0,0,0,0,0,92,110,0,0,116,110,32,60,109,111,100,101,108,32,110,97,
    109,101,62,32,91,60,112,97,116,116,101,114,110,32,102,111,114,32,115,105,103,110,97,108,32,110,97,109,101,115,62,93,
    0,0,0,0,32,32,32,240,210,207,215,197,210,203,193,32,212,197,200,206,207,204,207,199,201,222,197,211,203,201,200,32,
    206,207,210,205,32,215,32,205,207,196,197,204,201,32,208,197,222,193,212,206,207,202,32,208,204,193,212,217,46,0,0,0,
    32,32,32,235,204,192,222,201,58,0,0,0,45,104,32,32,32,32,208,207,196,211,203,193,218,203,193,0,45,115,32,32,
    32,32,207,212,205,197,206,193,32,208,207,201,211,203,193,32,203,207,210,207,212,203,201,200,32,218,193,205,217,203,193,206,
    201,202,0,0,45,109,32,32,32,32,208,197,210,197,201,205,197,206,207,215,193,206,201,197,32,40,211,204,201,209,206,201,
    197,41,32,218,193,205,203,206,213,215,219,201,200,32,211,201,199,206,193,204,207,215,0,0,45,99,32,32,32,32,207,212,
    205,197,206,193,32,208,207,201,211,203,193,32,207,212,211,213,212,211,212,215,213,192,221,201,200,32,211,215,209,218,197,202,
    0,0,0,0,45,112,32,32,32,32,215,217,196,193,212,216,32,211,208,201,211,207,203,32,206,197,208,207,196,203,204,192,
    222,197,206,206,217,200,32,215,217,215,207,196,207,215,32,203,207,205,208,207,206,197,206,212,207,215,0,0,37,52,100,32,
    210,193,218,210,217,215,207,215,32,208,210,201,199,207,196,206,217,200,32,203,32,193,215,212,207,212,210,193,211,211,201,210,
    207,215,203,197,46,92,110,0,37,52,100,32,210,193,218,210,217,215,207,215,32,215,32,195,197,208,209,200,32,208,201,212,
    193,206,201,209,46,92,110,0,37,52,100,32,210,193,218,210,217,215,207,215,32,212,210,193,211,211,201,210,207,215,221,201,
    203,213,32,207,194,210,193,194,193,212,217,215,193,212,216,32,218,193,208,210,197,221,197,206,207,46,92,110,0,0,0,0,
    239,2,0,0,28,0,0,0,190,0,0,0,233,0,0,0,253,0,0,0,157,1,0,0,237,2,0,0,6,0,0,0,
    4,0,0,0,5,0,0,0,20,0,0,0,3,0,0,0,20,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'tn'; Path := Name+'.pas';
    Pool := 176; Procs := 7; Code := Procs;
    Multi := 4; Extra := 55;
    Globals := 25; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 559;
    Imports[1].Target := 848;
    Imports[2].Target := 569;
    Imports[3].Target := 851;
    Imports[4].Target := 850;
    Imports[5].Target := 558;
    Imports[6].Target := 55;
    Imports[7].Target := 556;
    Imports[8].Target := 858;
    Imports[9].Target := 845;
    Imports[10].Target := 852;
    Imports[11].Target := 849;
    Imports[12].Target := 847;
  end end;

procedure Run571(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B38, B40, B41, B51, B54, B55, B59, B71, B72, B86, B91, B95, B97, B112, B116, B121, B136, B140, B146, B161, B163, B169, B174, B180, B185;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      28: goto B28;
      38: goto B38;
      40: goto B40;
      41: goto B41;
      51: goto B51;
      54: goto B54;
      55: goto B55;
      59: goto B59;
      71: goto B71;
      72: goto B72;
      86: goto B86;
      91: goto B91;
      95: goto B95;
      97: goto B97;
      112: goto B112;
      116: goto B116;
      121: goto B121;
      136: goto B136;
      140: goto B140;
      146: goto B146;
      161: goto B161;
      163: goto B163;
      169: goto B169;
      174: goto B174;
      180: goto B180;
      185: goto B185;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 38;
    D.Invoke(D.Target(6),1);
    Exit;
  B38:
    v1 := D.Argument();
    if v1=0 then begin D.Step(41); goto B41 end else begin D.Step(40); goto B40 end;
  B40:
    D.ReturnFrame();
    Exit;
  B41:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 51;
    D.Invoke(D.Target(5),1);
    Exit;
  B51:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(55); goto B55 end else begin D.Step(54); goto B54 end;
  B54:
    D.ReturnFrame();
    Exit;
  B55:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 59;
    D.Invoke(D.Target(11),12);
    Exit;
  B59:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (11));
    D.ForwardWords(v2,v4,4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 <= 1);
    if v6=0 then begin D.Step(72); goto B72 end else begin D.Step(71); goto B71 end;
  B71:
    D.ReturnFrame();
    Exit;
  B72:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := KronosDivide(v2,10,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(993) shr (v3 and 31)));
    if v4<>0 then begin D.ResultWord(1); begin D.Step(95); goto B95 end end else begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 10);
    if v2=0 then begin D.Step(116); goto B116 end else begin D.Step(91); goto B91 end;
  B91:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 20);
    D.ResultWord(v2);
    begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Argument();
    if v1=0 then begin D.Step(116); goto B116 end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 112;
    D.Invoke(D.Target(2),12);
    Exit;
  B112:
    D.Release(2);
    begin D.Step(163); goto B163 end;
  B116:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(140); goto B140 end else begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Pool()+10;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 136;
    D.Invoke(D.Target(2),12);
    Exit;
  B136:
    D.Release(2);
    begin D.Step(163); goto B163 end;
  B140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(28) shr (v1 and 31)));
    if v2=0 then begin D.Step(163); goto B163 end else begin D.Step(146); goto B146 end;
  B146:
    v1 := D.Pool()+19;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 161;
    D.Invoke(D.Target(2),12);
    Exit;
  B161:
    D.Release(2);
    begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(174); goto B174 end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  B174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(185); goto B185 end else begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Global(9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  B185:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B190, B195, B199, B200, B206, B211, B214, B222, B232;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      190: goto B190;
      195: goto B195;
      199: goto B199;
      200: goto B200;
      206: goto B206;
      211: goto B211;
      214: goto B214;
      222: goto B222;
      232: goto B232;
    else D.Trap('invalid continuation') end;
  B190:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 195;
    D.Invoke(D.Target(6),1);
    Exit;
  B195:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(200); goto B200 end else begin D.Step(199); goto B199 end;
  B199:
    D.ReturnFrame();
    Exit;
  B200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(222); goto B222 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 211;
    D.Invoke(D.Target(6),1);
    Exit;
  B211:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(222); goto B222 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 222;
    D.Invoke(D.Target(6),8);
    Exit;
  B222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 232;
    D.Invoke(D.Target(6),7);
    Exit;
  B232:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B233, B238, B240, B241, B249, B250;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      233: goto B233;
      238: goto B238;
      240: goto B240;
      241: goto B241;
      249: goto B249;
      250: goto B250;
    else D.Trap('invalid continuation') end;
  B233:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 238;
    D.Invoke(D.Target(6),1);
    Exit;
  B238:
    v1 := D.Argument();
    if v1=0 then begin D.Step(241); goto B241 end else begin D.Step(240); goto B240 end;
  B240:
    D.ReturnFrame();
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(250); goto B250 end else begin D.Step(249); goto B249 end;
  B249:
    D.ReturnFrame();
    Exit;
  B250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B253, B281, B286, B290, B304, B309, B310, B319, B325, B331, B338, B349, B352, B355, B357, B361, B372, B383, B386, B395, B401, B407, B412;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      253: goto B253;
      281: goto B281;
      286: goto B286;
      290: goto B290;
      304: goto B304;
      309: goto B309;
      310: goto B310;
      319: goto B319;
      325: goto B325;
      331: goto B331;
      338: goto B338;
      349: goto B349;
      352: goto B352;
      355: goto B355;
      357: goto B357;
      361: goto B361;
      372: goto B372;
      383: goto B383;
      386: goto B386;
      395: goto B395;
      401: goto B401;
      407: goto B407;
      412: goto B412;
    else D.Trap('invalid continuation') end;
  B253:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(30000);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v7,v8,4);
    D.Words[D.Global(7)] := 2147483520;
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Token(0,3);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 281;
    D.Invoke(D.Target(6),9);
    Exit;
  B281:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(304); goto B304 end else begin D.Step(286); goto B286 end;
  B286:
    D.ResultWord(0);
    PC := 290;
    D.Invoke(D.Target(6),14);
    Exit;
  B290:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Global(7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 304;
    D.Invoke(D.Target(6),7);
    Exit;
  B304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(310); goto B310 end else begin D.Step(309); goto B309 end;
  B309:
    D.ReturnFrame();
    Exit;
  B310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 319;
    D.Invoke(D.Target(6),9);
    Exit;
  B319:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 325;
    D.Invoke(D.Target(13),2);
    Exit;
  B325:
    v1 := D.ExternalWord(D.Target(13),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(357); goto B357 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 9999);
    if v2=0 then begin D.Step(352); goto B352 end else begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>9999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    PC := 349;
    D.Invoke(D.Target(13),9);
    Exit;
  B349:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(352); goto B352 end;
  B352:
    PC := 355;
    D.Invoke(D.Target(13),3);
    Exit;
  B355:
    begin D.Step(325); goto B325 end;
  B357:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 361;
    D.Invoke(D.Target(13),2);
    Exit;
  B361:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(395); goto B395 end else begin D.Step(372); goto B372 end;
  B372:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>9999) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    PC := 383;
    D.Invoke(D.Target(13),10);
    Exit;
  B383:
    PC := 386;
    D.Invoke(D.Target(13),4);
    Exit;
  B386:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(372); goto B372 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 401;
    D.Invoke(D.Target(6),6);
    Exit;
  B401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 407;
    D.Invoke(D.Target(6),15);
    Exit;
  B407:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 412;
    D.Invoke(D.Target(6),15);
    Exit;
  B412:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B413, B434, B436, B437, B447, B450, B451, B455, B457, B463, B508, B510, B513, B520, B524, B535, B549, B555, B583, B585, B618, B625, B627, B642, B653, B662, B672, B689, B702, B711, B721, B724, B729, B739, B748;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      413: goto B413;
      434: goto B434;
      436: goto B436;
      437: goto B437;
      447: goto B447;
      450: goto B450;
      451: goto B451;
      455: goto B455;
      457: goto B457;
      463: goto B463;
      508: goto B508;
      510: goto B510;
      513: goto B513;
      520: goto B520;
      524: goto B524;
      535: goto B535;
      549: goto B549;
      555: goto B555;
      583: goto B583;
      585: goto B585;
      618: goto B618;
      625: goto B625;
      627: goto B627;
      642: goto B642;
      653: goto B653;
      662: goto B662;
      672: goto B672;
      689: goto B689;
      702: goto B702;
      711: goto B711;
      721: goto B721;
      724: goto B724;
      729: goto B729;
      739: goto B739;
      748: goto B748;
    else D.Trap('invalid continuation') end;
  B413:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Reserve(6006);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 434;
    D.Invoke(D.Target(6),1);
    Exit;
  B434:
    v1 := D.Argument();
    if v1=0 then begin D.Step(437); goto B437 end else begin D.Step(436); goto B436 end;
  B436:
    D.ReturnFrame();
    Exit;
  B437:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 447;
    D.Invoke(D.Target(5),1);
    Exit;
  B447:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(451); goto B451 end else begin D.Step(450); goto B450 end;
  B450:
    D.ReturnFrame();
    Exit;
  B451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 455;
    D.Invoke(D.Target(13),2);
    Exit;
  B455:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(457); goto B457 end;
  B457:
    v1 := D.ExternalWord(D.Target(13),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(510); goto B510 end else begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.ExternalWord(D.Target(13),3);
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.ExternalWord(D.Target(13),5);
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.ExternalWord(D.Target(13),6);
    D.Words[D.Check(Int64(v11)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.ExternalWord(D.Target(13),8);
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v15)],1);
    PC := 508;
    D.Invoke(D.Target(13),3);
    Exit;
  B508:
    begin D.Step(457); goto B457 end;
  B510:
    PC := 513;
    D.Invoke(D.Target(1),7);
    Exit;
  B513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 520;
    D.Invoke(D.Target(1),4);
    Exit;
  B520:
    D.ResultWord(13);
    PC := 524;
    D.Invoke(D.Target(1),2);
    Exit;
  B524:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(748); goto B748 end else begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    D.Words[D.Check(D.Frame^+15)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 7;
    begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(729); goto B729 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.ExternalAddress(D.Target(11),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.ExternalAddress(D.Target(11),3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.ExternalAddress(D.Target(11),4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.ExternalAddress(D.Target(11),5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Global(4)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 583;
    D.Invoke(D.Target(11),14);
    Exit;
  B583:
    v1 := D.Argument();
    if v1=0 then begin D.Step(729); goto B729 end else begin D.Step(585); goto B585 end;
  B585:
    v1 := D.Pool()+28;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (11));
    D.Store(v12);
    v13 := D.ExternalWord(D.Target(11),7);
    v14 := LongInt(Int64(v13) + (11));
    D.Store(v14);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 618;
    D.Invoke(D.Target(2),12);
    Exit;
  B618:
    D.Release(6);
    D.ResultWord(109);
    PC := 625;
    D.Invoke(D.Target(4),4);
    Exit;
  B625:
    v1 := D.Argument();
    if v1=0 then begin D.Step(729); goto B729 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Pool()+41;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 642;
    D.Invoke(D.Target(2),12);
    Exit;
  B642:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 653;
    D.Invoke(D.Target(3),3);
    Exit;
  B653:
    v1 := D.Pool()+49;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 662;
    D.Invoke(D.Target(12),1);
    Exit;
  B662:
    v1 := D.Pool()+50;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 672;
    D.Invoke(D.Target(2),12);
    Exit;
  B672:
    v1 := D.Pool()+51;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(11),7);
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 689;
    D.Invoke(D.Target(2),12);
    Exit;
  B689:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.ExternalWord(D.Target(11),7);
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 702;
    D.Invoke(D.Target(3),3);
    Exit;
  B702:
    v1 := D.Pool()+59;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 711;
    D.Invoke(D.Target(12),1);
    Exit;
  B711:
    v1 := D.Pool()+60;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 721;
    D.Invoke(D.Target(2),12);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 724;
    D.Enter(4,D.Frame^);
    Exit;
  B724:
    v1 := D.ExternalWord(D.Target(11),7);
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 729;
    D.Enter(4,D.Frame^);
    Exit;
  B729:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(549); goto B549 end else begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(535); goto B535 end else begin D.Step(748); goto B748 end;
  B748:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B749;
  var v1: LongInt;
  begin
    case PC of
      749: goto B749;
    else D.Trap('invalid continuation') end;
  B749:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B751, B758, B764, B770, B776, B780, B786, B791, B793, B801, B809, B816, B823, B831, B839, B847, B855, B858, B862, B864, B872, B875, B881, B887, B890, B905, B918, B933, B948, B950, B955, B958, B967, B972, B974, B983;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      751: goto B751;
      758: goto B758;
      764: goto B764;
      770: goto B770;
      776: goto B776;
      780: goto B780;
      786: goto B786;
      791: goto B791;
      793: goto B793;
      801: goto B801;
      809: goto B809;
      816: goto B816;
      823: goto B823;
      831: goto B831;
      839: goto B839;
      847: goto B847;
      855: goto B855;
      858: goto B858;
      862: goto B862;
      864: goto B864;
      872: goto B872;
      875: goto B875;
      881: goto B881;
      887: goto B887;
      890: goto B890;
      905: goto B905;
      918: goto B918;
      933: goto B933;
      948: goto B948;
      950: goto B950;
      955: goto B955;
      958: goto B958;
      967: goto B967;
      972: goto B972;
      974: goto B974;
      983: goto B983;
    else D.Trap('invalid continuation') end;
  B751:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    PC := 758;
    D.Invoke(D.Target(4),3);
    Exit;
  B758:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 764;
    D.Invoke(D.Target(4),1);
    Exit;
  B764:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 770;
    D.Invoke(D.Target(4),1);
    Exit;
  B770:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(780); goto B780 end else begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 42;
    begin D.Step(780); goto B780 end;
  B780:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(791); goto B791 end end else begin D.Step(786); goto B786 end;
  B786:
    D.ResultWord(104);
    PC := 791;
    D.Invoke(D.Target(4),4);
    Exit;
  B791:
    v1 := D.Argument();
    if v1=0 then begin D.Step(858); goto B858 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 801;
    D.Invoke(D.Target(2),16);
    Exit;
  B801:
    v1 := D.Pool()+73;
    D.ResultWord(v1);
    D.ResultWord(57);
    PC := 809;
    D.Invoke(D.Target(2),16);
    Exit;
  B809:
    v1 := D.Pool()+88;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 816;
    D.Invoke(D.Target(2),16);
    Exit;
  B816:
    v1 := D.Pool()+91;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 823;
    D.Invoke(D.Target(2),16);
    Exit;
  B823:
    v1 := D.Pool()+95;
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 831;
    D.Invoke(D.Target(2),16);
    Exit;
  B831:
    v1 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(50);
    PC := 839;
    D.Invoke(D.Target(2),16);
    Exit;
  B839:
    v1 := D.Pool()+118;
    D.ResultWord(v1);
    D.ResultWord(40);
    PC := 847;
    D.Invoke(D.Target(2),16);
    Exit;
  B847:
    v1 := D.Pool()+129;
    D.ResultWord(v1);
    D.ResultWord(54);
    PC := 855;
    D.Invoke(D.Target(2),16);
    Exit;
  B855:
    D.Finished^ := True;
    Exit;
  B858:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 862;
    D.Invoke(D.Target(9),1);
    Exit;
  B862:
    v1 := D.Argument();
    if v1=0 then begin D.Step(875); goto B875 end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.ExternalWord(D.Target(9),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 872;
    D.Invoke(D.Target(2),16);
    Exit;
  B872:
    D.Finished^ := True;
    Exit;
  B875:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 881;
    D.Invoke(D.Target(8),1);
    Exit;
  B881:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ResultWord(99);
    PC := 887;
    D.Invoke(D.Target(4),4);
    Exit;
  B887:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(890); goto B890 end;
  B890:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 905;
    D.Invoke(D.Target(6),9);
    Exit;
  B905:
    v1 := D.Pool()+143;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 918;
    D.Invoke(D.Target(2),12);
    Exit;
  B918:
    D.Release(1);
    v1 := D.Pool()+154;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 933;
    D.Invoke(D.Target(2),12);
    Exit;
  B933:
    D.Release(1);
    v1 := D.Pool()+162;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 948;
    D.Invoke(D.Target(2),12);
    Exit;
  B948:
    D.Release(1);
    begin D.Step(950); goto B950 end;
  B950:
    D.ResultWord(115);
    PC := 955;
    D.Invoke(D.Target(4),4);
    Exit;
  B955:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(967); goto B967 end else begin D.Step(958); goto B958 end;
  B958:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 967;
    D.Invoke(D.Target(6),9);
    Exit;
  B967:
    D.ResultWord(112);
    PC := 972;
    D.Invoke(D.Target(4),4);
    Exit;
  B972:
    v1 := D.Argument();
    if v1=0 then begin D.Step(983); goto B983 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 983;
    D.Invoke(D.Target(6),9);
    Exit;
  B983:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..185: Routine1;
    190..232: Routine2;
    233..250: Routine3;
    253..412: Routine4;
    413..748: Routine5;
    749..749: Routine6;
    751..983: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

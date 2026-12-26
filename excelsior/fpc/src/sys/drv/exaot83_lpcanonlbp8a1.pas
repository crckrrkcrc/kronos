unit ExAot83_LPcanonLBP8A1;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv/LPcanonLBP8A1.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init83(var Image: TCodeModule);
procedure Run83(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init83(var Image: TCodeModule);
  const DataBytes: array[0..623] of Byte = (
    76,80,99,97,110,111,110,76,66,80,56,65,49,0,0,0,27,60,0,0,27,91,52,109,0,0,0,0,27,91,50,52,
    109,0,0,0,27,91,49,48,48,59,49,48,48,32,66,0,27,91,49,48,48,59,50,48,48,32,66,0,27,91,50,48,
    48,59,49,48,48,32,66,0,27,91,50,48,48,59,50,48,48,32,66,0,27,91,63,51,49,0,0,0,27,91,63,51,
    104,0,0,0,27,91,55,109,0,0,0,0,27,91,50,55,109,0,0,0,27,91,50,53,109,0,0,0,27,91,53,109,
    0,0,0,0,140,140,0,0,140,0,0,0,139,0,0,0,10,13,0,0,12,0,0,0,73,2,0,0,90,2,0,0,
    92,2,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,
    112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,4,3,0,0,112,2,0,0,
    134,2,0,0,134,2,0,0,213,2,0,0,235,2,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,
    112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,
    112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,238,2,0,0,4,3,0,0,41,3,0,0,44,3,0,0,
    112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,
    112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,
    112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,112,3,0,0,50,3,0,0,53,3,0,0,
    56,3,0,0,59,3,0,0,62,3,0,0,70,3,0,0,78,3,0,0,86,3,0,0,86,3,0,0,94,3,0,0,
    108,2,0,0,102,3,0,0,47,3,0,0,105,3,0,0,108,3,0,0,175,2,0,0,183,2,0,0,191,2,0,0,
    199,2,0,0,200,3,0,0,200,3,0,0,200,3,0,0,200,3,0,0,177,3,0,0,200,3,0,0,200,3,0,0,
    157,3,0,0,97,0,0,0,0,0,0,0,78,111,116,32,97,108,108,32,112,97,114,97,109,101,116,101,114,115,92,110,
    0,0,0,0,84,111,111,32,108,111,110,103,32,100,114,105,118,101,114,32,110,97,109,101,92,110,0,0,36,4,0,0,
    44,0,0,0,56,0,0,0,9,2,0,0,216,0,0,0,236,0,0,0,172,1,0,0,175,1,0,0,126,3,0,0,
    201,3,0,0,226,3,0,0,3,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'LPcanonLBP8A1'; Path := Name+'.pas';
    Pool := 143; Procs := 11; Code := Procs;
    Multi := 1; Extra := 21;
    Globals := 15; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 45;
    Imports[2].Target := 36;
    Imports[3].Target := 46;
    Imports[4].Target := 70;
    Imports[5].Target := 0;
    Imports[6].Target := 58;
    Imports[7].Target := 50;
    Imports[8].Target := 56;
  end end;

procedure Run83(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B49, B55;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      44: goto B44;
      49: goto B49;
      55: goto B55;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(49); goto B49 end;
  B49:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 55;
    D.Invoke(D.Target(7),31);
    Exit;
  B55:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B56, B64, B70, B74, B97, B104, B109, B139, B140;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      56: goto B56;
      64: goto B64;
      70: goto B70;
      74: goto B74;
      97: goto B97;
      104: goto B104;
      109: goto B109;
      139: goto B139;
      140: goto B140;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(1);
    v1 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 64;
    D.Enter(1,D.Frame^);
    Exit;
  B64:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(74); goto B74 end else begin D.Step(70); goto B70 end;
  B70:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B74:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 4;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 44;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := -(40);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := 0;
    begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Argument();
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+9)] := 0;
    begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+12)] := 2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+13)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+14)] := 45;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+15)] := 124;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(Int64(v7)+16);
    D.Bytes[D.ByteIndex(v8,0)] := Byte(43);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Check(Int64(v9)+16);
    D.ResultWord(v10);
    begin D.Step(139); goto B139 end;
  B139:
    D.ResultWord(1);
    begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Bytes[D.ByteIndex(v2,v1)] := Byte(43);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+16);
    D.Bytes[D.ByteIndex(v4,2)] := Byte(43);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v5)+16);
    v7 := LongInt(Int64(v6) + (1));
    D.Bytes[D.ByteIndex(v7,0)] := Byte(43);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Check(Int64(v8)+16);
    v10 := LongInt(Int64(v9) + (1));
    D.Bytes[D.ByteIndex(v10,1)] := Byte(43);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Check(Int64(v11)+16);
    v13 := LongInt(Int64(v12) + (1));
    D.Bytes[D.ByteIndex(v13,2)] := Byte(43);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Check(Int64(v14)+16);
    v16 := LongInt(Int64(v15) + (2));
    D.Bytes[D.ByteIndex(v16,0)] := Byte(43);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Check(Int64(v17)+16);
    v19 := LongInt(Int64(v18) + (2));
    D.Bytes[D.ByteIndex(v19,1)] := Byte(43);
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Check(Int64(v20)+16);
    v22 := LongInt(Int64(v21) + (2));
    D.Bytes[D.ByteIndex(v22,2)] := Byte(43);
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v23)+19)] := 1;
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v24)+20)] := 300;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B216, B228, B232, B235;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      216: goto B216;
      228: goto B228;
      232: goto B232;
      235: goto B235;
    else D.Trap('invalid continuation') end;
  B216:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 228;
    D.Enter(3,D.Frame^);
    Exit;
  B228:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(235); goto B235 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(235); goto B235 end;
  B235:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B236, B253, B259, B266, B278, B280, B287, B299, B301, B308, B320, B322, B329, B341, B343, B350, B362, B364, B371, B383, B385, B392, B404, B406, B413, B425, B427;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      236: goto B236;
      253: goto B253;
      259: goto B259;
      266: goto B266;
      278: goto B278;
      280: goto B280;
      287: goto B287;
      299: goto B299;
      301: goto B301;
      308: goto B308;
      320: goto B320;
      322: goto B322;
      329: goto B329;
      341: goto B341;
      343: goto B343;
      350: goto B350;
      362: goto B362;
      364: goto B364;
      371: goto B371;
      383: goto B383;
      385: goto B385;
      392: goto B392;
      404: goto B404;
      406: goto B406;
      413: goto B413;
      425: goto B425;
      427: goto B427;
    else D.Trap('invalid continuation') end;
  B236:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := Ord(v4 <> 300);
    if v5=0 then begin D.Step(259); goto B259 end else begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+20)] := 300;
    begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(280); goto B280 end else begin D.Step(266); goto B266 end;
  B266:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(57);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 278;
    D.Enter(4,v4);
    Exit;
  B278:
    D.Release(1);
    begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(301); goto B301 end else begin D.Step(287); goto B287 end;
  B287:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 299;
    D.Enter(4,v4);
    Exit;
  B299:
    D.Release(1);
    begin D.Step(301); goto B301 end;
  B301:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(322); goto B322 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(34);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 320;
    D.Enter(4,v4);
    Exit;
  B320:
    D.Release(1);
    begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(343); goto B343 end else begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(35);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 341;
    D.Enter(4,v4);
    Exit;
  B341:
    D.Release(1);
    begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(364); goto B364 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(54);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 362;
    D.Enter(4,v4);
    Exit;
  B362:
    D.Release(1);
    begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(385); goto B385 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(37);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 383;
    D.Enter(4,v4);
    Exit;
  B383:
    D.Release(1);
    begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(406); goto B406 end else begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(36);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 404;
    D.Enter(4,v4);
    Exit;
  B404:
    D.Release(1);
    begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(427); goto B427 end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(55);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 425;
    D.Enter(4,v4);
    Exit;
  B425:
    D.Release(1);
    begin D.Step(427); goto B427 end;
  B427:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B428;
  var v1: LongInt;
  begin
    case PC of
      428: goto B428;
    else D.Trap('invalid continuation') end;
  B428:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B431, B444, B446, B454, B456, B467, B483, B488, B495, B497, B503, B509, B513, B519;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      431: goto B431;
      444: goto B444;
      446: goto B446;
      454: goto B454;
      456: goto B456;
      467: goto B467;
      483: goto B483;
      488: goto B488;
      495: goto B495;
      497: goto B497;
      503: goto B503;
      509: goto B509;
      513: goto B513;
      519: goto B519;
    else D.Trap('invalid continuation') end;
  B431:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(446); goto B446 end else begin D.Step(444); goto B444 end;
  B444:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B446:
    D.Words[D.Check(D.Frame^+6)] := 64;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(64 > v1);
    if v2=0 then begin D.Step(456); goto B456 end else begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(456); goto B456 end;
  B456:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(483); goto B483 end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(467); goto B467 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(519); goto B519 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(497); goto B497 end else begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 503;
    D.Invoke(D.Target(7),31);
    Exit;
  B503:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(513); goto B513 end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B513:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(483); goto B483 end;
  B519:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B521, B550, B556, B563, B569, B582, B585, B590, B593, B602, B603, B604, B609, B612, B618, B620, B623, B624, B627, B633, B635, B641, B646, B652, B657, B660, B666, B669, B673, B677, B683, B687, B693, B695, B701, B703, B709, B711, B717, B719, B723, B725, B728, B734, B736, B742, B747, B750, B753, B759, B761, B767, B772, B778, B783, B790, B796, B798, B804, B806, B809, B812, B815, B818, B821, B824, B827, B830, B836, B838, B844, B846, B852, B854, B860, B862, B868, B870, B873, B876, B879, B880, B883, B888, B890;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      521: goto B521;
      550: goto B550;
      556: goto B556;
      563: goto B563;
      569: goto B569;
      582: goto B582;
      585: goto B585;
      590: goto B590;
      593: goto B593;
      602: goto B602;
      603: goto B603;
      604: goto B604;
      609: goto B609;
      612: goto B612;
      618: goto B618;
      620: goto B620;
      623: goto B623;
      624: goto B624;
      627: goto B627;
      633: goto B633;
      635: goto B635;
      641: goto B641;
      646: goto B646;
      652: goto B652;
      657: goto B657;
      660: goto B660;
      666: goto B666;
      669: goto B669;
      673: goto B673;
      677: goto B677;
      683: goto B683;
      687: goto B687;
      693: goto B693;
      695: goto B695;
      701: goto B701;
      703: goto B703;
      709: goto B709;
      711: goto B711;
      717: goto B717;
      719: goto B719;
      723: goto B723;
      725: goto B725;
      728: goto B728;
      734: goto B734;
      736: goto B736;
      742: goto B742;
      747: goto B747;
      750: goto B750;
      753: goto B753;
      759: goto B759;
      761: goto B761;
      767: goto B767;
      772: goto B772;
      778: goto B778;
      783: goto B783;
      790: goto B790;
      796: goto B796;
      798: goto B798;
      804: goto B804;
      806: goto B806;
      809: goto B809;
      812: goto B812;
      815: goto B815;
      818: goto B818;
      821: goto B821;
      824: goto B824;
      827: goto B827;
      830: goto B830;
      836: goto B836;
      838: goto B838;
      844: goto B844;
      846: goto B846;
      852: goto B852;
      854: goto B854;
      860: goto B860;
      862: goto B862;
      868: goto B868;
      870: goto B870;
      873: goto B873;
      876: goto B876;
      879: goto B879;
      880: goto B880;
      883: goto B883;
      888: goto B888;
      890: goto B890;
    else D.Trap('invalid continuation') end;
  B521:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+38;
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Pool()+117;
    D.Words[D.Check(D.Frame^+16)] := v5;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(556); goto B556 end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(569); goto B569 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=78));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(879); goto B879 end else begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B585:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(593); goto B593 end else begin D.Step(590); goto B590 end;
  B590:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B602:
    PC := 603;
    D.Enter(2,D.Frame^);
    Exit;
  B603:
    D.ReturnFrame();
    Exit;
  B604:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(612); goto B612 end else begin D.Step(609); goto B609 end;
  B609:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B612:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(v1);
    PC := 618;
    D.Enter(5,D.Frame^);
    Exit;
  B618:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B620:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 623;
    D.Enter(7,D.Frame^);
    Exit;
  B623:
    D.ReturnFrame();
    Exit;
  B624:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(635); goto B635 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 633;
    D.Enter(1,D.Frame^);
    Exit;
  B633:
    begin D.Step(641); goto B641 end;
  B635:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 641;
    D.Enter(1,D.Frame^);
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(883); goto B883 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 34);
    if v2=0 then begin D.Step(657); goto B657 end else begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(660); goto B660 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    begin D.Step(660); goto B660 end;
  B660:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(669); goto B669 end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(677); goto B677 end else begin D.Step(673); goto B673 end;
  B673:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(719); goto B719 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B687:
    v1 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 693;
    D.Enter(1,D.Frame^);
    Exit;
  B693:
    begin D.Step(883); goto B883 end;
  B695:
    v1 := D.Pool()+12;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 701;
    D.Enter(1,D.Frame^);
    Exit;
  B701:
    begin D.Step(883); goto B883 end;
  B703:
    v1 := D.Pool()+15;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 709;
    D.Enter(1,D.Frame^);
    Exit;
  B709:
    begin D.Step(883); goto B883 end;
  B711:
    v1 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 717;
    D.Enter(1,D.Frame^);
    Exit;
  B717:
    begin D.Step(883); goto B883 end;
  B719:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B723:
    begin D.Step(883); goto B883 end;
  B725:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(736); goto B736 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 734;
    D.Enter(1,D.Frame^);
    Exit;
  B734:
    begin D.Step(742); goto B742 end;
  B736:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 742;
    D.Enter(1,D.Frame^);
    Exit;
  B742:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(883); goto B883 end;
  B747:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B750:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(761); goto B761 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Pool()+25;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 759;
    D.Enter(1,D.Frame^);
    Exit;
  B759:
    begin D.Step(767); goto B767 end;
  B761:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 767;
    D.Enter(1,D.Frame^);
    Exit;
  B767:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(883); goto B883 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(883); goto B883 end else begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    if v2=0 then begin D.Step(806); goto B806 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(798); goto B798 end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 796;
    D.Enter(1,D.Frame^);
    Exit;
  B796:
    begin D.Step(883); goto B883 end;
  B798:
    v1 := D.Pool()+31;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 804;
    D.Enter(1,D.Frame^);
    Exit;
  B804:
    begin D.Step(883); goto B883 end;
  B806:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B809:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B812:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B815:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B818:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B821:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B824:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B827:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B830:
    v1 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 836;
    D.Enter(1,D.Frame^);
    Exit;
  B836:
    begin D.Step(883); goto B883 end;
  B838:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 844;
    D.Enter(1,D.Frame^);
    Exit;
  B844:
    begin D.Step(883); goto B883 end;
  B846:
    v1 := D.Pool()+35;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 852;
    D.Enter(1,D.Frame^);
    Exit;
  B852:
    begin D.Step(883); goto B883 end;
  B854:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 860;
    D.Enter(1,D.Frame^);
    Exit;
  B860:
    begin D.Step(883); goto B883 end;
  B862:
    v1 := D.Pool()+37;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 868;
    D.Enter(1,D.Frame^);
    Exit;
  B868:
    begin D.Step(883); goto B883 end;
  B870:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B873:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B876:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B879:
    v1 := D.Argument();
    begin D.Step(880); goto B880 end;
  B880:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B883:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(890); goto B890 end else begin D.Step(888); goto B888 end;
  B888:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B890:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B894, B921, B924, B925, B942, B945, B955, B961, B967, B968;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      894: goto B894;
      921: goto B921;
      924: goto B924;
      925: goto B925;
      942: goto B942;
      945: goto B945;
      955: goto B955;
      961: goto B961;
      967: goto B967;
      968: goto B968;
    else D.Trap('invalid continuation') end;
  B894:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+121;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := Ord((v7>=0) and (v7<=7));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(967); goto B967 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B924:
    D.ReturnFrame();
    Exit;
  B925:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 942;
    D.Enter(3,D.Frame^);
    Exit;
  B942:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B945:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 955;
    D.Invoke(D.Target(7),33);
    Exit;
  B955:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B967:
    v1 := D.Argument();
    begin D.Step(968); goto B968 end;
  B968:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B969, B987, B993;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      969: goto B969;
      987: goto B987;
      993: goto B993;
    else D.Trap('invalid continuation') end;
  B969:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 987;
    D.Invoke(D.Target(2),34);
    Exit;
  B987:
    v1 := D.Argument();
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 993;
    D.Invoke(D.Target(7),3);
    Exit;
  B993:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B994, B1006, B1012, B1016, B1017, B1039, B1045, B1047, B1059;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      994: goto B994;
      1006: goto B1006;
      1012: goto B1012;
      1016: goto B1016;
      1017: goto B1017;
      1039: goto B1039;
      1045: goto B1045;
      1047: goto B1047;
      1059: goto B1059;
    else D.Trap('invalid continuation') end;
  B994:
    D.SaveValues();
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+129;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1006;
    D.Invoke(D.Target(7),1);
    Exit;
  B1006:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1012); goto B1012 end;
  B1012:
    v1 := D.ExternalWord(D.Target(7),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1016:
    PC := 1017;
    D.Enter(2,D.Frame^);
    Exit;
  B1017:
    v1 := D.Argument();
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+130;
    v6 := D.Token(0,8);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v6);
    PC := 1039;
    D.Invoke(D.Target(2),33);
    Exit;
  B1039:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(1047); goto B1047 end else begin D.Step(1045); goto B1045 end;
  B1045:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1047:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1059;
    D.Invoke(D.Target(6),4);
    Exit;
  B1059:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1060, B1069, B1080, B1084, B1100, B1111, B1115, B1121, B1152, B1155, B1158, B1163;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1060: goto B1060;
      1069: goto B1069;
      1080: goto B1080;
      1084: goto B1084;
      1100: goto B1100;
      1111: goto B1111;
      1115: goto B1115;
      1121: goto B1121;
      1152: goto B1152;
      1155: goto B1155;
      1158: goto B1158;
      1163: goto B1163;
    else D.Trap('invalid continuation') end;
  B1060:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1069); goto B1069 end;
  B1069:
    v1 := D.Pool()+131;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1080;
    D.Invoke(D.Target(9),5);
    Exit;
  B1080:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1084:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 7);
    if v6=0 then begin D.Step(1115); goto B1115 end else begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Pool()+137;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1111;
    D.Invoke(D.Target(9),5);
    Exit;
  B1111:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1115:
    v1 := D.Token(0,9);
    D.ResultWord(v1);
    PC := 1121;
    D.Invoke(D.Target(6),6);
    Exit;
  B1121:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(8),2);
    v8 := D.ExternalWord(D.Target(8),3);
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := LongInt(Int64(1) + (1));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1152;
    D.Enter(10,D.Frame^);
    Exit;
  B1152:
    PC := 1155;
    D.Invoke(D.Target(6),8);
    Exit;
  B1155:
    PC := 1158;
    D.Invoke(D.Target(4),1);
    Exit;
  B1158:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1163;
    D.Invoke(D.Target(4),9);
    Exit;
  B1163:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..55: Routine1;
    56..140: Routine2;
    216..235: Routine4;
    236..427: Routine5;
    428..428: Routine6;
    431..519: Routine7;
    521..890: Routine3;
    894..968: Routine8;
    969..993: Routine9;
    994..1059: Routine10;
    1060..1163: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

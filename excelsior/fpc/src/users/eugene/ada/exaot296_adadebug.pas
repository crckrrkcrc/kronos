unit ExAot296_adaDebug;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ada/adaDebug.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init296(var Image: TCodeModule);
procedure Run296(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init296(var Image: TCodeModule);
  const DataBytes: array[0..1631] of Byte = (
    97,100,97,68,101,98,117,103,0,0,0,0,37,56,36,104,32,32,32,32,32,32,32,32,32,32,32,32,0,0,0,0,
    37,45,50,48,115,0,0,0,32,32,0,0,111,112,101,114,97,116,111,114,32,0,0,0,114,101,116,117,114,110,32,0,
    58,61,32,0,112,114,111,99,101,100,117,114,101,32,0,0,32,46,32,0,97,114,114,97,121,32,0,0,63,63,63,0,
    92,110,0,0,101,110,117,109,101,114,97,116,105,111,110,32,37,51,100,32,98,105,116,115,0,0,0,0,32,115,105,103,
    110,101,100,0,32,117,110,105,118,101,114,115,97,108,0,0,105,110,116,101,103,101,114,32,32,32,32,32,37,51,100,32,
    98,105,116,115,0,0,0,0,32,115,105,103,110,101,100,0,32,117,110,105,118,101,114,115,97,108,0,0,102,108,111,97,
    116,32,32,32,32,32,32,32,37,51,100,32,98,105,116,115,44,32,37,51,100,32,100,105,103,105,116,115,44,32,37,51,
    100,32,100,101,108,116,97,0,32,117,110,105,118,101,114,115,97,108,0,0,97,114,114,97,121,32,0,0,32,32,37,51,
    100,46,46,37,51,100,0,0,32,111,102,32,37,100,32,98,105,116,115,0,114,101,99,111,114,100,32,37,51,100,32,98,
    105,116,115,0,102,105,101,108,100,32,37,51,100,32,98,105,116,115,44,32,37,51,100,32,111,102,115,44,32,116,121,112,
    101,32,0,0,118,97,114,105,97,98,108,101,32,0,0,0,44,32,37,49,100,0,0,0,44,32,37,36,56,104,0,0,
    44,32,37,36,56,104,0,0,102,117,110,99,116,105,111,110,0,0,0,0,92,110,0,0,112,97,99,107,97,103,101,0,
    92,110,0,0,115,117,98,116,121,112,101,32,37,36,56,104,46,46,37,36,56,104,44,32,116,121,112,101,32,0,0,0,
    116,121,112,101,32,0,0,0,92,110,0,0,32,1,0,0,80,1,0,0,128,1,0,0,168,1,0,0,250,1,0,0,
    233,2,0,0,233,2,0,0,214,2,0,0,190,2,0,0,36,2,0,0,96,2,0,0,233,2,0,0,12,2,0,0,
    143,2,0,0,233,2,0,0,124,0,0,0,183,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,
    208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,159,0,0,0,208,0,0,0,
    208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,
    208,0,0,0,208,0,0,0,208,0,0,0,195,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,
    208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,
    208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,
    208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,
    208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,
    171,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,208,0,0,0,147,0,0,0,103,37,100,0,
    105,37,100,0,114,37,100,0,111,37,100,0,110,111,112,92,110,0,0,0,99,97,108,108,32,37,53,100,32,91,37,36,
    56,104,93,92,110,0,0,0,115,101,116,32,104,105,32,0,44,32,37,36,56,104,92,110,0,0,0,0,98,114,97,110,
    99,104,32,105,110,116,101,103,101,114,0,0,98,114,97,110,99,104,32,102,108,111,97,116,32,32,0,0,98,114,97,110,
    99,104,32,99,111,45,99,112,117,32,0,0,116,114,97,112,32,32,32,105,110,116,101,103,101,114,0,0,37,36,56,104,
    92,110,0,0,32,78,0,0,32,67,0,0,32,86,0,0,32,90,0,0,32,94,78,0,32,94,67,0,32,94,86,0,
    32,94,90,0,32,97,108,119,97,121,115,0,32,63,63,63,0,0,0,0,32,37,51,100,32,91,37,36,56,104,93,0,
    44,32,97,110,110,117,97,108,92,110,0,0,92,110,0,0,115,116,111,114,101,0,0,0,108,111,97,100,0,0,0,0,
    100,111,117,98,108,101,0,0,99,111,45,99,112,117,0,0,102,112,117,0,113,117,101,117,101,92,110,0,115,116,97,116,
    117,115,92,110,0,0,0,0,114,101,103,92,110,0,0,0,115,116,111,114,101,0,0,0,108,111,97,100,0,0,0,0,
    32,117,110,115,105,103,110,101,100,0,0,0,32,115,105,103,110,101,100,0,32,100,111,117,98,108,101,32,119,111,114,100,
    0,0,0,0,32,119,111,114,100,0,0,0,32,104,97,108,102,32,119,111,114,100,0,0,32,98,121,116,101,0,0,0,
    32,97,108,116,101,114,110,97,116,101,0,0,32,40,32,0,43,32,37,100,32,41,0,0,32,43,32,0,32,41,0,0,
    32,45,62,32,0,0,0,0,92,110,0,0,97,110,100,0,111,114,32,0,120,111,114,0,97,100,100,0,115,117,98,0,
    115,104,105,102,116,0,0,0,116,97,103,103,101,100,0,0,114,101,97,100,0,0,0,0,119,114,105,116,101,0,0,0,
    37,36,56,104,92,110,0,0,32,110,111,116,0,0,0,0,32,115,101,116,32,67,67,0,32,101,120,116,101,110,100,101,
    100,0,0,0,32,115,101,116,32,67,67,0,32,114,105,103,104,116,0,0,32,108,101,102,116,0,0,0,32,97,114,105,
    116,104,109,101,116,105,99,0,32,108,111,103,105,99,97,108,0,0,0,0,32,115,117,98,0,0,0,0,32,97,100,100,
    0,0,0,0,44,32,116,114,97,112,32,111,110,32,111,118,101,114,102,108,111,119,0,0,63,63,63,0,32,116,114,98,
    0,0,0,0,32,119,105,109,0,0,0,0,32,112,115,114,0,0,0,0,32,121,0,0,106,115,114,0,32,97,110,110,
    117,97,108,32,97,110,110,117,97,108,0,0,32,97,110,110,117,97,108,0,114,101,115,116,111,114,101,0,115,97,118,101,
    0,0,0,0,32,32,0,0,32,37,100,0,32,32,0,0,32,45,62,32,0,0,0,0,92,110,0,0,107,7,0,0,
    143,7,0,0,179,7,0,0,237,7,0,0,28,8,0,0,40,8,0,0,106,8,0,0,152,8,0,0,199,6,0,0,
    213,6,0,0,227,6,0,0,241,6,0,0,255,6,0,0,13,7,0,0,27,7,0,0,41,7,0,0,45,7,0,0,
    59,7,0,0,73,7,0,0,77,7,0,0,97,4,0,0,109,4,0,0,121,4,0,0,133,4,0,0,145,4,0,0,
    157,4,0,0,169,4,0,0,181,4,0,0,206,4,0,0,206,4,0,0,206,4,0,0,206,4,0,0,206,4,0,0,
    206,4,0,0,206,4,0,0,193,4,0,0,51,4,0,0,64,4,0,0,64,4,0,0,64,4,0,0,15,4,0,0,
    27,4,0,0,39,4,0,0,39,9,0,0,244,2,0,0,82,3,0,0,65,0,0,0,24,0,0,0,252,2,0,0);

  begin with Image do begin
    Name := 'adaDebug'; Path := Name+'.pas';
    Pool := 402; Procs := 6; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 8; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
    Imports[2].Target := 546;
    Imports[3].Target := 716;
    Imports[4].Target := 547;
  end end;

procedure Run296(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B24, B31, B44, B47, B62;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      24: goto B24;
      31: goto B31;
      44: goto B44;
      47: goto B47;
      62: goto B62;
    else D.Trap('invalid continuation') end;
  B24:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(47); goto B47 end else begin D.Step(31); goto B31 end;
  B31:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 44;
    D.Invoke(D.Target(4),12);
    Exit;
  B44:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B47:
    v1 := D.Pool()+8;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (4));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 62;
    D.Invoke(D.Target(4),12);
    Exit;
  B62:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B65, B90, B100, B101, B109, B110, B111, B115, B116, B121, B124, B134, B144, B147, B157, B159, B169, B171, B181, B183, B193, B195, B205, B207, B208, B218, B231, B240, B249, B259, B267, B272, B276, B281, B288, B302, B308, B318, B323, B333, B336, B350, B356, B366, B371, B381, B384, B404, B411, B421, B424, B434, B447, B477, B488, B502, B506, B520, B524, B541, B546, B548, B558, B561, B574, B589, B604, B608, B618, B628, B635, B640, B644, B649, B655, B665, B675, B682, B687, B691, B696, B702, B719, B724, B726, B736, B739, B741, B745, B755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      65: goto B65;
      90: goto B90;
      100: goto B100;
      101: goto B101;
      109: goto B109;
      110: goto B110;
      111: goto B111;
      115: goto B115;
      116: goto B116;
      121: goto B121;
      124: goto B124;
      134: goto B134;
      144: goto B144;
      147: goto B147;
      157: goto B157;
      159: goto B159;
      169: goto B169;
      171: goto B171;
      181: goto B181;
      183: goto B183;
      193: goto B193;
      195: goto B195;
      205: goto B205;
      207: goto B207;
      208: goto B208;
      218: goto B218;
      231: goto B231;
      240: goto B240;
      249: goto B249;
      259: goto B259;
      267: goto B267;
      272: goto B272;
      276: goto B276;
      281: goto B281;
      288: goto B288;
      302: goto B302;
      308: goto B308;
      318: goto B318;
      323: goto B323;
      333: goto B333;
      336: goto B336;
      350: goto B350;
      356: goto B356;
      366: goto B366;
      371: goto B371;
      381: goto B381;
      384: goto B384;
      404: goto B404;
      411: goto B411;
      421: goto B421;
      424: goto B424;
      434: goto B434;
      447: goto B447;
      477: goto B477;
      488: goto B488;
      502: goto B502;
      506: goto B506;
      520: goto B520;
      524: goto B524;
      541: goto B541;
      546: goto B546;
      548: goto B548;
      558: goto B558;
      561: goto B561;
      574: goto B574;
      589: goto B589;
      604: goto B604;
      608: goto B608;
      618: goto B618;
      628: goto B628;
      635: goto B635;
      640: goto B640;
      644: goto B644;
      649: goto B649;
      655: goto B655;
      665: goto B665;
      675: goto B675;
      682: goto B682;
      687: goto B687;
      691: goto B691;
      696: goto B696;
      702: goto B702;
      719: goto B719;
      724: goto B724;
      726: goto B726;
      736: goto B736;
      739: goto B739;
      741: goto B741;
      745: goto B745;
      755: goto B755;
    else D.Trap('invalid continuation') end;
  B65:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+107;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Pool()+123;
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(109); goto B109 end else begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Pool()+10;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 100;
    D.Invoke(D.Target(4),12);
    Exit;
  B100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(90); goto B90 end else begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(110); goto B110 end;
  B110:
    PC := 111;
    D.Enter(4,D.Frame^);
    Exit;
  B111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=15));
    if v2=0 then begin D.Step(741); goto B741 end else begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B124:
    v1 := D.Pool()+11;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 134;
    D.Invoke(D.Target(4),12);
    Exit;
  B134:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(207); goto B207 end else begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B147:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 157;
    D.Invoke(D.Target(4),12);
    Exit;
  B157:
    begin D.Step(218); goto B218 end;
  B159:
    v1 := D.Pool()+16;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 169;
    D.Invoke(D.Target(4),12);
    Exit;
  B169:
    begin D.Step(218); goto B218 end;
  B171:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 181;
    D.Invoke(D.Target(4),12);
    Exit;
  B181:
    begin D.Step(218); goto B218 end;
  B183:
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 193;
    D.Invoke(D.Target(4),12);
    Exit;
  B193:
    begin D.Step(218); goto B218 end;
  B195:
    v1 := D.Pool()+21;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 205;
    D.Invoke(D.Target(4),12);
    Exit;
  B205:
    begin D.Step(218); goto B218 end;
  B207:
    v1 := D.Argument();
    begin D.Step(208); goto B208 end;
  B208:
    v1 := D.Pool()+23;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 218;
    D.Invoke(D.Target(4),12);
    Exit;
  B218:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(249); goto B249 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    PC := 240;
    D.Enter(4,D.Frame^);
    Exit;
  B240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(231); goto B231 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Pool()+24;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 259;
    D.Invoke(D.Target(4),12);
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+42)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(281); goto B281 end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 276;
    D.Enter(3,v2);
    Exit;
  B276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(267); goto B267 end;
  B281:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(745); goto B745 end;
  B288:
    v1 := D.Pool()+25;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 302;
    D.Invoke(D.Target(4),12);
    Exit;
  B302:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(318); goto B318 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Pool()+31;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 318;
    D.Invoke(D.Target(4),12);
    Exit;
  B318:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(745); goto B745 end else begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Pool()+33;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 333;
    D.Invoke(D.Target(4),12);
    Exit;
  B333:
    begin D.Step(745); goto B745 end;
  B336:
    v1 := D.Pool()+36;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 350;
    D.Invoke(D.Target(4),12);
    Exit;
  B350:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(366); goto B366 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Pool()+42;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 366;
    D.Invoke(D.Target(4),12);
    Exit;
  B366:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(745); goto B745 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Pool()+44;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 381;
    D.Invoke(D.Target(4),12);
    Exit;
  B381:
    begin D.Step(745); goto B745 end;
  B384:
    v1 := D.Pool()+47;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 404;
    D.Invoke(D.Target(4),12);
    Exit;
  B404:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(745); goto B745 end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Pool()+58;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 421;
    D.Invoke(D.Target(4),12);
    Exit;
  B421:
    begin D.Step(745); goto B745 end;
  B424:
    v1 := D.Pool()+61;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 434;
    D.Invoke(D.Target(4),12);
    Exit;
  B434:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(488); goto B488 end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Pool()+63;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    D.Store(v12);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 477;
    D.Invoke(D.Target(4),12);
    Exit;
  B477:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(447); goto B447 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Pool()+66;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+41)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 502;
    D.Invoke(D.Target(4),12);
    Exit;
  B502:
    D.Release(1);
    begin D.Step(745); goto B745 end;
  B506:
    v1 := D.Pool()+69;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+41)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 520;
    D.Invoke(D.Target(4),12);
    Exit;
  B520:
    D.Release(1);
    begin D.Step(745); goto B745 end;
  B524:
    v1 := D.Pool()+73;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 541;
    D.Invoke(D.Target(4),12);
    Exit;
  B541:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 546;
    D.Enter(4,D.Frame^);
    Exit;
  B546:
    begin D.Step(745); goto B745 end;
  B548:
    v1 := D.Pool()+81;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 558;
    D.Invoke(D.Target(4),12);
    Exit;
  B558:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 561;
    D.Enter(4,D.Frame^);
    Exit;
  B561:
    v1 := D.Pool()+84;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 574;
    D.Invoke(D.Target(4),12);
    Exit;
  B574:
    D.Release(1);
    v1 := D.Pool()+86;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 589;
    D.Invoke(D.Target(4),12);
    Exit;
  B589:
    D.Release(1);
    v1 := D.Pool()+88;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 604;
    D.Invoke(D.Target(4),12);
    Exit;
  B604:
    D.Release(1);
    begin D.Step(745); goto B745 end;
  B608:
    v1 := D.Pool()+90;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 618;
    D.Invoke(D.Target(4),12);
    Exit;
  B618:
    v1 := D.Pool()+93;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 628;
    D.Invoke(D.Target(4),12);
    Exit;
  B628:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(649); goto B649 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 644;
    D.Enter(3,v2);
    Exit;
  B644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(635); goto B635 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(745); goto B745 end;
  B655:
    v1 := D.Pool()+94;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 665;
    D.Invoke(D.Target(4),12);
    Exit;
  B665:
    v1 := D.Pool()+96;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 675;
    D.Invoke(D.Target(4),12);
    Exit;
  B675:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(696); goto B696 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 691;
    D.Enter(3,v2);
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(682); goto B682 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(745); goto B745 end;
  B702:
    v1 := D.Pool()+97;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 719;
    D.Invoke(D.Target(4),12);
    Exit;
  B719:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 724;
    D.Enter(4,D.Frame^);
    Exit;
  B724:
    begin D.Step(745); goto B745 end;
  B726:
    v1 := D.Pool()+104;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 736;
    D.Invoke(D.Target(4),12);
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 739;
    D.Enter(4,D.Frame^);
    Exit;
  B739:
    begin D.Step(745); goto B745 end;
  B741:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B745:
    v1 := D.Pool()+106;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 755;
    D.Invoke(D.Target(4),12);
    Exit;
  B755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B756, B763;
  var v1, v2: LongInt;
  begin
    case PC of
      756: goto B756;
      763: goto B763;
    else D.Trap('invalid continuation') end;
  B756:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 763;
    D.Enter(3,D.Frame^);
    Exit;
  B763:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B764, B770, B782, B785, B791, B805, B808, B814, B829, B832, B847;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      764: goto B764;
      770: goto B770;
      782: goto B782;
      785: goto B785;
      791: goto B791;
      805: goto B805;
      808: goto B808;
      814: goto B814;
      829: goto B829;
      832: goto B832;
      847: goto B847;
    else D.Trap('invalid continuation') end;
  B764:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 8);
    if v3=0 then begin D.Step(785); goto B785 end else begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Pool()+191;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 782;
    D.Invoke(D.Target(4),12);
    Exit;
  B782:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(808); goto B808 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Pool()+192;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (8));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 805;
    D.Invoke(D.Target(4),12);
    Exit;
  B805:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 24);
    if v2=0 then begin D.Step(832); goto B832 end else begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Pool()+193;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (16));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 829;
    D.Invoke(D.Target(4),12);
    Exit;
  B829:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B832:
    v1 := D.Pool()+194;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (24));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 847;
    D.Invoke(D.Target(4),12);
    Exit;
  B847:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B850, B876, B886, B887, B900, B906, B916, B924, B943, B946, B961, B971, B982, B1002, B1005, B1021, B1036, B1039, B1049, B1051, B1061, B1063, B1073, B1075, B1085, B1087, B1088, B1100, B1103, B1118, B1121, B1131, B1133, B1143, B1145, B1155, B1157, B1167, B1169, B1179, B1181, B1191, B1193, B1203, B1205, B1215, B1217, B1227, B1229, B1230, B1240, B1246, B1256, B1264, B1282, B1290, B1300, B1301, B1311, B1312, B1328, B1334, B1340, B1350, B1352, B1362, B1368, B1378, B1384, B1394, B1396, B1406, B1412, B1422, B1423, B1429, B1439, B1440, B1450, B1451, B1457, B1467, B1469, B1479, B1485, B1495, B1497, B1507, B1513, B1519, B1529, B1531, B1541, B1543, B1549, B1559;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      850: goto B850;
      876: goto B876;
      886: goto B886;
      887: goto B887;
      900: goto B900;
      906: goto B906;
      916: goto B916;
      924: goto B924;
      943: goto B943;
      946: goto B946;
      961: goto B961;
      971: goto B971;
      982: goto B982;
      1002: goto B1002;
      1005: goto B1005;
      1021: goto B1021;
      1036: goto B1036;
      1039: goto B1039;
      1049: goto B1049;
      1051: goto B1051;
      1061: goto B1061;
      1063: goto B1063;
      1073: goto B1073;
      1075: goto B1075;
      1085: goto B1085;
      1087: goto B1087;
      1088: goto B1088;
      1100: goto B1100;
      1103: goto B1103;
      1118: goto B1118;
      1121: goto B1121;
      1131: goto B1131;
      1133: goto B1133;
      1143: goto B1143;
      1145: goto B1145;
      1155: goto B1155;
      1157: goto B1157;
      1167: goto B1167;
      1169: goto B1169;
      1179: goto B1179;
      1181: goto B1181;
      1191: goto B1191;
      1193: goto B1193;
      1203: goto B1203;
      1205: goto B1205;
      1215: goto B1215;
      1217: goto B1217;
      1227: goto B1227;
      1229: goto B1229;
      1230: goto B1230;
      1240: goto B1240;
      1246: goto B1246;
      1256: goto B1256;
      1264: goto B1264;
      1282: goto B1282;
      1290: goto B1290;
      1300: goto B1300;
      1301: goto B1301;
      1311: goto B1311;
      1312: goto B1312;
      1328: goto B1328;
      1334: goto B1334;
      1340: goto B1340;
      1350: goto B1350;
      1352: goto B1352;
      1362: goto B1362;
      1368: goto B1368;
      1378: goto B1378;
      1384: goto B1384;
      1394: goto B1394;
      1396: goto B1396;
      1406: goto B1406;
      1412: goto B1412;
      1422: goto B1422;
      1423: goto B1423;
      1429: goto B1429;
      1439: goto B1439;
      1440: goto B1440;
      1450: goto B1450;
      1451: goto B1451;
      1457: goto B1457;
      1467: goto B1467;
      1469: goto B1469;
      1479: goto B1479;
      1485: goto B1485;
      1495: goto B1495;
      1497: goto B1497;
      1507: goto B1507;
      1513: goto B1513;
      1519: goto B1519;
      1529: goto B1529;
      1531: goto B1531;
      1541: goto B1541;
      1543: goto B1543;
      1549: goto B1549;
      1559: goto B1559;
    else D.Trap('invalid continuation') end;
  B850:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+359;
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Pool()+367;
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Pool()+379;
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Pool()+395;
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(887); goto B887 end else begin D.Step(876); goto B876 end;
  B876:
    v1 := D.Pool()+195;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 886;
    D.Invoke(D.Target(4),12);
    Exit;
  B886:
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (-1073741824);
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(946); goto B946 end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(29)<32) and Odd(Cardinal(v1) shr (29 and 31)));
    if v2=0 then begin D.Step(916); goto B916 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-1073741824);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(924); goto B924 end;
  B916:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (-1073741824);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Pool()+197;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 943;
    D.Invoke(D.Target(4),12);
    Exit;
  B943:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (-1044381696);
    v3 := Ord(v2 = 1103101952);
    if v3=0 then begin D.Step(1005); goto B1005 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Pool()+202;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 971;
    D.Invoke(D.Target(4),12);
    Exit;
  B971:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1040187392);
    v3 := LongInt(RorDWord(Cardinal(v2),25 and 31));
    D.ResultWord(v3);
    PC := 982;
    D.Enter(5,D.Frame^);
    Exit;
  B982:
    v1 := D.Pool()+204;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and (4194303);
    v5 := LongInt(RolDWord(Cardinal(v4),10 and 31));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1002;
    D.Invoke(D.Target(4),12);
    Exit;
  B1002:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (-1073741824);
    v3 := Ord(v2 = 1073741824);
    if v3=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (29360128);
    v3 := LongInt(RorDWord(Cardinal(v2),22 and 31));
    v4 := Ord((v3>=0) and (v3<=6));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1039:
    v1 := D.Pool()+207;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1049;
    D.Invoke(D.Target(4),12);
    Exit;
  B1049:
    begin D.Step(1103); goto B1103 end;
  B1051:
    v1 := D.Pool()+211;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1061;
    D.Invoke(D.Target(4),12);
    Exit;
  B1061:
    begin D.Step(1103); goto B1103 end;
  B1063:
    v1 := D.Pool()+215;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1073;
    D.Invoke(D.Target(4),12);
    Exit;
  B1073:
    begin D.Step(1103); goto B1103 end;
  B1075:
    v1 := D.Pool()+219;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1085;
    D.Invoke(D.Target(4),12);
    Exit;
  B1085:
    begin D.Step(1103); goto B1103 end;
  B1087:
    v1 := D.Argument();
    begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Pool()+223;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1100;
    D.Invoke(D.Target(4),12);
    Exit;
  B1100:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (503316480);
    v3 := LongInt(RorDWord(Cardinal(v2),25 and 31));
    v4 := Ord((v3>=0) and (v3<=15));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1229); goto B1229 end else begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1121:
    v1 := D.Pool()+225;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1131;
    D.Invoke(D.Target(4),12);
    Exit;
  B1131:
    begin D.Step(1240); goto B1240 end;
  B1133:
    v1 := D.Pool()+226;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1143;
    D.Invoke(D.Target(4),12);
    Exit;
  B1143:
    begin D.Step(1240); goto B1240 end;
  B1145:
    v1 := D.Pool()+227;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1155;
    D.Invoke(D.Target(4),12);
    Exit;
  B1155:
    begin D.Step(1240); goto B1240 end;
  B1157:
    v1 := D.Pool()+228;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1167;
    D.Invoke(D.Target(4),12);
    Exit;
  B1167:
    begin D.Step(1240); goto B1240 end;
  B1169:
    v1 := D.Pool()+229;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1179;
    D.Invoke(D.Target(4),12);
    Exit;
  B1179:
    begin D.Step(1240); goto B1240 end;
  B1181:
    v1 := D.Pool()+230;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1191;
    D.Invoke(D.Target(4),12);
    Exit;
  B1191:
    begin D.Step(1240); goto B1240 end;
  B1193:
    v1 := D.Pool()+231;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1203;
    D.Invoke(D.Target(4),12);
    Exit;
  B1203:
    begin D.Step(1240); goto B1240 end;
  B1205:
    v1 := D.Pool()+232;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1215;
    D.Invoke(D.Target(4),12);
    Exit;
  B1215:
    begin D.Step(1240); goto B1240 end;
  B1217:
    v1 := D.Pool()+233;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1227;
    D.Invoke(D.Target(4),12);
    Exit;
  B1227:
    begin D.Step(1240); goto B1240 end;
  B1229:
    v1 := D.Argument();
    begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Pool()+235;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1240;
    D.Invoke(D.Target(4),12);
    Exit;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    if v2=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1246); goto B1246 end;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-4194304);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1264); goto B1264 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (-4194304);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Pool()+237;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1282;
    D.Invoke(D.Target(4),12);
    Exit;
  B1282:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(29)<32) and Odd(Cardinal(v1) shr (29 and 31)));
    if v2=0 then begin D.Step(1301); goto B1301 end else begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Pool()+240;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1300;
    D.Invoke(D.Target(4),12);
    Exit;
  B1300:
    D.ReturnFrame();
    Exit;
  B1301:
    v1 := D.Pool()+243;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1311;
    D.Invoke(D.Target(4),12);
    Exit;
  B1311:
    D.ReturnFrame();
    Exit;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (-1073741824);
    v3 := Ord(v2 = -1073741824);
    if v3=0 then begin PC := 1706; Exit end else begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(24)<32) and Odd(Cardinal(v1) shr (24 and 31)));
    if v2=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1340); goto B1340 end;
  B1340:
    v1 := D.Pool()+244;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1350;
    D.Invoke(D.Target(4),12);
    Exit;
  B1350:
    begin D.Step(1362); goto B1362 end;
  B1352:
    v1 := D.Pool()+246;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1362;
    D.Invoke(D.Target(4),12);
    Exit;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(22)<32) and Odd(Cardinal(v1) shr (22 and 31)));
    if v2=0 then begin D.Step(1378); goto B1378 end else begin D.Step(1368); goto B1368 end;
  B1368:
    v1 := D.Pool()+248;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1378;
    D.Invoke(D.Target(4),12);
    Exit;
  B1378:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    if v2=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Pool()+250;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1394;
    D.Invoke(D.Target(4),12);
    Exit;
  B1394:
    begin D.Step(1406); goto B1406 end;
  B1396:
    v1 := D.Pool()+252;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1406;
    D.Invoke(D.Target(4),12);
    Exit;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(20)<32) and Odd(Cardinal(v1) shr (20 and 31)));
    if v2=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1412); goto B1412 end;
  B1412:
    v1 := D.Pool()+253;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1422;
    D.Invoke(D.Target(4),12);
    Exit;
  B1422:
    D.ReturnFrame();
    Exit;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(19)<32) and Odd(Cardinal(v1) shr (19 and 31)));
    if v2=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Pool()+255;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1439;
    D.Invoke(D.Target(4),12);
    Exit;
  B1439:
    D.ReturnFrame();
    Exit;
  B1440:
    v1 := D.Pool()+258;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1450;
    D.Invoke(D.Target(4),12);
    Exit;
  B1450:
    D.ReturnFrame();
    Exit;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin D.Step(1469); goto B1469 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Pool()+260;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1467;
    D.Invoke(D.Target(4),12);
    Exit;
  B1467:
    begin D.Step(1479); goto B1479 end;
  B1469:
    v1 := D.Pool()+262;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1479;
    D.Invoke(D.Target(4),12);
    Exit;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(22)<32) and Odd(Cardinal(v1) shr (22 and 31)));
    if v2=0 then begin D.Step(1497); goto B1497 end else begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Pool()+264;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1495;
    D.Invoke(D.Target(4),12);
    Exit;
  B1495:
    begin D.Step(1507); goto B1507 end;
  B1497:
    v1 := D.Pool()+267;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1507;
    D.Invoke(D.Target(4),12);
    Exit;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(20)<32) and Odd(Cardinal(v1) shr (20 and 31)));
    if v2=0 then begin D.Step(1531); goto B1531 end else begin D.Step(1519); goto B1519 end;
  B1519:
    v1 := D.Pool()+269;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1529;
    D.Invoke(D.Target(4),12);
    Exit;
  B1529:
    begin PC := 1571; Exit end;
  B1531:
    v1 := D.Pool()+273;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1541;
    D.Invoke(D.Target(4),12);
    Exit;
  B1541:
    begin PC := 1571; Exit end;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(20)<32) and Odd(Cardinal(v1) shr (20 and 31)));
    if v2=0 then begin PC := 1561; Exit end else begin D.Step(1549); goto B1549 end;
  B1549:
    v1 := D.Pool()+275;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1559;
    D.Invoke(D.Target(4),12);
    Exit;
  B1559:
    begin PC := 1571; Exit end;
  end;
  procedure Routine2_1;
  label B1561, B1571, B1577, B1587, B1597, B1607, B1612, B1617, B1626, B1633, B1645, B1649, B1659, B1664, B1674, B1684, B1695, B1705, B1706, B1717, B1732, B1735, B1747, B1749, B1761, B1763, B1775, B1777, B1789, B1791, B1803, B1805, B1817, B1819, B1831, B1833, B1837, B1849, B1851, B1863, B1865, B1869, B1873, B1886, B1889, B1896, B1899, B1905, B1915, B1922, B1932, B1935, B1941, B1951, B1958, B1968, B1971, B1977, B1987, B1989, B1999, B2005, B2015, B2017, B2027, B2029, B2035, B2045, B2047, B2057, B2063, B2074, B2076, B2086, B2088, B2094, B2100, B2110, B2112, B2122, B2124, B2130, B2140, B2142, B2152, B2154, B2164, B2170, B2180, B2182, B2188, B2198, B2200, B2206, B2216, B2218;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1561: goto B1561;
      1571: goto B1571;
      1577: goto B1577;
      1587: goto B1587;
      1597: goto B1597;
      1607: goto B1607;
      1612: goto B1612;
      1617: goto B1617;
      1626: goto B1626;
      1633: goto B1633;
      1645: goto B1645;
      1649: goto B1649;
      1659: goto B1659;
      1664: goto B1664;
      1674: goto B1674;
      1684: goto B1684;
      1695: goto B1695;
      1705: goto B1705;
      1706: goto B1706;
      1717: goto B1717;
      1732: goto B1732;
      1735: goto B1735;
      1747: goto B1747;
      1749: goto B1749;
      1761: goto B1761;
      1763: goto B1763;
      1775: goto B1775;
      1777: goto B1777;
      1789: goto B1789;
      1791: goto B1791;
      1803: goto B1803;
      1805: goto B1805;
      1817: goto B1817;
      1819: goto B1819;
      1831: goto B1831;
      1833: goto B1833;
      1837: goto B1837;
      1849: goto B1849;
      1851: goto B1851;
      1863: goto B1863;
      1865: goto B1865;
      1869: goto B1869;
      1873: goto B1873;
      1886: goto B1886;
      1889: goto B1889;
      1896: goto B1896;
      1899: goto B1899;
      1905: goto B1905;
      1915: goto B1915;
      1922: goto B1922;
      1932: goto B1932;
      1935: goto B1935;
      1941: goto B1941;
      1951: goto B1951;
      1958: goto B1958;
      1968: goto B1968;
      1971: goto B1971;
      1977: goto B1977;
      1987: goto B1987;
      1989: goto B1989;
      1999: goto B1999;
      2005: goto B2005;
      2015: goto B2015;
      2017: goto B2017;
      2027: goto B2027;
      2029: goto B2029;
      2035: goto B2035;
      2045: goto B2045;
      2047: goto B2047;
      2057: goto B2057;
      2063: goto B2063;
      2074: goto B2074;
      2076: goto B2076;
      2086: goto B2086;
      2088: goto B2088;
      2094: goto B2094;
      2100: goto B2100;
      2110: goto B2110;
      2112: goto B2112;
      2122: goto B2122;
      2124: goto B2124;
      2130: goto B2130;
      2140: goto B2140;
      2142: goto B2142;
      2152: goto B2152;
      2154: goto B2154;
      2164: goto B2164;
      2170: goto B2170;
      2180: goto B2180;
      2182: goto B2182;
      2188: goto B2188;
      2198: goto B2198;
      2200: goto B2200;
      2206: goto B2206;
      2216: goto B2216;
      2218: goto B2218;
    else D.Trap('invalid continuation') end;
  B1561:
    v1 := D.Pool()+278;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1571;
    D.Invoke(D.Target(4),12);
    Exit;
  B1571:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(19)<32) and Odd(Cardinal(v1) shr (19 and 31)));
    if v2=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1577); goto B1577 end;
  B1577:
    v1 := D.Pool()+280;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1587;
    D.Invoke(D.Target(4),12);
    Exit;
  B1587:
    v1 := D.Pool()+283;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1597;
    D.Invoke(D.Target(4),12);
    Exit;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (507904);
    v3 := LongInt(RorDWord(Cardinal(v2),14 and 31));
    D.ResultWord(v3);
    PC := 1607;
    D.Enter(5,D.Frame^);
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(13)<32) and Odd(Cardinal(v1) shr (13 and 31)));
    if v2=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(12)<32) and Odd(Cardinal(v1) shr (12 and 31)));
    if v2=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(8192);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1633); goto B1633 end;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(8192);
    v3 := v1 and not (v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Pool()+284;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1645;
    D.Invoke(D.Target(4),12);
    Exit;
  B1645:
    D.Release(1);
    begin D.Step(1674); goto B1674 end;
  B1649:
    v1 := D.Pool()+286;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1659;
    D.Invoke(D.Target(4),12);
    Exit;
  B1659:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (31);
    D.ResultWord(v2);
    PC := 1664;
    D.Enter(5,D.Frame^);
    Exit;
  B1664:
    v1 := D.Pool()+287;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1674;
    D.Invoke(D.Target(4),12);
    Exit;
  B1674:
    v1 := D.Pool()+288;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1684;
    D.Invoke(D.Target(4),12);
    Exit;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1040187392);
    v3 := LongInt(RorDWord(Cardinal(v2),25 and 31));
    D.ResultWord(v3);
    PC := 1695;
    D.Enter(5,D.Frame^);
    Exit;
  B1695:
    v1 := D.Pool()+290;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1705;
    D.Invoke(D.Target(4),12);
    Exit;
  B1705:
    D.ReturnFrame();
    Exit;
  B1706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (-1073741824);
    v3 := Ord(v2=0);
    if v3=0 then begin PC := 2342; Exit end else begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (7864320);
    v3 := LongInt(RorDWord(Cardinal(v2),19 and 31));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1735:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Pool()+291;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1747;
    D.Invoke(D.Target(4),12);
    Exit;
  B1747:
    begin D.Step(1889); goto B1889 end;
  B1749:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Pool()+292;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1761;
    D.Invoke(D.Target(4),12);
    Exit;
  B1761:
    begin D.Step(1889); goto B1889 end;
  B1763:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Pool()+293;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1775;
    D.Invoke(D.Target(4),12);
    Exit;
  B1775:
    begin D.Step(1889); goto B1889 end;
  B1777:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Pool()+294;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1789;
    D.Invoke(D.Target(4),12);
    Exit;
  B1789:
    begin D.Step(1889); goto B1889 end;
  B1791:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Pool()+295;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1803;
    D.Invoke(D.Target(4),12);
    Exit;
  B1803:
    begin D.Step(1889); goto B1889 end;
  B1805:
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Pool()+296;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1817;
    D.Invoke(D.Target(4),12);
    Exit;
  B1817:
    begin D.Step(1889); goto B1889 end;
  B1819:
    D.Words[D.Check(D.Frame^+8)] := 3;
    v1 := D.Pool()+298;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1831;
    D.Invoke(D.Target(4),12);
    Exit;
  B1831:
    begin D.Step(1889); goto B1889 end;
  B1833:
    D.Words[D.Check(D.Frame^+8)] := 4;
    begin D.Step(1889); goto B1889 end;
  B1837:
    D.Words[D.Check(D.Frame^+8)] := 5;
    v1 := D.Pool()+300;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1849;
    D.Invoke(D.Target(4),12);
    Exit;
  B1849:
    begin D.Step(1889); goto B1889 end;
  B1851:
    D.Words[D.Check(D.Frame^+8)] := 5;
    v1 := D.Pool()+302;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1863;
    D.Invoke(D.Target(4),12);
    Exit;
  B1863:
    begin D.Step(1889); goto B1889 end;
  B1865:
    D.Words[D.Check(D.Frame^+8)] := 6;
    begin D.Step(1889); goto B1889 end;
  B1869:
    D.Words[D.Check(D.Frame^+8)] := 7;
    begin D.Step(1889); goto B1889 end;
  B1873:
    v1 := D.Argument();
    v2 := D.Pool()+304;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1886;
    D.Invoke(D.Target(4),12);
    Exit;
  B1886:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1889:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin PC := 2230; Exit end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(24)<32) and Odd(Cardinal(v1) shr (24 and 31)));
    if v2=0 then begin D.Step(1915); goto B1915 end else begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Pool()+306;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1915;
    D.Invoke(D.Target(4),12);
    Exit;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin PC := 2234; Exit end else begin D.Step(1922); goto B1922 end;
  B1922:
    v1 := D.Pool()+308;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1932;
    D.Invoke(D.Target(4),12);
    Exit;
  B1932:
    begin PC := 2234; Exit end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(24)<32) and Odd(Cardinal(v1) shr (24 and 31)));
    if v2=0 then begin D.Step(1951); goto B1951 end else begin D.Step(1941); goto B1941 end;
  B1941:
    v1 := D.Pool()+310;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1951;
    D.Invoke(D.Target(4),12);
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin PC := 2234; Exit end else begin D.Step(1958); goto B1958 end;
  B1958:
    v1 := D.Pool()+313;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1968;
    D.Invoke(D.Target(4),12);
    Exit;
  B1968:
    begin PC := 2234; Exit end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(24)<32) and Odd(Cardinal(v1) shr (24 and 31)));
    if v2=0 then begin D.Step(1989); goto B1989 end else begin D.Step(1977); goto B1977 end;
  B1977:
    v1 := D.Pool()+315;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1987;
    D.Invoke(D.Target(4),12);
    Exit;
  B1987:
    begin D.Step(1999); goto B1999 end;
  B1989:
    v1 := D.Pool()+317;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1999;
    D.Invoke(D.Target(4),12);
    Exit;
  B1999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin D.Step(2017); goto B2017 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Pool()+319;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2015;
    D.Invoke(D.Target(4),12);
    Exit;
  B2015:
    begin PC := 2234; Exit end;
  B2017:
    v1 := D.Pool()+322;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2027;
    D.Invoke(D.Target(4),12);
    Exit;
  B2027:
    begin PC := 2234; Exit end;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(24)<32) and Odd(Cardinal(v1) shr (24 and 31)));
    if v2=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2035); goto B2035 end;
  B2035:
    v1 := D.Pool()+325;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2045;
    D.Invoke(D.Target(4),12);
    Exit;
  B2045:
    begin D.Step(2057); goto B2057 end;
  B2047:
    v1 := D.Pool()+327;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2057;
    D.Invoke(D.Target(4),12);
    Exit;
  B2057:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin PC := 2234; Exit end else begin D.Step(2063); goto B2063 end;
  B2063:
    v1 := D.Pool()+329;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2074;
    D.Invoke(D.Target(4),12);
    Exit;
  B2074:
    begin PC := 2234; Exit end;
  B2076:
    v1 := D.Pool()+334;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2086;
    D.Invoke(D.Target(4),12);
    Exit;
  B2086:
    begin PC := 2234; Exit end;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(24)<32) and Odd(Cardinal(v1) shr (24 and 31)));
    if v2=0 then begin D.Step(2124); goto B2124 end else begin D.Step(2094); goto B2094 end;
  B2094:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2100); goto B2100 end;
  B2100:
    v1 := D.Pool()+335;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2110;
    D.Invoke(D.Target(4),12);
    Exit;
  B2110:
    begin PC := 2234; Exit end;
  B2112:
    v1 := D.Pool()+337;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2122;
    D.Invoke(D.Target(4),12);
    Exit;
  B2122:
    begin PC := 2234; Exit end;
  B2124:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin D.Step(2142); goto B2142 end else begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.Pool()+339;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2140;
    D.Invoke(D.Target(4),12);
    Exit;
  B2140:
    begin PC := 2234; Exit end;
  B2142:
    v1 := D.Pool()+341;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2152;
    D.Invoke(D.Target(4),12);
    Exit;
  B2152:
    begin PC := 2234; Exit end;
  B2154:
    v1 := D.Pool()+342;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2164;
    D.Invoke(D.Target(4),12);
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(24)<32) and Odd(Cardinal(v1) shr (24 and 31)));
    if v2=0 then begin D.Step(2182); goto B2182 end else begin D.Step(2170); goto B2170 end;
  B2170:
    v1 := D.Pool()+343;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2180;
    D.Invoke(D.Target(4),12);
    Exit;
  B2180:
    begin PC := 2234; Exit end;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin PC := 2234; Exit end else begin D.Step(2188); goto B2188 end;
  B2188:
    v1 := D.Pool()+347;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2198;
    D.Invoke(D.Target(4),12);
    Exit;
  B2198:
    begin PC := 2234; Exit end;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    if v2=0 then begin D.Step(2218); goto B2218 end else begin D.Step(2206); goto B2206 end;
  B2206:
    v1 := D.Pool()+349;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2216;
    D.Invoke(D.Target(4),12);
    Exit;
  B2216:
    begin PC := 2234; Exit end;
  B2218:
    v1 := D.Pool()+351;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2228;
    D.Invoke(D.Target(4),12);
    Exit;
  end;
  procedure Routine2_2;
  label B2228, B2230, B2234, B2244, B2254, B2259, B2264, B2273, B2280, B2292, B2296, B2306, B2311, B2321, B2332, B2342;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2228: goto B2228;
      2230: goto B2230;
      2234: goto B2234;
      2244: goto B2244;
      2254: goto B2254;
      2259: goto B2259;
      2264: goto B2264;
      2273: goto B2273;
      2280: goto B2280;
      2292: goto B2292;
      2296: goto B2296;
      2306: goto B2306;
      2311: goto B2311;
      2321: goto B2321;
      2332: goto B2332;
      2342: goto B2342;
    else D.Trap('invalid continuation') end;
  B2228:
    begin D.Step(2234); goto B2234 end;
  B2230:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2234:
    v1 := D.Pool()+353;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2244;
    D.Invoke(D.Target(4),12);
    Exit;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (507904);
    v3 := LongInt(RorDWord(Cardinal(v2),14 and 31));
    D.ResultWord(v3);
    PC := 2254;
    D.Enter(5,D.Frame^);
    Exit;
  B2254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(13)<32) and Odd(Cardinal(v1) shr (13 and 31)));
    if v2=0 then begin D.Step(2296); goto B2296 end else begin D.Step(2259); goto B2259 end;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(12)<32) and Odd(Cardinal(v1) shr (12 and 31)));
    if v2=0 then begin D.Step(2273); goto B2273 end else begin D.Step(2264); goto B2264 end;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(8192);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(2280); goto B2280 end;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(8192);
    v3 := v1 and not (v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(2280); goto B2280 end;
  B2280:
    v1 := D.Pool()+354;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2292;
    D.Invoke(D.Target(4),12);
    Exit;
  B2292:
    D.Release(1);
    begin D.Step(2311); goto B2311 end;
  B2296:
    v1 := D.Pool()+355;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2306;
    D.Invoke(D.Target(4),12);
    Exit;
  B2306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (31);
    D.ResultWord(v2);
    PC := 2311;
    D.Enter(5,D.Frame^);
    Exit;
  B2311:
    v1 := D.Pool()+356;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2321;
    D.Invoke(D.Target(4),12);
    Exit;
  B2321:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1040187392);
    v3 := LongInt(RorDWord(Cardinal(v2),25 and 31));
    D.ResultWord(v3);
    PC := 2332;
    D.Enter(5,D.Frame^);
    Exit;
  B2332:
    v1 := D.Pool()+358;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2342;
    D.Invoke(D.Target(4),12);
    Exit;
  B2342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2343;
  begin
    case PC of
      2343: goto B2343;
    else D.Trap('invalid continuation') end;
  B2343:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..62: Routine4;
    65..755: Routine3;
    756..763: Routine1;
    764..847: Routine5;
    850..1559: Routine2;
    1561..2218: Routine2_1;
    2228..2342: Routine2_2;
    2343..2343: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

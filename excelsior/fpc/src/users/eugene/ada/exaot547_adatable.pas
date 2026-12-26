unit ExAot547_adaTable;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ada/adaTable.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init547(var Image: TCodeModule);
procedure Run547(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init547(var Image: TCodeModule);
  const DataBytes: array[0..247] of Byte = (
    97,100,97,84,97,98,108,101,0,0,0,0,206,197,32,200,215,193,212,201,204,207,32,208,193,205,209,212,201,37,46,0,
    206,197,32,200,215,193,212,201,204,207,32,208,193,205,209,212,201,37,46,0,119,2,0,0,131,2,0,0,143,2,0,0,
    158,2,0,0,194,2,0,0,227,2,0,0,169,3,0,0,160,3,0,0,118,3,0,0,235,2,0,0,5,3,0,0,
    46,3,0,0,207,2,0,0,69,3,0,0,110,3,0,0,100,2,0,0,33,4,0,0,50,4,0,0,50,4,0,0,
    38,4,0,0,50,4,0,0,43,4,0,0,208,207,215,212,207,210,206,207,197,32,207,208,201,211,193,206,201,197,32,201,
    205,197,206,201,32,37,115,0,231,7,0,0,7,1,0,0,135,1,0,0,72,0,0,0,29,2,0,0,14,2,0,0,
    207,3,0,0,211,3,0,0,221,3,0,0,213,3,0,0,233,3,0,0,57,4,0,0,250,4,0,0,81,7,0,0,
    171,3,0,0,162,4,0,0,237,5,0,0,206,6,0,0,3,0,0,0,120,0,0,0);

  begin with Image do begin
    Name := 'adaTable'; Path := Name+'.pas';
    Pool := 42; Procs := 18; Code := Procs;
    Multi := 1; Extra := 120;
    Globals := 14; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 847;
    Imports[1].Target := 846;
    Imports[2].Target := 844;
    Imports[3].Target := 843;
    Imports[4].Target := 55;
    Imports[5].Target := 37;
    Imports[6].Target := 546;
    Imports[7].Target := 716;
  end end;

procedure Run547(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B72, B88, B106, B119, B122, B127, B132, B134, B140, B155, B157, B166, B183, B190, B198, B204, B206, B213, B221, B229, B243;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      72: goto B72;
      88: goto B88;
      106: goto B106;
      119: goto B119;
      122: goto B122;
      127: goto B127;
      132: goto B132;
      134: goto B134;
      140: goto B140;
      155: goto B155;
      157: goto B157;
      166: goto B166;
      183: goto B183;
      190: goto B190;
      198: goto B198;
      204: goto B204;
      206: goto B206;
      213: goto B213;
      221: goto B221;
      229: goto B229;
      243: goto B243;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(Int64(v1)+64)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(88); goto B88 end;
  B88:
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(88); goto B88 end else begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.ExternalWord(D.Target(1),6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(122); goto B122 end else begin D.Step(119); goto B119 end;
  B119:
    D.Trap('TRAP 72');
    Exit;
  B122:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Global(2);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(127); goto B127 end;
  B127:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(213); goto B213 end else begin D.Step(132); goto B132 end;
  B132:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(155); goto B155 end end else begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v4 < v7);
    D.ResultWord(v8);
    begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Argument();
    if v1=0 then begin D.Step(166); goto B166 end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(127); goto B127 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v4 > v7);
    if v8=0 then begin D.Step(190); goto B190 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(127); goto B127 end;
  B190:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(134); goto B134 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(206); goto B206 end else begin D.Step(204); goto B204 end;
  B204:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(127); goto B127 end;
  B213:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 221;
    D.Invoke(D.Target(3),1);
    Exit;
  B221:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(243); goto B243 end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 243;
    D.Invoke(D.Target(1),3);
    Exit;
  B243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v7,v8,v9);
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B263, B275, B293, B306, B309, B311, B316, B318, B324, B339, B341, B346, B363, B368, B376, B382, B384, B389;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      263: goto B263;
      275: goto B275;
      293: goto B293;
      306: goto B306;
      309: goto B309;
      311: goto B311;
      316: goto B316;
      318: goto B318;
      324: goto B324;
      339: goto B339;
      341: goto B341;
      346: goto B346;
      363: goto B363;
      368: goto B368;
      376: goto B376;
      382: goto B382;
      384: goto B384;
      389: goto B389;
    else D.Trap('invalid continuation') end;
  B263:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(Int64(v1)+64)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(275); goto B275 end;
  B275:
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(275); goto B275 end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.ExternalWord(D.Target(1),6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(309); goto B309 end else begin D.Step(306); goto B306 end;
  B306:
    D.Trap('TRAP 72');
    Exit;
  B309:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(389); goto B389 end else begin D.Step(316); goto B316 end;
  B316:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(339); goto B339 end end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v4 < v7);
    D.ResultWord(v8);
    begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Argument();
    if v1=0 then begin D.Step(346); goto B346 end else begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(311); goto B311 end;
  B346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v4 > v7);
    if v8=0 then begin D.Step(368); goto B368 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(311); goto B311 end;
  B368:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(318); goto B318 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(384); goto B384 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B384:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(311); goto B311 end;
  B389:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B391, B405, B412, B417, B430, B441, B444, B446, B451, B453, B459, B474, B476, B481, B498, B503, B511, B517, B519, B524;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      391: goto B391;
      405: goto B405;
      412: goto B412;
      417: goto B417;
      430: goto B430;
      441: goto B441;
      444: goto B444;
      446: goto B446;
      451: goto B451;
      453: goto B453;
      459: goto B459;
      474: goto B474;
      476: goto B476;
      481: goto B481;
      498: goto B498;
      503: goto B503;
      511: goto B511;
      517: goto B517;
      519: goto B519;
      524: goto B524;
    else D.Trap('invalid continuation') end;
  B391:
    D.Reserve(6);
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
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(405); goto B405 end;
  B405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(417); goto B417 end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(405); goto B405 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(417); goto B417 end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(444); goto B444 end else begin D.Step(441); goto B441 end;
  B441:
    D.Trap('TRAP 72');
    Exit;
  B444:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(524); goto B524 end else begin D.Step(451); goto B451 end;
  B451:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(474); goto B474 end end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v4 < v7);
    D.ResultWord(v8);
    begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Argument();
    if v1=0 then begin D.Step(481); goto B481 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(446); goto B446 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v4 > v7);
    if v8=0 then begin D.Step(503); goto B503 end else begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(446); goto B446 end;
  B503:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(453); goto B453 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(519); goto B519 end else begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B519:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(446); goto B446 end;
  B524:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B526;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      526: goto B526;
    else D.Trap('invalid continuation') end;
  B526:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B541, B557, B562, B576, B609, B612, B631, B643, B655, B670, B678, B696, B706, B719, B739, B747, B773, B814, B837, B878, B886, B900, B918, B928, B933, B937;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      541: goto B541;
      557: goto B557;
      562: goto B562;
      576: goto B576;
      609: goto B609;
      612: goto B612;
      631: goto B631;
      643: goto B643;
      655: goto B655;
      670: goto B670;
      678: goto B678;
      696: goto B696;
      706: goto B706;
      719: goto B719;
      739: goto B739;
      747: goto B747;
      773: goto B773;
      814: goto B814;
      837: goto B837;
      878: goto B878;
      886: goto B886;
      900: goto B900;
      918: goto B918;
      928: goto B928;
      933: goto B933;
      937: goto B937;
    else D.Trap('invalid continuation') end;
  B541:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+13;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(44);
    PC := 557;
    D.Invoke(D.Target(3),1);
    Exit;
  B557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(576); goto B576 end else begin D.Step(562); goto B562 end;
  B562:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Pool()+8;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 576;
    D.Invoke(D.Target(1),3);
    Exit;
  B576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>15) then D.Trap('range');
    D.Words[D.Check(Int64(v7)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v9)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := Ord((v11>=0) and (v11<=15));
    D.ResultWord(v11);
    if v12=0 then begin D.Step(933); goto B933 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B612:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 66;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+40)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+41)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+42)] := 2147483520;
    begin D.Step(937); goto B937 end;
  B631:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 0;
    begin D.Step(937); goto B937 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 0;
    begin D.Step(937); goto B937 end;
  B655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    begin D.Step(937); goto B937 end;
  B670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(678); goto B678 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+40)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+41)] := 0;
    begin D.Step(937); goto B937 end;
  B706:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+40)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+41)] := 0;
    begin D.Step(937); goto B937 end;
  B719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+10)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+11)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+12)] := 0;
    begin D.Step(937); goto B937 end;
  B739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    begin D.Step(937); goto B937 end;
  B747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+10)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+11)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+12)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+13)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+14)] := 2147483520;
    begin D.Step(937); goto B937 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+10)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+11)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+12)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+13)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+15)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+16)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+17)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+18)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+14)] := 0;
    begin D.Step(937); goto B937 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+10)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+11)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+12)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+13)] := 0;
    begin D.Step(937); goto B937 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+12)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+13)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+14)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+15)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+16)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+17)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+10)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+11)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+17)] := 0;
    begin D.Step(937); goto B937 end;
  B878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 2147483520;
    begin D.Step(937); goto B937 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(900); goto B900 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+42)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+43)] := 0;
    begin D.Step(937); goto B937 end;
  B928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    begin D.Step(937); goto B937 end;
  B933:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B939, B946, B947, B952, B959, B974;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      939: goto B939;
      946: goto B946;
      947: goto B947;
      952: goto B952;
      959: goto B959;
      974: goto B974;
    else D.Trap('invalid continuation') end;
  B939:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(947); goto B947 end else begin D.Step(946); goto B946 end;
  B946:
    D.ReturnFrame();
    Exit;
  B947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 952;
    D.Enter(14,v3);
    Exit;
  B952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 959;
    D.Enter(14,v4);
    Exit;
  B959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) - (v9));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 974;
    D.Invoke(D.Target(3),2);
    Exit;
  B974:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B975, B978;
  var v1: LongInt;
  begin
    case PC of
      975: goto B975;
      978: goto B978;
    else D.Trap('invalid continuation') end;
  B975:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 978;
    D.Enter(14,D.Frame^);
    Exit;
  B978:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B979;
  var v1: LongInt;
  begin
    case PC of
      979: goto B979;
    else D.Trap('invalid continuation') end;
  B979:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B981, B988;
  var v1, v2: LongInt;
  begin
    case PC of
      981: goto B981;
      988: goto B988;
    else D.Trap('invalid continuation') end;
  B981:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Trap('TRAP 70');
    Exit;
  B988:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B989, B1000;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      989: goto B989;
      1000: goto B1000;
    else D.Trap('invalid continuation') end;
  B989:
    D.Reserve(2);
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
    D.Trap('TRAP 70');
    Exit;
  B1000:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1001, B1014, B1020, B1029, B1042, B1054, B1057, B1062, B1067, B1073, B1074, B1077;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1001: goto B1001;
      1014: goto B1014;
      1020: goto B1020;
      1029: goto B1029;
      1042: goto B1042;
      1054: goto B1054;
      1057: goto B1057;
      1062: goto B1062;
      1067: goto B1067;
      1073: goto B1073;
      1074: goto B1074;
      1077: goto B1077;
    else D.Trap('invalid continuation') end;
  B1001:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+29;
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    PC := 1014;
    D.Enter(4,D.Frame^);
    Exit;
  B1014:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1029); goto B1029 end;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    begin D.Step(1077); goto B1077 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) - (10));
    v5 := Ord((v4>=0) and (v4<=5));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1054); goto B1054 end;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(1077); goto B1077 end;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(1077); goto B1077 end;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+42)] := v2;
    begin D.Step(1077); goto B1077 end;
  B1073:
    v1 := D.Argument();
    begin D.Step(1074); goto B1074 end;
  B1074:
    D.Trap('TRAP 69');
    Exit;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1081, B1096, B1103, B1108, B1111, B1114, B1115, B1121, B1124, B1129, B1135, B1141, B1144, B1146, B1168, B1170, B1175, B1176, B1177, B1181, B1185;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1081: goto B1081;
      1096: goto B1096;
      1103: goto B1103;
      1108: goto B1108;
      1111: goto B1111;
      1114: goto B1114;
      1115: goto B1115;
      1121: goto B1121;
      1124: goto B1124;
      1129: goto B1129;
      1135: goto B1135;
      1141: goto B1141;
      1144: goto B1144;
      1146: goto B1146;
      1168: goto B1168;
      1170: goto B1170;
      1175: goto B1175;
      1176: goto B1176;
      1177: goto B1177;
      1181: goto B1181;
      1185: goto B1185;
    else D.Trap('invalid continuation') end;
  B1081:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.ExternalWord(D.Target(1),2);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1108); goto B1108 end end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1 = 4);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1108); goto B1108 end end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(1108); goto B1108 end;
  B1108:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1111); goto B1111 end;
  B1111:
    D.Trap('TRAP 72');
    Exit;
  B1114:
    PC := 1115;
    D.Enter(1,D.Frame^);
    Exit;
  B1115:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1135); goto B1135 end;
  B1135:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 10);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1144); goto B1144 end end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 10);
    D.ResultWord(v2);
    begin D.Step(1144); goto B1144 end;
  B1144:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Pool()+35;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(27);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(1),6);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 1168;
    D.Invoke(D.Target(1),3);
    Exit;
  B1168:
    D.Release(1);
    begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1124); goto B1124 end;
  B1175:
    PC := 1176;
    D.Enter(3,D.Frame^);
    Exit;
  B1176:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1181;
    D.Enter(10,D.Frame^);
    Exit;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1185;
    D.Enter(5,D.Frame^);
    Exit;
  B1185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1186, B1194, B1199, B1205, B1209, B1211, B1218, B1220, B1226, B1231, B1236, B1238, B1243, B1248, B1255, B1258, B1266, B1272;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1186: goto B1186;
      1194: goto B1194;
      1199: goto B1199;
      1205: goto B1205;
      1209: goto B1209;
      1211: goto B1211;
      1218: goto B1218;
      1220: goto B1220;
      1226: goto B1226;
      1231: goto B1231;
      1236: goto B1236;
      1238: goto B1238;
      1243: goto B1243;
      1248: goto B1248;
      1255: goto B1255;
      1258: goto B1258;
      1266: goto B1266;
      1272: goto B1272;
    else D.Trap('invalid continuation') end;
  B1186:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1199); goto B1199 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1209); goto B1209 end end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1218); goto B1218 end end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 = v6);
    D.ResultWord(v7);
    begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1236); goto B1236 end;
  B1236:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1255); goto B1255 end end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1255); goto B1255 end end else begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <> v6);
    D.ResultWord(v7);
    begin D.Step(1255); goto B1255 end;
  B1255:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1226); goto B1226 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1194); goto B1194 end;
  B1272:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1274, B1291, B1297, B1300, B1303, B1309, B1312, B1317, B1325, B1331, B1337, B1340, B1342, B1350, B1355, B1357, B1359, B1362, B1368, B1375, B1379, B1384, B1390, B1396, B1401, B1405, B1407, B1415, B1420, B1426, B1430, B1435, B1440, B1445, B1451, B1453, B1458, B1461, B1464, B1467, B1468, B1470, B1472, B1486, B1503, B1508, B1510, B1512;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1274: goto B1274;
      1291: goto B1291;
      1297: goto B1297;
      1300: goto B1300;
      1303: goto B1303;
      1309: goto B1309;
      1312: goto B1312;
      1317: goto B1317;
      1325: goto B1325;
      1331: goto B1331;
      1337: goto B1337;
      1340: goto B1340;
      1342: goto B1342;
      1350: goto B1350;
      1355: goto B1355;
      1357: goto B1357;
      1359: goto B1359;
      1362: goto B1362;
      1368: goto B1368;
      1375: goto B1375;
      1379: goto B1379;
      1384: goto B1384;
      1390: goto B1390;
      1396: goto B1396;
      1401: goto B1401;
      1405: goto B1405;
      1407: goto B1407;
      1415: goto B1415;
      1420: goto B1420;
      1426: goto B1426;
      1430: goto B1430;
      1435: goto B1435;
      1440: goto B1440;
      1445: goto B1445;
      1451: goto B1451;
      1453: goto B1453;
      1458: goto B1458;
      1461: goto B1461;
      1464: goto B1464;
      1467: goto B1467;
      1468: goto B1468;
      1470: goto B1470;
      1472: goto B1472;
      1486: goto B1486;
      1503: goto B1503;
      1508: goto B1508;
      1510: goto B1510;
      1512: goto B1512;
    else D.Trap('invalid continuation') end;
  B1274:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1297); goto B1297 end end else begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(41984) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(1297); goto B1297 end;
  B1297:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1303); goto B1303 end else begin D.Step(1300); goto B1300 end;
  B1300:
    D.Trap('TRAP 72');
    Exit;
  B1303:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1435); goto B1435 end else begin D.Step(1317); goto B1317 end;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(12032) shr (v2 and 31)));
    if v3=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1359); goto B1359 end else begin D.Step(1331); goto B1331 end;
  B1331:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1337); goto B1337 end;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1340;
    D.Enter(15,D.Frame^);
    Exit;
  B1340:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1430); goto B1430 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1362); goto B1362 end;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1368); goto B1368 end;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1405); goto B1405 end end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    D.ResultWord(v3);
    begin D.Step(1405); goto B1405 end;
  B1405:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1379); goto B1379 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1420); goto B1420 end;
  B1420:
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1379); goto B1379 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1379); goto B1379 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1312); goto B1312 end;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1512); goto B1512 end else begin D.Step(1440); goto B1440 end;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1451); goto B1451 end;
  B1451:
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(1453); goto B1453 end;
  B1453:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1461;
    D.Enter(15,D.Frame^);
    Exit;
  B1461:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1468); goto B1468 end end else begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1467;
    D.Enter(15,D.Frame^);
    Exit;
  B1467:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(1453); goto B1453 end;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1510); goto B1510 end else begin D.Step(1508); goto B1508 end;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1309); goto B1309 end;
  end;
  procedure Routine16;
  label B1517, B1527, B1535, B1538, B1545, B1548, B1553, B1559, B1564, B1573, B1577, B1582, B1584, B1587, B1589, B1590, B1598, B1604, B1610, B1615, B1618, B1621, B1631, B1637, B1642, B1645, B1648, B1652, B1657, B1664, B1668, B1673, B1674, B1682, B1688, B1694, B1699, B1702, B1705, B1715, B1721, B1726, B1729, B1732, B1736, B1741;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1517: goto B1517;
      1527: goto B1527;
      1535: goto B1535;
      1538: goto B1538;
      1545: goto B1545;
      1548: goto B1548;
      1553: goto B1553;
      1559: goto B1559;
      1564: goto B1564;
      1573: goto B1573;
      1577: goto B1577;
      1582: goto B1582;
      1584: goto B1584;
      1587: goto B1587;
      1589: goto B1589;
      1590: goto B1590;
      1598: goto B1598;
      1604: goto B1604;
      1610: goto B1610;
      1615: goto B1615;
      1618: goto B1618;
      1621: goto B1621;
      1631: goto B1631;
      1637: goto B1637;
      1642: goto B1642;
      1645: goto B1645;
      1648: goto B1648;
      1652: goto B1652;
      1657: goto B1657;
      1664: goto B1664;
      1668: goto B1668;
      1673: goto B1673;
      1674: goto B1674;
      1682: goto B1682;
      1688: goto B1688;
      1694: goto B1694;
      1699: goto B1699;
      1702: goto B1702;
      1705: goto B1705;
      1715: goto B1715;
      1721: goto B1721;
      1726: goto B1726;
      1729: goto B1729;
      1732: goto B1732;
      1736: goto B1736;
      1741: goto B1741;
    else D.Trap('invalid continuation') end;
  B1517:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1527); goto B1527 end;
  B1527:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1535;
    D.Enter(12,D.Frame^);
    Exit;
  B1535:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  B1538:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1564); goto B1564 end else begin D.Step(1553); goto B1553 end;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1564); goto B1564 end else begin D.Step(1559); goto B1559 end;
  B1559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1548); goto B1548 end;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 = v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(D.Frame^+4)] := v7;
    begin D.Step(1573); goto B1573 end;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1582); goto B1582 end end else begin D.Step(1577); goto B1577 end;
  B1577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v1 = v4);
    D.ResultWord(v5);
    begin D.Step(1582); goto B1582 end;
  B1582:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1587); goto B1587 end end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1590); goto B1590 end else begin D.Step(1589); goto B1589 end;
  B1589:
    D.ReturnFrame();
    Exit;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(1652); goto B1652 end else begin D.Step(1598); goto B1598 end;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1631); goto B1631 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1615); goto B1615 end end else begin D.Step(1610); goto B1610 end;
  B1610:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 10);
    D.ResultWord(v4);
    begin D.Step(1615); goto B1615 end;
  B1615:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1618); goto B1618 end;
  B1618:
    D.Trap('TRAP 72');
    Exit;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    begin D.Step(1652); goto B1652 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1642); goto B1642 end end else begin D.Step(1637); goto B1637 end;
  B1637:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 10);
    D.ResultWord(v4);
    begin D.Step(1642); goto B1642 end;
  B1642:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1648); goto B1648 end else begin D.Step(1645); goto B1645 end;
  B1645:
    D.Trap('TRAP 72');
    Exit;
  B1648:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1573); goto B1573 end;
  B1657:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(1741); goto B1741 end else begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1668); goto B1668 end;
  B1668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1674); goto B1674 end else begin D.Step(1673); goto B1673 end;
  B1673:
    D.ReturnFrame();
    Exit;
  B1674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(1736); goto B1736 end else begin D.Step(1682); goto B1682 end;
  B1682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1715); goto B1715 end else begin D.Step(1688); goto B1688 end;
  B1688:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1699); goto B1699 end end else begin D.Step(1694); goto B1694 end;
  B1694:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 10);
    D.ResultWord(v4);
    begin D.Step(1699); goto B1699 end;
  B1699:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1705); goto B1705 end else begin D.Step(1702); goto B1702 end;
  B1702:
    D.Trap('TRAP 72');
    Exit;
  B1705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    begin D.Step(1736); goto B1736 end;
  B1715:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1726); goto B1726 end end else begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 10);
    D.ResultWord(v4);
    begin D.Step(1726); goto B1726 end;
  B1726:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1729); goto B1729 end;
  B1729:
    D.Trap('TRAP 72');
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  B1736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1668); goto B1668 end;
  B1741:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1742, B1760, B1765, B1767, B1769, B1773, B1782, B1784, B1787, B1793, B1795, B1802, B1805, B1810, B1812, B1815, B1820, B1825, B1831, B1836, B1842, B1845, B1847, B1852, B1859, B1866, B1869, B1871;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1742: goto B1742;
      1760: goto B1760;
      1765: goto B1765;
      1767: goto B1767;
      1769: goto B1769;
      1773: goto B1773;
      1782: goto B1782;
      1784: goto B1784;
      1787: goto B1787;
      1793: goto B1793;
      1795: goto B1795;
      1802: goto B1802;
      1805: goto B1805;
      1810: goto B1810;
      1812: goto B1812;
      1815: goto B1815;
      1820: goto B1820;
      1825: goto B1825;
      1831: goto B1831;
      1836: goto B1836;
      1842: goto B1842;
      1845: goto B1845;
      1847: goto B1847;
      1852: goto B1852;
      1859: goto B1859;
      1866: goto B1866;
      1869: goto B1869;
      1871: goto B1871;
    else D.Trap('invalid continuation') end;
  B1742:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.ExternalWord(D.Target(1),2);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1765); goto B1765 end end else begin D.Step(1760); goto B1760 end;
  B1760:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := Ord(v1 <> 13);
    D.ResultWord(v2);
    begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1769); goto B1769 end else begin D.Step(1767); goto B1767 end;
  B1767:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1769:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1773;
    D.Enter(1,D.Frame^);
    Exit;
  B1773:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1784); goto B1784 end else begin D.Step(1782); goto B1782 end;
  B1782:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1784:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1787;
    D.Enter(16,v1);
    Exit;
  B1787:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1795); goto B1795 end else begin D.Step(1793); goto B1793 end;
  B1793:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1795:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1802); goto B1802 end;
  B1802:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1810); goto B1810 end;
  B1810:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1812:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1815); goto B1815 end;
  B1815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1831); goto B1831 end else begin D.Step(1820); goto B1820 end;
  B1820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1831); goto B1831 end else begin D.Step(1825); goto B1825 end;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1815); goto B1815 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1847); goto B1847 end else begin D.Step(1836); goto B1836 end;
  B1836:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    PC := 1842;
    D.Invoke(D.Target(1),1);
    Exit;
  B1842:
    PC := 1845;
    D.Invoke(D.Target(1),1);
    Exit;
  B1845:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1805); goto B1805 end;
  B1852:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1859); goto B1859 end;
  B1859:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    PC := 1866;
    D.Invoke(D.Target(1),1);
    Exit;
  B1866:
    PC := 1869;
    D.Invoke(D.Target(1),1);
    Exit;
  B1869:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1871:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1873, B1889, B1891, B1894, B1900, B1907, B1914, B1929, B1942, B1955, B1974, B1983, B1986, B1990, B1996, B2001, B2003, B2006, B2008, B2014, B2019, B2021;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1873: goto B1873;
      1889: goto B1889;
      1891: goto B1891;
      1894: goto B1894;
      1900: goto B1900;
      1907: goto B1907;
      1914: goto B1914;
      1929: goto B1929;
      1942: goto B1942;
      1955: goto B1955;
      1974: goto B1974;
      1983: goto B1983;
      1986: goto B1986;
      1990: goto B1990;
      1996: goto B1996;
      2001: goto B2001;
      2003: goto B2003;
      2006: goto B2006;
      2008: goto B2008;
      2014: goto B2014;
      2019: goto B2019;
      2021: goto B2021;
    else D.Trap('invalid continuation') end;
  B1873:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.ExternalWord(D.Target(1),2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1894); goto B1894 end else begin D.Step(1889); goto B1889 end;
  B1889:
    PC := 1891;
    D.Enter(17,D.Frame^);
    Exit;
  B1891:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1889); goto B1889 end else begin D.Step(1894); goto B1894 end;
  B1894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2008); goto B2008 end else begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(1990); goto B1990 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(2008); goto B2008 end else begin D.Step(1914); goto B1914 end;
  B1914:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(Int64(v1)+64)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1983); goto B1983 end else begin D.Step(1929); goto B1929 end;
  B1929:
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 97);
    if v4=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1942); goto B1942 end;
  B1942:
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 122);
    if v4=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1955); goto B1955 end;
  B1955:
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v5) - (32));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1929); goto B1929 end else begin D.Step(1983); goto B1983 end;
  B1983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1986;
    D.Enter(1,D.Frame^);
    Exit;
  B1986:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(2008); goto B2008 end;
  B1990:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2001); goto B2001 end end else begin D.Step(1996); goto B1996 end;
  B1996:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(2001); goto B2001 end;
  B2001:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2008); goto B2008 end else begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2006;
    D.Enter(1,D.Frame^);
    Exit;
  B2006:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2021); goto B2021 end else begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2021); goto B2021 end else begin D.Step(2019); goto B2019 end;
  B2019:
    PC := 2021;
    D.Enter(16,D.Frame^);
    Exit;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2023;
  begin
    case PC of
      2023: goto B2023;
    else D.Trap('invalid continuation') end;
  B2023:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..243: Routine3;
    263..389: Routine1;
    391..524: Routine2;
    526..526: Routine5;
    541..937: Routine4;
    939..974: Routine14;
    975..978: Routine6;
    979..979: Routine7;
    981..988: Routine9;
    989..1000: Routine8;
    1001..1077: Routine10;
    1081..1185: Routine11;
    1186..1272: Routine15;
    1274..1512: Routine12;
    1517..1741: Routine16;
    1742..1871: Routine17;
    1873..2021: Routine13;
    2023..2023: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot608_GPHout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/GPHout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init608(var Image: TCodeModule);
procedure Run608(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init608(var Image: TCodeModule);
  const DataBytes: array[0..707] of Byte = (
    71,80,72,111,117,116,0,0,238,197,212,32,208,207,196,200,207,196,209,221,197,202,32,212,197,200,206,207,204,207,199,201,
    201,32,208,210,207,215,207,196,206,201,203,207,215,46,46,46,92,110,0,0,235,207,204,201,222,197,211,212,215,207,32,211,
    204,207,197,215,58,32,0,0,0,0,0,0,92,110,0,0,235,207,204,201,222,197,211,212,215,207,32,211,204,207,197,215,
    32,196,207,204,214,206,207,32,204,197,214,193,212,216,32,215,32,196,201,193,208,193,218,207,206,197,32,49,46,46,55,46,
    92,110,0,0,238,197,32,208,207,206,201,205,193,192,58,32,37,115,92,110,0,0,0,0,32,32,40,99,41,32,75,114,
    111,110,111,115,32,32,32,32,32,32,0,0,238,197,212,32,208,207,196,200,207,196,209,221,197,202,32,212,197,200,206,207,
    204,207,199,201,201,32,208,197,210,197,200,207,196,206,217,200,32,207,212,215,197,210,211,212,201,202,46,46,46,92,110,0,
    100,114,105,108,108,32,37,100,44,32,115,105,122,101,32,37,100,92,110,0,99,104,116,61,37,115,32,32,112,35,78,73,
    76,32,37,100,32,32,112,61,101,120,112,105,110,32,37,100,32,32,111,94,46,78,111,32,37,100,92,110,0,0,0,0,
    93,5,0,0,106,5,0,0,119,5,0,0,132,5,0,0,243,201,211,212,197,205,193,32,67,65,76,65,89,32,206,197,
    32,208,207,218,215,207,204,209,197,212,32,207,194,210,193,194,193,212,217,215,193,212,216,32,194,207,204,216,219,197,32,215,
    207,211,216,205,201,32,211,204,207,197,215,33,92,110,0,0,238,197,212,32,208,207,196,200,207,196,209,221,197,202,32,212,
    197,200,206,207,204,207,199,201,201,32,196,204,209,32,208,201,206,207,215,46,46,46,92,110,0,0,0,0,238,197,212,32,
    205,197,212,193,204,201,218,193,195,201,201,32,208,207,196,32,208,201,206,32,37,115,32,37,100,46,46,46,92,110,0,0,
    46,46,102,114,101,101,46,46,0,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,99,114,101,97,116,101,32,102,
    114,101,101,32,112,105,110,32,105,110,32,99,104,105,112,32,37,115,92,110,0,0,0,0,46,46,102,114,101,101,46,46,
    0,0,0,0,84,111,111,32,109,97,110,121,32,116,114,97,99,107,32,119,105,100,116,104,115,92,110,0,85,110,115,117,
    112,112,111,114,116,101,100,32,100,114,105,108,108,32,116,97,98,108,101,92,110,0,0,0,62,10,0,0,203,9,0,0,
    116,0,0,0,141,0,0,0,203,0,0,0,52,1,0,0,131,1,0,0,219,1,0,0,26,2,0,0,89,2,0,0,
    167,2,0,0,50,3,0,0,84,3,0,0,161,3,0,0,222,3,0,0,61,4,0,0,74,4,0,0,197,4,0,0,
    150,5,0,0,195,5,0,0,237,5,0,0,122,6,0,0,50,7,0,0,159,7,0,0,196,7,0,0,219,7,0,0,
    65,8,0,0,147,8,0,0,209,8,0,0,8,0,0,0,8,0,0,0,3,0,0,0,0,1,0,0,2,0,0,0,
    32,0,0,0);

  begin with Image do begin
    Name := 'GPHout'; Path := Name+'.pas';
    Pool := 142; Procs := 29; Code := Procs;
    Multi := 3; Extra := 296;
    Globals := 29; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 609;
    Imports[2].Target := 402;
    Imports[3].Target := 845;
    Imports[4].Target := 852;
    Imports[5].Target := 846;
    Imports[6].Target := 848;
    Imports[7].Target := 847;
    Imports[8].Target := 843;
    Imports[9].Target := 844;
    Imports[10].Target := 399;
  end end;

procedure Run608(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B116;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      116: goto B116;
    else D.Trap('invalid continuation') end;
  B116:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    if (v10<0) or (v10>127) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v8,v10)] := Byte(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B141, B152, B157, B164, B182, B187, B202;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      141: goto B141;
      152: goto B152;
      157: goto B157;
      164: goto B164;
      182: goto B182;
      187: goto B187;
      202: goto B202;
    else D.Trap('invalid continuation') end;
  B141:
    D.Reserve(4);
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
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 8);
    if v2=0 then begin D.Step(182); goto B182 end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(182); goto B182 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v8);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(152); goto B152 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 8);
    if v2=0 then begin D.Step(202); goto B202 end else begin D.Step(187); goto B187 end;
  B187:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(32);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(182); goto B182 end;
  B202:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B203, B236, B243, B250, B256, B261, B286, B291, B307;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      203: goto B203;
      236: goto B236;
      243: goto B243;
      250: goto B250;
      256: goto B256;
      261: goto B261;
      286: goto B286;
      291: goto B291;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B203:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Bytes[D.ByteIndex(v3,1)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Global(2)];
    v8 := D.Bytes[D.ByteIndex(v7,1)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(286); goto B286 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 4096);
    if v2=0 then begin D.Step(261); goto B261 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 250;
    D.Invoke(D.Target(3),12);
    Exit;
  B250:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 256;
    D.Invoke(D.Target(3),13);
    Exit;
  B256:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(261); goto B261 end;
  B261:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Global(5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(236); goto B236 end else begin D.Step(286); goto B286 end;
  B286:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 127;
    begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(291); goto B291 end else begin D.Step(307); goto B307 end;
  B307:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B308, B314, B321, B328, B334, B339, B359, B364, B371, B377, B386;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      308: goto B308;
      314: goto B314;
      321: goto B321;
      328: goto B328;
      334: goto B334;
      339: goto B339;
      359: goto B359;
      364: goto B364;
      371: goto B371;
      377: goto B377;
      386: goto B386;
    else D.Trap('invalid continuation') end;
  B308:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 4096);
    if v2=0 then begin D.Step(339); goto B339 end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 328;
    D.Invoke(D.Target(3),12);
    Exit;
  B328:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 334;
    D.Invoke(D.Target(3),13);
    Exit;
  B334:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Global(5);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(314); goto B314 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(377); goto B377 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 371;
    D.Invoke(D.Target(3),12);
    Exit;
  B371:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 377;
    D.Invoke(D.Target(3),13);
    Exit;
  B377:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Words[D.Global(5)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 386;
    D.Invoke(D.Target(3),10);
    Exit;
  B386:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B387, B403, B416, B436, B440, B449, B454, B456, B467, B471, B474;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      387: goto B387;
      403: goto B403;
      416: goto B416;
      436: goto B436;
      440: goto B440;
      449: goto B449;
      454: goto B454;
      456: goto B456;
      467: goto B467;
      471: goto B471;
      474: goto B474;
    else D.Trap('invalid continuation') end;
  B387:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 100000;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(403); goto B403 end;
  B403:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(440); goto B440 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Abs(v7);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(440); goto B440 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(403); goto B403 end else begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(456); goto B456 end else begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B456:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 467;
    D.Invoke(D.Target(4),1);
    Exit;
  B467:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B471:
    D.Trap('TRAP 70');
    Exit;
  B474:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B475, B487, B505, B514, B519, B524, B526, B531, B536, B537;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      475: goto B475;
      487: goto B487;
      505: goto B505;
      514: goto B514;
      519: goto B519;
      524: goto B524;
      526: goto B526;
      531: goto B531;
      536: goto B536;
      537: goto B537;
    else D.Trap('invalid continuation') end;
  B475:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(33);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    v3 := D.ExternalWord(D.Target(9),6);
    D.ResultWord(v3);
    PC := 487;
    D.Enter(6,D.Frame^);
    Exit;
  B487:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(9)];
    v7 := D.ExternalWord(D.Target(9),9);
    v8 := LongInt(Int64(128) * (v7));
    v9 := LongInt(Int64(v6) + (v8));
    D.Bytes[D.ByteIndex(v5,3)] := Byte(v9);
    v10 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(4);
    D.ResultWord(v10);
    PC := 505;
    D.Enter(2,D.Frame^);
    Exit;
  B505:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(526); goto B526 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.ExternalWord(D.Target(9),2);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 519;
    D.Enter(2,D.Frame^);
    Exit;
  B519:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 524;
    D.Enter(2,D.Frame^);
    Exit;
  B524:
    begin D.Step(536); goto B536 end;
  B526:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 531;
    D.Enter(2,D.Frame^);
    Exit;
  B531:
    v1 := D.ExternalWord(D.Target(9),2);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 536;
    D.Enter(2,D.Frame^);
    Exit;
  B536:
    PC := 537;
    D.Enter(4,D.Frame^);
    Exit;
  B537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B538, B550, B568, B577, B582, B587, B589, B594, B599, B600;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      538: goto B538;
      550: goto B550;
      568: goto B568;
      577: goto B577;
      582: goto B582;
      587: goto B587;
      589: goto B589;
      594: goto B594;
      599: goto B599;
      600: goto B600;
    else D.Trap('invalid continuation') end;
  B538:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(34);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    v3 := D.ExternalWord(D.Target(9),6);
    D.ResultWord(v3);
    PC := 550;
    D.Enter(6,D.Frame^);
    Exit;
  B550:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(9)];
    v7 := D.ExternalWord(D.Target(9),9);
    v8 := LongInt(Int64(128) * (v7));
    v9 := LongInt(Int64(v6) + (v8));
    D.Bytes[D.ByteIndex(v5,3)] := Byte(v9);
    v10 := D.ExternalWord(D.Target(9),2);
    D.ResultWord(4);
    D.ResultWord(v10);
    PC := 568;
    D.Enter(2,D.Frame^);
    Exit;
  B568:
    v1 := D.ExternalWord(D.Target(9),4);
    v2 := D.ExternalWord(D.Target(9),5);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(589); goto B589 end else begin D.Step(577); goto B577 end;
  B577:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 582;
    D.Enter(2,D.Frame^);
    Exit;
  B582:
    v1 := D.ExternalWord(D.Target(9),5);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 587;
    D.Enter(2,D.Frame^);
    Exit;
  B587:
    begin D.Step(599); goto B599 end;
  B589:
    v1 := D.ExternalWord(D.Target(9),5);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 594;
    D.Enter(2,D.Frame^);
    Exit;
  B594:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 599;
    D.Enter(2,D.Frame^);
    Exit;
  B599:
    PC := 600;
    D.Enter(4,D.Frame^);
    Exit;
  B600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B601, B613, B635, B640, B645, B650, B655, B657, B662, B667, B672, B677, B678;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      601: goto B601;
      613: goto B613;
      635: goto B635;
      640: goto B640;
      645: goto B645;
      650: goto B650;
      655: goto B655;
      657: goto B657;
      662: goto B662;
      667: goto B667;
      672: goto B672;
      677: goto B677;
      678: goto B678;
    else D.Trap('invalid continuation') end;
  B601:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(39);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    v3 := D.ExternalWord(D.Target(9),6);
    D.ResultWord(v3);
    PC := 613;
    D.Enter(6,D.Frame^);
    Exit;
  B613:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(9)];
    v7 := D.ExternalWord(D.Target(9),9);
    v8 := LongInt(Int64(128) * (v7));
    v9 := LongInt(Int64(v6) + (v8));
    D.Bytes[D.ByteIndex(v5,3)] := Byte(v9);
    v10 := D.ExternalWord(D.Target(9),2);
    v11 := D.ExternalWord(D.Target(9),3);
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(657); goto B657 end else begin D.Step(635); goto B635 end;
  B635:
    v1 := D.ExternalWord(D.Target(9),2);
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 640;
    D.Enter(2,D.Frame^);
    Exit;
  B640:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 645;
    D.Enter(2,D.Frame^);
    Exit;
  B645:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 650;
    D.Enter(2,D.Frame^);
    Exit;
  B650:
    v1 := D.ExternalWord(D.Target(9),5);
    D.ResultWord(10);
    D.ResultWord(v1);
    PC := 655;
    D.Enter(2,D.Frame^);
    Exit;
  B655:
    begin D.Step(677); goto B677 end;
  B657:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 662;
    D.Enter(2,D.Frame^);
    Exit;
  B662:
    v1 := D.ExternalWord(D.Target(9),5);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 667;
    D.Enter(2,D.Frame^);
    Exit;
  B667:
    v1 := D.ExternalWord(D.Target(9),2);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 672;
    D.Enter(2,D.Frame^);
    Exit;
  B672:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(10);
    D.ResultWord(v1);
    PC := 677;
    D.Enter(2,D.Frame^);
    Exit;
  B677:
    PC := 678;
    D.Enter(4,D.Frame^);
    Exit;
  B678:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B679, B692, B695, B706, B715, B725, B733, B739, B747, B752, B758, B769, B771, B784, B788, B798, B802, B806, B811, B816, B817;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      679: goto B679;
      692: goto B692;
      695: goto B695;
      706: goto B706;
      715: goto B715;
      725: goto B725;
      733: goto B733;
      739: goto B739;
      747: goto B747;
      752: goto B752;
      758: goto B758;
      769: goto B769;
      771: goto B771;
      784: goto B784;
      788: goto B788;
      798: goto B798;
      802: goto B802;
      806: goto B806;
      811: goto B811;
      816: goto B816;
      817: goto B817;
    else D.Trap('invalid continuation') end;
  B679:
    D.Reserve(3);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(38);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 692;
    D.Enter(2,D.Frame^);
    Exit;
  B692:
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 695;
    D.Enter(2,D.Frame^);
    Exit;
  B695:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 706;
    D.Invoke(D.Target(4),1);
    Exit;
  B706:
    v1 := D.Pool()+18;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 715;
    D.Invoke(D.Target(5),1);
    Exit;
  B715:
    v1 := D.Pool()+19;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 725;
    D.Invoke(D.Target(4),1);
    Exit;
  B725:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 733;
    D.Invoke(D.Target(6),3);
    Exit;
  B733:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(771); goto B771 end else begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>11) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(771); goto B771 end else begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(758); goto B758 end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(788); goto B788 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 769;
    D.Invoke(D.Target(4),1);
    Exit;
  B769:
    begin D.Step(695); goto B695 end;
  B771:
    v1 := D.Pool()+33;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 784;
    D.Invoke(D.Target(4),1);
    Exit;
  B784:
    D.Release(1);
    begin D.Step(695); goto B695 end;
  B788:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RolDWord(Cardinal(v2),13 and 31));
    v4 := LongInt(Int64(8) + (v3));
    D.ResultWord(6);
    D.ResultWord(v4);
    PC := 798;
    D.Enter(2,D.Frame^);
    Exit;
  B798:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(12);
    D.ResultWord(v2);
    PC := 802;
    D.Enter(2,D.Frame^);
    Exit;
  B802:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(14);
    D.ResultWord(v2);
    PC := 806;
    D.Enter(2,D.Frame^);
    Exit;
  B806:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(16);
    D.ResultWord(v2);
    PC := 811;
    D.Enter(2,D.Frame^);
    Exit;
  B811:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(18);
    D.ResultWord(v2);
    PC := 816;
    D.Enter(2,D.Frame^);
    Exit;
  B816:
    PC := 817;
    D.Enter(4,D.Frame^);
    Exit;
  B817:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B818, B828, B834, B840, B845, B850, B851;
  var v1, v2: LongInt;
  begin
    case PC of
      818: goto B818;
      828: goto B828;
      834: goto B834;
      840: goto B840;
      845: goto B845;
      850: goto B850;
      851: goto B851;
    else D.Trap('invalid continuation') end;
  B818:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(48);
    v2 := D.ExternalWord(D.Target(10),2);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 828;
    D.Enter(2,D.Frame^);
    Exit;
  B828:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 834;
    D.Enter(2,D.Frame^);
    Exit;
  B834:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 840;
    D.Enter(2,D.Frame^);
    Exit;
  B840:
    v1 := D.ExternalWord(D.Target(10),4);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 845;
    D.Enter(2,D.Frame^);
    Exit;
  B845:
    v1 := D.ExternalWord(D.Target(10),5);
    D.ResultWord(10);
    D.ResultWord(v1);
    PC := 850;
    D.Enter(2,D.Frame^);
    Exit;
  B850:
    PC := 851;
    D.Enter(4,D.Frame^);
    Exit;
  B851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B852, B863, B878, B927, B928;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      852: goto B852;
      863: goto B863;
      878: goto B878;
      927: goto B927;
      928: goto B928;
    else D.Trap('invalid continuation') end;
  B852:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(49);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(2) + (v2));
    v4 := D.ExternalWord(D.Target(10),6);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 878;
    D.Enter(2,D.Frame^);
    Exit;
  B878:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(34) + (v3));
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(10),6);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v8);
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(35) + (v11));
    if (v12<0) or (v12>127) then D.Trap('range');
    v13 := D.ExternalWord(D.Target(10),6);
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := D.Check(Int64(v13)+Int64(v14)*3);
    v16 := D.Words[D.Check(Int64(v15)+2)];
    D.Bytes[D.ByteIndex(v9,v12)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+4)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(863); goto B863 end else begin D.Step(927); goto B927 end;
  B927:
    PC := 928;
    D.Enter(4,D.Frame^);
    Exit;
  B928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B929, B940, B956, B973, B982, B988, B989;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      929: goto B929;
      940: goto B940;
      956: goto B956;
      973: goto B973;
      982: goto B982;
      988: goto B988;
      989: goto B989;
    else D.Trap('invalid continuation') end;
  B929:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(50);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(2) + (v2));
    v4 := D.ExternalWord(D.Target(10),7);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 956;
    D.Enter(2,D.Frame^);
    Exit;
  B956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(34) + (v2));
    v4 := D.ExternalWord(D.Target(10),7);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 973;
    D.Enter(2,D.Frame^);
    Exit;
  B973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(940); goto B940 end else begin D.Step(982); goto B982 end;
  B982:
    v1 := D.ExternalWord(D.Target(10),9);
    D.ResultWord(66);
    D.ResultWord(v1);
    PC := 988;
    D.Enter(2,D.Frame^);
    Exit;
  B988:
    PC := 989;
    D.Enter(4,D.Frame^);
    Exit;
  B989:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B990, B1001, B1083, B1084;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      990: goto B990;
      1001: goto B1001;
      1083: goto B1083;
      1084: goto B1084;
    else D.Trap('invalid continuation') end;
  B990:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(51);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(2) + (v2));
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(10),8);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.ExternalWord(D.Target(10),8);
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Cardinal(v13) shl (4 and 31));
    v15 := LongInt(Int64(v8) + (v14));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v15);
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v17) + (v17));
    v19 := LongInt(Int64(18) + (v18));
    if (v19<0) or (v19>127) then D.Trap('range');
    v20 := D.ExternalWord(D.Target(10),8);
    v21 := D.Words[D.Check(D.Frame^+4)];
    if (v21<0) or (v21>15) then D.Trap('range');
    v22 := LongInt(Cardinal(v21) shl (2 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+2)];
    D.Bytes[D.ByteIndex(v16,v19)] := Byte(v24);
    v25 := D.Words[D.Global(2)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Int64(v26) + (v26));
    v28 := LongInt(Int64(19) + (v27));
    if (v28<0) or (v28>127) then D.Trap('range');
    v29 := D.ExternalWord(D.Target(10),8);
    v30 := D.Words[D.Check(D.Frame^+4)];
    if (v30<0) or (v30>15) then D.Trap('range');
    v31 := LongInt(Cardinal(v30) shl (2 and 31));
    v32 := LongInt(Int64(v29) + (v31));
    v33 := D.Words[D.Check(Int64(v32)+3)];
    D.Bytes[D.ByteIndex(v25,v28)] := Byte(v33);
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := LongInt(Int64(v34) + (1));
    D.Words[D.Check(D.Frame^+4)] := v35;
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := Ord(v35 > v36);
    if v37=0 then begin D.Step(1001); goto B1001 end else begin D.Step(1083); goto B1083 end;
  B1083:
    PC := 1084;
    D.Enter(4,D.Frame^);
    Exit;
  B1084:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1085, B1097;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1085: goto B1085;
      1097: goto B1097;
    else D.Trap('invalid continuation') end;
  B1085:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+38;
    D.ForwardWords(v1,v2,5);
    v3 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v3,1)] := Byte(52);
    PC := 1097;
    D.Enter(4,D.Frame^);
    Exit;
  B1097:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1098, B1113, B1129, B1161, B1165, B1174, B1179, B1181, B1192, B1211, B1217, B1220;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1098: goto B1098;
      1113: goto B1113;
      1129: goto B1129;
      1161: goto B1161;
      1165: goto B1165;
      1174: goto B1174;
      1179: goto B1179;
      1181: goto B1181;
      1192: goto B1192;
      1211: goto B1211;
      1217: goto B1217;
      1220: goto B1220;
    else D.Trap('invalid continuation') end;
  B1098:
    D.Reserve(5);
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 100000;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.ExternalWord(D.Target(9),7);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := D.ExternalWord(D.Target(10),8);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v1) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.ExternalWord(D.Target(9),6);
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v9) - (v11));
    v13 := Abs(v12);
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1113); goto B1113 end else begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1181:
    v1 := D.Pool()+43;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(51);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1192;
    D.Invoke(D.Target(4),1);
    Exit;
  B1192:
    v1 := D.Pool()+56;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(9),7);
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(9),6);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1211;
    D.Invoke(D.Target(4),1);
    Exit;
  B1211:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1217:
    D.Trap('TRAP 70');
    Exit;
  B1220:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1221, B1237, B1244, B1248, B1251, B1254, B1269, B1274, B1277, B1280, B1300, B1306, B1311, B1314, B1344, B1346, B1351, B1356, B1359, B1362, B1370, B1373, B1386, B1399, B1412, B1425, B1429;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1221: goto B1221;
      1237: goto B1237;
      1244: goto B1244;
      1248: goto B1248;
      1251: goto B1251;
      1254: goto B1254;
      1269: goto B1269;
      1274: goto B1274;
      1277: goto B1277;
      1280: goto B1280;
      1300: goto B1300;
      1306: goto B1306;
      1311: goto B1311;
      1314: goto B1314;
      1344: goto B1344;
      1346: goto B1346;
      1351: goto B1351;
      1356: goto B1356;
      1359: goto B1359;
      1362: goto B1362;
      1370: goto B1370;
      1373: goto B1373;
      1386: goto B1386;
      1399: goto B1399;
      1412: goto B1412;
      1425: goto B1425;
      1429: goto B1429;
    else D.Trap('invalid continuation') end;
  B1221:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+72;
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.ResultWord(0); begin D.Step(1248); goto B1248 end end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1248); goto B1248 end end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1254); goto B1254 end else begin D.Step(1251); goto B1251 end;
  B1251:
    D.Trap('TRAP 72');
    Exit;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.ResultWord(0); begin D.Step(1274); goto B1274 end end else begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    begin D.Step(1274); goto B1274 end;
  B1274:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1280); goto B1280 end else begin D.Step(1277); goto B1277 end;
  B1277:
    D.Trap('TRAP 72');
    Exit;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (3));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 1300;
    D.Invoke(D.Target(1),7);
    Exit;
  B1300:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1311); goto B1311 end end else begin D.Step(1306); goto B1306 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1346); goto B1346 end else begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Pool()+61;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (11));
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v7 <> 2147483520);
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Bytes[D.ByteIndex(v9,0)];
    v11 := Ord(v10 = 2);
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Store(v13);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1344;
    D.Invoke(D.Target(4),1);
    Exit;
  B1344:
    D.Release(4);
    begin D.Step(1346); goto B1346 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1356); goto B1356 end end else begin D.Step(1351); goto B1351 end;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1362); goto B1362 end else begin D.Step(1359); goto B1359 end;
  B1359:
    D.Trap('TRAP 72');
    Exit;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (3);
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1370); goto B1370 end;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B1425:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1430, B1441, B1472, B1474;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1430: goto B1430;
      1441: goto B1441;
      1472: goto B1472;
      1474: goto B1474;
    else D.Trap('invalid continuation') end;
  B1430:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1441;
    D.Enter(17,D.Frame^);
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(9),2);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.ExternalWord(D.Target(9),2);
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.ExternalWord(D.Target(9),4);
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.ExternalWord(D.Target(9),4);
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    v16 := D.ExternalWord(D.Target(9),6);
    v17 := LongInt(Int64(v16) * (v16));
    v18 := Ord(v15 < v17);
    if v18=0 then begin D.Step(1474); goto B1474 end else begin D.Step(1472); goto B1472 end;
  B1472:
    D.Words[D.Global(11)] := 1;
    begin D.Step(1474); goto B1474 end;
  B1474:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1475, B1481, B1490, B1497, B1499, B1501, B1515;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1475: goto B1475;
      1481: goto B1481;
      1490: goto B1490;
      1497: goto B1497;
      1499: goto B1499;
      1501: goto B1501;
      1515: goto B1515;
    else D.Trap('invalid continuation') end;
  B1475:
    v1 := D.ExternalWord(D.Target(9),7);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1497); goto B1497 end end else begin D.Step(1481); goto B1481 end;
  B1481:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1497); goto B1497 end end else begin D.Step(1490); goto B1490 end;
  B1490:
    v1 := D.ExternalWord(D.Target(9),4);
    v2 := D.ExternalWord(D.Target(9),5);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1499); goto B1499 end;
  B1499:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1501:
    D.Words[D.Global(11)] := 0;
    v1 := D.ExternalWord(D.Target(9),12);
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,18);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1515;
    D.Invoke(D.Target(1),5);
    Exit;
  B1515:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1517, B1528, B1537, B1541, B1543, B1548, B1555, B1560, B1571, B1575, B1584, B1585, B1587, B1596, B1597, B1599, B1600, B1609, B1612, B1617, B1619, B1622, B1638, B1651, B1656, B1657;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1517: goto B1517;
      1528: goto B1528;
      1537: goto B1537;
      1541: goto B1541;
      1543: goto B1543;
      1548: goto B1548;
      1555: goto B1555;
      1560: goto B1560;
      1571: goto B1571;
      1575: goto B1575;
      1584: goto B1584;
      1585: goto B1585;
      1587: goto B1587;
      1596: goto B1596;
      1597: goto B1597;
      1599: goto B1599;
      1600: goto B1600;
      1609: goto B1609;
      1612: goto B1612;
      1617: goto B1617;
      1619: goto B1619;
      1622: goto B1622;
      1638: goto B1638;
      1651: goto B1651;
      1656: goto B1656;
      1657: goto B1657;
    else D.Trap('invalid continuation') end;
  B1517:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1541); goto B1541 end end else begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.ExternalWord(D.Target(9),4);
    v2 := D.ExternalWord(D.Target(9),5);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1541); goto B1541 end end else begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.ExternalWord(D.Target(9),7);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1541); goto B1541 end;
  B1541:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1612); goto B1612 end else begin D.Step(1543); goto B1543 end;
  B1543:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),8);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1560); goto B1560 end;
  B1560:
    v1 := D.Pool()+76;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(62);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1571;
    D.Invoke(D.Target(4),1);
    Exit;
  B1571:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1575:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1584); goto B1584 end;
  B1584:
    PC := 1585;
    D.Enter(8,D.Frame^);
    Exit;
  B1585:
    begin D.Step(1600); goto B1600 end;
  B1587:
    v1 := D.ExternalWord(D.Target(9),4);
    v2 := D.ExternalWord(D.Target(9),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1599); goto B1599 end else begin D.Step(1596); goto B1596 end;
  B1596:
    PC := 1597;
    D.Enter(7,D.Frame^);
    Exit;
  B1597:
    begin D.Step(1600); goto B1600 end;
  B1599:
    PC := 1600;
    D.Enter(9,D.Frame^);
    Exit;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1548); goto B1548 end else begin D.Step(1609); goto B1609 end;
  B1609:
    D.Words[D.Global(9)] := 31;
    begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.ExternalWord(D.Target(9),7);
    if v1=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1617); goto B1617 end;
  B1617:
    PC := 1619;
    D.Enter(19,D.Frame^);
    Exit;
  B1619:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(35);
    v2 := D.Words[D.Global(2)];
    v3 := D.ExternalWord(D.Target(9),8);
    D.Bytes[D.ByteIndex(v2,2)] := Byte(v3);
    v4 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(3);
    D.SaveValues();
    PC := 1638;
    D.Enter(16,D.Frame^);
    Exit;
  B1638:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.ExternalWord(D.Target(9),9);
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    v7 := D.Argument();
    D.Bytes[D.ByteIndex(v7,v6)] := Byte(v5);
    v8 := D.ExternalWord(D.Target(9),2);
    D.ResultWord(4);
    D.ResultWord(v8);
    PC := 1651;
    D.Enter(2,D.Frame^);
    Exit;
  B1651:
    v1 := D.ExternalWord(D.Target(9),4);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 1656;
    D.Enter(2,D.Frame^);
    Exit;
  B1656:
    PC := 1657;
    D.Enter(4,D.Frame^);
    Exit;
  B1657:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1658, B1669, B1675, B1684, B1693, B1724, B1729, B1742, B1765, B1769, B1778, B1783, B1791, B1802, B1806, B1809, B1811, B1832, B1838, B1841;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1658: goto B1658;
      1669: goto B1669;
      1675: goto B1675;
      1684: goto B1684;
      1693: goto B1693;
      1724: goto B1724;
      1729: goto B1729;
      1742: goto B1742;
      1765: goto B1765;
      1769: goto B1769;
      1778: goto B1778;
      1783: goto B1783;
      1791: goto B1791;
      1802: goto B1802;
      1806: goto B1806;
      1809: goto B1809;
      1811: goto B1811;
      1832: goto B1832;
      1838: goto B1838;
      1841: goto B1841;
    else D.Trap('invalid continuation') end;
  B1658:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1669;
    D.Invoke(D.Target(9),1);
    Exit;
  B1669:
    v1 := D.ExternalWord(D.Target(9),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1811); goto B1811 end else begin D.Step(1675); goto B1675 end;
  B1675:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1806); goto B1806 end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.ExternalWord(D.Target(9),4);
    v2 := D.ExternalWord(D.Target(9),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1806); goto B1806 end else begin D.Step(1693); goto B1693 end;
  B1693:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(9),2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.ExternalWord(D.Target(9),4);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.ExternalWord(D.Target(9),4);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    v16 := D.ExternalWord(D.Target(9),6);
    v17 := LongInt(Int64(v16) * (v16));
    v18 := Ord(v15 < v17);
    if v18=0 then begin D.Step(1806); goto B1806 end else begin D.Step(1724); goto B1724 end;
  B1724:
    v1 := D.ExternalWord(D.Target(9),7);
    if v1=0 then begin D.Step(1806); goto B1806 end else begin D.Step(1729); goto B1729 end;
  B1729:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 100000;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 15;
    begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.ExternalWord(D.Target(9),6);
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) - (v7));
    v9 := Abs(v8);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1769); goto B1769 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1769); goto B1769 end;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1742); goto B1742 end else begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1783); goto B1783 end;
  B1783:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(9),7);
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B1791:
    v1 := D.Pool()+92;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1802;
    D.Invoke(D.Target(4),1);
    Exit;
  B1802:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1806:
    PC := 1809;
    D.Invoke(D.Target(9),2);
    Exit;
  B1809:
    begin D.Step(1669); goto B1669 end;
  B1811:
    v1 := D.Pool()+103;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (11));
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1832;
    D.Invoke(D.Target(4),1);
    Exit;
  B1832:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1838:
    D.Trap('TRAP 70');
    Exit;
  B1841:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1842, B1855, B1856, B1873, B1881, B1890, B1893, B1903, B1911, B1914, B1921, B1927, B1932, B1934, B1941, B1950;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1842: goto B1842;
      1855: goto B1855;
      1856: goto B1856;
      1873: goto B1873;
      1881: goto B1881;
      1890: goto B1890;
      1893: goto B1893;
      1903: goto B1903;
      1911: goto B1911;
      1914: goto B1914;
      1921: goto B1921;
      1927: goto B1927;
      1932: goto B1932;
      1934: goto B1934;
      1941: goto B1941;
      1950: goto B1950;
    else D.Trap('invalid continuation') end;
  B1842:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(1856); goto B1856 end else begin D.Step(1855); goto B1855 end;
  B1855:
    D.ReturnFrame();
    Exit;
  B1856:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(36);
    v2 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v2,5)] := Byte(255);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1873;
    D.Enter(17,D.Frame^);
    Exit;
  B1873:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1881;
    D.Enter(21,D.Frame^);
    Exit;
  B1881:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v5,3)] := Byte(3);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(6);
    D.ResultWord(v6);
    PC := 1890;
    D.Enter(2,D.Frame^);
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 1893;
    D.Enter(2,D.Frame^);
    Exit;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1903;
    D.Invoke(D.Target(1),7);
    Exit;
  B1903:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 2);
    if v4=0 then begin D.Step(1914); goto B1914 end else begin D.Step(1911); goto B1911 end;
  B1911:
    D.Trap('TRAP 72');
    Exit;
  B1914:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1927); goto B1927 end else begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,4)] := Byte(1);
    begin D.Step(1934); goto B1934 end;
  B1927:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 1932;
    D.Enter(6,D.Frame^);
    Exit;
  B1932:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 1941;
    D.Enter(3,D.Frame^);
    Exit;
  B1941:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (1));
    D.Bytes[D.ByteIndex(v1,18)] := Byte(v4);
    PC := 1950;
    D.Enter(4,D.Frame^);
    Exit;
  B1950:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1951, B1964, B1965, B1973, B1981, B1983, B1987;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1951: goto B1951;
      1964: goto B1964;
      1965: goto B1965;
      1973: goto B1973;
      1981: goto B1981;
      1983: goto B1983;
      1987: goto B1987;
    else D.Trap('invalid continuation') end;
  B1951:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(1965); goto B1965 end else begin D.Step(1964); goto B1964 end;
  B1964:
    D.ReturnFrame();
    Exit;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1981); goto B1981 end end else begin D.Step(1973); goto B1973 end;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+112;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(1981); goto B1981 end;
  B1981:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1983); goto B1983 end;
  B1983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1987;
    D.Enter(22,D.Frame^);
    Exit;
  B1987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1988, B1997, B1998, B2008, B2010;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1988: goto B1988;
      1997: goto B1997;
      1998: goto B1998;
      2008: goto B2008;
      2010: goto B2010;
    else D.Trap('invalid continuation') end;
  B1988:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(1998); goto B1998 end else begin D.Step(1997); goto B1997 end;
  B1997:
    D.ReturnFrame();
    Exit;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+115;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2010); goto B2010 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(13)] := v1;
    begin D.Step(2010); goto B2010 end;
  B2010:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2011, B2024, B2027, B2037, B2043, B2058, B2064, B2070, B2080, B2085, B2088, B2102, B2109;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2011: goto B2011;
      2024: goto B2024;
      2027: goto B2027;
      2037: goto B2037;
      2043: goto B2043;
      2058: goto B2058;
      2064: goto B2064;
      2070: goto B2070;
      2080: goto B2080;
      2085: goto B2085;
      2088: goto B2088;
      2102: goto B2102;
      2109: goto B2109;
    else D.Trap('invalid continuation') end;
  B2011:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(2027); goto B2027 end else begin D.Step(2024); goto B2024 end;
  B2024:
    D.Trap('TRAP 72');
    Exit;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2037;
    D.Invoke(D.Target(1),7);
    Exit;
  B2037:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2109); goto B2109 end else begin D.Step(2043); goto B2043 end;
  B2043:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2058;
    D.Invoke(D.Target(4),1);
    Exit;
  B2058:
    D.Release(1);
    D.ResultWord(1);
    PC := 2064;
    D.Invoke(D.Target(1),10);
    Exit;
  B2064:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2080); goto B2080 end else begin D.Step(2070); goto B2070 end;
  B2070:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,24);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2080;
    D.Invoke(D.Target(1),5);
    Exit;
  B2080:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2088); goto B2088 end else begin D.Step(2085); goto B2085 end;
  B2085:
    D.Trap('TRAP 72');
    Exit;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2102;
    D.Invoke(D.Target(1),6);
    Exit;
  B2102:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2109;
    D.Invoke(D.Target(1),3);
    Exit;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2113, B2124, B2125, B2135, B2142, B2153, B2158, B2164, B2170, B2171, B2184, B2194;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2113: goto B2113;
      2124: goto B2124;
      2125: goto B2125;
      2135: goto B2135;
      2142: goto B2142;
      2153: goto B2153;
      2158: goto B2158;
      2164: goto B2164;
      2170: goto B2170;
      2171: goto B2171;
      2184: goto B2184;
      2194: goto B2194;
    else D.Trap('invalid continuation') end;
  B2113:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(2125); goto B2125 end else begin D.Step(2124); goto B2124 end;
  B2124:
    D.ReturnFrame();
    Exit;
  B2125:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 2135;
    D.Enter(3,D.Frame^);
    Exit;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 2142;
    D.Enter(3,D.Frame^);
    Exit;
  B2142:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Bytes[D.ByteIndex(v1,18)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(20);
    D.ResultWord(v5);
    PC := 2153;
    D.Enter(2,D.Frame^);
    Exit;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(22);
    D.ResultWord(v2);
    PC := 2158;
    D.Enter(2,D.Frame^);
    Exit;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(24);
    D.ResultWord(v3);
    PC := 2164;
    D.Enter(2,D.Frame^);
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(26);
    D.ResultWord(v3);
    PC := 2170;
    D.Enter(2,D.Frame^);
    Exit;
  B2170:
    PC := 2171;
    D.Enter(4,D.Frame^);
    Exit;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Token(0,25);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2184;
    D.Invoke(D.Target(1),5);
    Exit;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,23);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2194;
    D.Invoke(D.Target(1),5);
    Exit;
  B2194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2195, B2204, B2205, B2215, B2216, B2227, B2228, B2238, B2243, B2249, B2251, B2254, B2256;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2195: goto B2195;
      2204: goto B2204;
      2205: goto B2205;
      2215: goto B2215;
      2216: goto B2216;
      2227: goto B2227;
      2228: goto B2228;
      2238: goto B2238;
      2243: goto B2243;
      2249: goto B2249;
      2251: goto B2251;
      2254: goto B2254;
      2256: goto B2256;
    else D.Trap('invalid continuation') end;
  B2195:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(2205); goto B2205 end else begin D.Step(2204); goto B2204 end;
  B2204:
    D.ReturnFrame();
    Exit;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+126;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2215); goto B2215 end;
  B2215:
    D.ReturnFrame();
    Exit;
  B2216:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(32);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 2227;
    D.Enter(3,D.Frame^);
    Exit;
  B2227:
    PC := 2228;
    D.Enter(4,D.Frame^);
    Exit;
  B2228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,22);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2238;
    D.Invoke(D.Target(1),5);
    Exit;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2243;
    D.Invoke(D.Target(9),1);
    Exit;
  B2243:
    v1 := D.ExternalWord(D.Target(9),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2256); goto B2256 end else begin D.Step(2249); goto B2249 end;
  B2249:
    PC := 2251;
    D.Enter(20,D.Frame^);
    Exit;
  B2251:
    PC := 2254;
    D.Invoke(D.Target(9),2);
    Exit;
  B2254:
    begin D.Step(2243); goto B2243 end;
  B2256:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2257, B2266, B2267, B2272, B2278, B2286, B2292, B2303, B2320, B2325, B2331, B2342, B2346, B2362, B2368, B2380, B2398, B2412, B2414, B2419, B2425, B2430, B2432, B2443, B2447, B2501, B2504, B2506;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2257: goto B2257;
      2266: goto B2266;
      2267: goto B2267;
      2272: goto B2272;
      2278: goto B2278;
      2286: goto B2286;
      2292: goto B2292;
      2303: goto B2303;
      2320: goto B2320;
      2325: goto B2325;
      2331: goto B2331;
      2342: goto B2342;
      2346: goto B2346;
      2362: goto B2362;
      2368: goto B2368;
      2380: goto B2380;
      2398: goto B2398;
      2412: goto B2412;
      2414: goto B2414;
      2419: goto B2419;
      2425: goto B2425;
      2430: goto B2430;
      2432: goto B2432;
      2443: goto B2443;
      2447: goto B2447;
      2501: goto B2501;
      2504: goto B2504;
      2506: goto B2506;
    else D.Trap('invalid continuation') end;
  B2257:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(2267); goto B2267 end else begin D.Step(2266); goto B2266 end;
  B2266:
    D.ReturnFrame();
    Exit;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2272;
    D.Invoke(D.Target(9),1);
    Exit;
  B2272:
    v1 := D.ExternalWord(D.Target(9),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2506); goto B2506 end else begin D.Step(2278); goto B2278 end;
  B2278:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(9),7);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2362); goto B2362 end else begin D.Step(2286); goto B2286 end;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2292); goto B2292 end;
  B2292:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2303); goto B2303 end;
  B2303:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.ExternalWord(D.Target(9),6);
    v6 := LongInt(Int64(2) * (v5));
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2320); goto B2320 end;
  B2320:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2286); goto B2286 end;
  B2325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.Pool()+129;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2342;
    D.Invoke(D.Target(4),1);
    Exit;
  B2342:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2346:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.ExternalWord(D.Target(9),6);
    v5 := LongInt(Int64(2) * (v4));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    begin D.Step(2501); goto B2501 end;
  B2362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(2419); goto B2419 end else begin D.Step(2368); goto B2368 end;
  B2368:
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(2419); goto B2419 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.ExternalWord(D.Target(9),6);
    v7 := LongInt(Int64(2) * (v6));
    v8 := Ord(v5 <> v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(2412); goto B2412 end end else begin D.Step(2398); goto B2398 end;
  B2398:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.ExternalWord(D.Target(9),7);
    v7 := Ord(v5 <> v6);
    D.ResultWord(v7);
    begin D.Step(2412); goto B2412 end;
  B2412:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2419); goto B2419 end else begin D.Step(2414); goto B2414 end;
  B2414:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2362); goto B2362 end;
  B2419:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 16);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2430); goto B2430 end end else begin D.Step(2425); goto B2425 end;
  B2425:
    v1 := D.ExternalWord(D.Target(9),7);
    v2 := Ord(v1 > 15);
    D.ResultWord(v2);
    begin D.Step(2430); goto B2430 end;
  B2430:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2447); goto B2447 end else begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Pool()+135;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2443;
    D.Invoke(D.Target(4),1);
    Exit;
  B2443:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2447:
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.ExternalWord(D.Target(9),6);
    v6 := LongInt(Int64(2) * (v5));
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.ExternalWord(D.Target(10),7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.ExternalWord(D.Target(9),6);
    v12 := LongInt(Int64(2) * (v11));
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.ExternalWord(D.Target(10),8);
    v14 := D.Words[D.Check(D.Frame^+6)];
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := LongInt(Cardinal(v14) shl (2 and 31));
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v16)+0)] := v17;
    v18 := D.ExternalWord(D.Target(10),8);
    v19 := D.Words[D.Check(D.Frame^+6)];
    if (v19<0) or (v19>15) then D.Trap('range');
    v20 := LongInt(Cardinal(v19) shl (2 and 31));
    v21 := LongInt(Int64(v18) + (v20));
    v22 := D.ExternalWord(D.Target(9),7);
    D.Words[D.Check(Int64(v21)+1)] := v22;
    begin D.Step(2501); goto B2501 end;
  B2501:
    PC := 2504;
    D.Invoke(D.Target(9),2);
    Exit;
  B2504:
    begin D.Step(2272); goto B2272 end;
  B2506:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2507, B2539, B2544, B2550, B2551, B2556, B2559, B2569, B2570, B2571, B2572, B2573, B2574, B2584, B2594, B2595, B2598, B2605, B2611, B2615, B2621;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2507: goto B2507;
      2539: goto B2539;
      2544: goto B2544;
      2550: goto B2550;
      2551: goto B2551;
      2556: goto B2556;
      2559: goto B2559;
      2569: goto B2569;
      2570: goto B2570;
      2571: goto B2571;
      2572: goto B2572;
      2573: goto B2573;
      2574: goto B2574;
      2584: goto B2584;
      2594: goto B2594;
      2595: goto B2595;
      2598: goto B2598;
      2605: goto B2605;
      2611: goto B2611;
      2615: goto B2615;
      2621: goto B2621;
    else D.Trap('invalid continuation') end;
  B2507:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(5)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v10;
    D.Words[D.Global(13)] := 2147483520;
    v11 := D.Words[D.Global(8)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(31);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2539;
    D.Invoke(D.Target(7),3);
    Exit;
  B2539:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 2544;
    D.Invoke(D.Target(3),3);
    Exit;
  B2544:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2550;
    D.Invoke(D.Target(3),13);
    Exit;
  B2550:
    PC := 2551;
    D.Enter(10,D.Frame^);
    Exit;
  B2551:
    D.ResultWord(116);
    PC := 2556;
    D.Invoke(D.Target(8),4);
    Exit;
  B2556:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2569); goto B2569 end else begin D.Step(2559); goto B2559 end;
  B2559:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,28);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2569;
    D.Invoke(D.Target(1),5);
    Exit;
  B2569:
    PC := 2570;
    D.Enter(11,D.Frame^);
    Exit;
  B2570:
    PC := 2571;
    D.Enter(12,D.Frame^);
    Exit;
  B2571:
    PC := 2572;
    D.Enter(13,D.Frame^);
    Exit;
  B2572:
    PC := 2573;
    D.Enter(14,D.Frame^);
    Exit;
  B2573:
    PC := 2574;
    D.Enter(15,D.Frame^);
    Exit;
  B2574:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,26);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2584;
    D.Invoke(D.Target(1),5);
    Exit;
  B2584:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,27);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2594;
    D.Invoke(D.Target(1),5);
    Exit;
  B2594:
    PC := 2595;
    D.Enter(5,D.Frame^);
    Exit;
  B2595:
    PC := 2598;
    D.Invoke(D.Target(3),1);
    Exit;
  B2598:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 2605;
    D.Invoke(D.Target(3),6);
    Exit;
  B2605:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2611;
    D.Invoke(D.Target(3),13);
    Exit;
  B2611:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2615;
    D.Invoke(D.Target(3),2);
    Exit;
  B2615:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2621;
    D.Invoke(D.Target(3),13);
    Exit;
  B2621:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2622, B2636, B2653, B2659, B2677;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2622: goto B2622;
      2636: goto B2636;
      2653: goto B2653;
      2659: goto B2659;
      2677: goto B2677;
    else D.Trap('invalid continuation') end;
  B2622:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 127;
    begin D.Step(2636); goto B2636 end;
  B2636:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(15)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(15)] := v4;
    v5 := D.Words[D.Global(16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2636); goto B2636 end else begin D.Step(2653); goto B2653 end;
  B2653:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 255;
    begin D.Step(2659); goto B2659 end;
  B2659:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 64;
    v3 := D.Words[D.Global(14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(14)] := v4;
    v5 := D.Words[D.Global(16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2659); goto B2659 end else begin D.Step(2677); goto B2677 end;
  B2677:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+33)] := 5;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+34)] := 5;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+35)] := 4;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+36)] := 10;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+39)] := 6;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+4)] := 26;
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+52)] := 9;
    v8 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v8)+32)] := 6;
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v9)+37)] := 4;
    v10 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+38)] := 18;
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v11)+48)] := 6;
    v12 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v12)+49)] := 34;
    v13 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v13)+51)] := 25;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    116..116: Routine2;
    141..202: Routine3;
    203..307: Routine4;
    308..386: Routine5;
    387..474: Routine6;
    475..537: Routine7;
    538..600: Routine8;
    601..678: Routine9;
    679..817: Routine10;
    818..851: Routine11;
    852..928: Routine12;
    929..989: Routine13;
    990..1084: Routine14;
    1085..1097: Routine15;
    1098..1220: Routine16;
    1221..1429: Routine17;
    1430..1474: Routine18;
    1475..1515: Routine19;
    1517..1657: Routine20;
    1658..1841: Routine21;
    1842..1950: Routine22;
    1951..1987: Routine23;
    1988..2010: Routine24;
    2011..2109: Routine25;
    2113..2194: Routine26;
    2195..2256: Routine27;
    2257..2506: Routine28;
    2507..2621: Routine1;
    2622..2677: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

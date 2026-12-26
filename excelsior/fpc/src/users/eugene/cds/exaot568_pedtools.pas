unit ExAot568_pedTools;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedTools.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init568(var Image: TCodeModule);
procedure Run568(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init568(var Image: TCodeModule);
  const DataBytes: array[0..475] of Byte = (
    112,101,100,84,111,111,108,115,0,0,0,0,84,111,111,108,32,124,32,32,83,105,122,101,32,32,124,32,68,101,102,108,
    101,99,116,32,40,88,44,89,41,32,124,32,86,105,97,115,32,115,105,122,101,32,124,32,86,105,97,115,32,100,101,102,
    108,101,99,116,32,32,124,32,68,114,105,108,108,105,110,103,32,116,111,111,108,0,0,0,32,37,51,100,32,124,0,0,
    37,99,37,50,100,46,37,36,51,100,32,124,0,0,0,0,37,99,37,50,100,46,37,36,51,100,32,0,37,99,37,50,
    100,46,37,36,51,100,124,0,32,37,99,37,50,100,46,37,36,51,100,32,32,32,124,0,37,99,37,50,100,46,37,36,
    51,100,32,0,37,99,37,50,100,46,37,36,51,100,124,0,32,32,37,52,100,0,0,0,187,2,0,0,193,2,0,0,
    200,2,0,0,207,2,0,0,214,2,0,0,221,2,0,0,228,2,0,0,32,32,37,52,100,0,0,0,37,50,100,46,
    37,36,51,100,0,0,0,0,88,5,0,0,95,5,0,0,100,5,0,0,105,5,0,0,112,5,0,0,117,5,0,0,
    122,5,0,0,155,3,0,0,170,3,0,0,183,3,0,0,196,3,0,0,211,3,0,0,224,3,0,0,237,3,0,0,
    112,101,100,32,116,111,111,108,115,62,32,0,46,116,111,111,108,115,0,0,135,6,0,0,139,6,0,0,155,6,0,0,
    143,6,0,0,87,97,114,110,105,110,103,58,32,99,97,110,39,116,32,114,101,97,100,32,116,111,111,108,115,32,102,114,
    111,109,32,102,105,108,101,32,112,101,100,46,116,111,111,108,115,32,46,46,46,0,0,0,112,101,100,46,116,111,111,108,
    115,0,0,0,240,6,0,0,155,5,0,0,64,0,0,0,38,2,0,0,92,2,0,0,129,2,0,0,166,2,0,0,
    242,2,0,0,9,3,0,0,36,3,0,0,73,3,0,0,80,3,0,0,104,3,0,0,136,5,0,0,145,5,0,0,
    178,6,0,0,9,0,0,0,4,0,0,0,3,0,0,0,25,0,0,0,2,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'pedTools'; Path := Name+'.pas';
    Pool := 97; Procs := 16; Code := Procs;
    Multi := 3; Extra := 285;
    Globals := 21; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 859;
    Imports[1].Target := 852;
    Imports[2].Target := 846;
    Imports[3].Target := 848;
    Imports[4].Target := 847;
    Imports[5].Target := 843;
    Imports[6].Target := 844;
  end end;

procedure Run568(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B64, B82, B100, B107, B108, B127, B135, B138, B177, B195, B203, B206, B245, B263, B271, B274, B313, B333, B341, B344, B383, B401, B409, B412, B451, B469, B477, B480, B519, B547;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      64: goto B64;
      82: goto B82;
      100: goto B100;
      107: goto B107;
      108: goto B108;
      127: goto B127;
      135: goto B135;
      138: goto B138;
      177: goto B177;
      195: goto B195;
      203: goto B203;
      206: goto B206;
      245: goto B245;
      263: goto B263;
      271: goto B271;
      274: goto B274;
      313: goto B313;
      333: goto B333;
      341: goto B341;
      344: goto B344;
      383: goto B383;
      401: goto B401;
      409: goto B409;
      412: goto B412;
      451: goto B451;
      469: goto B469;
      477: goto B477;
      480: goto B480;
      519: goto B519;
      547: goto B547;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(3)];
    D.ResultWord(v6);
    D.ResultWord(99);
    PC := 82;
    D.Invoke(D.Target(6),2);
    Exit;
  B82:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+22;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v5);
    begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Argument();
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 107;
    D.Invoke(D.Target(5),2);
    Exit;
  B107:
    D.ResultWord(3);
    begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Argument();
    D.Release(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v4) * (25000));
    v6 := KronosDivide(v5,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(135); goto B135 end else begin D.Step(127); goto B127 end;
  B127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(138); goto B138 end;
  B135:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+24;
    D.ResultWord(v4);
    D.ResultWord(12);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 177;
    D.Invoke(D.Target(5),2);
    Exit;
  B177:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(203); goto B203 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(206); goto B206 end;
  B203:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+28;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 245;
    D.Invoke(D.Target(5),2);
    Exit;
  B245:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(271); goto B271 end else begin D.Step(263); goto B263 end;
  B263:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(274); goto B274 end;
  B271:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+31;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 313;
    D.Invoke(D.Target(5),2);
    Exit;
  B313:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v3) * (25000));
    v5 := KronosDivide(v4,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(341); goto B341 end else begin D.Step(333); goto B333 end;
  B333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(344); goto B344 end;
  B341:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+34;
    D.ResultWord(v4);
    D.ResultWord(15);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 383;
    D.Invoke(D.Target(5),2);
    Exit;
  B383:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(409); goto B409 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(412); goto B412 end;
  B409:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+38;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 451;
    D.Invoke(D.Target(5),2);
    Exit;
  B451:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(477); goto B477 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(480); goto B480 end;
  B477:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+41;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 519;
    D.Invoke(D.Target(5),2);
    Exit;
  B519:
    D.Release(5);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+44;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 547;
    D.Invoke(D.Target(5),2);
    Exit;
  B547:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B550, B564, B568, B570, B571, B576, B580, B583, B588, B592, B594, B595, B597, B603;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      550: goto B550;
      564: goto B564;
      568: goto B568;
      570: goto B570;
      571: goto B571;
      576: goto B576;
      580: goto B580;
      583: goto B583;
      588: goto B588;
      592: goto B592;
      594: goto B594;
      595: goto B595;
      597: goto B597;
      603: goto B603;
    else D.Trap('invalid continuation') end;
  B550:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 < 1);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(568); goto B568 end end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 23);
    D.ResultWord(v2);
    begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Argument();
    if v1=0 then begin D.Step(571); goto B571 end else begin D.Step(570); goto B570 end;
  B570:
    D.ReturnFrame();
    Exit;
  B571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 576;
    D.Invoke(D.Target(3),10);
    Exit;
  B576:
    D.ResultWord(13);
    PC := 580;
    D.Invoke(D.Target(3),2);
    Exit;
  B580:
    PC := 583;
    D.Invoke(D.Target(3),7);
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(592); goto B592 end end else begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 31);
    D.ResultWord(v2);
    begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Argument();
    if v1=0 then begin D.Step(595); goto B595 end else begin D.Step(594); goto B594 end;
  B594:
    D.ReturnFrame();
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 597;
    D.Enter(2,D.Frame^);
    Exit;
  B597:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(99);
    PC := 603;
    D.Invoke(D.Target(3),4);
    Exit;
  B603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B604, B611, B614, B616, B629, B631, B640;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      604: goto B604;
      611: goto B611;
      614: goto B614;
      616: goto B616;
      629: goto B629;
      631: goto B631;
      640: goto B640;
    else D.Trap('invalid continuation') end;
  B604:
    D.Reserve(2);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 611;
    D.Invoke(D.Target(3),10);
    Exit;
  B611:
    PC := 614;
    D.Invoke(D.Target(3),21);
    Exit;
  B614:
    v1 := D.Argument();
    if v1=0 then begin D.Step(640); goto B640 end else begin D.Step(616); goto B616 end;
  B616:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Check(Int64(v3)+22);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(640); goto B640 end else begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 631;
    D.Enter(3,D.Frame^);
    Exit;
  B631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(629); goto B629 end else begin D.Step(640); goto B640 end;
  B640:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B641, B648, B651, B653, B666, B668, B677;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      641: goto B641;
      648: goto B648;
      651: goto B651;
      653: goto B653;
      666: goto B666;
      668: goto B668;
      677: goto B677;
    else D.Trap('invalid continuation') end;
  B641:
    D.Reserve(2);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 648;
    D.Invoke(D.Target(3),10);
    Exit;
  B648:
    PC := 651;
    D.Invoke(D.Target(3),22);
    Exit;
  B651:
    v1 := D.Argument();
    if v1=0 then begin D.Step(677); goto B677 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Check(Int64(v3)+22);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(677); goto B677 end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 668;
    D.Enter(3,D.Frame^);
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(666); goto B666 end else begin D.Step(677); goto B677 end;
  B677:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B678, B696, B699, B704, B705, B711, B712, B718, B719, B725, B726, B732, B733, B739, B740, B746, B747, B753;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      678: goto B678;
      696: goto B696;
      699: goto B699;
      704: goto B704;
      705: goto B705;
      711: goto B711;
      712: goto B712;
      718: goto B718;
      719: goto B719;
      725: goto B725;
      726: goto B726;
      732: goto B732;
      733: goto B733;
      739: goto B739;
      740: goto B740;
      746: goto B746;
      747: goto B747;
      753: goto B753;
    else D.Trap('invalid continuation') end;
  B678:
    D.Reserve(2);
    v1 := D.Pool()+46;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := Ord((v6>=0) and (v6<=6));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(747); goto B747 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 704;
    D.Invoke(D.Target(3),10);
    Exit;
  B704:
    D.ReturnFrame();
    Exit;
  B705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 711;
    D.Invoke(D.Target(3),10);
    Exit;
  B711:
    D.ReturnFrame();
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 718;
    D.Invoke(D.Target(3),10);
    Exit;
  B718:
    D.ReturnFrame();
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 725;
    D.Invoke(D.Target(3),10);
    Exit;
  B725:
    D.ReturnFrame();
    Exit;
  B726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 732;
    D.Invoke(D.Target(3),10);
    Exit;
  B732:
    D.ReturnFrame();
    Exit;
  B733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(51);
    PC := 739;
    D.Invoke(D.Target(3),10);
    Exit;
  B739:
    D.ReturnFrame();
    Exit;
  B740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(59);
    PC := 746;
    D.Invoke(D.Target(3),10);
    Exit;
  B746:
    D.ReturnFrame();
    Exit;
  B747:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 753;
    D.Invoke(D.Target(3),10);
    Exit;
  B753:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B754, B759, B766, B768, B769, B770, B776;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      754: goto B754;
      759: goto B759;
      766: goto B766;
      768: goto B768;
      769: goto B769;
      770: goto B770;
      776: goto B776;
    else D.Trap('invalid continuation') end;
  B754:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(770); goto B770 end else begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(4);
    Dec(D.Words[D.Check(v2)],1);
    PC := 766;
    D.Enter(4,D.Frame^);
    Exit;
  B766:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 768;
    D.Enter(3,D.Frame^);
    Exit;
  B768:
    PC := 769;
    D.Enter(6,D.Frame^);
    Exit;
  B769:
    D.ReturnFrame();
    Exit;
  B770:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    PC := 776;
    D.Invoke(D.Target(3),18);
    Exit;
  B776:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B777, B784, B791, B795, B796, B797, B803;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      777: goto B777;
      784: goto B784;
      791: goto B791;
      795: goto B795;
      796: goto B796;
      797: goto B797;
      803: goto B803;
    else D.Trap('invalid continuation') end;
  B777:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Check(Int64(v2)+22);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(797); goto B797 end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(4);
    Inc(D.Words[D.Check(v2)],1);
    PC := 791;
    D.Enter(5,D.Frame^);
    Exit;
  B791:
    v1 := D.Words[D.Global(4)];
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 795;
    D.Enter(3,D.Frame^);
    Exit;
  B795:
    PC := 796;
    D.Enter(6,D.Frame^);
    Exit;
  B796:
    D.ReturnFrame();
    Exit;
  B797:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    PC := 803;
    D.Invoke(D.Target(3),19);
    Exit;
  B803:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B804, B809, B817, B828, B830, B839, B840;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      804: goto B804;
      809: goto B809;
      817: goto B817;
      828: goto B828;
      830: goto B830;
      839: goto B839;
      840: goto B840;
    else D.Trap('invalid continuation') end;
  B804:
    D.Reserve(2);
    PC := 809;
    D.Invoke(D.Target(3),9);
    Exit;
  B809:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(73);
    PC := 817;
    D.Invoke(D.Target(3),4);
    Exit;
  B817:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Check(Int64(v2)+22);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(839); goto B839 end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 830;
    D.Enter(3,D.Frame^);
    Exit;
  B830:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(828); goto B828 end else begin D.Step(839); goto B839 end;
  B839:
    PC := 840;
    D.Enter(6,D.Frame^);
    Exit;
  B840:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B841, B844;
  var v1: LongInt;
  begin
    case PC of
      841: goto B841;
      844: goto B844;
    else D.Trap('invalid continuation') end;
  B841:
    PC := 844;
    D.Invoke(D.Target(7),1);
    Exit;
  B844:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B848, B855, B859, B861, B867, B871;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      848: goto B848;
      855: goto B855;
      859: goto B859;
      861: goto B861;
      867: goto B867;
      871: goto B871;
    else D.Trap('invalid continuation') end;
  B848:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.ResultWord(0); begin D.Step(859); goto B859 end end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 126);
    D.ResultWord(v2);
    begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(871); goto B871 end end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 160);
    if v2=0 then begin D.ResultWord(0); begin D.Step(871); goto B871 end end else begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(871); goto B871 end;
  B871:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B872, B890, B894, B896, B897, B898, B905, B920, B923, B938, B951, B964, B979, B992, B1005, B1010, B1011, B1016, B1040, B1044, B1079, B1081, B1083, B1085, B1091, B1095, B1097, B1103, B1109, B1113, B1115, B1120, B1124, B1133, B1134, B1136, B1137, B1143, B1153, B1158, B1170, B1173, B1183, B1193, B1211, B1221, B1226, B1236, B1246, B1267, B1272, B1281, B1286, B1295, B1304, B1314, B1316, B1317, B1326, B1356, B1359, B1365, B1368, B1375, B1380, B1385, B1392, B1397, B1402, B1411, B1412, B1414, B1415;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      872: goto B872;
      890: goto B890;
      894: goto B894;
      896: goto B896;
      897: goto B897;
      898: goto B898;
      905: goto B905;
      920: goto B920;
      923: goto B923;
      938: goto B938;
      951: goto B951;
      964: goto B964;
      979: goto B979;
      992: goto B992;
      1005: goto B1005;
      1010: goto B1010;
      1011: goto B1011;
      1016: goto B1016;
      1040: goto B1040;
      1044: goto B1044;
      1079: goto B1079;
      1081: goto B1081;
      1083: goto B1083;
      1085: goto B1085;
      1091: goto B1091;
      1095: goto B1095;
      1097: goto B1097;
      1103: goto B1103;
      1109: goto B1109;
      1113: goto B1113;
      1115: goto B1115;
      1120: goto B1120;
      1124: goto B1124;
      1133: goto B1133;
      1134: goto B1134;
      1136: goto B1136;
      1137: goto B1137;
      1143: goto B1143;
      1153: goto B1153;
      1158: goto B1158;
      1170: goto B1170;
      1173: goto B1173;
      1183: goto B1183;
      1193: goto B1193;
      1211: goto B1211;
      1221: goto B1221;
      1226: goto B1226;
      1236: goto B1236;
      1246: goto B1246;
      1267: goto B1267;
      1272: goto B1272;
      1281: goto B1281;
      1286: goto B1286;
      1295: goto B1295;
      1304: goto B1304;
      1314: goto B1314;
      1316: goto B1316;
      1317: goto B1317;
      1326: goto B1326;
      1356: goto B1356;
      1359: goto B1359;
      1365: goto B1365;
      1368: goto B1368;
      1375: goto B1375;
      1380: goto B1380;
      1385: goto B1385;
      1392: goto B1392;
      1397: goto B1397;
      1402: goto B1402;
      1411: goto B1411;
      1412: goto B1412;
      1414: goto B1414;
      1415: goto B1415;
    else D.Trap('invalid continuation') end;
  B872:
    D.Reserve(10);
    v1 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Pool()+65;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(894); goto B894 end end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 > 31);
    D.ResultWord(v2);
    begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Argument();
    if v1=0 then begin D.Step(898); goto B898 end else begin D.Step(896); goto B896 end;
  B896:
    PC := 897;
    D.Enter(10,D.Frame^);
    Exit;
  B897:
    D.ReturnFrame();
    Exit;
  B898:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 905;
    D.Invoke(D.Target(6),2);
    Exit;
  B905:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := Ord((v5>=0) and (v5<=6));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1010); goto B1010 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B923:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := LongInt(Int64(v3) + (v3));
    v5 := KronosDivide(v4,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(1011); goto B1011 end;
  B938:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1011); goto B1011 end;
  B951:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1011); goto B1011 end;
  B964:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := LongInt(Int64(v3) + (v3));
    v5 := KronosDivide(v4,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(1011); goto B1011 end;
  B979:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1011); goto B1011 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1011); goto B1011 end;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1011); goto B1011 end;
  B1010:
    v1 := D.Argument();
    begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(1044); goto B1044 end else begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+53;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1040;
    D.Invoke(D.Target(5),2);
    Exit;
  B1040:
    D.Release(3);
    begin D.Step(1081); goto B1081 end;
  B1044:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+55;
    D.ResultWord(v4);
    D.ResultWord(8);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := KronosDivide(v6,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := KronosDivide(v8,1000,kdMod);
    D.Words[D.Check(Int64(v5)+1)] := v9;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1079;
    D.Invoke(D.Target(5),2);
    Exit;
  B1079:
    D.Release(4);
    begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 1083;
    D.Enter(11,D.Frame^);
    Exit;
  B1083:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1095); goto B1095 end end else begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1113); goto B1113 end end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1113); goto B1113 end end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 46);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1113); goto B1113 end end else begin D.Step(1109); goto B1109 end;
  B1109:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 45);
    D.ResultWord(v2);
    begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1124;
    D.Invoke(D.Target(3),2);
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1133); goto B1133 end;
  B1133:
    PC := 1134;
    D.Enter(10,D.Frame^);
    Exit;
  B1134:
    begin D.Step(1081); goto B1081 end;
  B1136:
    PC := 1137;
    D.Enter(6,D.Frame^);
    Exit;
  B1137:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1153); goto B1153 end;
  B1153:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1143); goto B1143 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 45);
    D.Words[D.Check(D.Frame^+9)] := v4;
    if v4=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 48);
    if v4=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) - (48));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(1173); goto B1173 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 46);
    if v4=0 then begin D.Step(1295); goto B1295 end else begin D.Step(1221); goto B1221 end;
  B1221:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 48);
    if v4=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1246); goto B1246 end;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) - (48));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(1226); goto B1226 end;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := KronosDivide(v1,10,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(1267); goto B1267 end;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(1295); goto B1295 end else begin D.Step(1286); goto B1286 end;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (10));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(1281); goto B1281 end;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 5;
    v2 := Ord(v1 <= 5);
    if v2=0 then begin D.Step(1326); goto B1326 end else begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1316;
    D.Enter(3,D.Frame^);
    Exit;
  B1316:
    D.ReturnFrame();
    Exit;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1304); goto B1304 end else begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := KronosDivide(v1,100,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Int64(v2) * (1000));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := LongInt(Int64(v5) * (960));
    v7 := LongInt(Int64(v6) + (12500));
    v8 := KronosDivide(v7,25000,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=0 then begin D.Step(1359); goto B1359 end else begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1359); goto B1359 end;
  B1359:
    v1 := D.Words[D.Global(5)];
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1412); goto B1412 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1412); goto B1412 end;
  B1380:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1412); goto B1412 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(1412); goto B1412 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(1412); goto B1412 end;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(1412); goto B1412 end;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := KronosDivide(v2,1000,kdDiv);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(1412); goto B1412 end;
  B1411:
    v1 := D.Argument();
    begin D.Step(1412); goto B1412 end;
  B1412:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1414;
    D.Enter(3,D.Frame^);
    Exit;
  B1414:
    PC := 1415;
    D.Enter(6,D.Frame^);
    Exit;
  B1415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1416;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1416: goto B1416;
    else D.Trap('invalid continuation') end;
  B1416:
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
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1425, B1433;
  var v1, v2: LongInt;
  begin
    case PC of
      1425: goto B1425;
      1433: goto B1433;
    else D.Trap('invalid continuation') end;
  B1425:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 1433;
    D.Invoke(D.Target(2),10);
    Exit;
  B1433:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1435, B1450, B1453, B1454, B1460, B1461, B1468, B1469, B1476, B1487, B1490, B1500, B1504, B1515, B1525, B1533, B1538, B1540, B1549, B1551, B1554, B1561, B1563, B1565, B1567, B1571, B1574, B1580, B1591, B1593, B1602, B1604, B1608, B1611, B1617, B1619, B1622, B1629, B1636, B1639, B1640, B1642, B1643, B1646, B1652, B1655, B1656, B1657, B1659, B1668, B1671, B1672, B1673, B1675, B1676, B1677, B1679, B1684, B1688, B1689, B1691, B1696, B1700, B1701, B1703, B1706, B1708, B1709, B1711, B1712;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1435: goto B1435;
      1450: goto B1450;
      1453: goto B1453;
      1454: goto B1454;
      1460: goto B1460;
      1461: goto B1461;
      1468: goto B1468;
      1469: goto B1469;
      1476: goto B1476;
      1487: goto B1487;
      1490: goto B1490;
      1500: goto B1500;
      1504: goto B1504;
      1515: goto B1515;
      1525: goto B1525;
      1533: goto B1533;
      1538: goto B1538;
      1540: goto B1540;
      1549: goto B1549;
      1551: goto B1551;
      1554: goto B1554;
      1561: goto B1561;
      1563: goto B1563;
      1565: goto B1565;
      1567: goto B1567;
      1571: goto B1571;
      1574: goto B1574;
      1580: goto B1580;
      1591: goto B1591;
      1593: goto B1593;
      1602: goto B1602;
      1604: goto B1604;
      1608: goto B1608;
      1611: goto B1611;
      1617: goto B1617;
      1619: goto B1619;
      1622: goto B1622;
      1629: goto B1629;
      1636: goto B1636;
      1639: goto B1639;
      1640: goto B1640;
      1642: goto B1642;
      1643: goto B1643;
      1646: goto B1646;
      1652: goto B1652;
      1655: goto B1655;
      1656: goto B1656;
      1657: goto B1657;
      1659: goto B1659;
      1668: goto B1668;
      1671: goto B1671;
      1672: goto B1672;
      1673: goto B1673;
      1675: goto B1675;
      1676: goto B1676;
      1677: goto B1677;
      1679: goto B1679;
      1684: goto B1684;
      1688: goto B1688;
      1689: goto B1689;
      1691: goto B1691;
      1696: goto B1696;
      1700: goto B1700;
      1701: goto B1701;
      1703: goto B1703;
      1706: goto B1706;
      1708: goto B1708;
      1709: goto B1709;
      1711: goto B1711;
      1712: goto B1712;
    else D.Trap('invalid continuation') end;
  B1435:
    D.Reserve(6);
    v1 := D.Pool()+77;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 1450;
    D.Invoke(D.Target(3),9);
    Exit;
  B1450:
    PC := 1453;
    D.Invoke(D.Target(3),8);
    Exit;
  B1453:
    PC := 1454;
    D.Enter(9,D.Frame^);
    Exit;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1460;
    D.Invoke(D.Target(6),2);
    Exit;
  B1460:
    PC := 1461;
    D.Enter(10,D.Frame^);
    Exit;
  B1461:
    v1 := D.Words[D.Global(8)];
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1659); goto B1659 end else begin D.Step(1468); goto B1468 end;
  B1468:
    PC := 1469;
    D.Enter(10,D.Frame^);
    Exit;
  B1469:
    v1 := D.Words[D.Global(8)];
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1476); goto B1476 end;
  B1476:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1487;
    D.Invoke(D.Target(3),10);
    Exit;
  B1487:
    PC := 1490;
    D.Invoke(D.Target(3),7);
    Exit;
  B1490:
    v1 := D.Pool()+72;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1500;
    D.Invoke(D.Target(4),1);
    Exit;
  B1500:
    D.ResultWord(13);
    PC := 1504;
    D.Invoke(D.Target(3),2);
    Exit;
  B1504:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 1515;
    D.Invoke(D.Target(6),7);
    Exit;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 1525;
    D.Invoke(D.Target(6),5);
    Exit;
  B1525:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1533); goto B1533 end;
  B1533:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1538;
    D.Invoke(D.Target(2),3);
    Exit;
  B1538:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1571); goto B1571 end end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 1549;
    D.Invoke(D.Target(2),12);
    Exit;
  B1549:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1571); goto B1571 end end else begin D.Step(1551); goto B1551 end;
  B1551:
    PC := 1554;
    D.Invoke(D.Target(2),1);
    Exit;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 1561;
    D.Invoke(D.Target(2),6);
    Exit;
  B1561:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1571); goto B1571 end end else begin D.Step(1563); goto B1563 end;
  B1563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1565;
    D.Enter(14,D.Frame^);
    Exit;
  B1565:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1571); goto B1571 end end else begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1571;
    D.Invoke(D.Target(2),2);
    Exit;
  B1571:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1619); goto B1619 end;
  B1574:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(1611); goto B1611 end else begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Token(0,13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 1591;
    D.Invoke(D.Target(2),8);
    Exit;
  B1591:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1608); goto B1608 end end else begin D.Step(1593); goto B1593 end;
  B1593:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 1602;
    D.Invoke(D.Target(2),11);
    Exit;
  B1602:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1608); goto B1608 end end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1608;
    D.Invoke(D.Target(2),2);
    Exit;
  B1608:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1619); goto B1619 end;
  B1611:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 101);
    if v2=0 then begin D.Step(1619); goto B1619 end else begin D.Step(1617); goto B1617 end;
  B1617:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(1619); goto B1619 end;
  B1619:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1629;
    D.Invoke(D.Target(2),14);
    Exit;
  B1629:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1636;
    D.Invoke(D.Target(3),4);
    Exit;
  B1636:
    PC := 1639;
    D.Invoke(D.Target(3),11);
    Exit;
  B1639:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1642;
    D.Enter(3,D.Frame^);
    Exit;
  B1642:
    PC := 1643;
    D.Enter(6,D.Frame^);
    Exit;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1646); goto B1646 end;
  B1646:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 1652;
    D.Invoke(D.Target(3),10);
    Exit;
  B1652:
    PC := 1655;
    D.Invoke(D.Target(3),8);
    Exit;
  B1655:
    D.ReturnFrame();
    Exit;
  B1656:
    PC := 1657;
    D.Enter(10,D.Frame^);
    Exit;
  B1657:
    begin D.Step(1461); goto B1461 end;
  B1659:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (128));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1668); goto B1668 end;
  B1668:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1671:
    PC := 1672;
    D.Enter(7,D.Frame^);
    Exit;
  B1672:
    PC := 1673;
    D.Enter(10,D.Frame^);
    Exit;
  B1673:
    begin D.Step(1461); goto B1461 end;
  B1675:
    PC := 1676;
    D.Enter(8,D.Frame^);
    Exit;
  B1676:
    PC := 1677;
    D.Enter(10,D.Frame^);
    Exit;
  B1677:
    begin D.Step(1461); goto B1461 end;
  B1679:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.Global(5);
    Dec(D.Words[D.Check(v1)],1);
    PC := 1688;
    D.Enter(6,D.Frame^);
    Exit;
  B1688:
    PC := 1689;
    D.Enter(10,D.Frame^);
    Exit;
  B1689:
    begin D.Step(1461); goto B1461 end;
  B1691:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(1700); goto B1700 end else begin D.Step(1696); goto B1696 end;
  B1696:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    PC := 1700;
    D.Enter(6,D.Frame^);
    Exit;
  B1700:
    PC := 1701;
    D.Enter(10,D.Frame^);
    Exit;
  B1701:
    begin D.Step(1461); goto B1461 end;
  B1703:
    v1 := D.Argument();
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    PC := 1706;
    D.Enter(11,D.Frame^);
    Exit;
  B1706:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1708); goto B1708 end;
  B1708:
    PC := 1709;
    D.Enter(12,D.Frame^);
    Exit;
  B1709:
    begin D.Step(1461); goto B1461 end;
  B1711:
    PC := 1712;
    D.Enter(10,D.Frame^);
    Exit;
  B1712:
    begin D.Step(1461); goto B1461 end;
  end;
  procedure Routine15;
  label B1714, B1724, B1729, B1775;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1714: goto B1714;
      1724: goto B1724;
      1729: goto B1729;
      1775: goto B1775;
    else D.Trap('invalid continuation') end;
  B1714:
    D.Reserve(3);
    v1 := D.Pool()+81;
    D.ResultWord(v1);
    D.ResultWord(49);
    PC := 1724;
    D.Invoke(D.Target(3),5);
    Exit;
  B1724:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1729); goto B1729 end;
  B1729:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+6)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) + (43981));
    D.Words[D.Check(Int64(v11)+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1775); goto B1775 end;
  B1775:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1776, B1785, B1795, B1797, B1806, B1808, B1812, B1814, B1815, B1820, B1837, B1838, B1847;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1776: goto B1776;
      1785: goto B1785;
      1795: goto B1795;
      1797: goto B1797;
      1806: goto B1806;
      1808: goto B1808;
      1812: goto B1812;
      1814: goto B1814;
      1815: goto B1815;
      1820: goto B1820;
      1837: goto B1837;
      1838: goto B1838;
      1847: goto B1847;
    else D.Trap('invalid continuation') end;
  B1776:
    v1 := D.Words[D.Global(9)];
    v2 := D.Pool()+94;
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 1785;
    D.Invoke(D.Target(6),3);
    Exit;
  B1785:
    v1 := D.Global(10);
    v2 := D.Words[D.Global(9)];
    v3 := D.Token(0,13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    PC := 1795;
    D.Invoke(D.Target(2),8);
    Exit;
  B1795:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1812); goto B1812 end end else begin D.Step(1797); goto B1797 end;
  B1797:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 1806;
    D.Invoke(D.Target(2),11);
    Exit;
  B1806:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1812); goto B1812 end end else begin D.Step(1808); goto B1808 end;
  B1808:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 1812;
    D.Invoke(D.Target(2),2);
    Exit;
  B1812:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1815); goto B1815 end else begin D.Step(1814); goto B1814 end;
  B1814:
    PC := 1815;
    D.Enter(15,D.Frame^);
    Exit;
  B1815:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 31;
    begin D.Step(1820); goto B1820 end;
  B1820:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) + (43981));
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(1838); goto B1838 end else begin D.Step(1837); goto B1837 end;
  B1837:
    PC := 1838;
    D.Enter(15,D.Frame^);
    Exit;
  B1838:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1820); goto B1820 end else begin D.Step(1847); goto B1847 end;
  B1847:
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..547: Routine2;
    550..603: Routine3;
    604..640: Routine4;
    641..677: Routine5;
    678..753: Routine6;
    754..776: Routine7;
    777..803: Routine8;
    804..840: Routine9;
    841..844: Routine10;
    848..871: Routine11;
    872..1415: Routine12;
    1416..1416: Routine13;
    1425..1433: Routine14;
    1435..1712: Routine1;
    1714..1775: Routine15;
    1776..1847: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

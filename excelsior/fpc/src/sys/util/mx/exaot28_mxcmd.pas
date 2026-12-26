unit ExAot28_mxCmd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx/mxCmd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init28(var Image: TCodeModule);
procedure Run28(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init28(var Image: TCodeModule);
  const DataBytes: array[0..1203] of Byte = (
    109,120,67,109,100,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,3,5,1,2,2,2,3,
    3,3,2,2,3,3,1,1,2,2,3,2,1,1,1,1,1,1,1,1,1,1,1,1,2,2,3,2,1,1,1,1,
    1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,
    7,7,7,1,1,1,2,2,1,7,3,2,1,1,2,2,1,2,1,1,3,2,1,2,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,7,7,7,7,1,2,2,2,1,1,1,2,
    7,7,7,7,7,7,7,7,0,0,0,0,163,0,0,0,162,0,0,0,161,0,0,0,160,0,0,0,165,0,0,0,
    164,0,0,0,164,0,0,0,165,0,0,0,255,0,0,0,160,0,0,0,162,0,0,0,161,0,0,0,163,0,0,0,
    138,0,0,0,139,0,0,0,175,0,0,0,252,255,255,255,137,0,0,0,136,0,0,0,142,0,0,0,143,0,0,0,
    251,255,255,255,164,0,0,0,165,0,0,0,172,0,0,0,255,0,0,0,255,0,0,0,254,255,255,255,253,255,255,255,
    169,0,0,0,255,0,0,0,255,0,0,0,170,0,0,0,171,0,0,0,168,0,0,0,255,0,0,0,255,0,0,0,
    255,0,0,0,255,255,255,255,255,255,255,255,255,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,
    154,0,0,0,255,0,0,0,255,0,0,0,155,0,0,0,153,0,0,0,152,0,0,0,255,0,0,0,255,0,0,0,
    255,0,0,0,206,7,0,0,189,7,0,0,178,7,0,0,170,7,0,0,156,7,0,0,144,25,0,0,144,25,0,0,
    127,25,0,0,133,25,0,0,133,25,0,0,133,25,0,0,133,25,0,0,159,25,0,0,144,25,0,0,90,27,0,0,
    108,27,0,0,108,27,0,0,114,27,0,0,102,27,0,0,102,27,0,0,97,27,0,0,97,27,0,0,213,29,0,0,
    130,29,0,0,130,29,0,0,105,29,0,0,151,29,0,0,176,29,0,0,207,29,0,0,201,29,0,0,71,30,0,0,
    226,2,0,0,5,3,0,0,41,3,0,0,233,3,0,0,8,4,0,0,45,4,0,0,63,4,0,0,79,4,0,0,
    136,4,0,0,163,5,0,0,142,5,0,0,82,5,0,0,40,6,0,0,93,6,0,0,164,6,0,0,234,6,0,0,
    17,7,0,0,48,5,0,0,193,5,0,0,24,7,0,0,223,5,0,0,244,5,0,0,68,7,0,0,73,7,0,0,
    78,7,0,0,83,7,0,0,89,7,0,0,95,7,0,0,99,7,0,0,106,7,0,0,228,7,0,0,255,7,0,0,
    68,8,0,0,250,8,0,0,54,9,0,0,163,9,0,0,206,9,0,0,20,10,0,0,131,10,0,0,226,10,0,0,
    235,10,0,0,185,10,0,0,191,11,0,0,250,11,0,0,18,12,0,0,55,12,0,0,86,12,0,0,143,12,0,0,
    252,13,0,0,34,14,0,0,155,13,0,0,47,14,0,0,58,14,0,0,76,14,0,0,103,14,0,0,228,14,0,0,
    42,16,0,0,103,16,0,0,60,16,0,0,145,16,0,0,163,16,0,0,75,17,0,0,192,17,0,0,210,17,0,0,
    177,19,0,0,216,19,0,0,242,19,0,0,21,20,0,0,28,20,0,0,239,20,0,0,255,17,0,0,21,18,0,0,
    50,18,0,0,58,21,0,0,225,21,0,0,8,22,0,0,69,22,0,0,87,22,0,0,83,23,0,0,31,16,0,0,
    236,14,0,0,87,15,0,0,163,18,0,0,214,18,0,0,148,24,0,0,102,28,0,0,44,29,0,0,104,24,0,0,
    80,2,0,0,106,2,0,0,174,3,0,0,242,12,0,0,251,29,0,0,26,30,0,0,165,2,0,0,203,2,0,0,
    232,2,0,0,49,3,0,0,68,3,0,0,95,3,0,0,137,3,0,0,102,4,0,0,252,5,0,0,8,8,0,0,
    34,8,0,0,60,8,0,0,190,8,0,0,216,8,0,0,242,8,0,0,21,11,0,0,77,11,0,0,85,11,0,0,
    116,11,0,0,143,11,0,0,217,11,0,0,36,13,0,0,110,13,0,0,128,13,0,0,194,13,0,0,218,13,0,0,
    161,15,0,0,201,15,0,0,221,15,0,0,211,16,0,0,40,17,0,0,199,18,0,0,90,20,0,0,23,21,0,0,
    126,21,0,0,122,22,0,0,175,22,0,0,50,23,0,0,42,24,0,0,178,23,0,0,207,23,0,0,199,24,0,0,
    123,26,0,0,164,25,0,0,76,25,0,0,57,26,0,0,195,26,0,0,202,27,0,0,131,27,0,0,74,28,0,0,
    154,28,0,0,5,29,0,0,40,30,0,0,18,0,0,0,7,0,0,0);

  begin with Image do begin
    Name := 'mxCmd'; Path := Name+'.pas';
    Pool := 151; Procs := 148; Code := Procs;
    Multi := 1; Extra := 7;
    Globals := 41; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 27;
    Imports[1].Target := 52;
    Imports[2].Target := 23;
    Imports[3].Target := 55;
  end end;

procedure Run28(var PC: Integer; const D: TDirectContext);
  procedure Routine89;
  label B592, B609, B612;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      592: goto B592;
      609: goto B609;
      612: goto B612;
    else D.Trap('invalid continuation') end;
  B592:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Mask^;
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and not (v2);
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+2)];
    v5 := Ord((Cardinal(30)<32) and Odd(Cardinal(v4) shr (30 and 31)));
    if v5=0 then begin D.Step(612); goto B612 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v1;
    begin D.Step(612); goto B612 end;
  B612:
    v1 := D.ProcessBase^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B618, B642, B645, B649, B651, B657, B663, B667, B669, B671, B673, B676;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      618: goto B618;
      642: goto B642;
      645: goto B645;
      649: goto B649;
      651: goto B651;
      657: goto B657;
      663: goto B663;
      667: goto B667;
      669: goto B669;
      671: goto B671;
      673: goto B673;
      676: goto B676;
    else D.Trap('invalid continuation') end;
  B618:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ProcessBase^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Mask^;
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 or (v4);
    D.Mask^ := v5;
    v6 := D.Words[D.Check(D.Frame^+2)];
    v7 := Ord((Cardinal(30)<32) and Odd(Cardinal(v6) shr (30 and 31)));
    if v7=0 then begin D.Step(645); goto B645 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v1;
    begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(651); goto B651 end else begin D.Step(649); goto B649 end;
  B649:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B651:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 65);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(667); goto B667 end end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 66);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(667); goto B667 end end else begin D.Step(663); goto B663 end;
  B663:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 67);
    D.ResultWord(v2);
    begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Argument();
    if v1=0 then begin D.Step(671); goto B671 end else begin D.Step(669); goto B669 end;
  B669:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B673:
    D.Trap('TRAP 70');
    Exit;
  B676:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B677, B682, B692;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      677: goto B677;
      682: goto B682;
      692: goto B692;
    else D.Trap('invalid continuation') end;
  B677:
    v1 := D.Global(8);
    D.ResultWord(v1);
    PC := 682;
    D.Invoke(D.Target(2),11);
    Exit;
  B682:
    D.Words[D.Global(9)] := 0;
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 692;
    D.Invoke(D.Target(2),7);
    Exit;
  B692:
    D.Words[D.Global(11)] := 0;
    v1 := D.Global(12);
    v2 := D.Global(13);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(5)] := 0;
    v4 := -(1);
    D.Words[D.Global(14)] := v4;
    D.Words[D.Global(15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B715, B720, B728, B737;
  var v1, v2: LongInt;
  begin
    case PC of
      715: goto B715;
      720: goto B720;
      728: goto B728;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B715:
    v1 := D.Global(8);
    D.ResultWord(v1);
    PC := 720;
    D.Invoke(D.Target(2),12);
    Exit;
  B720:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 728;
    D.Invoke(D.Target(2),8);
    Exit;
  B728:
    v1 := D.Global(12);
    v2 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 737;
    D.Invoke(D.Target(2),9);
    Exit;
  B737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B738;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      738: goto B738;
    else D.Trap('invalid continuation') end;
  B738:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Cardinal(v1) shl (10 and 31));
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B744, B756, B760;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      744: goto B744;
      756: goto B756;
      760: goto B760;
    else D.Trap('invalid continuation') end;
  B744:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := -(1);
    D.Words[D.Global(14)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(760); goto B760 end else begin D.Step(756); goto B756 end;
  B756:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],2);
    begin D.Step(760); goto B760 end;
  B760:
    D.Words[D.Global(15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(6)];
    D.Words[D.Global(5)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B773, B784, B799;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      773: goto B773;
      784: goto B784;
      799: goto B799;
    else D.Trap('invalid continuation') end;
  B773:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(799); goto B799 end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Global(12);
    v2 := D.Global(13);
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (1024));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 799;
    D.Invoke(D.Target(2),9);
    Exit;
  B799:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(6);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B809, B814;
  var v1, v2: LongInt;
  begin
    case PC of
      809: goto B809;
      814: goto B814;
    else D.Trap('invalid continuation') end;
  B809:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v2;
    D.ResultWord(v2);
    PC := 814;
    D.Enter(2,D.Frame^);
    Exit;
  B814:
    D.Words[D.Global(15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B817, B822, B833;
  var v1, v2: LongInt;
  begin
    case PC of
      817: goto B817;
      822: goto B822;
      833: goto B833;
    else D.Trap('invalid continuation') end;
  B817:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 822;
    D.Invoke(D.Target(2),13);
    Exit;
  B822:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(10);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 833;
    D.Invoke(D.Target(2),7);
    Exit;
  B833:
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B836, B849, B851;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      836: goto B836;
      849: goto B849;
      851: goto B851;
    else D.Trap('invalid continuation') end;
  B836:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v3 > 1023);
    if v4=0 then begin D.Step(851); goto B851 end else begin D.Step(849); goto B849 end;
  B849:
    PC := 851;
    D.Enter(98,D.Frame^);
    Exit;
  B851:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(11);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B863, B867, B872, B879, B881, B904;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      863: goto B863;
      867: goto B867;
      872: goto B872;
      879: goto B879;
      881: goto B881;
      904: goto B904;
    else D.Trap('invalid continuation') end;
  B863:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(904); goto B904 end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(881); goto B881 end else begin D.Step(879); goto B879 end;
  B879:
    PC := 881;
    D.Enter(98,D.Frame^);
    Exit;
  B881:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(13)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Global(11);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v9)],1);
    begin D.Step(867); goto B867 end;
  B904:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B905, B920, B926, B929, B930, B936, B941;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      905: goto B905;
      920: goto B920;
      926: goto B926;
      929: goto B929;
      930: goto B930;
      936: goto B936;
      941: goto B941;
    else D.Trap('invalid continuation') end;
  B905:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(24) + (v1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.ResultWord(v8);
    PC := 920;
    D.Enter(99,D.Frame^);
    Exit;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(930); goto B930 end else begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 929;
    D.Enter(99,D.Frame^);
    Exit;
  B929:
    D.ReturnFrame();
    Exit;
  B930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    D.ResultWord(v2);
    PC := 936;
    D.Enter(99,D.Frame^);
    Exit;
  B936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,8 and 31);
    D.ResultWord(v2);
    PC := 941;
    D.Enter(99,D.Frame^);
    Exit;
  B941:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B942, B950, B955, B959, B961, B967, B969, B978, B986, B988, B991, B1000;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      942: goto B942;
      950: goto B950;
      955: goto B955;
      959: goto B959;
      961: goto B961;
      967: goto B967;
      969: goto B969;
      978: goto B978;
      986: goto B986;
      988: goto B988;
      991: goto B991;
      1000: goto B1000;
    else D.Trap('invalid continuation') end;
  B942:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(11)];
    if v2=0 then begin D.Step(961); goto B961 end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Global(11)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(961); goto B961 end else begin D.Step(955); goto B955 end;
  B955:
    D.ResultWord(255);
    PC := 959;
    D.Enter(99,D.Frame^);
    Exit;
  B959:
    begin D.Step(950); goto B950 end;
  B961:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 967;
    D.Invoke(D.Target(2),14);
    Exit;
  B967:
    v1 := D.Argument();
    if v1=0 then begin D.Step(988); goto B988 end else begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(256);
    PC := 978;
    D.IndirectCall();
    Exit;
  B978:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 986;
    D.Invoke(D.Target(2),8);
    Exit;
  B986:
    begin D.Step(961); goto B961 end;
  B988:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(1000); goto B1000 end else begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(11)];
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v4);
    PC := 1000;
    D.IndirectCall();
    Exit;
  B1000:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1001, B1019, B1022;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1001: goto B1001;
      1019: goto B1019;
      1022: goto B1022;
    else D.Trap('invalid continuation') end;
  B1001:
    D.Reserve(1);
    v1 := D.Pool()+2;
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(46) shr (v4 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1019); goto B1019 end;
  B1019:
    D.Trap('TRAP 72');
    Exit;
  B1022:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := -(1);
    D.Words[D.Global(14)] := v3;
    D.Words[D.Global(15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1032, B1037, B1038, B1046, B1057, B1058;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1032: goto B1032;
      1037: goto B1037;
      1038: goto B1038;
      1046: goto B1046;
      1057: goto B1057;
      1058: goto B1058;
    else D.Trap('invalid continuation') end;
  B1032:
    v1 := D.ExternalWord(D.Target(4),11);
    if v1=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1037); goto B1037 end;
  B1037:
    D.ReturnFrame();
    Exit;
  B1038:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v2 > 7);
    if v3=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1046); goto B1046 end;
  B1046:
    v1 := D.Pool()+66;
    v2 := -(1);
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1057;
    D.Invoke(D.Target(4),7);
    Exit;
  B1057:
    D.ReturnFrame();
    Exit;
  B1058:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1069, B1074, B1075, B1083, B1086;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1069: goto B1069;
      1074: goto B1074;
      1075: goto B1075;
      1083: goto B1083;
      1086: goto B1086;
    else D.Trap('invalid continuation') end;
  B1069:
    v1 := D.ExternalWord(D.Target(4),11);
    if v1=0 then begin D.Step(1075); goto B1075 end else begin D.Step(1074); goto B1074 end;
  B1074:
    D.ReturnFrame();
    Exit;
  B1075:
    v1 := D.Global(3);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1086); goto B1086 end else begin D.Step(1083); goto B1083 end;
  B1083:
    D.Trap('TRAP 72');
    Exit;
  B1086:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1087, B1095, B1098;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1087: goto B1087;
      1095: goto B1095;
      1098: goto B1098;
    else D.Trap('invalid continuation') end;
  B1087:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(127) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1095); goto B1095 end;
  B1095:
    D.Trap('TRAP 72');
    Exit;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1103, B1104, B1109, B1110, B1122, B1125;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1103: goto B1103;
      1104: goto B1104;
      1109: goto B1109;
      1110: goto B1110;
      1122: goto B1122;
      1125: goto B1125;
    else D.Trap('invalid continuation') end;
  B1103:
    PC := 1104;
    D.Enter(6,D.Frame^);
    Exit;
  B1104:
    v1 := D.ExternalWord(D.Target(4),11);
    if v1=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1109); goto B1109 end;
  B1109:
    D.ReturnFrame();
    Exit;
  B1110:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(5)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1122); goto B1122 end;
  B1122:
    D.Trap('TRAP 72');
    Exit;
  B1125:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B1126, B1132, B1141, B1150, B1159;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1126: goto B1126;
      1132: goto B1132;
      1141: goto B1141;
      1150: goto B1150;
      1159: goto B1159;
    else D.Trap('invalid continuation') end;
  B1126:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1132;
    D.Enter(2,D.Frame^);
    Exit;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1141;
    D.Enter(2,D.Frame^);
    Exit;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1150;
    D.Enter(2,D.Frame^);
    Exit;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 1159;
    D.Enter(2,D.Frame^);
    Exit;
  B1159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1160, B1170, B1175, B1179, B1180, B1182, B1188, B1191, B1193, B1194, B1196, B1203, B1206, B1211, B1215, B1216, B1218, B1223, B1226, B1227, B1229, B1237, B1242, B1244, B1245, B1248, B1250, B1251, B1254, B1255, B1257, B1260, B1263, B1264, B1266, B1273, B1278, B1280, B1281, B1283, B1286, B1287, B1289, B1297, B1300, B1303, B1304, B1306, B1309, B1312, B1317, B1318;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1160: goto B1160;
      1170: goto B1170;
      1175: goto B1175;
      1179: goto B1179;
      1180: goto B1180;
      1182: goto B1182;
      1188: goto B1188;
      1191: goto B1191;
      1193: goto B1193;
      1194: goto B1194;
      1196: goto B1196;
      1203: goto B1203;
      1206: goto B1206;
      1211: goto B1211;
      1215: goto B1215;
      1216: goto B1216;
      1218: goto B1218;
      1223: goto B1223;
      1226: goto B1226;
      1227: goto B1227;
      1229: goto B1229;
      1237: goto B1237;
      1242: goto B1242;
      1244: goto B1244;
      1245: goto B1245;
      1248: goto B1248;
      1250: goto B1250;
      1251: goto B1251;
      1254: goto B1254;
      1255: goto B1255;
      1257: goto B1257;
      1260: goto B1260;
      1263: goto B1263;
      1264: goto B1264;
      1266: goto B1266;
      1273: goto B1273;
      1278: goto B1278;
      1280: goto B1280;
      1281: goto B1281;
      1283: goto B1283;
      1286: goto B1286;
      1287: goto B1287;
      1289: goto B1289;
      1297: goto B1297;
      1300: goto B1300;
      1303: goto B1303;
      1304: goto B1304;
      1306: goto B1306;
      1309: goto B1309;
      1312: goto B1312;
      1317: goto B1317;
      1318: goto B1318;
    else D.Trap('invalid continuation') end;
  B1160:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(1182); goto B1182 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(0) + (v1));
    D.ResultWord(v2);
    PC := 1179;
    D.Enter(3,D.Frame^);
    Exit;
  B1179:
    PC := 1180;
    D.Enter(5,D.Frame^);
    Exit;
  B1180:
    begin D.Step(1312); goto B1312 end;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1188); goto B1188 end;
  B1188:
    D.ResultWord(16);
    PC := 1191;
    D.Enter(3,D.Frame^);
    Exit;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1193;
    D.Enter(2,D.Frame^);
    Exit;
  B1193:
    PC := 1194;
    D.Enter(5,D.Frame^);
    Exit;
  B1194:
    begin D.Step(1312); goto B1312 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 65535);
    if v2=0 then begin D.Step(1218); goto B1218 end else begin D.Step(1203); goto B1203 end;
  B1203:
    D.ResultWord(17);
    PC := 1206;
    D.Enter(3,D.Frame^);
    Exit;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    D.ResultWord(v2);
    PC := 1211;
    D.Enter(2,D.Frame^);
    Exit;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,8 and 31);
    D.ResultWord(v2);
    PC := 1215;
    D.Enter(2,D.Frame^);
    Exit;
  B1215:
    PC := 1216;
    D.Enter(5,D.Frame^);
    Exit;
  B1216:
    begin D.Step(1312); goto B1312 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1229); goto B1229 end else begin D.Step(1223); goto B1223 end;
  B1223:
    D.ResultWord(19);
    PC := 1226;
    D.Enter(3,D.Frame^);
    Exit;
  B1226:
    PC := 1227;
    D.Enter(5,D.Frame^);
    Exit;
  B1227:
    begin D.Step(1312); goto B1312 end;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1242); goto B1242 end;
  B1242:
    D.ResultWord(2);
    PC := 1244;
    D.Enter(3,D.Frame^);
    Exit;
  B1244:
    PC := 1245;
    D.Enter(5,D.Frame^);
    Exit;
  B1245:
    D.ResultWord(167);
    PC := 1248;
    D.Enter(3,D.Frame^);
    Exit;
  B1248:
    D.ResultWord(1);
    PC := 1250;
    D.Enter(3,D.Frame^);
    Exit;
  B1250:
    PC := 1251;
    D.Enter(5,D.Frame^);
    Exit;
  B1251:
    D.ResultWord(143);
    PC := 1254;
    D.Enter(3,D.Frame^);
    Exit;
  B1254:
    PC := 1255;
    D.Enter(6,D.Frame^);
    Exit;
  B1255:
    begin D.Step(1312); goto B1312 end;
  B1257:
    D.ResultWord(18);
    PC := 1260;
    D.Enter(3,D.Frame^);
    Exit;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1263;
    D.Enter(102,D.Frame^);
    Exit;
  B1263:
    PC := 1264;
    D.Enter(5,D.Frame^);
    Exit;
  B1264:
    begin D.Step(1312); goto B1312 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1278); goto B1278 end;
  B1278:
    D.ResultWord(1);
    PC := 1280;
    D.Enter(3,D.Frame^);
    Exit;
  B1280:
    PC := 1281;
    D.Enter(5,D.Frame^);
    Exit;
  B1281:
    PC := 1283;
    D.Enter(23,D.Frame^);
    Exit;
  B1283:
    D.ResultWord(143);
    PC := 1286;
    D.Enter(3,D.Frame^);
    Exit;
  B1286:
    PC := 1287;
    D.Enter(6,D.Frame^);
    Exit;
  B1287:
    begin D.Step(1312); goto B1312 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := Ord(v2 > 65535);
    if v3=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1297); goto B1297 end;
  B1297:
    D.ResultWord(18);
    PC := 1300;
    D.Enter(3,D.Frame^);
    Exit;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1303;
    D.Enter(102,D.Frame^);
    Exit;
  B1303:
    PC := 1304;
    D.Enter(5,D.Frame^);
    Exit;
  B1304:
    begin D.Step(1312); goto B1312 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1309;
    D.Enter(9,D.Frame^);
    Exit;
  B1309:
    D.ResultWord(167);
    PC := 1312;
    D.Enter(3,D.Frame^);
    Exit;
  B1312:
    v1 := D.ExternalWord(D.Target(4),11);
    if v1=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1317); goto B1317 end;
  B1317:
    D.ReturnFrame();
    Exit;
  B1318:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1328, B1336, B1341, B1345, B1346, B1351, B1352;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1328: goto B1328;
      1336: goto B1336;
      1341: goto B1341;
      1345: goto B1345;
      1346: goto B1346;
      1351: goto B1351;
      1352: goto B1352;
    else D.Trap('invalid continuation') end;
  B1328:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(194);
    PC := 1336;
    D.Enter(3,D.Frame^);
    Exit;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    D.ResultWord(v2);
    PC := 1341;
    D.Enter(2,D.Frame^);
    Exit;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,8 and 31);
    D.ResultWord(v2);
    PC := 1345;
    D.Enter(2,D.Frame^);
    Exit;
  B1345:
    PC := 1346;
    D.Enter(5,D.Frame^);
    Exit;
  B1346:
    v1 := D.ExternalWord(D.Target(4),11);
    if v1=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1351); goto B1351 end;
  B1351:
    D.ReturnFrame();
    Exit;
  B1352:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1362, B1367, B1368, B1373, B1379, B1384, B1389, B1391, B1394, B1395, B1396, B1399, B1401, B1402, B1407, B1410, B1413, B1414, B1415, B1417, B1420, B1421;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1362: goto B1362;
      1367: goto B1367;
      1368: goto B1368;
      1373: goto B1373;
      1379: goto B1379;
      1384: goto B1384;
      1389: goto B1389;
      1391: goto B1391;
      1394: goto B1394;
      1395: goto B1395;
      1396: goto B1396;
      1399: goto B1399;
      1401: goto B1401;
      1402: goto B1402;
      1407: goto B1407;
      1410: goto B1410;
      1413: goto B1413;
      1414: goto B1414;
      1415: goto B1415;
      1417: goto B1417;
      1420: goto B1420;
      1421: goto B1421;
    else D.Trap('invalid continuation') end;
  B1362:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1368); goto B1368 end else begin D.Step(1367); goto B1367 end;
  B1367:
    D.ReturnFrame();
    Exit;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1402); goto B1402 end else begin D.Step(1373); goto B1373 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1402); goto B1402 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 < 7);
    if v2=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1391;
    D.Enter(9,D.Frame^);
    Exit;
  B1391:
    D.ResultWord(136);
    PC := 1394;
    D.Enter(3,D.Frame^);
    Exit;
  B1394:
    PC := 1395;
    D.Enter(6,D.Frame^);
    Exit;
  B1395:
    D.ReturnFrame();
    Exit;
  B1396:
    D.ResultWord(22);
    PC := 1399;
    D.Enter(3,D.Frame^);
    Exit;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1401;
    D.Enter(2,D.Frame^);
    Exit;
  B1401:
    D.ReturnFrame();
    Exit;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1410;
    D.Enter(9,D.Frame^);
    Exit;
  B1410:
    D.ResultWord(137);
    PC := 1413;
    D.Enter(3,D.Frame^);
    Exit;
  B1413:
    PC := 1414;
    D.Enter(6,D.Frame^);
    Exit;
  B1414:
    D.ReturnFrame();
    Exit;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1417;
    D.Enter(9,D.Frame^);
    Exit;
  B1417:
    D.ResultWord(136);
    PC := 1420;
    D.Enter(3,D.Frame^);
    Exit;
  B1420:
    PC := 1421;
    D.Enter(6,D.Frame^);
    Exit;
  B1421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1422, B1428, B1433, B1435, B1438, B1440, B1441, B1442;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1422: goto B1422;
      1428: goto B1428;
      1433: goto B1433;
      1435: goto B1435;
      1438: goto B1438;
      1440: goto B1440;
      1441: goto B1441;
      1442: goto B1442;
    else D.Trap('invalid continuation') end;
  B1422:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 15);
    if v3=0 then begin D.Step(1435); goto B1435 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(112) + (v1));
    D.ResultWord(v2);
    PC := 1433;
    D.Enter(3,D.Frame^);
    Exit;
  B1433:
    begin D.Step(1440); goto B1440 end;
  B1435:
    D.ResultWord(51);
    PC := 1438;
    D.Enter(3,D.Frame^);
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1440;
    D.Enter(2,D.Frame^);
    Exit;
  B1440:
    PC := 1441;
    D.Enter(6,D.Frame^);
    Exit;
  B1441:
    PC := 1442;
    D.Enter(6,D.Frame^);
    Exit;
  B1442:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1443, B1449, B1454, B1455, B1461, B1464, B1466, B1467, B1469, B1472;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1443: goto B1443;
      1449: goto B1449;
      1454: goto B1454;
      1455: goto B1455;
      1461: goto B1461;
      1464: goto B1464;
      1466: goto B1466;
      1467: goto B1467;
      1469: goto B1469;
      1472: goto B1472;
    else D.Trap('invalid continuation') end;
  B1443:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 15);
    if v3=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(96) + (v1));
    D.ResultWord(v2);
    PC := 1454;
    D.Enter(3,D.Frame^);
    Exit;
  B1454:
    D.ReturnFrame();
    Exit;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1461); goto B1461 end;
  B1461:
    D.ResultWord(35);
    PC := 1464;
    D.Enter(3,D.Frame^);
    Exit;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1466;
    D.Enter(2,D.Frame^);
    Exit;
  B1466:
    D.ReturnFrame();
    Exit;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1469;
    D.Enter(12,D.Frame^);
    Exit;
  B1469:
    D.ResultWord(96);
    PC := 1472;
    D.Enter(3,D.Frame^);
    Exit;
  B1472:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1473, B1483, B1486, B1491, B1494, B1496, B1499, B1501, B1502;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1473: goto B1473;
      1483: goto B1483;
      1486: goto B1486;
      1491: goto B1491;
      1494: goto B1494;
      1496: goto B1496;
      1499: goto B1499;
      1501: goto B1501;
      1502: goto B1502;
    else D.Trap('invalid continuation') end;
  B1473:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1483); goto B1483 end;
  B1483:
    D.Trap('TRAP 72');
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1491); goto B1491 end;
  B1491:
    D.ResultWord(197);
    PC := 1494;
    D.Enter(3,D.Frame^);
    Exit;
  B1494:
    begin D.Step(1501); goto B1501 end;
  B1496:
    D.ResultWord(196);
    PC := 1499;
    D.Enter(3,D.Frame^);
    Exit;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1501;
    D.Enter(2,D.Frame^);
    Exit;
  B1501:
    PC := 1502;
    D.Enter(5,D.Frame^);
    Exit;
  B1502:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1503, B1508, B1511, B1512, B1515, B1516, B1519, B1522, B1523;
  var v1, v2: LongInt;
  begin
    case PC of
      1503: goto B1503;
      1508: goto B1508;
      1511: goto B1511;
      1512: goto B1512;
      1515: goto B1515;
      1516: goto B1516;
      1519: goto B1519;
      1522: goto B1522;
      1523: goto B1523;
    else D.Trap('invalid continuation') end;
  B1503:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(1512); goto B1512 end else begin D.Step(1508); goto B1508 end;
  B1508:
    D.ResultWord(193);
    PC := 1511;
    D.Enter(3,D.Frame^);
    Exit;
  B1511:
    D.ReturnFrame();
    Exit;
  B1512:
    D.ResultWord(19);
    PC := 1515;
    D.Enter(3,D.Frame^);
    Exit;
  B1515:
    PC := 1516;
    D.Enter(5,D.Frame^);
    Exit;
  B1516:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1519;
    D.Enter(12,D.Frame^);
    Exit;
  B1519:
    D.ResultWord(199);
    PC := 1522;
    D.Enter(3,D.Frame^);
    Exit;
  B1522:
    PC := 1523;
    D.Enter(6,D.Frame^);
    Exit;
  B1523:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1524, B1527, B1530, B1531;
  var v1, v2: LongInt;
  begin
    case PC of
      1524: goto B1524;
      1527: goto B1527;
      1530: goto B1530;
      1531: goto B1531;
    else D.Trap('invalid continuation') end;
  B1524:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1527;
    D.Enter(9,D.Frame^);
    Exit;
  B1527:
    D.ResultWord(132);
    PC := 1530;
    D.Enter(3,D.Frame^);
    Exit;
  B1530:
    PC := 1531;
    D.Enter(6,D.Frame^);
    Exit;
  B1531:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B1532, B1543, B1548, B1550, B1552, B1554, B1560, B1566, B1571;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1532: goto B1532;
      1543: goto B1543;
      1548: goto B1548;
      1550: goto B1550;
      1552: goto B1552;
      1554: goto B1554;
      1560: goto B1560;
      1566: goto B1566;
      1571: goto B1571;
    else D.Trap('invalid continuation') end;
  B1532:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1548); goto B1548 end end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := v1 and (v2);
    D.ResultWord(v3);
    begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1552); goto B1552 end else begin D.Step(1550); goto B1550 end;
  B1550:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1552:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1554); goto B1554 end;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 32);
    if v2=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1560); goto B1560 end;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1566); goto B1566 end;
  B1566:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1554); goto B1554 end;
  B1571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1576, B1584, B1587, B1589, B1592, B1593, B1594, B1600, B1603, B1604, B1606, B1607, B1612, B1614, B1617, B1618, B1619, B1622, B1624, B1627, B1628;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1576: goto B1576;
      1584: goto B1584;
      1587: goto B1587;
      1589: goto B1589;
      1592: goto B1592;
      1593: goto B1593;
      1594: goto B1594;
      1600: goto B1600;
      1603: goto B1603;
      1604: goto B1604;
      1606: goto B1606;
      1607: goto B1607;
      1612: goto B1612;
      1614: goto B1614;
      1617: goto B1617;
      1618: goto B1618;
      1619: goto B1619;
      1622: goto B1622;
      1624: goto B1624;
      1627: goto B1627;
      1628: goto B1628;
    else D.Trap('invalid continuation') end;
  B1576:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1584;
    D.Enter(103,D.Frame^);
    Exit;
  B1584:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1594); goto B1594 end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1589;
    D.Enter(9,D.Frame^);
    Exit;
  B1589:
    D.ResultWord(138);
    PC := 1592;
    D.Enter(3,D.Frame^);
    Exit;
  B1592:
    PC := 1593;
    D.Enter(6,D.Frame^);
    Exit;
  B1593:
    D.ReturnFrame();
    Exit;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1600); goto B1600 end;
  B1600:
    D.ResultWord(177);
    PC := 1603;
    D.Enter(3,D.Frame^);
    Exit;
  B1603:
    PC := 1604;
    D.Enter(6,D.Frame^);
    Exit;
  B1604:
    D.ResultWord(0);
    PC := 1606;
    D.Enter(9,D.Frame^);
    Exit;
  B1606:
    D.ReturnFrame();
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1619); goto B1619 end else begin D.Step(1612); goto B1612 end;
  B1612:
    PC := 1614;
    D.Enter(23,D.Frame^);
    Exit;
  B1614:
    D.ResultWord(136);
    PC := 1617;
    D.Enter(3,D.Frame^);
    Exit;
  B1617:
    PC := 1618;
    D.Enter(6,D.Frame^);
    Exit;
  B1618:
    D.ReturnFrame();
    Exit;
  B1619:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1624;
    D.Enter(9,D.Frame^);
    Exit;
  B1624:
    D.ResultWord(140);
    PC := 1627;
    D.Enter(3,D.Frame^);
    Exit;
  B1627:
    PC := 1628;
    D.Enter(6,D.Frame^);
    Exit;
  B1628:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1629, B1638, B1641, B1643, B1646, B1651, B1654, B1656, B1658, B1661, B1662, B1663, B1669, B1674, B1675, B1678, B1680, B1683, B1688, B1691, B1693, B1695, B1698, B1699;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1629: goto B1629;
      1638: goto B1638;
      1641: goto B1641;
      1643: goto B1643;
      1646: goto B1646;
      1651: goto B1651;
      1654: goto B1654;
      1656: goto B1656;
      1658: goto B1658;
      1661: goto B1661;
      1662: goto B1662;
      1663: goto B1663;
      1669: goto B1669;
      1674: goto B1674;
      1675: goto B1675;
      1678: goto B1678;
      1680: goto B1680;
      1683: goto B1683;
      1688: goto B1688;
      1691: goto B1691;
      1693: goto B1693;
      1695: goto B1695;
      1698: goto B1698;
      1699: goto B1699;
    else D.Trap('invalid continuation') end;
  B1629:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1638;
    D.Enter(103,D.Frame^);
    Exit;
  B1638:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1641); goto B1641 end;
  B1641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1643;
    D.Enter(9,D.Frame^);
    Exit;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1651); goto B1651 end;
  B1651:
    D.ResultWord(227);
    PC := 1654;
    D.Enter(3,D.Frame^);
    Exit;
  B1654:
    D.ResultWord(1);
    PC := 1656;
    D.Enter(2,D.Frame^);
    Exit;
  B1656:
    begin D.Step(1661); goto B1661 end;
  B1658:
    D.ResultWord(139);
    PC := 1661;
    D.Enter(3,D.Frame^);
    Exit;
  B1661:
    PC := 1662;
    D.Enter(6,D.Frame^);
    Exit;
  B1662:
    D.ReturnFrame();
    Exit;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1669); goto B1669 end;
  B1669:
    D.ResultWord(54);
    PC := 1674;
    D.Invoke(D.Target(4),4);
    Exit;
  B1674:
    D.ReturnFrame();
    Exit;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1699); goto B1699 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1680;
    D.Enter(9,D.Frame^);
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1688); goto B1688 end;
  B1688:
    D.ResultWord(227);
    PC := 1691;
    D.Enter(3,D.Frame^);
    Exit;
  B1691:
    D.ResultWord(0);
    PC := 1693;
    D.Enter(2,D.Frame^);
    Exit;
  B1693:
    begin D.Step(1698); goto B1698 end;
  B1695:
    D.ResultWord(141);
    PC := 1698;
    D.Enter(3,D.Frame^);
    Exit;
  B1698:
    PC := 1699;
    D.Enter(6,D.Frame^);
    Exit;
  B1699:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1700, B1709, B1712, B1714, B1717, B1722, B1725, B1727, B1729, B1732, B1733, B1734, B1740, B1745, B1746, B1750, B1753, B1758, B1761, B1763, B1765, B1768, B1769;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1700: goto B1700;
      1709: goto B1709;
      1712: goto B1712;
      1714: goto B1714;
      1717: goto B1717;
      1722: goto B1722;
      1725: goto B1725;
      1727: goto B1727;
      1729: goto B1729;
      1732: goto B1732;
      1733: goto B1733;
      1734: goto B1734;
      1740: goto B1740;
      1745: goto B1745;
      1746: goto B1746;
      1750: goto B1750;
      1753: goto B1753;
      1758: goto B1758;
      1761: goto B1761;
      1763: goto B1763;
      1765: goto B1765;
      1768: goto B1768;
      1769: goto B1769;
    else D.Trap('invalid continuation') end;
  B1700:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1709;
    D.Enter(103,D.Frame^);
    Exit;
  B1709:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1734); goto B1734 end else begin D.Step(1712); goto B1712 end;
  B1712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1714;
    D.Enter(9,D.Frame^);
    Exit;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1722); goto B1722 end;
  B1722:
    D.ResultWord(227);
    PC := 1725;
    D.Enter(3,D.Frame^);
    Exit;
  B1725:
    D.ResultWord(3);
    PC := 1727;
    D.Enter(2,D.Frame^);
    Exit;
  B1727:
    begin D.Step(1732); goto B1732 end;
  B1729:
    D.ResultWord(175);
    PC := 1732;
    D.Enter(3,D.Frame^);
    Exit;
  B1732:
    PC := 1733;
    D.Enter(6,D.Frame^);
    Exit;
  B1733:
    D.ReturnFrame();
    Exit;
  B1734:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1746); goto B1746 end else begin D.Step(1740); goto B1740 end;
  B1740:
    D.ResultWord(54);
    PC := 1745;
    D.Invoke(D.Target(4),4);
    Exit;
  B1745:
    D.ReturnFrame();
    Exit;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 1750;
    D.Enter(9,D.Frame^);
    Exit;
  B1750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1753); goto B1753 end;
  B1753:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1758); goto B1758 end;
  B1758:
    D.ResultWord(227);
    PC := 1761;
    D.Enter(3,D.Frame^);
    Exit;
  B1761:
    D.ResultWord(2);
    PC := 1763;
    D.Enter(2,D.Frame^);
    Exit;
  B1763:
    begin D.Step(1768); goto B1768 end;
  B1765:
    D.ResultWord(169);
    PC := 1768;
    D.Enter(3,D.Frame^);
    Exit;
  B1768:
    PC := 1769;
    D.Enter(6,D.Frame^);
    Exit;
  B1769:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1770, B1784, B1785, B1793, B1794, B1797, B1803, B1804, B1805, B1808;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1770: goto B1770;
      1784: goto B1784;
      1785: goto B1785;
      1793: goto B1793;
      1794: goto B1794;
      1797: goto B1797;
      1803: goto B1803;
      1804: goto B1804;
      1805: goto B1805;
      1808: goto B1808;
    else D.Trap('invalid continuation') end;
  B1770:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := LongInt(Int64(v2) - (160));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(63) shr (v3 and 31)));
    if v4=0 then begin D.Step(1794); goto B1794 end else begin D.Step(1784); goto B1784 end;
  B1784:
    PC := 1785;
    D.Enter(4,D.Frame^);
    Exit;
  B1785:
    v1 := D.Pool()+67;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 1793;
    D.Enter(3,D.Frame^);
    Exit;
  B1793:
    D.ReturnFrame();
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1797); goto B1797 end;
  B1797:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 = 174);
    if v2=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1803); goto B1803 end;
  B1803:
    PC := 1804;
    D.Enter(4,D.Frame^);
    Exit;
  B1804:
    D.ReturnFrame();
    Exit;
  B1805:
    D.ResultWord(174);
    PC := 1808;
    D.Enter(3,D.Frame^);
    Exit;
  B1808:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1809, B1812, B1813, B1814, B1815;
  begin
    case PC of
      1809: goto B1809;
      1812: goto B1812;
      1813: goto B1813;
      1814: goto B1814;
      1815: goto B1815;
    else D.Trap('invalid continuation') end;
  B1809:
    D.ResultWord(192);
    PC := 1812;
    D.Enter(3,D.Frame^);
    Exit;
  B1812:
    PC := 1813;
    D.Enter(6,D.Frame^);
    Exit;
  B1813:
    PC := 1814;
    D.Enter(6,D.Frame^);
    Exit;
  B1814:
    PC := 1815;
    D.Enter(6,D.Frame^);
    Exit;
  B1815:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1816, B1824, B1827, B1828, B1829, B1834, B1836, B1842, B1845, B1847, B1850, B1851, B1852, B1854, B1857, B1858, B1859;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1816: goto B1816;
      1824: goto B1824;
      1827: goto B1827;
      1828: goto B1828;
      1829: goto B1829;
      1834: goto B1834;
      1836: goto B1836;
      1842: goto B1842;
      1845: goto B1845;
      1847: goto B1847;
      1850: goto B1850;
      1851: goto B1851;
      1852: goto B1852;
      1854: goto B1854;
      1857: goto B1857;
      1858: goto B1858;
      1859: goto B1859;
    else D.Trap('invalid continuation') end;
  B1816:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1824); goto B1824 end;
  B1824:
    D.ResultWord(136);
    PC := 1827;
    D.Enter(3,D.Frame^);
    Exit;
  B1827:
    PC := 1828;
    D.Enter(6,D.Frame^);
    Exit;
  B1828:
    D.ReturnFrame();
    Exit;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1834;
    D.Enter(103,D.Frame^);
    Exit;
  B1834:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1836); goto B1836 end;
  B1836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1845); goto B1845 end else begin D.Step(1842); goto B1842 end;
  B1842:
    D.Trap('TRAP 72');
    Exit;
  B1845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1847;
    D.Enter(13,D.Frame^);
    Exit;
  B1847:
    D.ResultWord(136);
    PC := 1850;
    D.Enter(3,D.Frame^);
    Exit;
  B1850:
    PC := 1851;
    D.Enter(6,D.Frame^);
    Exit;
  B1851:
    D.ReturnFrame();
    Exit;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1854;
    D.Enter(9,D.Frame^);
    Exit;
  B1854:
    D.ResultWord(234);
    PC := 1857;
    D.Enter(3,D.Frame^);
    Exit;
  B1857:
    PC := 1858;
    D.Enter(6,D.Frame^);
    Exit;
  B1858:
    PC := 1859;
    D.Enter(6,D.Frame^);
    Exit;
  B1859:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1860, B1863, B1864;
  begin
    case PC of
      1860: goto B1860;
      1863: goto B1863;
      1864: goto B1864;
    else D.Trap('invalid continuation') end;
  B1860:
    D.ResultWord(181);
    PC := 1863;
    D.Enter(3,D.Frame^);
    Exit;
  B1863:
    PC := 1864;
    D.Enter(5,D.Frame^);
    Exit;
  B1864:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1865, B1868, B1869;
  begin
    case PC of
      1865: goto B1865;
      1868: goto B1868;
      1869: goto B1869;
    else D.Trap('invalid continuation') end;
  B1865:
    D.ResultWord(232);
    PC := 1868;
    D.Enter(3,D.Frame^);
    Exit;
  B1868:
    PC := 1869;
    D.Enter(6,D.Frame^);
    Exit;
  B1869:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1870, B1873, B1874;
  begin
    case PC of
      1870: goto B1870;
      1873: goto B1873;
      1874: goto B1874;
    else D.Trap('invalid continuation') end;
  B1870:
    D.ResultWord(233);
    PC := 1873;
    D.Enter(3,D.Frame^);
    Exit;
  B1873:
    PC := 1874;
    D.Enter(5,D.Frame^);
    Exit;
  B1874:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1875, B1878;
  begin
    case PC of
      1875: goto B1875;
      1878: goto B1878;
    else D.Trap('invalid continuation') end;
  B1875:
    D.ResultWord(179);
    PC := 1878;
    D.Enter(3,D.Frame^);
    Exit;
  B1878:
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1881, B1884;
  begin
    case PC of
      1881: goto B1881;
      1884: goto B1884;
    else D.Trap('invalid continuation') end;
  B1881:
    D.ResultWord(180);
    PC := 1884;
    D.Enter(3,D.Frame^);
    Exit;
  B1884:
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1887, B1890;
  begin
    case PC of
      1887: goto B1887;
      1890: goto B1890;
    else D.Trap('invalid continuation') end;
  B1887:
    D.ResultWord(178);
    PC := 1890;
    D.Enter(3,D.Frame^);
    Exit;
  B1890:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1891, B1894, B1897;
  var v1, v2: LongInt;
  begin
    case PC of
      1891: goto B1891;
      1894: goto B1894;
      1897: goto B1897;
    else D.Trap('invalid continuation') end;
  B1891:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1894;
    D.Enter(9,D.Frame^);
    Exit;
  B1894:
    D.ResultWord(200);
    PC := 1897;
    D.Enter(3,D.Frame^);
    Exit;
  B1897:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1898, B1924, B1930, B1933, B1935, B1936, B1937, B1945, B1948, B1951, B1960, B1961, B1962, B1965, B1966, B1969, B1970, B1973, B1976, B1977, B1980, B1981, B1986, B1989, B1991, B1993, B1996, B1997, B1998, B2003, B2006, B2008, B2010, B2013, B2014, B2015, B2019;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1898: goto B1898;
      1924: goto B1924;
      1930: goto B1930;
      1933: goto B1933;
      1935: goto B1935;
      1936: goto B1936;
      1937: goto B1937;
      1945: goto B1945;
      1948: goto B1948;
      1951: goto B1951;
      1960: goto B1960;
      1961: goto B1961;
      1962: goto B1962;
      1965: goto B1965;
      1966: goto B1966;
      1969: goto B1969;
      1970: goto B1970;
      1973: goto B1973;
      1976: goto B1976;
      1977: goto B1977;
      1980: goto B1980;
      1981: goto B1981;
      1986: goto B1986;
      1989: goto B1989;
      1991: goto B1991;
      1993: goto B1993;
      1996: goto B1996;
      1997: goto B1997;
      1998: goto B1998;
      2003: goto B2003;
      2006: goto B2006;
      2008: goto B2008;
      2010: goto B2010;
      2013: goto B2013;
      2014: goto B2014;
      2015: goto B2015;
      2019: goto B2019;
    else D.Trap('invalid continuation') end;
  B1898:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+121;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Pool()+73;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Cardinal(v6) shl (4 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    if (v8<0) or (v8>47) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v4)+(v8))];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 255);
    if v2=0 then begin D.Step(1933); goto B1933 end else begin D.Step(1930); goto B1930 end;
  B1930:
    D.Trap('TRAP 72');
    Exit;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1935;
    D.Enter(3,D.Frame^);
    Exit;
  B1935:
    PC := 1936;
    D.Enter(6,D.Frame^);
    Exit;
  B1936:
    D.ReturnFrame();
    Exit;
  B1937:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := Ord((v2>=0) and (v2<=4));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2015); goto B2015 end else begin D.Step(1945); goto B1945 end;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1948:
    D.ResultWord(156);
    PC := 1951;
    D.Enter(2,D.Frame^);
    Exit;
  B1951:
    v1 := D.Pool()+73;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>47) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 1960;
    D.Enter(3,D.Frame^);
    Exit;
  B1960:
    PC := 1961;
    D.Enter(6,D.Frame^);
    Exit;
  B1961:
    D.ReturnFrame();
    Exit;
  B1962:
    D.ResultWord(171);
    PC := 1965;
    D.Enter(3,D.Frame^);
    Exit;
  B1965:
    PC := 1966;
    D.Enter(6,D.Frame^);
    Exit;
  B1966:
    D.ResultWord(174);
    PC := 1969;
    D.Enter(3,D.Frame^);
    Exit;
  B1969:
    D.ReturnFrame();
    Exit;
  B1970:
    D.ResultWord(240);
    PC := 1973;
    D.Enter(3,D.Frame^);
    Exit;
  B1973:
    D.ResultWord(171);
    PC := 1976;
    D.Enter(3,D.Frame^);
    Exit;
  B1976:
    PC := 1977;
    D.Enter(6,D.Frame^);
    Exit;
  B1977:
    D.ResultWord(174);
    PC := 1980;
    D.Enter(3,D.Frame^);
    Exit;
  B1980:
    D.ReturnFrame();
    Exit;
  B1981:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(1993); goto B1993 end else begin D.Step(1986); goto B1986 end;
  B1986:
    D.ResultWord(227);
    PC := 1989;
    D.Enter(3,D.Frame^);
    Exit;
  B1989:
    D.ResultWord(1);
    PC := 1991;
    D.Enter(2,D.Frame^);
    Exit;
  B1991:
    begin D.Step(1996); goto B1996 end;
  B1993:
    D.ResultWord(139);
    PC := 1996;
    D.Enter(3,D.Frame^);
    Exit;
  B1996:
    PC := 1997;
    D.Enter(6,D.Frame^);
    Exit;
  B1997:
    D.ReturnFrame();
    Exit;
  B1998:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(2010); goto B2010 end else begin D.Step(2003); goto B2003 end;
  B2003:
    D.ResultWord(227);
    PC := 2006;
    D.Enter(3,D.Frame^);
    Exit;
  B2006:
    D.ResultWord(3);
    PC := 2008;
    D.Enter(2,D.Frame^);
    Exit;
  B2008:
    begin D.Step(2013); goto B2013 end;
  B2010:
    D.ResultWord(175);
    PC := 2013;
    D.Enter(3,D.Frame^);
    Exit;
  B2013:
    PC := 2014;
    D.Enter(6,D.Frame^);
    Exit;
  B2014:
    D.ReturnFrame();
    Exit;
  B2015:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B2019:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2020, B2025, B2028, B2029, B2034, B2036, B2039, B2040, B2043, B2046;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2020: goto B2020;
      2025: goto B2025;
      2028: goto B2028;
      2029: goto B2029;
      2034: goto B2034;
      2036: goto B2036;
      2039: goto B2039;
      2040: goto B2040;
      2043: goto B2043;
      2046: goto B2046;
    else D.Trap('invalid continuation') end;
  B2020:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2029); goto B2029 end else begin D.Step(2025); goto B2025 end;
  B2025:
    D.ResultWord(174);
    PC := 2028;
    D.Enter(3,D.Frame^);
    Exit;
  B2028:
    D.ReturnFrame();
    Exit;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2043); goto B2043 end else begin D.Step(2034); goto B2034 end;
  B2034:
    D.ResultWord(0);
    PC := 2036;
    D.Enter(9,D.Frame^);
    Exit;
  B2036:
    D.ResultWord(165);
    PC := 2039;
    D.Enter(3,D.Frame^);
    Exit;
  B2039:
    PC := 2040;
    D.Enter(6,D.Frame^);
    Exit;
  B2040:
    D.Words[D.Global(15)] := 4;
    D.ReturnFrame();
    Exit;
  B2043:
    D.Trap('TRAP 72');
    Exit;
  B2046:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2047, B2051, B2055;
  var v1: LongInt;
  begin
    case PC of
      2047: goto B2047;
      2051: goto B2051;
      2055: goto B2055;
    else D.Trap('invalid continuation') end;
  B2047:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(195);
    PC := 2051;
    D.Enter(3,D.Frame^);
    Exit;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2055;
    D.Enter(30,D.Frame^);
    Exit;
  B2055:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B2056, B2068, B2073, B2075, B2078, B2080, B2081;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2056: goto B2056;
      2068: goto B2068;
      2073: goto B2073;
      2075: goto B2075;
      2078: goto B2078;
      2080: goto B2080;
      2081: goto B2081;
    else D.Trap('invalid continuation') end;
  B2056:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<2) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 15);
    if v4=0 then begin D.Step(2075); goto B2075 end else begin D.Step(2068); goto B2068 end;
  B2068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(64) + (v1));
    D.ResultWord(v2);
    PC := 2073;
    D.Enter(3,D.Frame^);
    Exit;
  B2073:
    begin D.Step(2080); goto B2080 end;
  B2075:
    D.ResultWord(33);
    PC := 2078;
    D.Enter(3,D.Frame^);
    Exit;
  B2078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2080;
    D.Enter(2,D.Frame^);
    Exit;
  B2080:
    PC := 2081;
    D.Enter(5,D.Frame^);
    Exit;
  B2081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B2082, B2094, B2099, B2101, B2104, B2106, B2107;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2082: goto B2082;
      2094: goto B2094;
      2099: goto B2099;
      2101: goto B2101;
      2104: goto B2104;
      2106: goto B2106;
      2107: goto B2107;
    else D.Trap('invalid continuation') end;
  B2082:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<4) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 15);
    if v4=0 then begin D.Step(2101); goto B2101 end else begin D.Step(2094); goto B2094 end;
  B2094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(32) + (v1));
    D.ResultWord(v2);
    PC := 2099;
    D.Enter(3,D.Frame^);
    Exit;
  B2099:
    begin D.Step(2106); goto B2106 end;
  B2101:
    D.ResultWord(32);
    PC := 2104;
    D.Enter(3,D.Frame^);
    Exit;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2106;
    D.Enter(2,D.Frame^);
    Exit;
  B2106:
    PC := 2107;
    D.Enter(5,D.Frame^);
    Exit;
  B2107:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B2108, B2112, B2114, B2115;
  var v1: LongInt;
  begin
    case PC of
      2108: goto B2108;
      2112: goto B2112;
      2114: goto B2114;
      2115: goto B2115;
    else D.Trap('invalid continuation') end;
  B2108:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(242);
    PC := 2112;
    D.Enter(3,D.Frame^);
    Exit;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2114;
    D.Enter(2,D.Frame^);
    Exit;
  B2114:
    PC := 2115;
    D.Enter(5,D.Frame^);
    Exit;
  B2115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2116, B2125, B2131, B2137, B2142, B2144, B2147, B2152, B2153, B2154, B2156, B2160, B2161, B2166, B2169, B2172, B2174, B2175, B2177, B2181, B2184, B2186, B2191, B2196, B2200, B2202, B2205, B2207, B2210, B2215, B2219, B2222, B2223, B2225, B2227, B2229;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2116: goto B2116;
      2125: goto B2125;
      2131: goto B2131;
      2137: goto B2137;
      2142: goto B2142;
      2144: goto B2144;
      2147: goto B2147;
      2152: goto B2152;
      2153: goto B2153;
      2154: goto B2154;
      2156: goto B2156;
      2160: goto B2160;
      2161: goto B2161;
      2166: goto B2166;
      2169: goto B2169;
      2172: goto B2172;
      2174: goto B2174;
      2175: goto B2175;
      2177: goto B2177;
      2181: goto B2181;
      2184: goto B2184;
      2186: goto B2186;
      2191: goto B2191;
      2196: goto B2196;
      2200: goto B2200;
      2202: goto B2202;
      2205: goto B2205;
      2207: goto B2207;
      2210: goto B2210;
      2215: goto B2215;
      2219: goto B2219;
      2222: goto B2222;
      2223: goto B2223;
      2225: goto B2225;
      2227: goto B2227;
      2229: goto B2229;
    else D.Trap('invalid continuation') end;
  B2116:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(6) shr (v3 and 31)));
    if v4=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2125); goto B2125 end;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2131); goto B2131 end;
  B2131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2137); goto B2137 end;
  B2137:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2142); goto B2142 end;
  B2142:
    PC := 2144;
    D.Enter(23,D.Frame^);
    Exit;
  B2144:
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  B2147:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2152); goto B2152 end;
  B2152:
    PC := 2153;
    D.Enter(4,D.Frame^);
    Exit;
  B2153:
    PC := 2154;
    D.Enter(5,D.Frame^);
    Exit;
  B2154:
    PC := 2156;
    D.Enter(23,D.Frame^);
    Exit;
  B2156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2160;
    D.Enter(34,D.Frame^);
    Exit;
  B2160:
    D.ReturnFrame();
    Exit;
  B2161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2177); goto B2177 end else begin D.Step(2166); goto B2166 end;
  B2166:
    D.ResultWord(34);
    PC := 2169;
    D.Enter(3,D.Frame^);
    Exit;
  B2169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2172;
    D.Enter(2,D.Frame^);
    Exit;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2174;
    D.Enter(2,D.Frame^);
    Exit;
  B2174:
    PC := 2175;
    D.Enter(5,D.Frame^);
    Exit;
  B2175:
    begin D.Step(2229); goto B2229 end;
  B2177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2186); goto B2186 end else begin D.Step(2181); goto B2181 end;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2184;
    D.Enter(104,D.Frame^);
    Exit;
  B2184:
    begin D.Step(2229); goto B2229 end;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2207); goto B2207 end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2202); goto B2202 end else begin D.Step(2196); goto B2196 end;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2200;
    D.Enter(106,D.Frame^);
    Exit;
  B2200:
    begin D.Step(2229); goto B2229 end;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2205;
    D.Enter(105,D.Frame^);
    Exit;
  B2205:
    begin D.Step(2229); goto B2229 end;
  B2207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2210;
    D.Enter(19,D.Frame^);
    Exit;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2227); goto B2227 end else begin D.Step(2215); goto B2215 end;
  B2215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(1) - (v1));
    D.ResultWord(v2);
    PC := 2219;
    D.Enter(9,D.Frame^);
    Exit;
  B2219:
    D.ResultWord(137);
    PC := 2222;
    D.Enter(3,D.Frame^);
    Exit;
  B2222:
    PC := 2223;
    D.Enter(6,D.Frame^);
    Exit;
  B2223:
    D.ResultWord(0);
    PC := 2225;
    D.Enter(10,D.Frame^);
    Exit;
  B2225:
    begin D.Step(2229); goto B2229 end;
  B2227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2229;
    D.Enter(10,D.Frame^);
    Exit;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(16)] := v2;
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B2238, B2250, B2255, B2257, B2260, B2262, B2263;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2238: goto B2238;
      2250: goto B2250;
      2255: goto B2255;
      2257: goto B2257;
      2260: goto B2260;
      2262: goto B2262;
      2263: goto B2263;
    else D.Trap('invalid continuation') end;
  B2238:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<4) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 15);
    if v4=0 then begin D.Step(2257); goto B2257 end else begin D.Step(2250); goto B2250 end;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(48) + (v1));
    D.ResultWord(v2);
    PC := 2255;
    D.Enter(3,D.Frame^);
    Exit;
  B2255:
    begin D.Step(2262); goto B2262 end;
  B2257:
    D.ResultWord(48);
    PC := 2260;
    D.Enter(3,D.Frame^);
    Exit;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2262;
    D.Enter(2,D.Frame^);
    Exit;
  B2262:
    PC := 2263;
    D.Enter(6,D.Frame^);
    Exit;
  B2263:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B2264, B2276, B2281, B2283, B2286, B2288, B2289;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2264: goto B2264;
      2276: goto B2276;
      2281: goto B2281;
      2283: goto B2283;
      2286: goto B2286;
      2288: goto B2288;
      2289: goto B2289;
    else D.Trap('invalid continuation') end;
  B2264:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<2) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 15);
    if v4=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2276); goto B2276 end;
  B2276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(80) + (v1));
    D.ResultWord(v2);
    PC := 2281;
    D.Enter(3,D.Frame^);
    Exit;
  B2281:
    begin D.Step(2288); goto B2288 end;
  B2283:
    D.ResultWord(49);
    PC := 2286;
    D.Enter(3,D.Frame^);
    Exit;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2288;
    D.Enter(2,D.Frame^);
    Exit;
  B2288:
    PC := 2289;
    D.Enter(6,D.Frame^);
    Exit;
  B2289:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B2290, B2294, B2296, B2297;
  var v1: LongInt;
  begin
    case PC of
      2290: goto B2290;
      2294: goto B2294;
      2296: goto B2296;
      2297: goto B2297;
    else D.Trap('invalid continuation') end;
  B2290:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(243);
    PC := 2294;
    D.Enter(3,D.Frame^);
    Exit;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2296;
    D.Enter(2,D.Frame^);
    Exit;
  B2296:
    PC := 2297;
    D.Enter(6,D.Frame^);
    Exit;
  B2297:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2298, B2307, B2310, B2313, B2315, B2316, B2318, B2322, B2325, B2327, B2332, B2335, B2340, B2344, B2346, B2349;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2298: goto B2298;
      2307: goto B2307;
      2310: goto B2310;
      2313: goto B2313;
      2315: goto B2315;
      2316: goto B2316;
      2318: goto B2318;
      2322: goto B2322;
      2325: goto B2325;
      2327: goto B2327;
      2332: goto B2332;
      2335: goto B2335;
      2340: goto B2340;
      2344: goto B2344;
      2346: goto B2346;
      2349: goto B2349;
    else D.Trap('invalid continuation') end;
  B2298:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2318); goto B2318 end else begin D.Step(2307); goto B2307 end;
  B2307:
    D.ResultWord(50);
    PC := 2310;
    D.Enter(3,D.Frame^);
    Exit;
  B2310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2313;
    D.Enter(2,D.Frame^);
    Exit;
  B2313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2315;
    D.Enter(2,D.Frame^);
    Exit;
  B2315:
    PC := 2316;
    D.Enter(6,D.Frame^);
    Exit;
  B2316:
    begin D.Step(2349); goto B2349 end;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2327); goto B2327 end else begin D.Step(2322); goto B2322 end;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2325;
    D.Enter(108,D.Frame^);
    Exit;
  B2325:
    begin D.Step(2349); goto B2349 end;
  B2327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2335); goto B2335 end else begin D.Step(2332); goto B2332 end;
  B2332:
    D.Trap('TRAP 72');
    Exit;
  B2335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2340); goto B2340 end;
  B2340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2344;
    D.Enter(109,D.Frame^);
    Exit;
  B2344:
    begin D.Step(2349); goto B2349 end;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2349;
    D.Enter(107,D.Frame^);
    Exit;
  B2349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(16)] := v2;
    D.Words[D.Global(15)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2358, B2367, B2373, B2379, B2381, B2384, B2389, B2392, B2395, B2397, B2398, B2400, B2404, B2407, B2409, B2410, B2412, B2417, B2422, B2425, B2428, B2430, B2433, B2435, B2436, B2438, B2441, B2446, B2450, B2453, B2454, B2456, B2458;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2358: goto B2358;
      2367: goto B2367;
      2373: goto B2373;
      2379: goto B2379;
      2381: goto B2381;
      2384: goto B2384;
      2389: goto B2389;
      2392: goto B2392;
      2395: goto B2395;
      2397: goto B2397;
      2398: goto B2398;
      2400: goto B2400;
      2404: goto B2404;
      2407: goto B2407;
      2409: goto B2409;
      2410: goto B2410;
      2412: goto B2412;
      2417: goto B2417;
      2422: goto B2422;
      2425: goto B2425;
      2428: goto B2428;
      2430: goto B2430;
      2433: goto B2433;
      2435: goto B2435;
      2436: goto B2436;
      2438: goto B2438;
      2441: goto B2441;
      2446: goto B2446;
      2450: goto B2450;
      2453: goto B2453;
      2454: goto B2454;
      2456: goto B2456;
      2458: goto B2458;
    else D.Trap('invalid continuation') end;
  B2358:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(2384); goto B2384 end else begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2384); goto B2384 end else begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2384); goto B2384 end else begin D.Step(2379); goto B2379 end;
  B2379:
    PC := 2381;
    D.Enter(23,D.Frame^);
    Exit;
  B2381:
    D.Words[D.Global(15)] := 3;
    D.ReturnFrame();
    Exit;
  B2384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2400); goto B2400 end else begin D.Step(2389); goto B2389 end;
  B2389:
    D.ResultWord(23);
    PC := 2392;
    D.Enter(3,D.Frame^);
    Exit;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2395;
    D.Enter(2,D.Frame^);
    Exit;
  B2395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2397;
    D.Enter(2,D.Frame^);
    Exit;
  B2397:
    PC := 2398;
    D.Enter(5,D.Frame^);
    Exit;
  B2398:
    begin D.Step(2458); goto B2458 end;
  B2400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2412); goto B2412 end else begin D.Step(2404); goto B2404 end;
  B2404:
    D.ResultWord(21);
    PC := 2407;
    D.Enter(3,D.Frame^);
    Exit;
  B2407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2409;
    D.Enter(2,D.Frame^);
    Exit;
  B2409:
    PC := 2410;
    D.Enter(5,D.Frame^);
    Exit;
  B2410:
    begin D.Step(2458); goto B2458 end;
  B2412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2438); goto B2438 end else begin D.Step(2417); goto B2417 end;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2422); goto B2422 end;
  B2422:
    D.ResultWord(241);
    PC := 2425;
    D.Enter(3,D.Frame^);
    Exit;
  B2425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2428;
    D.Enter(2,D.Frame^);
    Exit;
  B2428:
    begin D.Step(2435); goto B2435 end;
  B2430:
    D.ResultWord(20);
    PC := 2433;
    D.Enter(3,D.Frame^);
    Exit;
  B2433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2435;
    D.Enter(2,D.Frame^);
    Exit;
  B2435:
    PC := 2436;
    D.Enter(5,D.Frame^);
    Exit;
  B2436:
    begin D.Step(2458); goto B2458 end;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2441;
    D.Enter(19,D.Frame^);
    Exit;
  B2441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2446); goto B2446 end;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(1) - (v1));
    D.ResultWord(v2);
    PC := 2450;
    D.Enter(9,D.Frame^);
    Exit;
  B2450:
    D.ResultWord(137);
    PC := 2453;
    D.Enter(3,D.Frame^);
    Exit;
  B2453:
    PC := 2454;
    D.Enter(6,D.Frame^);
    Exit;
  B2454:
    begin D.Step(2458); goto B2458 end;
  B2456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2458;
    D.Enter(12,D.Frame^);
    Exit;
  B2458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(16)] := v2;
    D.Words[D.Global(15)] := 3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2467, B2478, B2481, B2484, B2486, B2487, B2489, B2491, B2494, B2500, B2509;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2467: goto B2467;
      2478: goto B2478;
      2481: goto B2481;
      2484: goto B2484;
      2486: goto B2486;
      2487: goto B2487;
      2489: goto B2489;
      2491: goto B2491;
      2494: goto B2494;
      2500: goto B2500;
      2509: goto B2509;
    else D.Trap('invalid continuation') end;
  B2467:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(2491); goto B2491 end else begin D.Step(2478); goto B2478 end;
  B2478:
    D.ResultWord(34);
    PC := 2481;
    D.Enter(3,D.Frame^);
    Exit;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2484;
    D.Enter(2,D.Frame^);
    Exit;
  B2484:
    D.ResultWord(1);
    PC := 2486;
    D.Enter(2,D.Frame^);
    Exit;
  B2486:
    PC := 2487;
    D.Enter(5,D.Frame^);
    Exit;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2489;
    D.Enter(12,D.Frame^);
    Exit;
  B2489:
    begin D.Step(2494); goto B2494 end;
  B2491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2494;
    D.Enter(18,D.Frame^);
    Exit;
  B2494:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2509); goto B2509 end else begin D.Step(2500); goto B2500 end;
  B2500:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    begin D.Step(2509); goto B2509 end;
  B2509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2510, B2519, B2522, B2527, B2530, B2533, B2535, B2536, B2540, B2543, B2545, B2550, B2555, B2556, B2559, B2561, B2562, B2567, B2570, B2573, B2576, B2578, B2579;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2510: goto B2510;
      2519: goto B2519;
      2522: goto B2522;
      2527: goto B2527;
      2530: goto B2530;
      2533: goto B2533;
      2535: goto B2535;
      2536: goto B2536;
      2540: goto B2540;
      2543: goto B2543;
      2545: goto B2545;
      2550: goto B2550;
      2555: goto B2555;
      2556: goto B2556;
      2559: goto B2559;
      2561: goto B2561;
      2562: goto B2562;
      2567: goto B2567;
      2570: goto B2570;
      2573: goto B2573;
      2576: goto B2576;
      2578: goto B2578;
      2579: goto B2579;
    else D.Trap('invalid continuation') end;
  B2510:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(2522); goto B2522 end else begin D.Step(2519); goto B2519 end;
  B2519:
    D.Trap('TRAP 72');
    Exit;
  B2522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2536); goto B2536 end else begin D.Step(2527); goto B2527 end;
  B2527:
    D.ResultWord(204);
    PC := 2530;
    D.Enter(3,D.Frame^);
    Exit;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2533;
    D.Enter(2,D.Frame^);
    Exit;
  B2533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2535;
    D.Enter(2,D.Frame^);
    Exit;
  B2535:
    D.ReturnFrame();
    Exit;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2543); goto B2543 end end else begin D.Step(2540); goto B2540 end;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(2543); goto B2543 end;
  B2543:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2562); goto B2562 end else begin D.Step(2545); goto B2545 end;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2550); goto B2550 end;
  B2550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(208) + (v1));
    D.ResultWord(v2);
    PC := 2555;
    D.Enter(3,D.Frame^);
    Exit;
  B2555:
    D.ReturnFrame();
    Exit;
  B2556:
    D.ResultWord(207);
    PC := 2559;
    D.Enter(3,D.Frame^);
    Exit;
  B2559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2561;
    D.Enter(2,D.Frame^);
    Exit;
  B2561:
    D.ReturnFrame();
    Exit;
  B2562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2570); goto B2570 end else begin D.Step(2567); goto B2567 end;
  B2567:
    D.Trap('TRAP 72');
    Exit;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2573;
    D.Enter(19,D.Frame^);
    Exit;
  B2573:
    D.ResultWord(205);
    PC := 2576;
    D.Enter(3,D.Frame^);
    Exit;
  B2576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2578;
    D.Enter(2,D.Frame^);
    Exit;
  B2578:
    PC := 2579;
    D.Enter(6,D.Frame^);
    Exit;
  B2579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2580, B2586, B2589, B2594, B2598, B2601, B2603, B2606, B2607, B2609, B2611, B2613, B2618, B2620, B2622, B2625, B2628, B2630, B2632, B2636, B2638, B2640, B2644, B2645, B2648, B2651, B2654, B2657, B2659, B2661, B2666, B2669, B2671, B2673, B2675, B2677, B2679, B2682, B2683, B2686, B2688, B2689, B2690;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2580: goto B2580;
      2586: goto B2586;
      2589: goto B2589;
      2594: goto B2594;
      2598: goto B2598;
      2601: goto B2601;
      2603: goto B2603;
      2606: goto B2606;
      2607: goto B2607;
      2609: goto B2609;
      2611: goto B2611;
      2613: goto B2613;
      2618: goto B2618;
      2620: goto B2620;
      2622: goto B2622;
      2625: goto B2625;
      2628: goto B2628;
      2630: goto B2630;
      2632: goto B2632;
      2636: goto B2636;
      2638: goto B2638;
      2640: goto B2640;
      2644: goto B2644;
      2645: goto B2645;
      2648: goto B2648;
      2651: goto B2651;
      2654: goto B2654;
      2657: goto B2657;
      2659: goto B2659;
      2661: goto B2661;
      2666: goto B2666;
      2669: goto B2669;
      2671: goto B2671;
      2673: goto B2673;
      2675: goto B2675;
      2677: goto B2677;
      2679: goto B2679;
      2682: goto B2682;
      2683: goto B2683;
      2686: goto B2686;
      2688: goto B2688;
      2689: goto B2689;
      2690: goto B2690;
    else D.Trap('invalid continuation') end;
  B2580:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2589); goto B2589 end else begin D.Step(2586); goto B2586 end;
  B2586:
    D.Trap('TRAP 72');
    Exit;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2645); goto B2645 end else begin D.Step(2594); goto B2594 end;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2598;
    D.Enter(106,D.Frame^);
    Exit;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2611); goto B2611 end else begin D.Step(2601); goto B2601 end;
  B2601:
    D.ResultWord(2);
    PC := 2603;
    D.Enter(9,D.Frame^);
    Exit;
  B2603:
    D.ResultWord(141);
    PC := 2606;
    D.Enter(3,D.Frame^);
    Exit;
  B2606:
    PC := 2607;
    D.Enter(6,D.Frame^);
    Exit;
  B2607:
    D.ResultWord(1);
    PC := 2609;
    D.Enter(12,D.Frame^);
    Exit;
  B2609:
    begin D.Step(2620); goto B2620 end;
  B2611:
    D.ResultWord(1);
    PC := 2613;
    D.Enter(12,D.Frame^);
    Exit;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(2620); goto B2620 end else begin D.Step(2618); goto B2618 end;
  B2618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2620;
    D.Enter(13,D.Frame^);
    Exit;
  B2620:
    PC := 2622;
    D.Enter(23,D.Frame^);
    Exit;
  B2622:
    D.ResultWord(200);
    PC := 2625;
    D.Enter(3,D.Frame^);
    Exit;
  B2625:
    D.ResultWord(240);
    PC := 2628;
    D.Enter(3,D.Frame^);
    Exit;
  B2628:
    PC := 2630;
    D.Enter(24,D.Frame^);
    Exit;
  B2630:
    PC := 2632;
    D.Enter(23,D.Frame^);
    Exit;
  B2632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2636;
    D.Enter(106,D.Frame^);
    Exit;
  B2636:
    PC := 2638;
    D.Enter(25,D.Frame^);
    Exit;
  B2638:
    PC := 2640;
    D.Enter(17,D.Frame^);
    Exit;
  B2640:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2644;
    D.Enter(109,D.Frame^);
    Exit;
  B2644:
    D.ReturnFrame();
    Exit;
  B2645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2648;
    D.Enter(105,D.Frame^);
    Exit;
  B2648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2651;
    D.Enter(105,D.Frame^);
    Exit;
  B2651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2661); goto B2661 end else begin D.Step(2654); goto B2654 end;
  B2654:
    D.ResultWord(182);
    PC := 2657;
    D.Enter(3,D.Frame^);
    Exit;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2659;
    D.Enter(2,D.Frame^);
    Exit;
  B2659:
    begin D.Step(2688); goto B2688 end;
  B2661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2673); goto B2673 end else begin D.Step(2666); goto B2666 end;
  B2666:
    D.ResultWord(183);
    PC := 2669;
    D.Enter(3,D.Frame^);
    Exit;
  B2669:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2671;
    D.Enter(2,D.Frame^);
    Exit;
  B2671:
    begin D.Step(2688); goto B2688 end;
  B2673:
    D.ResultWord(1);
    PC := 2675;
    D.Enter(12,D.Frame^);
    Exit;
  B2675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2677;
    D.Enter(13,D.Frame^);
    Exit;
  B2677:
    D.ResultWord(1);
    PC := 2679;
    D.Enter(9,D.Frame^);
    Exit;
  B2679:
    D.ResultWord(137);
    PC := 2682;
    D.Enter(3,D.Frame^);
    Exit;
  B2682:
    PC := 2683;
    D.Enter(6,D.Frame^);
    Exit;
  B2683:
    D.ResultWord(183);
    PC := 2686;
    D.Enter(3,D.Frame^);
    Exit;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2688;
    D.Enter(2,D.Frame^);
    Exit;
  B2688:
    PC := 2689;
    D.Enter(6,D.Frame^);
    Exit;
  B2689:
    PC := 2690;
    D.Enter(6,D.Frame^);
    Exit;
  B2690:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2691, B2701, B2704, B2709, B2713, B2716, B2718, B2722, B2725, B2727, B2729, B2730, B2733, B2737, B2740, B2742, B2743, B2744;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2691: goto B2691;
      2701: goto B2701;
      2704: goto B2704;
      2709: goto B2709;
      2713: goto B2713;
      2716: goto B2716;
      2718: goto B2718;
      2722: goto B2722;
      2725: goto B2725;
      2727: goto B2727;
      2729: goto B2729;
      2730: goto B2730;
      2733: goto B2733;
      2737: goto B2737;
      2740: goto B2740;
      2742: goto B2742;
      2743: goto B2743;
      2744: goto B2744;
    else D.Trap('invalid continuation') end;
  B2691:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(4)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2704); goto B2704 end else begin D.Step(2701); goto B2701 end;
  B2701:
    D.Trap('TRAP 72');
    Exit;
  B2704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2709); goto B2709 end;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2713;
    D.Enter(106,D.Frame^);
    Exit;
  B2713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2716;
    D.Enter(29,D.Frame^);
    Exit;
  B2716:
    PC := 2718;
    D.Enter(23,D.Frame^);
    Exit;
  B2718:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2722;
    D.Enter(109,D.Frame^);
    Exit;
  B2722:
    D.ResultWord(240);
    PC := 2725;
    D.Enter(3,D.Frame^);
    Exit;
  B2725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2727;
    D.Enter(9,D.Frame^);
    Exit;
  B2727:
    PC := 2729;
    D.Enter(17,D.Frame^);
    Exit;
  B2729:
    D.ReturnFrame();
    Exit;
  B2730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2733;
    D.Enter(105,D.Frame^);
    Exit;
  B2733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 2737;
    D.Enter(9,D.Frame^);
    Exit;
  B2737:
    D.ResultWord(183);
    PC := 2740;
    D.Enter(3,D.Frame^);
    Exit;
  B2740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2742;
    D.Enter(2,D.Frame^);
    Exit;
  B2742:
    PC := 2743;
    D.Enter(6,D.Frame^);
    Exit;
  B2743:
    PC := 2744;
    D.Enter(6,D.Frame^);
    Exit;
  B2744:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2745, B2764, B2769, B2777, B2785;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2745: goto B2745;
      2764: goto B2764;
      2769: goto B2769;
      2777: goto B2777;
      2785: goto B2785;
    else D.Trap('invalid continuation') end;
  B2745:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (65535);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,16 and 31);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := -(1);
    D.Words[D.Global(14)] := v6;
    D.Words[D.Global(15)] := 0;
    begin D.Step(2764); goto B2764 end;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2785); goto B2785 end else begin D.Step(2769); goto B2769 end;
  B2769:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 2777;
    D.Enter(2,D.Frame^);
    Exit;
  B2777:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(2764); goto B2764 end;
  B2785:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2786;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2786: goto B2786;
    else D.Trap('invalid continuation') end;
  B2786:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Cardinal(v3) shl (16 and 31));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2795, B2806, B2822;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2795: goto B2795;
      2806: goto B2806;
      2822: goto B2822;
    else D.Trap('invalid continuation') end;
  B2795:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(20)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2822); goto B2822 end else begin D.Step(2806); goto B2806 end;
  B2806:
    v1 := D.Global(19);
    v2 := D.Global(20);
    v3 := D.Words[D.Global(20)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (256));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2822;
    D.Invoke(D.Target(2),9);
    Exit;
  B2822:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(21);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine110;
  label B2837, B2851, B2864, B2869, B2872, B2879, B2885, B2889;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2837: goto B2837;
      2851: goto B2851;
      2864: goto B2864;
      2869: goto B2869;
      2872: goto B2872;
      2879: goto B2879;
      2885: goto B2885;
      2889: goto B2889;
    else D.Trap('invalid continuation') end;
  B2837:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 2851;
    D.Invoke(D.Target(2),7);
    Exit;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+255)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(23)] := v2;
    v3 := D.Words[D.Global(22)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2869); goto B2869 end else begin D.Step(2864); goto B2864 end;
  B2864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(22)] := v1;
    begin D.Step(2889); goto B2889 end;
  B2869:
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+255)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2885); goto B2885 end else begin D.Step(2879); goto B2879 end;
  B2879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+255)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2872); goto B2872 end;
  B2885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+255)] := v2;
    begin D.Step(2889); goto B2889 end;
  B2889:
    D.Words[D.Global(24)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B2893, B2900;
  begin
    case PC of
      2893: goto B2893;
      2900: goto B2900;
    else D.Trap('invalid continuation') end;
  B2893:
    D.Words[D.Global(22)] := 2147483520;
    D.Words[D.Global(7)] := 0;
    PC := 2900;
    D.Enter(110,D.Frame^);
    Exit;
  B2900:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine112;
  label B2901, B2910, B2915, B2927, B2931;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2901: goto B2901;
      2910: goto B2910;
      2915: goto B2915;
      2927: goto B2927;
      2931: goto B2931;
    else D.Trap('invalid continuation') end;
  B2901:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2910); goto B2910 end;
  B2910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2931); goto B2931 end else begin D.Step(2915); goto B2915 end;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+255)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(256);
    PC := 2927;
    D.Invoke(D.Target(2),8);
    Exit;
  B2927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2910); goto B2910 end;
  B2931:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine113;
  label B2932, B2940, B2947, B2957;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2932: goto B2932;
      2940: goto B2940;
      2947: goto B2947;
      2957: goto B2957;
    else D.Trap('invalid continuation') end;
  B2932:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2940); goto B2940 end;
  B2940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 254);
    if v3=0 then begin D.Step(2957); goto B2957 end else begin D.Step(2947); goto B2947 end;
  B2947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],255);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+255)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(2940); goto B2940 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine114;
  label B2959, B2970, B2971, B2976, B2993, B3001, B3006;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2959: goto B2959;
      2970: goto B2970;
      2971: goto B2971;
      2976: goto B2976;
      2993: goto B2993;
      3001: goto B3001;
      3006: goto B3006;
    else D.Trap('invalid continuation') end;
  B2959:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    PC := 2970;
    D.Enter(113,D.Frame^);
    Exit;
  B2970:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2971); goto B2971 end;
  B2971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3006); goto B3006 end else begin D.Step(2976); goto B2976 end;
  B2976:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>254) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 >= 254);
    if v7=0 then begin D.Step(3001); goto B3001 end else begin D.Step(2993); goto B2993 end;
  B2993:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+255)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2971); goto B2971 end;
  B3001:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2971); goto B2971 end;
  B3006:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3007, B3015, B3017;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3007: goto B3007;
      3015: goto B3015;
      3017: goto B3017;
    else D.Trap('invalid continuation') end;
  B3007:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(24)];
    v3 := Ord(v2 > 254);
    if v3=0 then begin D.Step(3017); goto B3017 end else begin D.Step(3015); goto B3015 end;
  B3015:
    PC := 3017;
    D.Enter(110,D.Frame^);
    Exit;
  B3017:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(24)];
    if (v2<0) or (v2>254) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(24);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Global(7);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine115;
  label B3033, B3049, B3056, B3065;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3033: goto B3033;
      3049: goto B3049;
      3056: goto B3056;
      3065: goto B3065;
    else D.Trap('invalid continuation') end;
  B3033:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(3065); goto B3065 end else begin D.Step(3049); goto B3049 end;
  B3049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v4);
    PC := 3056;
    D.Enter(43,D.Frame^);
    Exit;
  B3056:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3049); goto B3049 end else begin D.Step(3065); goto B3065 end;
  B3065:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3066, B3088;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3066: goto B3066;
      3088: goto B3088;
    else D.Trap('invalid continuation') end;
  B3066:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (4));
    v11 := SarLongInt(v10,2 and 31);
    v12 := LongInt(Int64(v11) - (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 3088;
    D.Enter(115,D.Frame^);
    Exit;
  B3088:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3090, B3103, B3109, B3120;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3090: goto B3090;
      3103: goto B3103;
      3109: goto B3109;
      3120: goto B3120;
    else D.Trap('invalid continuation') end;
  B3090:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(3103); goto B3103 end;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 254);
    if v2=0 then begin D.Step(3120); goto B3120 end else begin D.Step(3109); goto B3109 end;
  B3109:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],255);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+255)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(3103); goto B3103 end;
  B3120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>254) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3127, B3143;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3127: goto B3127;
      3143: goto B3143;
    else D.Trap('invalid continuation') end;
  B3127:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,2 and 31);
    Inc(D.Words[D.Check(v3)],v5);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    PC := 3143;
    D.Enter(113,D.Frame^);
    Exit;
  B3143:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (3);
    v6 := LongInt(Int64(v3) + (v5));
    if (v6<0) or (v6>1019) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v1,v6)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B3158, B3169, B3178, B3183, B3193, B3206, B3214;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3158: goto B3158;
      3169: goto B3169;
      3178: goto B3178;
      3183: goto B3183;
      3193: goto B3193;
      3206: goto B3206;
      3214: goto B3214;
    else D.Trap('invalid continuation') end;
  B3158:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    PC := 3169;
    D.Enter(113,D.Frame^);
    Exit;
  B3169:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(3178); goto B3178 end;
  B3178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3214); goto B3214 end else begin D.Step(3183); goto B3183 end;
  B3183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>1019) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.ResultWord(v4);
    PC := 3193;
    D.IndirectCall();
    Exit;
  B3193:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 > 1019);
    if v4=0 then begin D.Step(3178); goto B3178 end else begin D.Step(3206); goto B3206 end;
  B3206:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+255)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3178); goto B3178 end;
  B3214:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B3215, B3227, B3233, B3245, B3247, B3253, B3265, B3270, B3277, B3279, B3281, B3291, B3301, B3306, B3313;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3215: goto B3215;
      3227: goto B3227;
      3233: goto B3233;
      3245: goto B3245;
      3247: goto B3247;
      3253: goto B3253;
      3265: goto B3265;
      3270: goto B3270;
      3277: goto B3277;
      3279: goto B3279;
      3281: goto B3281;
      3291: goto B3291;
      3301: goto B3301;
      3306: goto B3306;
      3313: goto B3313;
    else D.Trap('invalid continuation') end;
  B3215:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(3227); goto B3227 end;
  B3227:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 254);
    if v2=0 then begin D.Step(3253); goto B3253 end else begin D.Step(3233); goto B3233 end;
  B3233:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],255);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+255)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3247); goto B3247 end else begin D.Step(3245); goto B3245 end;
  B3245:
    PC := 3247;
    D.Enter(110,D.Frame^);
    Exit;
  B3247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+255)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3227); goto B3227 end;
  B3253:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(3265); goto B3265 end;
  B3265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3270); goto B3270 end;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 1019);
    if v2=0 then begin D.Step(3281); goto B3281 end else begin D.Step(3277); goto B3277 end;
  B3277:
    PC := 3279;
    D.Enter(110,D.Frame^);
    Exit;
  B3279:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3281); goto B3281 end;
  B3281:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1019) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    D.Store(v3);
    PC := 3291;
    D.IndirectCall();
    Exit;
  B3291:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(3265); goto B3265 end;
  B3301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3313); goto B3313 end else begin D.Step(3306); goto B3306 end;
  B3306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Global(24)] := v3;
    begin D.Step(3313); goto B3313 end;
  B3313:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B3314, B3327, B3330, B3337, B3345, B3351, B3355, B3363;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3314: goto B3314;
      3327: goto B3327;
      3330: goto B3330;
      3337: goto B3337;
      3345: goto B3345;
      3351: goto B3351;
      3355: goto B3355;
      3363: goto B3363;
    else D.Trap('invalid continuation') end;
  B3314:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3330); goto B3330 end else begin D.Step(3327); goto B3327 end;
  B3327:
    D.Trap('TRAP 72');
    Exit;
  B3330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+255)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3351); goto B3351 end else begin D.Step(3337); goto B3337 end;
  B3337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(254);
    D.ResultWord(255);
    PC := 3345;
    D.IndirectCall();
    Exit;
  B3345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+255)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3330); goto B3330 end;
  B3351:
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(3363); goto B3363 end else begin D.Step(3355); goto B3355 end;
  B3355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v2);
    D.ResultWord(254);
    D.ResultWord(v3);
    PC := 3363;
    D.IndirectCall();
    Exit;
  B3363:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine116;
  label B3364, B3375, B3382, B3392, B3395, B3400, B3406, B3412, B3420, B3427;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3364: goto B3364;
      3375: goto B3375;
      3382: goto B3382;
      3392: goto B3392;
      3395: goto B3395;
      3400: goto B3400;
      3406: goto B3406;
      3412: goto B3412;
      3420: goto B3420;
      3427: goto B3427;
    else D.Trap('invalid continuation') end;
  B3364:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(27)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3400); goto B3400 end else begin D.Step(3375); goto B3375 end;
  B3375:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3400); goto B3400 end else begin D.Step(3382); goto B3382 end;
  B3382:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(27)] := v2;
    v3 := D.Words[D.Global(27)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if v4=0 then begin D.Step(3395); goto B3395 end else begin D.Step(3392); goto B3392 end;
  B3392:
    D.Trap('TRAP 72');
    Exit;
  B3395:
    v1 := D.Words[D.Global(27)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3427); goto B3427 end;
  B3400:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3406;
    D.Invoke(D.Target(2),7);
    Exit;
  B3406:
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3420); goto B3420 end else begin D.Step(3412); goto B3412 end;
  B3412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(26)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(27)] := v2;
    begin D.Step(3427); goto B3427 end;
  B3420:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(27)] := v3;
    begin D.Step(3427); goto B3427 end;
  B3427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine117;
  label B3438, B3450;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3438: goto B3438;
      3450: goto B3450;
    else D.Trap('invalid continuation') end;
  B3438:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(27)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(0);
    PC := 3450;
    D.Enter(116,D.Frame^);
    Exit;
  B3450:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(27)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine118;
  label B3456, B3468;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3456: goto B3456;
      3468: goto B3468;
    else D.Trap('invalid continuation') end;
  B3456:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 3468;
    D.Invoke(D.Target(2),7);
    Exit;
  B3468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B3483, B3492, B3493, B3499;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3483: goto B3483;
      3492: goto B3492;
      3493: goto B3493;
      3499: goto B3499;
    else D.Trap('invalid continuation') end;
  B3483:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),11);
    if v1=0 then begin D.Step(3493); goto B3493 end else begin D.Step(3492); goto B3492 end;
  B3492:
    D.ReturnFrame();
    Exit;
  B3493:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3499;
    D.Invoke(D.Target(2),7);
    Exit;
  B3499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.ExternalWord(D.Target(4),10);
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(29)] := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine119;
  label B3522, B3527, B3532, B3541, B3545;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3522: goto B3522;
      3527: goto B3527;
      3532: goto B3532;
      3541: goto B3541;
      3545: goto B3545;
    else D.Trap('invalid continuation') end;
  B3522:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(3527); goto B3527 end;
  B3527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3545); goto B3545 end else begin D.Step(3532); goto B3532 end;
  B3532:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3541;
    D.Invoke(D.Target(2),8);
    Exit;
  B3541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3527); goto B3527 end;
  B3545:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine120;
  label B3546, B3549, B3554, B3569, B3575, B3579;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3546: goto B3546;
      3549: goto B3549;
      3554: goto B3554;
      3569: goto B3569;
      3575: goto B3575;
      3579: goto B3579;
    else D.Trap('invalid continuation') end;
  B3546:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(3549); goto B3549 end;
  B3549:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3579); goto B3579 end else begin D.Step(3554); goto B3554 end;
  B3554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3569;
    D.IndirectCall();
    Exit;
  B3569:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3575;
    D.Invoke(D.Target(2),8);
    Exit;
  B3575:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3549); goto B3549 end;
  B3579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B3580, B3590, B3594, B3598, B3600, B3603, B3614;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3580: goto B3580;
      3590: goto B3590;
      3594: goto B3594;
      3598: goto B3598;
      3600: goto B3600;
      3603: goto B3603;
      3614: goto B3614;
    else D.Trap('invalid continuation') end;
  B3580:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3590;
    D.Enter(97,D.Frame^);
    Exit;
  B3590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3600); goto B3600 end else begin D.Step(3594); goto B3594 end;
  B3594:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    PC := 3598;
    D.Enter(119,D.Frame^);
    Exit;
  B3598:
    begin D.Step(3614); goto B3614 end;
  B3600:
    D.ResultWord(2);
    PC := 3603;
    D.Enter(116,D.Frame^);
    Exit;
  B3603:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v5)+5)] := v6;
    begin D.Step(3614); goto B3614 end;
  B3614:
    D.Words[D.Global(29)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B3618, B3626, B3630;
  var v1, v2: LongInt;
  begin
    case PC of
      3618: goto B3618;
      3626: goto B3626;
      3630: goto B3630;
    else D.Trap('invalid continuation') end;
  B3618:
    D.Reserve(2);
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3626;
    D.Enter(97,D.Frame^);
    Exit;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3630;
    D.Enter(100,D.Frame^);
    Exit;
  B3630:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B3631, B3634, B3639;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3631: goto B3631;
      3634: goto B3634;
      3639: goto B3639;
    else D.Trap('invalid continuation') end;
  B3631:
    v1 := D.Argument();
    D.Store(v1);
    PC := 3634;
    D.Enter(49,D.Frame^);
    Exit;
  B3634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(1);
    PC := 3639;
    D.Enter(116,D.Frame^);
    Exit;
  B3639:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B3642, B3659;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3642: goto B3642;
      3659: goto B3659;
    else D.Trap('invalid continuation') end;
  B3642:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+5)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3659;
    D.Enter(97,D.Frame^);
    Exit;
  B3659:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B3660, B3666;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3660: goto B3660;
      3666: goto B3666;
    else D.Trap('invalid continuation') end;
  B3660:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3666;
    D.Invoke(D.Target(2),7);
    Exit;
  B3666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v11)+3)] := v12;
    D.Words[D.Global(15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B3687, B3703, B3706, B3724, B3729, B3733, B3738, B3744, B3749, B3754, B3758, B3766, B3771, B3774, B3779, B3785, B3796, B3798, B3804, B3807;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3687: goto B3687;
      3703: goto B3703;
      3706: goto B3706;
      3724: goto B3724;
      3729: goto B3729;
      3733: goto B3733;
      3738: goto B3738;
      3744: goto B3744;
      3749: goto B3749;
      3754: goto B3754;
      3758: goto B3758;
      3766: goto B3766;
      3771: goto B3771;
      3774: goto B3774;
      3779: goto B3779;
      3785: goto B3785;
      3796: goto B3796;
      3798: goto B3798;
      3804: goto B3804;
      3807: goto B3807;
    else D.Trap('invalid continuation') end;
  B3687:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(3706); goto B3706 end else begin D.Step(3703); goto B3703 end;
  B3703:
    D.Trap('TRAP 72');
    Exit;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Global(6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Global(27)] := v6;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v7 := D.Words[D.Global(27)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(3729); goto B3729 end else begin D.Step(3724); goto B3724 end;
  B3724:
    D.Words[D.Global(26)] := 2147483520;
    begin D.Step(3766); goto B3766 end;
  B3729:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3733); goto B3733 end;
  B3733:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3766); goto B3766 end else begin D.Step(3738); goto B3738 end;
  B3738:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3758); goto B3758 end else begin D.Step(3744); goto B3744 end;
  B3744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3754); goto B3754 end else begin D.Step(3749); goto B3749 end;
  B3749:
    v1 := D.Words[D.Global(29)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3758); goto B3758 end;
  B3754:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    PC := 3758;
    D.Enter(119,D.Frame^);
    Exit;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3733); goto B3733 end;
  B3766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3774); goto B3774 end else begin D.Step(3771); goto B3771 end;
  B3771:
    v1 := D.Words[D.Global(29)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3774); goto B3774 end;
  B3774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3798); goto B3798 end else begin D.Step(3779); goto B3779 end;
  B3779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3798); goto B3798 end else begin D.Step(3785); goto B3785 end;
  B3785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3796;
    D.Invoke(D.Target(2),8);
    Exit;
  B3796:
    begin D.Step(3774); goto B3774 end;
  B3798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3807); goto B3807 end else begin D.Step(3804); goto B3804 end;
  B3804:
    D.Trap('TRAP 72');
    Exit;
  B3807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(29)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B3812, B3819;
  var v1, v2: LongInt;
  begin
    case PC of
      3812: goto B3812;
      3819: goto B3819;
    else D.Trap('invalid continuation') end;
  B3812:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3819;
    D.Invoke(D.Target(2),8);
    Exit;
  B3819:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B3820, B3833, B3836, B3842, B3847, B3853, B3858, B3862, B3863, B3870, B3878, B3885, B3895, B3897, B3904, B3910;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3820: goto B3820;
      3833: goto B3833;
      3836: goto B3836;
      3842: goto B3842;
      3847: goto B3847;
      3853: goto B3853;
      3858: goto B3858;
      3862: goto B3862;
      3863: goto B3863;
      3870: goto B3870;
      3878: goto B3878;
      3885: goto B3885;
      3895: goto B3895;
      3897: goto B3897;
      3904: goto B3904;
      3910: goto B3910;
    else D.Trap('invalid continuation') end;
  B3820:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 3833;
    D.Enter(49,D.Frame^);
    Exit;
  B3833:
    D.ResultWord(1);
    PC := 3836;
    D.Enter(116,D.Frame^);
    Exit;
  B3836:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(3842); goto B3842 end;
  B3842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3847); goto B3847 end;
  B3847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3897); goto B3897 end else begin D.Step(3853); goto B3853 end;
  B3853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3863); goto B3863 end else begin D.Step(3858); goto B3858 end;
  B3858:
    D.ResultWord(15);
    PC := 3862;
    D.Invoke(D.Target(4),4);
    Exit;
  B3862:
    D.ReturnFrame();
    Exit;
  B3863:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3878); goto B3878 end else begin D.Step(3870); goto B3870 end;
  B3870:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(30)] := v2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3885); goto B3885 end;
  B3878:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(3885); goto B3885 end;
  B3885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3895;
    D.Invoke(D.Target(2),8);
    Exit;
  B3895:
    begin D.Step(3842); goto B3842 end;
  B3897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(3842); goto B3842 end;
  B3904:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3910;
    D.Invoke(D.Target(2),7);
    Exit;
  B3910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(30)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B3927, B3938, B3941, B3951, B3957, B3963, B3968, B3973, B3978, B3984;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3927: goto B3927;
      3938: goto B3938;
      3941: goto B3941;
      3951: goto B3951;
      3957: goto B3957;
      3963: goto B3963;
      3968: goto B3968;
      3973: goto B3973;
      3978: goto B3978;
      3984: goto B3984;
    else D.Trap('invalid continuation') end;
  B3927:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    PC := 3938;
    D.Enter(49,D.Frame^);
    Exit;
  B3938:
    D.ResultWord(3);
    PC := 3941;
    D.Enter(116,D.Frame^);
    Exit;
  B3941:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+3)] := v2;
    v3 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(3951); goto B3951 end;
  B3951:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3978); goto B3978 end else begin D.Step(3957); goto B3957 end;
  B3957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3973); goto B3973 end else begin D.Step(3963); goto B3963 end;
  B3963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3978); goto B3978 end else begin D.Step(3968); goto B3968 end;
  B3968:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.ReturnFrame();
    Exit;
  B3973:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3951); goto B3951 end;
  B3978:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3984;
    D.Invoke(D.Target(2),7);
    Exit;
  B3984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(30)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine121;
  label B4001, B4005, B4011, B4022, B4028, B4032, B4038, B4040;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4001: goto B4001;
      4005: goto B4005;
      4011: goto B4011;
      4022: goto B4022;
      4028: goto B4028;
      4032: goto B4032;
      4038: goto B4038;
      4040: goto B4040;
    else D.Trap('invalid continuation') end;
  B4001:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(4005); goto B4005 end;
  B4005:
    v1 := D.Words[D.Global(30)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4040); goto B4040 end else begin D.Step(4011); goto B4011 end;
  B4011:
    v1 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(30)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=0 then begin D.Step(4032); goto B4032 end else begin D.Step(4022); goto B4022 end;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(14);
    D.ResultWord(v2);
    PC := 4028;
    D.Invoke(D.Target(4),6);
    Exit;
  B4028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    begin D.Step(4032); goto B4032 end;
  B4032:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4038;
    D.Invoke(D.Target(2),8);
    Exit;
  B4038:
    begin D.Step(4005); goto B4005 end;
  B4040:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine122;
  label B4041, B4049;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4041: goto B4041;
      4049: goto B4049;
    else D.Trap('invalid continuation') end;
  B4041:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.ResultWord(10);
    PC := 4049;
    D.Enter(116,D.Frame^);
    Exit;
  B4049:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(28)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine123;
  label B4061, B4079, B4080, B4085, B4094, B4099, B4104, B4107, B4120, B4126;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4061: goto B4061;
      4079: goto B4079;
      4080: goto B4080;
      4085: goto B4085;
      4094: goto B4094;
      4099: goto B4099;
      4104: goto B4104;
      4107: goto B4107;
      4120: goto B4120;
      4126: goto B4126;
    else D.Trap('invalid continuation') end;
  B4061:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    PC := 4079;
    D.Enter(117,D.Frame^);
    Exit;
  B4079:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(4080); goto B4080 end;
  B4080:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4126); goto B4126 end else begin D.Step(4085); goto B4085 end;
  B4085:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(4120); goto B4120 end else begin D.Step(4094); goto B4094 end;
  B4094:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4104); goto B4104 end else begin D.Step(4099); goto B4099 end;
  B4099:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(28)] := v1;
    begin D.Step(4107); goto B4107 end;
  B4104:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(4107); goto B4107 end;
  B4107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(4080); goto B4080 end;
  B4120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4080); goto B4080 end;
  B4126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B4127, B4133, B4136;
  var v1: LongInt;
  begin
    case PC of
      4127: goto B4127;
      4133: goto B4133;
      4136: goto B4136;
    else D.Trap('invalid continuation') end;
  B4127:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 4133;
    D.Enter(49,D.Frame^);
    Exit;
  B4133:
    D.ResultWord(8);
    PC := 4136;
    D.Enter(116,D.Frame^);
    Exit;
  B4136:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B4138, B4144, B4147;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4138: goto B4138;
      4144: goto B4144;
      4147: goto B4147;
    else D.Trap('invalid continuation') end;
  B4138:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 4144;
    D.Enter(49,D.Frame^);
    Exit;
  B4144:
    D.ResultWord(11);
    PC := 4147;
    D.Enter(116,D.Frame^);
    Exit;
  B4147:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(25)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B4156, B4169, B4172, B4182, B4185, B4198;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4156: goto B4156;
      4169: goto B4169;
      4172: goto B4172;
      4182: goto B4182;
      4185: goto B4185;
      4198: goto B4198;
    else D.Trap('invalid continuation') end;
  B4156:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 11);
    if v3=0 then begin D.Step(4172); goto B4172 end else begin D.Step(4169); goto B4169 end;
  B4169:
    D.Trap('TRAP 72');
    Exit;
  B4172:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(25)] := v3;
    PC := 4182;
    D.Enter(49,D.Frame^);
    Exit;
  B4182:
    D.ResultWord(3);
    PC := 4185;
    D.Enter(116,D.Frame^);
    Exit;
  B4185:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 4198;
    D.Enter(123,D.Frame^);
    Exit;
  B4198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B4199, B4208, B4213, B4219, B4224, B4229, B4234, B4235, B4237, B4240;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4199: goto B4199;
      4208: goto B4208;
      4213: goto B4213;
      4219: goto B4219;
      4224: goto B4224;
      4229: goto B4229;
      4234: goto B4234;
      4235: goto B4235;
      4237: goto B4237;
      4240: goto B4240;
    else D.Trap('invalid continuation') end;
  B4199:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(4208); goto B4208 end;
  B4208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4224); goto B4224 end else begin D.Step(4213); goto B4213 end;
  B4213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 11);
    if v3=0 then begin D.Step(4224); goto B4224 end else begin D.Step(4219); goto B4219 end;
  B4219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(4208); goto B4208 end;
  B4224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4235); goto B4235 end else begin D.Step(4229); goto B4229 end;
  B4229:
    D.ResultWord(41);
    PC := 4234;
    D.Invoke(D.Target(4),4);
    Exit;
  B4234:
    D.ReturnFrame();
    Exit;
  B4235:
    PC := 4237;
    D.Enter(49,D.Frame^);
    Exit;
  B4237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4240;
    D.Enter(122,D.Frame^);
    Exit;
  B4240:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B4241, B4247, B4250;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4241: goto B4241;
      4247: goto B4247;
      4250: goto B4250;
    else D.Trap('invalid continuation') end;
  B4241:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 4247;
    D.Enter(49,D.Frame^);
    Exit;
  B4247:
    D.ResultWord(12);
    PC := 4250;
    D.Enter(116,D.Frame^);
    Exit;
  B4250:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(25)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B4259, B4271, B4274, B4279, B4287, B4290, B4292, B4295;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4259: goto B4259;
      4271: goto B4271;
      4274: goto B4274;
      4279: goto B4279;
      4287: goto B4287;
      4290: goto B4290;
      4292: goto B4292;
      4295: goto B4295;
    else D.Trap('invalid continuation') end;
  B4259:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 12);
    if v4=0 then begin D.Step(4274); goto B4274 end else begin D.Step(4271); goto B4271 end;
  B4271:
    D.Trap('TRAP 72');
    Exit;
  B4274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4290); goto B4290 end else begin D.Step(4279); goto B4279 end;
  B4279:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(22)<32) and Odd(Cardinal(v1) shr (22 and 31)));
    if v2=0 then begin D.Step(4290); goto B4290 end else begin D.Step(4287); goto B4287 end;
  B4287:
    D.ResultWord(1);
    PC := 4290;
    D.Enter(16,D.Frame^);
    Exit;
  B4290:
    PC := 4292;
    D.Enter(49,D.Frame^);
    Exit;
  B4292:
    D.ResultWord(13);
    PC := 4295;
    D.Enter(116,D.Frame^);
    Exit;
  B4295:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(25)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine124;
  label B4307, B4320, B4323, B4324, B4338, B4343, B4354;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      4307: goto B4307;
      4320: goto B4320;
      4323: goto B4323;
      4324: goto B4324;
      4338: goto B4338;
      4343: goto B4343;
      4354: goto B4354;
    else D.Trap('invalid continuation') end;
  B4307:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(4324); goto B4324 end else begin D.Step(4320); goto B4320 end;
  B4320:
    D.ResultWord(1);
    PC := 4323;
    D.Enter(116,D.Frame^);
    Exit;
  B4323:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4324); goto B4324 end;
  B4324:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Global(27)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(4338); goto B4338 end;
  B4338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4354); goto B4354 end else begin D.Step(4343); goto B4343 end;
  B4343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(27)] := v1;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(4338); goto B4338 end;
  B4354:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Global(27)] := v4;
    D.Words[D.Check(Int64(v4)+1)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v6)+2)] := 3;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(Int64(v11)+4)] := 0;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v13)+2)] := 4;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    D.Words[D.Check(Int64(v15)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    D.Words[D.Check(Int64(v20)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine125;
  label B4392, B4399, B4416;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4392: goto B4392;
      4399: goto B4399;
      4416: goto B4416;
    else D.Trap('invalid continuation') end;
  B4392:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ResultWord(3);
    PC := 4399;
    D.Enter(116,D.Frame^);
    Exit;
  B4399:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v6)+2)] := 4;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v8);
    D.SaveValues();
    PC := 4416;
    D.Enter(117,D.Frame^);
    Exit;
  B4416:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v7)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B4427, B4442, B4445, B4447, B4461, B4466, B4469, B4472, B4486, B4494, B4496, B4497, B4499, B4500, B4505, B4512, B4521, B4527, B4530, B4543;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4427: goto B4427;
      4442: goto B4442;
      4445: goto B4445;
      4447: goto B4447;
      4461: goto B4461;
      4466: goto B4466;
      4469: goto B4469;
      4472: goto B4472;
      4486: goto B4486;
      4494: goto B4494;
      4496: goto B4496;
      4497: goto B4497;
      4499: goto B4499;
      4500: goto B4500;
      4505: goto B4505;
      4512: goto B4512;
      4521: goto B4521;
      4527: goto B4527;
      4530: goto B4530;
      4543: goto B4543;
    else D.Trap('invalid continuation') end;
  B4427:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 13);
    if v3=0 then begin D.Step(4445); goto B4445 end else begin D.Step(4442); goto B4442 end;
  B4442:
    D.Trap('TRAP 72');
    Exit;
  B4445:
    PC := 4447;
    D.Enter(49,D.Frame^);
    Exit;
  B4447:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Global(25)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(4466); goto B4466 end end else begin D.Step(4461); goto B4461 end;
  B4461:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 12);
    D.ResultWord(v3);
    begin D.Step(4466); goto B4466 end;
  B4466:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4472); goto B4472 end else begin D.Step(4469); goto B4469 end;
  B4469:
    D.Trap('TRAP 72');
    Exit;
  B4472:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(4500); goto B4500 end else begin D.Step(4486); goto B4486 end;
  B4486:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(22)<32) and Odd(Cardinal(v1) shr (22 and 31)));
    if v2=0 then begin D.Step(4497); goto B4497 end else begin D.Step(4494); goto B4494 end;
  B4494:
    PC := 4496;
    D.Enter(124,D.Frame^);
    Exit;
  B4496:
    D.ReturnFrame();
    Exit;
  B4497:
    PC := 4499;
    D.Enter(125,D.Frame^);
    Exit;
  B4499:
    D.ReturnFrame();
    Exit;
  B4500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4521); goto B4521 end else begin D.Step(4505); goto B4505 end;
  B4505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 4512;
    D.Enter(117,D.Frame^);
    Exit;
  B4512:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B4521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4543); goto B4543 end else begin D.Step(4527); goto B4527 end;
  B4527:
    D.ResultWord(3);
    PC := 4530;
    D.Enter(116,D.Frame^);
    Exit;
  B4530:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := 1;
    begin D.Step(4543); goto B4543 end;
  B4543:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B4544, B4550, B4553;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4544: goto B4544;
      4550: goto B4550;
      4553: goto B4553;
    else D.Trap('invalid continuation') end;
  B4544:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 4550;
    D.Enter(49,D.Frame^);
    Exit;
  B4550:
    D.ResultWord(14);
    PC := 4553;
    D.Enter(116,D.Frame^);
    Exit;
  B4553:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(25)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B4562, B4582, B4587, B4588, B4591, B4603, B4606;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4562: goto B4562;
      4582: goto B4582;
      4587: goto B4587;
      4588: goto B4588;
      4591: goto B4591;
      4603: goto B4603;
      4606: goto B4606;
    else D.Trap('invalid continuation') end;
  B4562:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(25)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Global(25)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := 1;
    PC := 4582;
    D.Enter(49,D.Frame^);
    Exit;
  B4582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4588); goto B4588 end else begin D.Step(4587); goto B4587 end;
  B4587:
    D.ReturnFrame();
    Exit;
  B4588:
    D.ResultWord(3);
    PC := 4591;
    D.Enter(116,D.Frame^);
    Exit;
  B4591:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(4606); goto B4606 end else begin D.Step(4603); goto B4603 end;
  B4603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 4;
    begin D.Step(4606); goto B4606 end;
  B4606:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B4607, B4614, B4617;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4607: goto B4607;
      4614: goto B4614;
      4617: goto B4617;
    else D.Trap('invalid continuation') end;
  B4607:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 4614;
    D.Enter(49,D.Frame^);
    Exit;
  B4614:
    D.ResultWord(15);
    PC := 4617;
    D.Enter(116,D.Frame^);
    Exit;
  B4617:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B4629, B4640, B4643, B4645, B4649;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4629: goto B4629;
      4640: goto B4640;
      4643: goto B4643;
      4645: goto B4645;
      4649: goto B4649;
    else D.Trap('invalid continuation') end;
  B4629:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 15);
    if v3=0 then begin D.Step(4643); goto B4643 end else begin D.Step(4640); goto B4640 end;
  B4640:
    D.Trap('TRAP 72');
    Exit;
  B4643:
    PC := 4645;
    D.Enter(49,D.Frame^);
    Exit;
  B4645:
    D.ResultWord(16);
    PC := 4649;
    D.Enter(116,D.Frame^);
    Exit;
  B4649:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(25)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B4658, B4678, B4681, B4683, B4685, B4696, B4716, B4722, B4727, B4730, B4733, B4747, B4751, B4756, B4761, B4764;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4658: goto B4658;
      4678: goto B4678;
      4681: goto B4681;
      4683: goto B4683;
      4685: goto B4685;
      4696: goto B4696;
      4716: goto B4716;
      4722: goto B4722;
      4727: goto B4727;
      4730: goto B4730;
      4733: goto B4733;
      4747: goto B4747;
      4751: goto B4751;
      4756: goto B4756;
      4761: goto B4761;
      4764: goto B4764;
    else D.Trap('invalid continuation') end;
  B4658:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(98304) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4681); goto B4681 end else begin D.Step(4678); goto B4678 end;
  B4678:
    D.Trap('TRAP 72');
    Exit;
  B4681:
    PC := 4683;
    D.Enter(49,D.Frame^);
    Exit;
  B4683:
    PC := 4685;
    D.Enter(117,D.Frame^);
    Exit;
  B4685:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(4716); goto B4716 end else begin D.Step(4696); goto B4696 end;
  B4696:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := 3;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+5)] := v9;
    begin D.Step(4716); goto B4716 end;
  B4716:
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(4727); goto B4727 end end else begin D.Step(4722); goto B4722 end;
  B4722:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 15);
    D.ResultWord(v3);
    begin D.Step(4727); goto B4727 end;
  B4727:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4733); goto B4733 end else begin D.Step(4730); goto B4730 end;
  B4730:
    D.Trap('TRAP 72');
    Exit;
  B4733:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v5 = 1);
    if v6=0 then begin D.Step(4751); goto B4751 end else begin D.Step(4747); goto B4747 end;
  B4747:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B4751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4761); goto B4761 end else begin D.Step(4756); goto B4756 end;
  B4756:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 3;
    begin D.Step(4764); goto B4764 end;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 4;
    begin D.Step(4764); goto B4764 end;
  B4764:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B4771, B4779, B4781, B4784, B4788, B4791, B4795, B4796;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4771: goto B4771;
      4779: goto B4779;
      4781: goto B4781;
      4784: goto B4784;
      4788: goto B4788;
      4791: goto B4791;
      4795: goto B4795;
      4796: goto B4796;
    else D.Trap('invalid continuation') end;
  B4771:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    PC := 4779;
    D.Enter(51,D.Frame^);
    Exit;
  B4779:
    PC := 4781;
    D.Enter(49,D.Frame^);
    Exit;
  B4781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4791); goto B4791 end else begin D.Step(4784); goto B4784 end;
  B4784:
    D.ResultWord(19);
    PC := 4788;
    D.Enter(116,D.Frame^);
    Exit;
  B4788:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4796); goto B4796 end;
  B4791:
    D.ResultWord(20);
    PC := 4795;
    D.Enter(116,D.Frame^);
    Exit;
  B4795:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4796); goto B4796 end;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine126;
  label B4807;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4807: goto B4807;
    else D.Trap('invalid continuation') end;
  B4807:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B4822, B4842, B4845, B4850, B4852, B4862, B4870, B4876, B4881, B4884, B4886, B4891, B4896, B4904, B4909, B4914, B4917, B4919, B4922, B4927, B4933, B4941, B4946, B4949, B4951, B4957, B4962, B4965, B4967, B4971, B4976, B4984, B4990, B4995, B4998, B5000, B5003, B5008, B5013, B5021, B5026, B5029, B5035, B5036, B5037, B5040;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4822: goto B4822;
      4842: goto B4842;
      4845: goto B4845;
      4850: goto B4850;
      4852: goto B4852;
      4862: goto B4862;
      4870: goto B4870;
      4876: goto B4876;
      4881: goto B4881;
      4884: goto B4884;
      4886: goto B4886;
      4891: goto B4891;
      4896: goto B4896;
      4904: goto B4904;
      4909: goto B4909;
      4914: goto B4914;
      4917: goto B4917;
      4919: goto B4919;
      4922: goto B4922;
      4927: goto B4927;
      4933: goto B4933;
      4941: goto B4941;
      4946: goto B4946;
      4949: goto B4949;
      4951: goto B4951;
      4957: goto B4957;
      4962: goto B4962;
      4965: goto B4965;
      4967: goto B4967;
      4971: goto B4971;
      4976: goto B4976;
      4984: goto B4984;
      4990: goto B4990;
      4995: goto B4995;
      4998: goto B4998;
      5000: goto B5000;
      5003: goto B5003;
      5008: goto B5008;
      5013: goto B5013;
      5021: goto B5021;
      5026: goto B5026;
      5029: goto B5029;
      5035: goto B5035;
      5036: goto B5036;
      5037: goto B5037;
      5040: goto B5040;
    else D.Trap('invalid continuation') end;
  B4822:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(25)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(1572864) shr (v4 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(4845); goto B4845 end else begin D.Step(4842); goto B4842 end;
  B4842:
    D.Trap('TRAP 72');
    Exit;
  B4845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    PC := 4850;
    D.Enter(51,D.Frame^);
    Exit;
  B4850:
    PC := 4852;
    D.Enter(49,D.Frame^);
    Exit;
  B4852:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(25)] := v3;
    PC := 4862;
    D.Enter(117,D.Frame^);
    Exit;
  B4862:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 19);
    if v4=0 then begin D.Step(4951); goto B4951 end else begin D.Step(4870); goto B4870 end;
  B4870:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4904); goto B4904 end else begin D.Step(4876); goto B4876 end;
  B4876:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4886); goto B4886 end else begin D.Step(4881); goto B4881 end;
  B4881:
    D.ResultWord(6);
    PC := 4884;
    D.Enter(126,D.Frame^);
    Exit;
  B4884:
    begin D.Step(5029); goto B5029 end;
  B4886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4896); goto B4896 end else begin D.Step(4891); goto B4891 end;
  B4891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(5029); goto B5029 end;
  B4896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    begin D.Step(5029); goto B5029 end;
  B4904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4927); goto B4927 end else begin D.Step(4909); goto B4909 end;
  B4909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4919); goto B4919 end else begin D.Step(4914); goto B4914 end;
  B4914:
    D.ResultWord(3);
    PC := 4917;
    D.Enter(126,D.Frame^);
    Exit;
  B4917:
    begin D.Step(4922); goto B4922 end;
  B4919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(4922); goto B4922 end;
  B4922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(5029); goto B5029 end;
  B4927:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4946); goto B4946 end else begin D.Step(4933); goto B4933 end;
  B4933:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(5029); goto B5029 end else begin D.Step(4941); goto B4941 end;
  B4941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5029); goto B5029 end;
  B4946:
    D.Trap('TRAP 72');
    Exit;
  B4949:
    begin D.Step(5029); goto B5029 end;
  B4951:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4984); goto B4984 end else begin D.Step(4957); goto B4957 end;
  B4957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4967); goto B4967 end else begin D.Step(4962); goto B4962 end;
  B4962:
    D.ResultWord(7);
    PC := 4965;
    D.Enter(126,D.Frame^);
    Exit;
  B4965:
    begin D.Step(5029); goto B5029 end;
  B4967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4976); goto B4976 end else begin D.Step(4971); goto B4971 end;
  B4971:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(5029); goto B5029 end;
  B4976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    begin D.Step(5029); goto B5029 end;
  B4984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5008); goto B5008 end else begin D.Step(4990); goto B4990 end;
  B4990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(5000); goto B5000 end else begin D.Step(4995); goto B4995 end;
  B4995:
    D.ResultWord(3);
    PC := 4998;
    D.Enter(126,D.Frame^);
    Exit;
  B4998:
    begin D.Step(5003); goto B5003 end;
  B5000:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(5003); goto B5003 end;
  B5003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5029); goto B5029 end;
  B5008:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5026); goto B5026 end else begin D.Step(5013); goto B5013 end;
  B5013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(5029); goto B5029 end else begin D.Step(5021); goto B5021 end;
  B5021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5029); goto B5029 end;
  B5026:
    D.Trap('TRAP 72');
    Exit;
  B5029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5037); goto B5037 end else begin D.Step(5035); goto B5035 end;
  B5035:
    PC := 5036;
    D.Enter(5,D.Frame^);
    Exit;
  B5036:
    D.ReturnFrame();
    Exit;
  B5037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5040;
    D.Enter(9,D.Frame^);
    Exit;
  B5040:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B5041, B5053;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5041: goto B5041;
      5053: goto B5053;
    else D.Trap('invalid continuation') end;
  B5041:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 5053;
    D.Invoke(D.Target(2),7);
    Exit;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(31)] := v3;
    D.Words[D.Check(Int64(v3)+6)] := 1;
    v4 := D.Words[D.Global(31)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(31)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v9)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B5080, B5087, B5097, B5099, B5105;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5080: goto B5080;
      5087: goto B5087;
      5097: goto B5097;
      5099: goto B5099;
      5105: goto B5105;
    else D.Trap('invalid continuation') end;
  B5080:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then begin D.Step(5097); goto B5097 end else begin D.Step(5087); goto B5087 end;
  B5087:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v3)+2)] := 1;
    begin D.Step(5099); goto B5099 end;
  B5097:
    PC := 5099;
    D.Enter(23,D.Frame^);
    Exit;
  B5099:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5105;
    D.Enter(34,D.Frame^);
    Exit;
  B5105:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B5106, B5113, B5121, B5126, B5129, B5132, B5134, B5140;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5106: goto B5106;
      5113: goto B5113;
      5121: goto B5121;
      5126: goto B5126;
      5129: goto B5129;
      5132: goto B5132;
      5134: goto B5134;
      5140: goto B5140;
    else D.Trap('invalid continuation') end;
  B5106:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then begin D.Step(5121); goto B5121 end else begin D.Step(5113); goto B5113 end;
  B5113:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v3)+4)] := 1;
    begin D.Step(5121); goto B5121 end;
  B5121:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.ResultWord(0); begin D.Step(5129); goto B5129 end end else begin D.Step(5126); goto B5126 end;
  B5126:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    begin D.Step(5129); goto B5129 end;
  B5129:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5134); goto B5134 end else begin D.Step(5132); goto B5132 end;
  B5132:
    PC := 5134;
    D.Enter(23,D.Frame^);
    Exit;
  B5134:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5140;
    D.Enter(34,D.Frame^);
    Exit;
  B5140:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B5141, B5147;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5141: goto B5141;
      5147: goto B5147;
    else D.Trap('invalid continuation') end;
  B5141:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    PC := 5147;
    D.Enter(8,D.Frame^);
    Exit;
  B5147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B5148, B5157, B5160, B5163, B5174, B5178, B5181, B5184, B5188, B5190, B5194, B5195, B5197, B5201;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5148: goto B5148;
      5157: goto B5157;
      5160: goto B5160;
      5163: goto B5163;
      5174: goto B5174;
      5178: goto B5178;
      5181: goto B5181;
      5184: goto B5184;
      5188: goto B5188;
      5190: goto B5190;
      5194: goto B5194;
      5195: goto B5195;
      5197: goto B5197;
      5201: goto B5201;
    else D.Trap('invalid continuation') end;
  B5148:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.ResultWord(0); begin D.Step(5160); goto B5160 end end else begin D.Step(5157); goto B5157 end;
  B5157:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    begin D.Step(5160); goto B5160 end;
  B5160:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5195); goto B5195 end else begin D.Step(5163); goto B5163 end;
  B5163:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 >= 0);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(31)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(5181); goto B5181 end else begin D.Step(5174); goto B5174 end;
  B5174:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 5178;
    D.Enter(9,D.Frame^);
    Exit;
  B5178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5181); goto B5181 end;
  B5181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(5190); goto B5190 end else begin D.Step(5184); goto B5184 end;
  B5184:
    D.ResultWord(5);
    D.ResultWord(0);
    PC := 5188;
    D.Enter(30,D.Frame^);
    Exit;
  B5188:
    begin D.Step(5194); goto B5194 end;
  B5190:
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 5194;
    D.Enter(30,D.Frame^);
    Exit;
  B5194:
    PC := 5195;
    D.Enter(6,D.Frame^);
    Exit;
  B5195:
    PC := 5197;
    D.Enter(49,D.Frame^);
    Exit;
  B5197:
    D.ResultWord(17);
    PC := 5201;
    D.Enter(116,D.Frame^);
    Exit;
  B5201:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(25)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine127;
  label B5210, B5235, B5240, B5243, B5250, B5252, B5256, B5263, B5265, B5275, B5278, B5281, B5287, B5291, B5293, B5299, B5305, B5312, B5315, B5317, B5320, B5321, B5323, B5326, B5335, B5340, B5343, B5346, B5356, B5358;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5210: goto B5210;
      5235: goto B5235;
      5240: goto B5240;
      5243: goto B5243;
      5250: goto B5250;
      5252: goto B5252;
      5256: goto B5256;
      5263: goto B5263;
      5265: goto B5265;
      5275: goto B5275;
      5278: goto B5278;
      5281: goto B5281;
      5287: goto B5287;
      5291: goto B5291;
      5293: goto B5293;
      5299: goto B5299;
      5305: goto B5305;
      5312: goto B5312;
      5315: goto B5315;
      5317: goto B5317;
      5320: goto B5320;
      5321: goto B5321;
      5323: goto B5323;
      5326: goto B5326;
      5335: goto B5335;
      5340: goto B5340;
      5343: goto B5343;
      5346: goto B5346;
      5356: goto B5356;
      5358: goto B5358;
    else D.Trap('invalid continuation') end;
  B5210:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Global(31)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v5 > 0);
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Global(31)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    if v8=0 then begin D.Step(5281); goto B5281 end else begin D.Step(5235); goto B5235 end;
  B5235:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(5281); goto B5281 end else begin D.Step(5240); goto B5240 end;
  B5240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(5250); goto B5250 end end else begin D.Step(5243); goto B5243 end;
  B5243:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(31)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(5250); goto B5250 end;
  B5250:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5263); goto B5263 end end else begin D.Step(5252); goto B5252 end;
  B5252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5278); goto B5278 end else begin D.Step(5256); goto B5256 end;
  B5256:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(31)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 < v4);
    D.ResultWord(v5);
    begin D.Step(5263); goto B5263 end;
  B5263:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5278); goto B5278 end else begin D.Step(5265); goto B5265 end;
  B5265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.SaveValues();
    PC := 5275;
    D.Enter(117,D.Frame^);
    Exit;
  B5275:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    D.ReturnFrame();
    Exit;
  B5278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(5281); goto B5281 end;
  B5281:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5287;
    D.Enter(33,D.Frame^);
    Exit;
  B5287:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5291;
    D.Enter(12,D.Frame^);
    Exit;
  B5291:
    PC := 5293;
    D.Enter(23,D.Frame^);
    Exit;
  B5293:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5299;
    D.Enter(34,D.Frame^);
    Exit;
  B5299:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5305;
    D.Enter(33,D.Frame^);
    Exit;
  B5305:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5317); goto B5317 end else begin D.Step(5312); goto B5312 end;
  B5312:
    D.ResultWord(162);
    PC := 5315;
    D.Enter(3,D.Frame^);
    Exit;
  B5315:
    begin D.Step(5320); goto B5320 end;
  B5317:
    D.ResultWord(160);
    PC := 5320;
    D.Enter(3,D.Frame^);
    Exit;
  B5320:
    PC := 5321;
    D.Enter(6,D.Frame^);
    Exit;
  B5321:
    PC := 5323;
    D.Enter(49,D.Frame^);
    Exit;
  B5323:
    D.ResultWord(4);
    PC := 5326;
    D.Enter(116,D.Frame^);
    Exit;
  B5326:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    PC := 5335;
    D.Enter(6,D.Frame^);
    Exit;
  B5335:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.ResultWord(0); begin D.Step(5343); goto B5343 end end else begin D.Step(5340); goto B5340 end;
  B5340:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    begin D.Step(5343); goto B5343 end;
  B5343:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5358); goto B5358 end else begin D.Step(5346); goto B5346 end;
  B5346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.SaveValues();
    PC := 5356;
    D.Enter(117,D.Frame^);
    Exit;
  B5356:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    begin D.Step(5358); goto B5358 end;
  B5358:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B5359, B5372, B5375, B5377, B5379, B5398;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5359: goto B5359;
      5372: goto B5372;
      5375: goto B5375;
      5377: goto B5377;
      5379: goto B5379;
      5398: goto B5398;
    else D.Trap('invalid continuation') end;
  B5359:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 17);
    if v4=0 then begin D.Step(5375); goto B5375 end else begin D.Step(5372); goto B5372 end;
  B5372:
    D.Trap('TRAP 72');
    Exit;
  B5375:
    PC := 5377;
    D.Enter(49,D.Frame^);
    Exit;
  B5377:
    PC := 5379;
    D.Enter(127,D.Frame^);
    Exit;
  B5379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(31)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(31)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Global(31)] := v6;
    v7 := D.Check(D.Frame^+5);
    D.ResultWord(v7);
    D.ResultWord(8);
    PC := 5398;
    D.Invoke(D.Target(2),8);
    Exit;
  B5398:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine128;
  label B5399, B5409, B5414, B5423, B5427, B5433;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5399: goto B5399;
      5409: goto B5409;
      5414: goto B5414;
      5423: goto B5423;
      5427: goto B5427;
      5433: goto B5433;
    else D.Trap('invalid continuation') end;
  B5399:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5409); goto B5409 end;
  B5409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5427); goto B5427 end else begin D.Step(5414); goto B5414 end;
  B5414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 5423;
    D.Invoke(D.Target(2),8);
    Exit;
  B5423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(5409); goto B5409 end;
  B5427:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5433;
    D.Invoke(D.Target(2),8);
    Exit;
  B5433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B5434, B5445, B5449, B5463, B5490, B5493, B5501;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5434: goto B5434;
      5445: goto B5445;
      5449: goto B5449;
      5463: goto B5463;
      5490: goto B5490;
      5493: goto B5493;
      5501: goto B5501;
    else D.Trap('invalid continuation') end;
  B5434:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 5445;
    D.Enter(49,D.Frame^);
    Exit;
  B5445:
    D.ResultWord(18);
    PC := 5449;
    D.Enter(116,D.Frame^);
    Exit;
  B5449:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 5463;
    D.Invoke(D.Target(2),7);
    Exit;
  B5463:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := -(2);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(Int64(v3)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    if v13=0 then begin D.Step(5493); goto B5493 end else begin D.Step(5490); goto B5490 end;
  B5490:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(5493); goto B5493 end;
  B5493:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(32)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(32)] := v3;
    PC := 5501;
    D.Enter(6,D.Frame^);
    Exit;
  B5501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine129;
  label B5502, B5517, B5524, B5535, B5543, B5549, B5557, B5559, B5564, B5570, B5577, B5582, B5588, B5593, B5594;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5502: goto B5502;
      5517: goto B5517;
      5524: goto B5524;
      5535: goto B5535;
      5543: goto B5543;
      5549: goto B5549;
      5557: goto B5557;
      5559: goto B5559;
      5564: goto B5564;
      5570: goto B5570;
      5577: goto B5577;
      5582: goto B5582;
      5588: goto B5588;
      5593: goto B5593;
      5594: goto B5594;
    else D.Trap('invalid continuation') end;
  B5502:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 5517;
    D.Invoke(D.Target(2),7);
    Exit;
  B5517:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.SaveValues();
    PC := 5524;
    D.Enter(117,D.Frame^);
    Exit;
  B5524:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Global(32)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(5543); goto B5543 end else begin D.Step(5535); goto B5535 end;
  B5535:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    D.ReturnFrame();
    Exit;
  B5543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5557); goto B5557 end else begin D.Step(5549); goto B5549 end;
  B5549:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B5557:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(5559); goto B5559 end;
  B5559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5577); goto B5577 end else begin D.Step(5564); goto B5564 end;
  B5564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(5577); goto B5577 end else begin D.Step(5570); goto B5570 end;
  B5570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5559); goto B5559 end;
  B5577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5594); goto B5594 end else begin D.Step(5582); goto B5582 end;
  B5582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5594); goto B5594 end else begin D.Step(5588); goto B5588 end;
  B5588:
    D.ResultWord(45);
    PC := 5593;
    D.Invoke(D.Target(4),4);
    Exit;
  B5593:
    D.ReturnFrame();
    Exit;
  B5594:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B5601, B5610, B5613, B5614, B5621, B5625, B5632, B5636, B5639;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5601: goto B5601;
      5610: goto B5610;
      5613: goto B5613;
      5614: goto B5614;
      5621: goto B5621;
      5625: goto B5625;
      5632: goto B5632;
      5636: goto B5636;
      5639: goto B5639;
    else D.Trap('invalid continuation') end;
  B5601:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(5613); goto B5613 end else begin D.Step(5610); goto B5610 end;
  B5610:
    D.Trap('TRAP 72');
    Exit;
  B5613:
    PC := 5614;
    D.Enter(8,D.Frame^);
    Exit;
  B5614:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5625); goto B5625 end else begin D.Step(5621); goto B5621 end;
  B5621:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(5625); goto B5625 end;
  B5625:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5636); goto B5636 end else begin D.Step(5632); goto B5632 end;
  B5632:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(5636); goto B5636 end;
  B5636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5639;
    D.Enter(129,D.Frame^);
    Exit;
  B5639:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B5640, B5652, B5655, B5656, B5657, B5664, B5668, B5675, B5679, B5688, B5691, B5700;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5640: goto B5640;
      5652: goto B5652;
      5655: goto B5655;
      5656: goto B5656;
      5657: goto B5657;
      5664: goto B5664;
      5668: goto B5668;
      5675: goto B5675;
      5679: goto B5679;
      5688: goto B5688;
      5691: goto B5691;
      5700: goto B5700;
    else D.Trap('invalid continuation') end;
  B5640:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(25)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 18);
    if v5=0 then begin D.Step(5655); goto B5655 end else begin D.Step(5652); goto B5652 end;
  B5652:
    D.Trap('TRAP 72');
    Exit;
  B5655:
    PC := 5656;
    D.Enter(8,D.Frame^);
    Exit;
  B5656:
    PC := 5657;
    D.Enter(8,D.Frame^);
    Exit;
  B5657:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5668); goto B5668 end else begin D.Step(5664); goto B5664 end;
  B5664:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(5668); goto B5668 end;
  B5668:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5679); goto B5679 end else begin D.Step(5675); goto B5675 end;
  B5675:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(5679); goto B5679 end;
  B5679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5700); goto B5700 end else begin D.Step(5688); goto B5688 end;
  B5688:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5691;
    D.Enter(129,D.Frame^);
    Exit;
  B5691:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5688); goto B5688 end else begin D.Step(5700); goto B5700 end;
  B5700:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B5701, B5709, B5712, B5714, B5718;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5701: goto B5701;
      5709: goto B5709;
      5712: goto B5712;
      5714: goto B5714;
      5718: goto B5718;
    else D.Trap('invalid continuation') end;
  B5701:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 18);
    if v3=0 then begin D.Step(5712); goto B5712 end else begin D.Step(5709); goto B5709 end;
  B5709:
    D.Trap('TRAP 72');
    Exit;
  B5712:
    PC := 5714;
    D.Enter(49,D.Frame^);
    Exit;
  B5714:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 5718;
    D.Enter(122,D.Frame^);
    Exit;
  B5718:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B5719, B5731, B5734, B5736, B5741, B5749, B5752, B5753;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5719: goto B5719;
      5731: goto B5731;
      5734: goto B5734;
      5736: goto B5736;
      5741: goto B5741;
      5749: goto B5749;
      5752: goto B5752;
      5753: goto B5753;
    else D.Trap('invalid continuation') end;
  B5719:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 18);
    if v3=0 then begin D.Step(5734); goto B5734 end else begin D.Step(5731); goto B5731 end;
  B5731:
    D.Trap('TRAP 72');
    Exit;
  B5734:
    PC := 5736;
    D.Enter(49,D.Frame^);
    Exit;
  B5736:
    v1 := D.Words[D.Global(32)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 5741;
    D.Enter(117,D.Frame^);
    Exit;
  B5741:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Global(32)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(5753); goto B5753 end else begin D.Step(5749); goto B5749 end;
  B5749:
    D.ResultWord(9);
    PC := 5752;
    D.Enter(116,D.Frame^);
    Exit;
  B5752:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(5753); goto B5753 end;
  B5753:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine130;
  label B5754, B5775, B5780, B5786, B5791, B5796, B5802, B5806;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5754: goto B5754;
      5775: goto B5775;
      5780: goto B5780;
      5786: goto B5786;
      5791: goto B5791;
      5796: goto B5796;
      5802: goto B5802;
      5806: goto B5806;
    else D.Trap('invalid continuation') end;
  B5754:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(32)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+3)] := v7;
    v8 := D.Words[D.Global(32)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    begin D.Step(5775); goto B5775 end;
  B5775:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5791); goto B5791 end else begin D.Step(5780); goto B5780 end;
  B5780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(5791); goto B5791 end else begin D.Step(5786); goto B5786 end;
  B5786:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5775); goto B5775 end;
  B5791:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5806); goto B5806 end else begin D.Step(5796); goto B5796 end;
  B5796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5806); goto B5806 end else begin D.Step(5802); goto B5802 end;
  B5802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(5806); goto B5806 end;
  B5806:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine131;
  label B5807, B5813, B5818, B5823, B5833, B5838, B5840, B5843, B5844, B5846, B5848, B5850, B5853, B5854, B5857, B5859, B5862, B5863, B5866, B5867, B5878, B5885, B5895, B5901, B5904, B5905, B5910, B5913, B5914, B5916, B5918, B5921, B5925, B5934;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5807: goto B5807;
      5813: goto B5813;
      5818: goto B5818;
      5823: goto B5823;
      5833: goto B5833;
      5838: goto B5838;
      5840: goto B5840;
      5843: goto B5843;
      5844: goto B5844;
      5846: goto B5846;
      5848: goto B5848;
      5850: goto B5850;
      5853: goto B5853;
      5854: goto B5854;
      5857: goto B5857;
      5859: goto B5859;
      5862: goto B5862;
      5863: goto B5863;
      5866: goto B5866;
      5867: goto B5867;
      5878: goto B5878;
      5885: goto B5885;
      5895: goto B5895;
      5901: goto B5901;
      5904: goto B5904;
      5905: goto B5905;
      5910: goto B5910;
      5913: goto B5913;
      5914: goto B5914;
      5916: goto B5916;
      5918: goto B5918;
      5921: goto B5921;
      5925: goto B5925;
      5934: goto B5934;
    else D.Trap('invalid continuation') end;
  B5807:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 5813;
    D.Enter(5,D.Frame^);
    Exit;
  B5813:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(5823); goto B5823 end else begin D.Step(5818); goto B5818 end;
  B5818:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := -(v2);
    D.ResultWord(v3);
    PC := 5823;
    D.Enter(12,D.Frame^);
    Exit;
  B5823:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(32)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    PC := 5833;
    D.Enter(23,D.Frame^);
    Exit;
  B5833:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(5846); goto B5846 end else begin D.Step(5838); goto B5838 end;
  B5838:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5840;
    D.Enter(9,D.Frame^);
    Exit;
  B5840:
    D.ResultWord(246);
    PC := 5843;
    D.Enter(3,D.Frame^);
    Exit;
  B5843:
    PC := 5844;
    D.Enter(6,D.Frame^);
    Exit;
  B5844:
    begin D.Step(5867); goto B5867 end;
  B5846:
    PC := 5848;
    D.Enter(23,D.Frame^);
    Exit;
  B5848:
    D.ResultWord(0);
    PC := 5850;
    D.Enter(9,D.Frame^);
    Exit;
  B5850:
    D.ResultWord(163);
    PC := 5853;
    D.Enter(3,D.Frame^);
    Exit;
  B5853:
    PC := 5854;
    D.Enter(6,D.Frame^);
    Exit;
  B5854:
    D.ResultWord(240);
    PC := 5857;
    D.Enter(3,D.Frame^);
    Exit;
  B5857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5859;
    D.Enter(9,D.Frame^);
    Exit;
  B5859:
    D.ResultWord(161);
    PC := 5862;
    D.Enter(3,D.Frame^);
    Exit;
  B5862:
    PC := 5863;
    D.Enter(6,D.Frame^);
    Exit;
  B5863:
    D.ResultWord(169);
    PC := 5866;
    D.Enter(3,D.Frame^);
    Exit;
  B5866:
    PC := 5867;
    D.Enter(6,D.Frame^);
    Exit;
  B5867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5878;
    D.Enter(97,D.Frame^);
    Exit;
  B5878:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5885;
    D.Enter(118,D.Frame^);
    Exit;
  B5885:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(32)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    PC := 5895;
    D.Enter(6,D.Frame^);
    Exit;
  B5895:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5901;
    D.Enter(33,D.Frame^);
    Exit;
  B5901:
    D.ResultWord(65);
    PC := 5904;
    D.Enter(3,D.Frame^);
    Exit;
  B5904:
    PC := 5905;
    D.Enter(6,D.Frame^);
    Exit;
  B5905:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(5916); goto B5916 end else begin D.Step(5910); goto B5910 end;
  B5910:
    D.ResultWord(189);
    PC := 5913;
    D.Enter(3,D.Frame^);
    Exit;
  B5913:
    PC := 5914;
    D.Enter(6,D.Frame^);
    Exit;
  B5914:
    begin D.Step(5921); goto B5921 end;
  B5916:
    PC := 5918;
    D.Enter(24,D.Frame^);
    Exit;
  B5918:
    D.ResultWord(187);
    PC := 5921;
    D.Enter(3,D.Frame^);
    Exit;
  B5921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5925;
    D.Enter(118,D.Frame^);
    Exit;
  B5925:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5934;
    D.Enter(97,D.Frame^);
    Exit;
  B5934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine132;
  label B5938, B5954, B5957, B5958;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5938: goto B5938;
      5954: goto B5954;
      5957: goto B5957;
      5958: goto B5958;
    else D.Trap('invalid continuation') end;
  B5938:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Global(32)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(5958); goto B5958 end else begin D.Step(5954); goto B5954 end;
  B5954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5957;
    D.Enter(128,D.Frame^);
    Exit;
  B5957:
    D.ReturnFrame();
    Exit;
  B5958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(33)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B5971, B5987, B5990, B5997, B5999, B6003, B6005, B6020, B6025, B6026, B6039, B6043, B6044, B6049, B6055, B6057, B6060, B6063, B6065;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5971: goto B5971;
      5987: goto B5987;
      5990: goto B5990;
      5997: goto B5997;
      5999: goto B5999;
      6003: goto B6003;
      6005: goto B6005;
      6020: goto B6020;
      6025: goto B6025;
      6026: goto B6026;
      6039: goto B6039;
      6043: goto B6043;
      6044: goto B6044;
      6049: goto B6049;
      6055: goto B6055;
      6057: goto B6057;
      6060: goto B6060;
      6063: goto B6063;
      6065: goto B6065;
    else D.Trap('invalid continuation') end;
  B5971:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(327680) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5990); goto B5990 end else begin D.Step(5987); goto B5987 end;
  B5987:
    D.Trap('TRAP 72');
    Exit;
  B5990:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(6003); goto B6003 end else begin D.Step(5997); goto B5997 end;
  B5997:
    PC := 5999;
    D.Enter(78,D.Frame^);
    Exit;
  B5999:
    D.ResultWord(69);
    PC := 6003;
    D.Enter(22,D.Frame^);
    Exit;
  B6003:
    PC := 6005;
    D.Enter(49,D.Frame^);
    Exit;
  B6005:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Global(32)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(6026); goto B6026 end else begin D.Step(6020); goto B6020 end;
  B6020:
    D.ResultWord(72);
    PC := 6025;
    D.Invoke(D.Target(4),4);
    Exit;
  B6025:
    D.ReturnFrame();
    Exit;
  B6026:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(32)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 >= 256);
    if v6=0 then begin D.Step(6044); goto B6044 end else begin D.Step(6039); goto B6039 end;
  B6039:
    D.ResultWord(10);
    PC := 6043;
    D.Invoke(D.Target(4),4);
    Exit;
  B6043:
    D.ReturnFrame();
    Exit;
  B6044:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(6057); goto B6057 end else begin D.Step(6049); goto B6049 end;
  B6049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6055;
    D.Enter(130,D.Frame^);
    Exit;
  B6055:
    begin D.Step(6060); goto B6060 end;
  B6057:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6060;
    D.Enter(131,D.Frame^);
    Exit;
  B6060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6063;
    D.Enter(123,D.Frame^);
    Exit;
  B6063:
    PC := 6065;
    D.Enter(132,D.Frame^);
    Exit;
  B6065:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine134;
  label B6066, B6077;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6066: goto B6066;
      6077: goto B6077;
    else D.Trap('invalid continuation') end;
  B6066:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 6077;
    D.Invoke(D.Target(2),7);
    Exit;
  B6077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(34)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine135;
  label B6095, B6106, B6109, B6119, B6128, B6133, B6138, B6146, B6161, B6164, B6173, B6177, B6180, B6185;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6095: goto B6095;
      6106: goto B6106;
      6109: goto B6109;
      6119: goto B6119;
      6128: goto B6128;
      6133: goto B6133;
      6138: goto B6138;
      6146: goto B6146;
      6161: goto B6161;
      6164: goto B6164;
      6173: goto B6173;
      6177: goto B6177;
      6180: goto B6180;
      6185: goto B6185;
    else D.Trap('invalid continuation') end;
  B6095:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(6109); goto B6109 end else begin D.Step(6106); goto B6106 end;
  B6106:
    D.Trap('TRAP 72');
    Exit;
  B6109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 6119;
    D.Enter(134,v7);
    Exit;
  B6119:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(6128); goto B6128 end;
  B6128:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6177); goto B6177 end else begin D.Step(6133); goto B6133 end;
  B6133:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 6138;
    D.Enter(43,D.Frame^);
    Exit;
  B6138:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6173); goto B6173 end else begin D.Step(6146); goto B6146 end;
  B6146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(6173); goto B6173 end else begin D.Step(6161); goto B6161 end;
  B6161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6164;
    D.Enter(43,D.Frame^);
    Exit;
  B6164:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6161); goto B6161 end else begin D.Step(6173); goto B6173 end;
  B6173:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(6128); goto B6128 end;
  B6177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6180;
    D.Enter(18,D.Frame^);
    Exit;
  B6180:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6185;
    D.Enter(34,D.Frame^);
    Exit;
  B6185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine133;
  label B6186, B6192, B6198, B6208, B6211, B6213, B6219, B6223, B6224, B6228, B6233, B6239, B6247;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6186: goto B6186;
      6192: goto B6192;
      6198: goto B6198;
      6208: goto B6208;
      6211: goto B6211;
      6213: goto B6213;
      6219: goto B6219;
      6223: goto B6223;
      6224: goto B6224;
      6228: goto B6228;
      6233: goto B6233;
      6239: goto B6239;
      6247: goto B6247;
    else D.Trap('invalid continuation') end;
  B6186:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(6192); goto B6192 end;
  B6192:
    v1 := D.Words[D.Global(33)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6213); goto B6213 end else begin D.Step(6198); goto B6198 end;
  B6198:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(33)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6208;
    D.Enter(135,D.Frame^);
    Exit;
  B6208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6211;
    D.Enter(128,D.Frame^);
    Exit;
  B6211:
    begin D.Step(6192); goto B6192 end;
  B6213:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6219;
    D.Enter(97,D.Frame^);
    Exit;
  B6219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6223;
    D.Enter(100,D.Frame^);
    Exit;
  B6223:
    PC := 6224;
    D.Enter(1,D.Frame^);
    Exit;
  B6224:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(34)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(6228); goto B6228 end;
  B6228:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6247); goto B6247 end else begin D.Step(6233); goto B6233 end;
  B6233:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(6247); goto B6247 end else begin D.Step(6239); goto B6239 end;
  B6239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(6228); goto B6228 end;
  B6247:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B6248, B6258, B6263, B6278, B6284, B6288;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6248: goto B6248;
      6258: goto B6258;
      6263: goto B6263;
      6278: goto B6278;
      6284: goto B6284;
      6288: goto B6288;
    else D.Trap('invalid continuation') end;
  B6248:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(34)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6258); goto B6258 end;
  B6258:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6288); goto B6288 end else begin D.Step(6263); goto B6263 end;
  B6263:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 6278;
    D.Enter(114,D.Frame^);
    Exit;
  B6278:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 6284;
    D.Invoke(D.Target(2),8);
    Exit;
  B6284:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(6258); goto B6258 end;
  B6288:
    D.Words[D.Global(34)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B6292, B6303, B6306, B6310, B6315, B6318, B6322, B6324, B6327, B6332, B6334, B6338, B6340, B6342;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6292: goto B6292;
      6303: goto B6303;
      6306: goto B6306;
      6310: goto B6310;
      6315: goto B6315;
      6318: goto B6318;
      6322: goto B6322;
      6324: goto B6324;
      6327: goto B6327;
      6332: goto B6332;
      6334: goto B6334;
      6338: goto B6338;
      6340: goto B6340;
      6342: goto B6342;
    else D.Trap('invalid continuation') end;
  B6292:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(6310); goto B6310 end else begin D.Step(6303); goto B6303 end;
  B6303:
    D.ResultWord(4);
    PC := 6306;
    D.Enter(116,D.Frame^);
    Exit;
  B6306:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(6310); goto B6310 end;
  B6310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(6327); goto B6327 end else begin D.Step(6315); goto B6315 end;
  B6315:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6324); goto B6324 end else begin D.Step(6318); goto B6318 end;
  B6318:
    D.ResultWord(72);
    PC := 6322;
    D.Enter(22,D.Frame^);
    Exit;
  B6322:
    begin D.Step(6327); goto B6327 end;
  B6324:
    D.ResultWord(132);
    PC := 6327;
    D.Enter(3,D.Frame^);
    Exit;
  B6327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(6340); goto B6340 end else begin D.Step(6332); goto B6332 end;
  B6332:
    PC := 6334;
    D.Enter(49,D.Frame^);
    Exit;
  B6334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 6338;
    D.Enter(117,D.Frame^);
    Exit;
  B6338:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    begin D.Step(6340); goto B6340 end;
  B6340:
    D.ResultWord(0);
    PC := 6342;
    D.Enter(7,D.Frame^);
    Exit;
  B6342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine136;
  label B6343, B6352, B6357, B6363, B6369, B6373, B6376, B6381, B6387, B6392, B6398, B6409, B6411, B6416, B6419, B6425, B6434, B6439, B6445, B6456, B6458, B6467, B6470, B6475;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6343: goto B6343;
      6352: goto B6352;
      6357: goto B6357;
      6363: goto B6363;
      6369: goto B6369;
      6373: goto B6373;
      6376: goto B6376;
      6381: goto B6381;
      6387: goto B6387;
      6392: goto B6392;
      6398: goto B6398;
      6409: goto B6409;
      6411: goto B6411;
      6416: goto B6416;
      6419: goto B6419;
      6425: goto B6425;
      6434: goto B6434;
      6439: goto B6439;
      6445: goto B6445;
      6456: goto B6456;
      6458: goto B6458;
      6467: goto B6467;
      6470: goto B6470;
      6475: goto B6475;
    else D.Trap('invalid continuation') end;
  B6343:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(6352); goto B6352 end;
  B6352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6381); goto B6381 end else begin D.Step(6357); goto B6357 end;
  B6357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(6376); goto B6376 end else begin D.Step(6363); goto B6363 end;
  B6363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(6373); goto B6373 end else begin D.Step(6369); goto B6369 end;
  B6369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 6373;
    D.Enter(119,D.Frame^);
    Exit;
  B6373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(6376); goto B6376 end;
  B6376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(6352); goto B6352 end;
  B6381:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(6387); goto B6387 end;
  B6387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6411); goto B6411 end else begin D.Step(6392); goto B6392 end;
  B6392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6411); goto B6411 end else begin D.Step(6398); goto B6398 end;
  B6398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 6409;
    D.Invoke(D.Target(2),8);
    Exit;
  B6409:
    begin D.Step(6387); goto B6387 end;
  B6411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6419); goto B6419 end else begin D.Step(6416); goto B6416 end;
  B6416:
    D.Trap('TRAP 72');
    Exit;
  B6419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(26)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(27)] := v2;
    begin D.Step(6425); goto B6425 end;
  B6425:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(6434); goto B6434 end;
  B6434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6458); goto B6458 end else begin D.Step(6439); goto B6439 end;
  B6439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6458); goto B6458 end else begin D.Step(6445); goto B6445 end;
  B6445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 6456;
    D.Invoke(D.Target(2),8);
    Exit;
  B6456:
    begin D.Step(6434); goto B6434 end;
  B6458:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(6470); goto B6470 end else begin D.Step(6467); goto B6467 end;
  B6467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(27)] := v1;
    begin D.Step(6470); goto B6470 end;
  B6470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6425); goto B6425 end else begin D.Step(6475); goto B6475 end;
  B6475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine139;
  label B6476, B6491, B6496, B6501, B6504, B6513, B6522, B6525, B6527, B6531, B6533, B6537, B6544, B6551, B6559, B6563;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6476: goto B6476;
      6491: goto B6491;
      6496: goto B6496;
      6501: goto B6501;
      6504: goto B6504;
      6513: goto B6513;
      6522: goto B6522;
      6525: goto B6525;
      6527: goto B6527;
      6531: goto B6531;
      6533: goto B6533;
      6537: goto B6537;
      6544: goto B6544;
      6551: goto B6551;
      6559: goto B6559;
      6563: goto B6563;
    else D.Trap('invalid continuation') end;
  B6476:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+126;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Abs(v5);
    D.Words[D.Check(Int64(v4)+0)] := v6;
    begin D.Step(6491); goto B6491 end;
  B6491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(6563); goto B6563 end else begin D.Step(6496); goto B6496 end;
  B6496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6504); goto B6504 end else begin D.Step(6501); goto B6501 end;
  B6501:
    D.Trap('TRAP 72');
    Exit;
  B6504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(6559); goto B6559 end else begin D.Step(6513); goto B6513 end;
  B6513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(6551); goto B6551 end else begin D.Step(6522); goto B6522 end;
  B6522:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6525:
    begin D.Step(6559); goto B6559 end;
  B6527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 6531;
    D.Enter(138,v2);
    Exit;
  B6531:
    begin D.Step(6559); goto B6559 end;
  B6533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 6537;
    D.Enter(138,v2);
    Exit;
  B6537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Abs(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(6559); goto B6559 end;
  B6544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Abs(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(6559); goto B6559 end;
  B6551:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(256) + (v3));
    if v4=71 then D.Finished^ := True
    else if v4=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v4));
    Exit;
  B6559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(6491); goto B6491 end;
  B6563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine138;
  label B6564, B6574, B6580, B6585, B6594, B6600, B6606, B6612, B6617, B6620, B6627, B6632, B6636, B6639, B6642, B6648, B6653, B6662, B6667, B6673, B6679, B6683, B6686, B6692, B6701, B6706, B6707;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6564: goto B6564;
      6574: goto B6574;
      6580: goto B6580;
      6585: goto B6585;
      6594: goto B6594;
      6600: goto B6600;
      6606: goto B6606;
      6612: goto B6612;
      6617: goto B6617;
      6620: goto B6620;
      6627: goto B6627;
      6632: goto B6632;
      6636: goto B6636;
      6639: goto B6639;
      6642: goto B6642;
      6648: goto B6648;
      6653: goto B6653;
      6662: goto B6662;
      6667: goto B6667;
      6673: goto B6673;
      6679: goto B6679;
      6683: goto B6683;
      6686: goto B6686;
      6692: goto B6692;
      6701: goto B6701;
      6706: goto B6706;
      6707: goto B6707;
    else D.Trap('invalid continuation') end;
  B6564:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6574); goto B6574 end;
  B6574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6585); goto B6585 end else begin D.Step(6580); goto B6580 end;
  B6580:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6574); goto B6574 end;
  B6585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 6);
    if v5=0 then begin D.Step(6620); goto B6620 end else begin D.Step(6594); goto B6594 end;
  B6594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(6620); goto B6620 end else begin D.Step(6600); goto B6600 end;
  B6600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6606); goto B6606 end;
  B6606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6617); goto B6617 end else begin D.Step(6612); goto B6612 end;
  B6612:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6606); goto B6606 end;
  B6617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(6620); goto B6620 end;
  B6620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(24) shr (v2 and 31)));
    if v3=0 then begin D.Step(6686); goto B6686 end else begin D.Step(6627); goto B6627 end;
  B6627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6636); goto B6636 end end else begin D.Step(6632); goto B6632 end;
  B6632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 3);
    D.ResultWord(v3);
    begin D.Step(6636); goto B6636 end;
  B6636:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6667); goto B6667 end else begin D.Step(6639); goto B6639 end;
  B6639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6642); goto B6642 end;
  B6642:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6653); goto B6653 end else begin D.Step(6648); goto B6648 end;
  B6648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6642); goto B6642 end;
  B6653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 = v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(6667); goto B6667 end else begin D.Step(6662); goto B6662 end;
  B6662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6627); goto B6627 end;
  B6667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(6683); goto B6683 end else begin D.Step(6673); goto B6673 end;
  B6673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(6683); goto B6683 end else begin D.Step(6679); goto B6679 end;
  B6679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 8;
    D.ReturnFrame();
    Exit;
  B6683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(6686); goto B6686 end;
  B6686:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(6707); goto B6707 end else begin D.Step(6692); goto B6692 end;
  B6692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Abs(v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Abs(v5);
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(6707); goto B6707 end else begin D.Step(6701); goto B6701 end;
  B6701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6706;
    D.Enter(139,v3);
    Exit;
  B6706:
    D.ReturnFrame();
    Exit;
  B6707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Abs(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine140;
  label B6713, B6718, B6725, B6732, B6740, B6744, B6750, B6755, B6766, B6771;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6713: goto B6713;
      6718: goto B6718;
      6725: goto B6725;
      6732: goto B6732;
      6740: goto B6740;
      6744: goto B6744;
      6750: goto B6750;
      6755: goto B6755;
      6766: goto B6766;
      6771: goto B6771;
    else D.Trap('invalid continuation') end;
  B6713:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(6718); goto B6718 end;
  B6718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(6732); goto B6732 end else begin D.Step(6725); goto B6725 end;
  B6725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(6718); goto B6718 end;
  B6732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6771); goto B6771 end else begin D.Step(6740); goto B6740 end;
  B6740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6744); goto B6744 end;
  B6744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6755); goto B6755 end else begin D.Step(6750); goto B6750 end;
  B6750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6744); goto B6744 end;
  B6755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 = v6);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(6771); goto B6771 end else begin D.Step(6766); goto B6766 end;
  B6766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(6732); goto B6732 end;
  B6771:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Abs(v5);
    D.Words[D.Check(Int64(v2)+0)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine137;
  label B6779, B6793, B6798, B6809, B6812, B6817, B6822, B6825, B6830, B6835, B6840, B6845, B6850;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6779: goto B6779;
      6793: goto B6793;
      6798: goto B6798;
      6809: goto B6809;
      6812: goto B6812;
      6817: goto B6817;
      6822: goto B6822;
      6825: goto B6825;
      6830: goto B6830;
      6835: goto B6835;
      6840: goto B6840;
      6845: goto B6845;
      6850: goto B6850;
    else D.Trap('invalid continuation') end;
  B6779:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6793); goto B6793 end;
  B6793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6809); goto B6809 end else begin D.Step(6798); goto B6798 end;
  B6798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(6793); goto B6793 end;
  B6809:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(6812); goto B6812 end;
  B6812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6845); goto B6845 end else begin D.Step(6817); goto B6817 end;
  B6817:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 6822;
    D.Enter(140,D.Frame^);
    Exit;
  B6822:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6825); goto B6825 end;
  B6825:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6840); goto B6840 end else begin D.Step(6830); goto B6830 end;
  B6830:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6835;
    D.Enter(140,D.Frame^);
    Exit;
  B6835:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6825); goto B6825 end;
  B6840:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6812); goto B6812 end;
  B6845:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    PC := 6850;
    D.Enter(139,D.Frame^);
    Exit;
  B6850:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine141;
  label B6851, B6870, B6875, B6887, B6893, B6900, B6905, B6911, B6918, B6925, B6932, B6939, B6945, B6952, B6966, B6971, B6974, B6980, B6984, B6987, B6999, B7002, B7009, B7014, B7020, B7026, B7032, B7036, B7042;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6851: goto B6851;
      6870: goto B6870;
      6875: goto B6875;
      6887: goto B6887;
      6893: goto B6893;
      6900: goto B6900;
      6905: goto B6905;
      6911: goto B6911;
      6918: goto B6918;
      6925: goto B6925;
      6932: goto B6932;
      6939: goto B6939;
      6945: goto B6945;
      6952: goto B6952;
      6966: goto B6966;
      6971: goto B6971;
      6974: goto B6974;
      6980: goto B6980;
      6984: goto B6984;
      6987: goto B6987;
      6999: goto B6999;
      7002: goto B7002;
      7009: goto B7009;
      7014: goto B7014;
      7020: goto B7020;
      7026: goto B7026;
      7032: goto B7032;
      7036: goto B7036;
      7042: goto B7042;
    else D.Trap('invalid continuation') end;
  B6851:
    D.Reserve(6);
    v1 := D.Pool()+135;
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(6870); goto B6870 end;
  B6870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7042); goto B7042 end else begin D.Step(6875); goto B6875 end;
  B6875:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(248) shr (v4 and 31)));
    if v5=0 then begin D.Step(6984); goto B6984 end else begin D.Step(6887); goto B6887 end;
  B6887:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(6932); goto B6932 end else begin D.Step(6893); goto B6893 end;
  B6893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(240) shr (v2 and 31)));
    if v3=0 then begin D.Step(6905); goto B6905 end else begin D.Step(6900); goto B6900 end;
  B6900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 9;
    begin D.Step(6984); goto B6984 end;
  B6905:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6911;
    D.Invoke(D.Target(2),8);
    Exit;
  B6911:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6925); goto B6925 end else begin D.Step(6918); goto B6918 end;
  B6918:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(26)] := v1;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(6984); goto B6984 end;
  B6925:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(6984); goto B6984 end;
  B6932:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(48) shr (v2 and 31)));
    if v3=0 then begin D.Step(6984); goto B6984 end else begin D.Step(6939); goto B6939 end;
  B6939:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(6984); goto B6984 end else begin D.Step(6945); goto B6945 end;
  B6945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(6984); goto B6984 end else begin D.Step(6952); goto B6952 end;
  B6952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v8 = 4);
    if v9=0 then begin D.Step(6971); goto B6971 end else begin D.Step(6966); goto B6966 end;
  B6966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 5;
    begin D.Step(6974); goto B6974 end;
  B6971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 4;
    begin D.Step(6974); goto B6974 end;
  B6974:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6980;
    D.Invoke(D.Target(2),8);
    Exit;
  B6980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(6984); goto B6984 end;
  B6984:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(6875); goto B6875 end else begin D.Step(6987); goto B6987 end;
  B6987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := Ord((v5>=0) and (v5<=7));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(7032); goto B7032 end else begin D.Step(6999); goto B6999 end;
  B6999:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7002:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(7036); goto B7036 end;
  B7009:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7036); goto B7036 end;
  B7014:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(7036); goto B7036 end;
  B7020:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(7036); goto B7036 end;
  B7026:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],3);
    begin D.Step(7036); goto B7036 end;
  B7032:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B7036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(6870); goto B6870 end;
  B7042:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine143;
  label B7043, B7054, B7059, B7066, B7072, B7077, B7079, B7085, B7090, B7092, B7104, B7108, B7113;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7043: goto B7043;
      7054: goto B7054;
      7059: goto B7059;
      7066: goto B7066;
      7072: goto B7072;
      7077: goto B7077;
      7079: goto B7079;
      7085: goto B7085;
      7090: goto B7090;
      7092: goto B7092;
      7104: goto B7104;
      7108: goto B7108;
      7113: goto B7113;
    else D.Trap('invalid continuation') end;
  B7043:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(7054); goto B7054 end;
  B7054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7113); goto B7113 end else begin D.Step(7059); goto B7059 end;
  B7059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(248) shr (v2 and 31)));
    if v3=0 then begin D.Step(7108); goto B7108 end else begin D.Step(7066); goto B7066 end;
  B7066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(7077); goto B7077 end end else begin D.Step(7072); goto B7072 end;
  B7072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    D.ResultWord(v5);
    begin D.Step(7077); goto B7077 end;
  B7077:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7090); goto B7090 end end else begin D.Step(7079); goto B7079 end;
  B7079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(7108); goto B7108 end else begin D.Step(7085); goto B7085 end;
  B7085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    begin D.Step(7090); goto B7090 end;
  B7090:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7108); goto B7108 end else begin D.Step(7092); goto B7092 end;
  B7092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4 = 256);
    if v5=0 then begin D.Step(7108); goto B7108 end else begin D.Step(7104); goto B7104 end;
  B7104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 7108;
    D.Enter(143,v2);
    Exit;
  B7108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(7054); goto B7054 end;
  B7113:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine142;
  label B7114, B7121, B7127, B7134, B7153, B7156, B7161, B7167, B7173, B7176, B7195, B7199, B7205, B7206, B7211, B7216, B7226, B7233, B7236, B7241;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7114: goto B7114;
      7121: goto B7121;
      7127: goto B7127;
      7134: goto B7134;
      7153: goto B7153;
      7156: goto B7156;
      7161: goto B7161;
      7167: goto B7167;
      7173: goto B7173;
      7176: goto B7176;
      7195: goto B7195;
      7199: goto B7199;
      7205: goto B7205;
      7206: goto B7206;
      7211: goto B7211;
      7216: goto B7216;
      7226: goto B7226;
      7233: goto B7233;
      7236: goto B7236;
      7241: goto B7241;
    else D.Trap('invalid continuation') end;
  B7114:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(7121); goto B7121 end;
  B7121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(7161); goto B7161 end else begin D.Step(7127); goto B7127 end;
  B7127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(248) shr (v2 and 31)));
    if v3=0 then begin D.Step(7156); goto B7156 end else begin D.Step(7134); goto B7134 end;
  B7134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v5) - (v8));
    v10 := Abs(v9);
    Inc(D.Words[D.Check(v2)],v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := Ord(v12 > 255);
    if v13=0 then begin D.Step(7156); goto B7156 end else begin D.Step(7153); goto B7153 end;
  B7153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7156;
    D.Enter(143,D.Frame^);
    Exit;
  B7156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(7121); goto B7121 end;
  B7161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(7199); goto B7199 end else begin D.Step(7167); goto B7167 end;
  B7167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(7176); goto B7176 end else begin D.Step(7173); goto B7173 end;
  B7173:
    D.Trap('TRAP 72');
    Exit;
  B7176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v5) - (v8));
    Inc(D.Words[D.Check(v2)],v9);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := Ord(v11 > 255);
    if v12=0 then begin D.Step(7199); goto B7199 end else begin D.Step(7195); goto B7195 end;
  B7195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(7199); goto B7199 end;
  B7199:
    v1 := D.Words[D.Global(33)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7206); goto B7206 end else begin D.Step(7205); goto B7205 end;
  B7205:
    D.ReturnFrame();
    Exit;
  B7206:
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(7211); goto B7211 end;
  B7211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7241); goto B7241 end else begin D.Step(7216); goto B7216 end;
  B7216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(248) shr (v4 and 31)));
    if v5=0 then begin D.Step(7236); goto B7236 end else begin D.Step(7226); goto B7226 end;
  B7226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(7236); goto B7236 end else begin D.Step(7233); goto B7233 end;
  B7233:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7236); goto B7236 end;
  B7236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(7211); goto B7211 end;
  B7241:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine144;
  label B7242;
  begin
    case PC of
      7242: goto B7242;
    else D.Trap('invalid continuation') end;
  B7242:
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(27)] := 2147483520;
    D.Words[D.Global(28)] := 2147483520;
    D.Words[D.Global(29)] := 2147483520;
    D.Words[D.Global(31)] := 2147483520;
    D.Words[D.Global(32)] := 2147483520;
    D.Words[D.Global(33)] := 2147483520;
    D.Words[D.Global(30)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B7270, B7276, B7282, B7321;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      7270: goto B7270;
      7276: goto B7276;
      7282: goto B7282;
      7321: goto B7321;
    else D.Trap('invalid continuation') end;
  B7270:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 7276;
    D.Enter(49,D.Frame^);
    Exit;
  B7276:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 7282;
    D.Invoke(D.Target(2),7);
    Exit;
  B7282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v13)+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Global(35)];
    D.Words[D.Check(Int64(v15)+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(35)] := v17;
    v18 := D.Global(4);
    Inc(D.Words[D.Check(v18)],1);
    PC := 7321;
    D.Enter(144,D.Frame^);
    Exit;
  B7321:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine145;
  label B7322, B7335, B7340, B7351, B7353, B7359, B7369, B7371, B7375, B7423, B7428;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      7322: goto B7322;
      7335: goto B7335;
      7340: goto B7340;
      7351: goto B7351;
      7353: goto B7353;
      7359: goto B7359;
      7369: goto B7369;
      7371: goto B7371;
      7375: goto B7375;
      7423: goto B7423;
      7428: goto B7428;
    else D.Trap('invalid continuation') end;
  B7322:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(7335); goto B7335 end;
  B7335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7353); goto B7353 end else begin D.Step(7340); goto B7340 end;
  B7340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 7351;
    D.Invoke(D.Target(2),8);
    Exit;
  B7351:
    begin D.Step(7335); goto B7335 end;
  B7353:
    v1 := D.Words[D.Global(33)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7371); goto B7371 end else begin D.Step(7359); goto B7359 end;
  B7359:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(33)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 7369;
    D.Enter(128,D.Frame^);
    Exit;
  B7369:
    begin D.Step(7353); goto B7353 end;
  B7371:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(7428); goto B7428 end else begin D.Step(7375); goto B7375 end;
  B7375:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(35)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(26)] := v4;
    v5 := D.Words[D.Global(35)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Global(27)] := v6;
    v7 := D.Words[D.Global(35)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Global(25)] := v8;
    v9 := D.Words[D.Global(35)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Global(28)] := v10;
    v11 := D.Words[D.Global(35)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Global(33)] := v12;
    v13 := D.Words[D.Global(35)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.Words[D.Global(29)] := v14;
    v15 := D.Words[D.Global(35)];
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Global(35)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    D.Words[D.Global(35)] := v17;
    v18 := D.Check(D.Frame^+7);
    D.ResultWord(v18);
    D.ResultWord(8);
    PC := 7423;
    D.Invoke(D.Target(2),8);
    Exit;
  B7423:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Global(4);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(7428); goto B7428 end;
  B7428:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine146;
  label B7429, B7436, B7441, B7457, B7463, B7467;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7429: goto B7429;
      7436: goto B7436;
      7441: goto B7441;
      7457: goto B7457;
      7463: goto B7463;
      7467: goto B7467;
    else D.Trap('invalid continuation') end;
  B7429:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(7436); goto B7436 end;
  B7436:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7467); goto B7467 end else begin D.Step(7441); goto B7441 end;
  B7441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 7457;
    D.IndirectCall();
    Exit;
  B7457:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7463;
    D.Invoke(D.Target(2),8);
    Exit;
  B7463:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7436); goto B7436 end;
  B7467:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B7468, B7484, B7486, B7487, B7489, B7491, B7493, B7495, B7497, B7503, B7505, B7506, B7512, B7517, B7526, B7529, B7533, B7552, B7554, B7573, B7575, B7579, B7586, B7591, B7594, B7598, B7600, B7604, B7611, B7616, B7619, B7623, B7625, B7629, B7631, B7635, B7637, B7643, B7652, B7654, B7658, B7663, B7665, B7671, B7674;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7468: goto B7468;
      7484: goto B7484;
      7486: goto B7486;
      7487: goto B7487;
      7489: goto B7489;
      7491: goto B7491;
      7493: goto B7493;
      7495: goto B7495;
      7497: goto B7497;
      7503: goto B7503;
      7505: goto B7505;
      7506: goto B7506;
      7512: goto B7512;
      7517: goto B7517;
      7526: goto B7526;
      7529: goto B7529;
      7533: goto B7533;
      7552: goto B7552;
      7554: goto B7554;
      7573: goto B7573;
      7575: goto B7575;
      7579: goto B7579;
      7586: goto B7586;
      7591: goto B7591;
      7594: goto B7594;
      7598: goto B7598;
      7600: goto B7600;
      7604: goto B7604;
      7611: goto B7611;
      7616: goto B7616;
      7619: goto B7619;
      7623: goto B7623;
      7625: goto B7625;
      7629: goto B7629;
      7631: goto B7631;
      7635: goto B7635;
      7637: goto B7637;
      7643: goto B7643;
      7652: goto B7652;
      7654: goto B7654;
      7658: goto B7658;
      7663: goto B7663;
      7665: goto B7665;
      7671: goto B7671;
      7674: goto B7674;
    else D.Trap('invalid continuation') end;
  B7468:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+143;
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.ExternalWord(D.Target(4),11);
    if v5=0 then begin D.Step(7487); goto B7487 end else begin D.Step(7484); goto B7484 end;
  B7484:
    PC := 7486;
    D.Enter(145,D.Frame^);
    Exit;
  B7486:
    D.ReturnFrame();
    Exit;
  B7487:
    PC := 7489;
    D.Enter(121,D.Frame^);
    Exit;
  B7489:
    PC := 7491;
    D.Enter(137,D.Frame^);
    Exit;
  B7491:
    PC := 7493;
    D.Enter(136,D.Frame^);
    Exit;
  B7493:
    PC := 7495;
    D.Enter(141,D.Frame^);
    Exit;
  B7495:
    PC := 7497;
    D.Enter(142,D.Frame^);
    Exit;
  B7497:
    v1 := D.Words[D.Global(33)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7505); goto B7505 end else begin D.Step(7503); goto B7503 end;
  B7503:
    PC := 7505;
    D.Enter(133,D.Frame^);
    Exit;
  B7505:
    PC := 7506;
    D.Enter(1,D.Frame^);
    Exit;
  B7506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(7512); goto B7512 end;
  B7512:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7663); goto B7663 end else begin D.Step(7517); goto B7517 end;
  B7517:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=7));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(7654); goto B7654 end else begin D.Step(7526); goto B7526 end;
  B7526:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7529:
    D.ResultWord(174);
    PC := 7533;
    D.Enter(99,D.Frame^);
    Exit;
  B7533:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v5 <= 255);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v9 <= v11);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 7552;
    D.Enter(101,D.Frame^);
    Exit;
  B7552:
    begin D.Step(7658); goto B7658 end;
  B7554:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v5 <= 255);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v9 <= v11);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 7573;
    D.Enter(101,D.Frame^);
    Exit;
  B7573:
    begin D.Step(7658); goto B7658 end;
  B7575:
    D.ResultWord(191);
    PC := 7579;
    D.Enter(99,D.Frame^);
    Exit;
  B7579:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(7594); goto B7594 end else begin D.Step(7586); goto B7586 end;
  B7586:
    D.ResultWord(33);
    PC := 7591;
    D.Invoke(D.Target(4),4);
    Exit;
  B7591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(7594); goto B7594 end;
  B7594:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7598;
    D.Enter(99,D.Frame^);
    Exit;
  B7598:
    begin D.Step(7658); goto B7658 end;
  B7600:
    D.ResultWord(190);
    PC := 7604;
    D.Enter(99,D.Frame^);
    Exit;
  B7604:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(7619); goto B7619 end else begin D.Step(7611); goto B7611 end;
  B7611:
    D.ResultWord(33);
    PC := 7616;
    D.Invoke(D.Target(4),4);
    Exit;
  B7616:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(7619); goto B7619 end;
  B7619:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7623;
    D.Enter(99,D.Frame^);
    Exit;
  B7623:
    begin D.Step(7658); goto B7658 end;
  B7625:
    D.ResultWord(177);
    PC := 7629;
    D.Enter(99,D.Frame^);
    Exit;
  B7629:
    begin D.Step(7658); goto B7658 end;
  B7631:
    D.ResultWord(202);
    PC := 7635;
    D.Enter(99,D.Frame^);
    Exit;
  B7635:
    begin D.Step(7658); goto B7658 end;
  B7637:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7643;
    D.Enter(100,D.Frame^);
    Exit;
  B7643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 7652;
    D.Enter(146,D.Frame^);
    Exit;
  B7652:
    begin D.Step(7658); goto B7658 end;
  B7654:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B7658:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(7512); goto B7512 end;
  B7663:
    PC := 7665;
    D.Enter(145,D.Frame^);
    Exit;
  B7665:
    v1 := D.Words[D.Global(29)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7674); goto B7674 end else begin D.Step(7671); goto B7671 end;
  B7671:
    D.Trap('TRAP 72');
    Exit;
  B7674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B7675, B7681, B7697, B7705;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7675: goto B7675;
      7681: goto B7681;
      7697: goto B7697;
      7705: goto B7705;
    else D.Trap('invalid continuation') end;
  B7675:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 0;
    PC := 7681;
    D.Enter(95,D.Frame^);
    Exit;
  B7681:
    v1 := D.Global(19);
    v2 := D.Global(20);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(21)] := 0;
    PC := 7697;
    D.Enter(111,D.Frame^);
    Exit;
  B7697:
    D.Words[D.Global(35)] := 2147483520;
    D.Words[D.Global(34)] := 2147483520;
    PC := 7705;
    D.Enter(144,D.Frame^);
    Exit;
  B7705:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B7706, B7708, B7717, B7719;
  var v1, v2: LongInt;
  begin
    case PC of
      7706: goto B7706;
      7708: goto B7708;
      7717: goto B7717;
      7719: goto B7719;
    else D.Trap('invalid continuation') end;
  B7706:
    PC := 7708;
    D.Enter(112,D.Frame^);
    Exit;
  B7708:
    v1 := D.Global(19);
    v2 := D.Global(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7717;
    D.Invoke(D.Target(2),9);
    Exit;
  B7717:
    PC := 7719;
    D.Enter(96,D.Frame^);
    Exit;
  B7719:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine147;
  label B7720, B7730, B7733, B7739, B7745, B7748;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7720: goto B7720;
      7730: goto B7730;
      7733: goto B7733;
      7739: goto B7739;
      7745: goto B7745;
      7748: goto B7748;
    else D.Trap('invalid continuation') end;
  B7720:
    v1 := D.Mask^;
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+2)];
    v3 := Ord((Cardinal(30)<32) and Odd(Cardinal(v2) shr (30 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7733); goto B7733 end else begin D.Step(7730); goto B7730 end;
  B7730:
    D.Words[D.Global(2)] := 2;
    D.ReturnFrame();
    Exit;
  B7733:
    v1 := Ord(7 = 5);
    if v1=0 then begin D.Step(7748); goto B7748 end else begin D.Step(7739); goto B7739 end;
  B7739:
    v1 := Ord(2 = 15);
    if v1=0 then begin D.Step(7748); goto B7748 end else begin D.Step(7745); goto B7745 end;
  B7745:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B7748:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7751, B7808;
  var v1, v2: LongInt;
  begin
    case PC of
      7751: goto B7751;
      7808: goto B7808;
    else D.Trap('invalid continuation') end;
  B7751:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(13)] := v1;
    D.Words[D.Global(19)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(20)] := v2;
    D.Words[D.Global(22)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(27)] := 2147483520;
    D.Words[D.Global(28)] := 2147483520;
    D.Words[D.Global(29)] := 2147483520;
    D.Words[D.Global(30)] := 2147483520;
    D.Words[D.Global(31)] := 2147483520;
    D.Words[D.Global(32)] := 2147483520;
    D.Words[D.Global(33)] := 2147483520;
    D.Words[D.Global(34)] := 2147483520;
    D.Words[D.Global(35)] := 2147483520;
    PC := 7808;
    D.Enter(147,D.Frame^);
    Exit;
  B7808:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    592..612: Routine89;
    618..676: Routine90;
    677..692: Routine95;
    715..737: Routine96;
    738..738: Routine1;
    744..760: Routine97;
    773..799: Routine2;
    809..814: Routine3;
    817..833: Routine98;
    836..851: Routine99;
    863..904: Routine100;
    905..941: Routine101;
    942..1000: Routine91;
    1001..1022: Routine4;
    1032..1058: Routine5;
    1069..1086: Routine6;
    1087..1098: Routine7;
    1103..1125: Routine8;
    1126..1159: Routine102;
    1160..1318: Routine9;
    1328..1352: Routine18;
    1362..1421: Routine12;
    1422..1442: Routine11;
    1443..1472: Routine10;
    1473..1502: Routine19;
    1503..1523: Routine21;
    1524..1531: Routine22;
    1532..1571: Routine103;
    1576..1628: Routine13;
    1629..1699: Routine14;
    1700..1769: Routine15;
    1770..1808: Routine16;
    1809..1815: Routine17;
    1816..1859: Routine20;
    1860..1864: Routine23;
    1865..1869: Routine24;
    1870..1874: Routine25;
    1875..1878: Routine26;
    1881..1884: Routine27;
    1887..1890: Routine28;
    1891..1897: Routine29;
    1898..2019: Routine30;
    2020..2046: Routine31;
    2047..2055: Routine32;
    2056..2081: Routine104;
    2082..2107: Routine105;
    2108..2115: Routine106;
    2116..2229: Routine33;
    2238..2263: Routine107;
    2264..2289: Routine108;
    2290..2297: Routine109;
    2298..2349: Routine34;
    2358..2458: Routine35;
    2467..2509: Routine36;
    2510..2579: Routine37;
    2580..2690: Routine38;
    2691..2744: Routine39;
    2745..2785: Routine42;
    2786..2786: Routine40;
    2795..2822: Routine41;
    2837..2889: Routine110;
    2893..2900: Routine111;
    2901..2931: Routine112;
    2932..2957: Routine113;
    2959..3006: Routine114;
    3007..3017: Routine43;
    3033..3065: Routine115;
    3066..3088: Routine44;
    3090..3120: Routine45;
    3127..3143: Routine46;
    3158..3214: Routine47;
    3215..3313: Routine48;
    3314..3363: Routine92;
    3364..3427: Routine116;
    3438..3450: Routine117;
    3456..3468: Routine118;
    3483..3499: Routine51;
    3522..3545: Routine119;
    3546..3579: Routine120;
    3580..3614: Routine49;
    3618..3630: Routine50;
    3631..3639: Routine52;
    3642..3659: Routine53;
    3660..3666: Routine54;
    3687..3807: Routine55;
    3812..3819: Routine56;
    3820..3910: Routine81;
    3927..3984: Routine82;
    4001..4040: Routine121;
    4041..4049: Routine122;
    4061..4126: Routine123;
    4127..4136: Routine80;
    4138..4147: Routine57;
    4156..4198: Routine59;
    4199..4240: Routine58;
    4241..4250: Routine60;
    4259..4295: Routine61;
    4307..4354: Routine124;
    4392..4416: Routine125;
    4427..4543: Routine62;
    4544..4553: Routine63;
    4562..4606: Routine64;
    4607..4617: Routine71;
    4629..4649: Routine72;
    4658..4764: Routine73;
    4771..4796: Routine83;
    4807..4807: Routine126;
    4822..5040: Routine84;
    5041..5053: Routine65;
    5080..5105: Routine66;
    5106..5140: Routine67;
    5141..5147: Routine68;
    5148..5201: Routine69;
    5210..5358: Routine127;
    5359..5398: Routine70;
    5399..5433: Routine128;
    5434..5501: Routine74;
    5502..5594: Routine129;
    5601..5639: Routine75;
    5640..5700: Routine76;
    5701..5718: Routine77;
    5719..5753: Routine78;
    5754..5806: Routine130;
    5807..5934: Routine131;
    5938..5958: Routine132;
    5971..6065: Routine79;
    6066..6077: Routine134;
    6095..6185: Routine135;
    6186..6247: Routine133;
    6248..6288: Routine88;
    6292..6342: Routine85;
    6343..6475: Routine136;
    6476..6563: Routine139;
    6564..6707: Routine138;
    6713..6771: Routine140;
    6779..6850: Routine137;
    6851..7042: Routine141;
    7043..7113: Routine143;
    7114..7241: Routine142;
    7242..7242: Routine144;
    7270..7321: Routine86;
    7322..7428: Routine145;
    7429..7467: Routine146;
    7468..7674: Routine87;
    7675..7705: Routine93;
    7706..7719: Routine94;
    7720..7748: Routine147;
    7751..7808: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

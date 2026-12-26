unit ExAot679_parity;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from soft/parity.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init679(var Image: TCodeModule);
procedure Run679(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init679(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    112,97,114,105,116,121,0,0,112,97,114,105,116,121,32,60,114,111,109,32,110,97,109,101,62,32,98,61,60,98,105,116,
    32,110,111,62,92,110,0,0,4,0,0,0,3,0,0,0,8,0,0,0,2,0,0,0,0,32,0,0);

  begin with Image do begin
    Name := 'parity'; Path := Name+'.pas';
    Pool := 10; Procs := 1; Code := Procs;
    Multi := 2; Extra := 8200;
    Globals := 22; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 849;
    Imports[1].Target := 845;
    Imports[2].Target := 843;
    Imports[3].Target := 844;
  end end;

procedure Run679(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4, B7, B13, B20, B22, B26, B28, B39, B42, B80, B88, B94, B104, B108, B112, B113, B120, B126, B139, B145, B150, B167, B170, B180, B189, B196, B213, B243, B271, B280, B287, B293, B297, B303;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4: goto B4;
      7: goto B7;
      13: goto B13;
      20: goto B20;
      22: goto B22;
      26: goto B26;
      28: goto B28;
      39: goto B39;
      42: goto B42;
      80: goto B80;
      88: goto B88;
      94: goto B94;
      104: goto B104;
      108: goto B108;
      112: goto B112;
      113: goto B113;
      120: goto B120;
      126: goto B126;
      139: goto B139;
      145: goto B145;
      150: goto B150;
      167: goto B167;
      170: goto B170;
      180: goto B180;
      189: goto B189;
      196: goto B196;
      213: goto B213;
      243: goto B243;
      271: goto B271;
      280: goto B280;
      287: goto B287;
      293: goto B293;
      297: goto B297;
      303: goto B303;
    else D.Trap('invalid continuation') end;
  B4:
    PC := 7;
    D.Invoke(D.Target(3),3);
    Exit;
  B7:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 13;
    D.Invoke(D.Target(3),1);
    Exit;
  B13:
    v1 := D.Global(10);
    D.ResultWord(98);
    D.ResultWord(v1);
    PC := 20;
    D.Invoke(D.Target(3),5);
    Exit;
  B20:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(26); goto B26 end end else begin D.Step(22); goto B22 end;
  B22:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(26); goto B26 end;
  B26:
    v1 := D.Argument();
    if v1=0 then begin D.Step(42); goto B42 end else begin D.Step(28); goto B28 end;
  B28:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 39;
    D.Invoke(D.Target(4),12);
    Exit;
  B39:
    D.Finished^ := True;
    Exit;
  B42:
    v1 := D.Words[D.Global(10)];
    v2 := v1 and (7);
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := SarLongInt(v3,3 and 31);
    D.Words[D.Global(12)] := v4;
    v5 := D.Words[D.Global(11)];
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    D.Words[D.Global(13)] := v6;
    v7 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v7,0)] := Byte(0);
    v8 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v8,1)] := Byte(0);
    v9 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v9,2)] := Byte(0);
    v10 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v10,3)] := Byte(0);
    v11 := D.Words[D.Global(2)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Global(2)];
    D.ForwardWords(v12,v13,8191);
    PC := 80;
    D.Invoke(D.Target(2),1);
    Exit;
  B80:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 88;
    D.Invoke(D.Target(2),4);
    Exit;
  B88:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 94;
    D.Invoke(D.Target(2),13);
    Exit;
  B94:
    D.Words[D.Global(5)] := 32768;
    D.ResultWord(32768);
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 104;
    D.Invoke(D.Target(2),9);
    Exit;
  B104:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(113); goto B113 end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 112;
    D.Invoke(D.Target(2),9);
    Exit;
  B112:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 120;
    D.Invoke(D.Target(2),11);
    Exit;
  B120:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 126;
    D.Invoke(D.Target(2),13);
    Exit;
  B126:
    D.Words[D.Global(6)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := SarLongInt(v1,3 and 31);
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(14)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(280); goto B280 end else begin D.Step(139); goto B139 end;
  B139:
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(15)] := 7;
    begin D.Step(145); goto B145 end;
  B145:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(16)] := 7;
    begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>4095) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(7)];
    if (v6<0) or (v6>7) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v7) shr (v1 and 31)));
    if v8=0 then begin D.Step(170); goto B170 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(150); goto B150 end else begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(145); goto B145 end else begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Global(9)];
    v2 := v1 and (1);
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(271); goto B271 end else begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>4095) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(12)];
    if (v6<0) or (v6>7) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v7) shr (v1 and 31)));
    if v8=0 then begin D.Step(243); goto B243 end else begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(12)];
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(6)];
    if (v7<0) or (v7>4095) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Global(12)];
    if (v10<0) or (v10>7) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v9,v10)];
    v12 := D.Words[D.Global(13)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v13);
    begin D.Step(271); goto B271 end;
  B243:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(12)];
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(6)];
    if (v7<0) or (v7>4095) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Global(12)];
    if (v10<0) or (v10>7) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v9,v10)];
    v12 := D.Words[D.Global(13)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v13);
    begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(139); goto B139 end else begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 287;
    D.Invoke(D.Target(2),12);
    Exit;
  B287:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 293;
    D.Invoke(D.Target(2),13);
    Exit;
  B293:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 297;
    D.Invoke(D.Target(2),2);
    Exit;
  B297:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 303;
    D.Invoke(D.Target(2),13);
    Exit;
  B303:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    4..303: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

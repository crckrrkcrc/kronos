unit ExAot816_te;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from box/te.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init816(var Image: TCodeModule);
procedure Run816(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init816(var Image: TCodeModule);
  const DataBytes: array[0..7] of Byte = (
    116,101,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'te'; Path := Name+'.pas';
    Pool := 1; Procs := 1; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 67;
    Imports[1].Target := 68;
    Imports[2].Target := 134;
    Imports[3].Target := 133;
    Imports[4].Target := 275;
    Imports[5].Target := 274;
    Imports[6].Target := 6;
  end end;

procedure Run816(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4, B6, B9, B12, B15, B19, B24, B30, B40, B42, B48, B51, B53, B59, B62, B65, B67, B71, B78, B86, B97, B102, B105, B107, B112, B115, B117, B122, B125, B127, B130, B132, B137, B142, B145, B147, B152, B155, B157, B162, B165, B167, B170, B172, B176;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4: goto B4;
      6: goto B6;
      9: goto B9;
      12: goto B12;
      15: goto B15;
      19: goto B19;
      24: goto B24;
      30: goto B30;
      40: goto B40;
      42: goto B42;
      48: goto B48;
      51: goto B51;
      53: goto B53;
      59: goto B59;
      62: goto B62;
      65: goto B65;
      67: goto B67;
      71: goto B71;
      78: goto B78;
      86: goto B86;
      97: goto B97;
      102: goto B102;
      105: goto B105;
      107: goto B107;
      112: goto B112;
      115: goto B115;
      117: goto B117;
      122: goto B122;
      125: goto B125;
      127: goto B127;
      130: goto B130;
      132: goto B132;
      137: goto B137;
      142: goto B142;
      145: goto B145;
      147: goto B147;
      152: goto B152;
      155: goto B155;
      157: goto B157;
      162: goto B162;
      165: goto B165;
      167: goto B167;
      170: goto B170;
      172: goto B172;
      176: goto B176;
    else D.Trap('invalid continuation') end;
  B4:
    D.Words[D.Global(3)] := 2147483520;
    begin D.Step(6); goto B6 end;
  B6:
    PC := 9;
    D.Invoke(D.Target(4),5);
    Exit;
  B9:
    PC := 12;
    D.Invoke(D.Target(3),5);
    Exit;
  B12:
    PC := 15;
    D.Invoke(D.Target(1),5);
    Exit;
  B15:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(71); goto B71 end else begin D.Step(19); goto B19 end;
  B19:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 24;
    D.Invoke(D.Target(1),1);
    Exit;
  B24:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(42); goto B42 end else begin D.Step(30); goto B30 end;
  B30:
    D.ResultWord(0);
    D.ResultWord(100);
    D.ResultWord(100);
    D.ResultWord(100);
    PC := 40;
    D.Invoke(D.Target(2),7);
    Exit;
  B40:
    begin D.Step(71); goto B71 end;
  B42:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 115);
    if v2=0 then begin D.Step(53); goto B53 end else begin D.Step(48); goto B48 end;
  B48:
    PC := 51;
    D.Invoke(D.Target(3),7);
    Exit;
  B51:
    begin D.Step(71); goto B71 end;
  B53:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(67); goto B67 end else begin D.Step(59); goto B59 end;
  B59:
    PC := 62;
    D.Invoke(D.Target(3),7);
    Exit;
  B62:
    D.Finished^ := True;
    Exit;
  B65:
    begin D.Step(71); goto B71 end;
  B67:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 71;
    D.Invoke(D.Target(2),8);
    Exit;
  B71:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6); goto B6 end else begin D.Step(78); goto B78 end;
  B78:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6); goto B6 end else begin D.Step(86); goto B86 end;
  B86:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(132); goto B132 end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(107); goto B107 end else begin D.Step(102); goto B102 end;
  B102:
    PC := 105;
    D.Invoke(D.Target(2),3);
    Exit;
  B105:
    begin D.Step(6); goto B6 end;
  B107:
    v1 := D.ExternalWord(D.Target(4),11);
    if v1=0 then begin D.Step(117); goto B117 end else begin D.Step(112); goto B112 end;
  B112:
    PC := 115;
    D.Invoke(D.Target(2),4);
    Exit;
  B115:
    begin D.Step(6); goto B6 end;
  B117:
    v1 := D.ExternalWord(D.Target(4),7);
    if v1=0 then begin D.Step(127); goto B127 end else begin D.Step(122); goto B122 end;
  B122:
    PC := 125;
    D.Invoke(D.Target(2),5);
    Exit;
  B125:
    begin D.Step(6); goto B6 end;
  B127:
    PC := 130;
    D.Invoke(D.Target(2),6);
    Exit;
  B130:
    begin D.Step(6); goto B6 end;
  B132:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(172); goto B172 end else begin D.Step(137); goto B137 end;
  B137:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(147); goto B147 end else begin D.Step(142); goto B142 end;
  B142:
    PC := 145;
    D.Invoke(D.Target(3),1);
    Exit;
  B145:
    begin D.Step(6); goto B6 end;
  B147:
    v1 := D.ExternalWord(D.Target(4),11);
    if v1=0 then begin D.Step(157); goto B157 end else begin D.Step(152); goto B152 end;
  B152:
    PC := 155;
    D.Invoke(D.Target(3),2);
    Exit;
  B155:
    begin D.Step(6); goto B6 end;
  B157:
    v1 := D.ExternalWord(D.Target(4),7);
    if v1=0 then begin D.Step(167); goto B167 end else begin D.Step(162); goto B162 end;
  B162:
    PC := 165;
    D.Invoke(D.Target(3),3);
    Exit;
  B165:
    begin D.Step(6); goto B6 end;
  B167:
    PC := 170;
    D.Invoke(D.Target(3),4);
    Exit;
  B170:
    begin D.Step(6); goto B6 end;
  B172:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B176:
    begin D.Step(6); goto B6 end;
  end;
begin
  case PC of
    4..176: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

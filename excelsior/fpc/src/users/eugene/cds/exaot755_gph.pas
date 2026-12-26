unit ExAot755_gph;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/gph.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init755(var Image: TCodeModule);
procedure Run755(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init755(var Image: TCodeModule);
  const DataBytes: array[0..199] of Byte = (
    103,112,104,0,37,115,92,110,0,0,0,0,46,103,112,104,0,0,0,0,233,205,209,32,198,193,202,204,193,32,211,32,
    207,208,201,211,193,206,201,197,205,32,212,197,200,206,207,204,207,199,201,201,58,32,0,0,92,110,0,0,46,103,112,104,
    0,0,0,0,46,103,112,104,0,0,0,0,103,112,104,32,60,110,97,109,101,62,32,45,114,116,92,110,0,0,0,0,
    32,32,222,212,197,206,201,197,32,103,112,104,32,198,193,202,204,193,92,110,0,0,0,0,103,112,104,32,60,110,97,109,
    101,62,32,45,119,116,92,110,0,0,0,0,32,32,218,193,208,201,211,216,32,103,112,104,32,198,193,202,204,193,92,110,
    0,0,0,0,4,0,0,0,5,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0,3,0,0,0,4,0,0,0,
    2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'gph'; Path := Name+'.pas';
    Pool := 41; Procs := 1; Code := Procs;
    Multi := 4; Extra := 23;
    Globals := 21; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 848;
    Imports[1].Target := 852;
    Imports[2].Target := 552;
    Imports[3].Target := 551;
    Imports[4].Target := 851;
    Imports[5].Target := 850;
    Imports[6].Target := 558;
    Imports[7].Target := 55;
    Imports[8].Target := 556;
    Imports[9].Target := 845;
    Imports[10].Target := 847;
    Imports[11].Target := 554;
    Imports[12].Target := 553;
  end end;

procedure Run755(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4, B9, B14, B18, B20, B34, B39, B44, B46, B50, B70, B76, B80, B85, B87, B92, B94, B99, B101, B106, B108, B115, B125, B135, B140, B145, B159, B165, B167, B172, B174, B187, B192, B195, B197, B208, B219, B230, B241;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4: goto B4;
      9: goto B9;
      14: goto B14;
      18: goto B18;
      20: goto B20;
      34: goto B34;
      39: goto B39;
      44: goto B44;
      46: goto B46;
      50: goto B50;
      70: goto B70;
      76: goto B76;
      80: goto B80;
      85: goto B85;
      87: goto B87;
      92: goto B92;
      94: goto B94;
      99: goto B99;
      101: goto B101;
      106: goto B106;
      108: goto B108;
      115: goto B115;
      125: goto B125;
      135: goto B135;
      140: goto B140;
      145: goto B145;
      159: goto B159;
      165: goto B165;
      167: goto B167;
      172: goto B172;
      174: goto B174;
      187: goto B187;
      192: goto B192;
      195: goto B195;
      197: goto B197;
      208: goto B208;
      219: goto B219;
      230: goto B230;
      241: goto B241;
    else D.Trap('invalid continuation') end;
  B4:
    D.Words[D.Global(6)] := 2147483520;
    PC := 9;
    D.Invoke(D.Target(4),3);
    Exit;
  B9:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 14;
    D.Invoke(D.Target(4),1);
    Exit;
  B14:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 18;
    D.Invoke(D.Target(8),1);
    Exit;
  B18:
    v1 := D.Argument();
    if v1=0 then begin D.Step(39); goto B39 end else begin D.Step(20); goto B20 end;
  B20:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 34;
    D.Invoke(D.Target(3),1);
    Exit;
  B34:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B39:
    D.ResultWord(114);
    PC := 44;
    D.Invoke(D.Target(4),4);
    Exit;
  B44:
    v1 := D.Argument();
    if v1=0 then begin D.Step(94); goto B94 end else begin D.Step(46); goto B46 end;
  B46:
    D.ResultWord(4);
    PC := 50;
    D.Invoke(D.Target(5),14);
    Exit;
  B50:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(3)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(3)];
    D.ForwardWords(v4,v5,4);
    v6 := D.Words[D.Global(4)];
    v7 := D.Pool()+3;
    D.ResultWord(v6);
    D.ResultWord(15);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 70;
    D.Invoke(D.Target(12),5);
    Exit;
  B70:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 76;
    D.Invoke(D.Target(10),1);
    Exit;
  B76:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 80;
    D.Invoke(D.Target(7),4);
    Exit;
  B80:
    D.ResultWord(116);
    PC := 85;
    D.Invoke(D.Target(4),4);
    Exit;
  B85:
    v1 := D.Argument();
    if v1=0 then begin D.Step(241); goto B241 end else begin D.Step(87); goto B87 end;
  B87:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 92;
    D.Invoke(D.Target(1),1);
    Exit;
  B92:
    begin D.Step(241); goto B241 end;
  B94:
    D.ResultWord(119);
    PC := 99;
    D.Invoke(D.Target(4),4);
    Exit;
  B99:
    v1 := D.Argument();
    if v1=0 then begin D.Step(167); goto B167 end else begin D.Step(101); goto B101 end;
  B101:
    D.ResultWord(116);
    PC := 106;
    D.Invoke(D.Target(4),4);
    Exit;
  B106:
    v1 := D.Argument();
    if v1=0 then begin D.Step(140); goto B140 end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 115;
    D.Invoke(D.Target(12),3);
    Exit;
  B115:
    v1 := D.Pool()+5;
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 125;
    D.Invoke(D.Target(13),1);
    Exit;
  B125:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 135;
    D.Invoke(D.Target(3),1);
    Exit;
  B135:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 140;
    D.Invoke(D.Target(1),2);
    Exit;
  B140:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 145;
    D.Invoke(D.Target(7),1);
    Exit;
  B145:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(4)];
    v5 := D.Pool()+15;
    D.ResultWord(v4);
    D.ResultWord(15);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 159;
    D.Invoke(D.Target(12),5);
    Exit;
  B159:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 165;
    D.Invoke(D.Target(11),1);
    Exit;
  B165:
    begin D.Step(241); goto B241 end;
  B167:
    D.ResultWord(118);
    PC := 172;
    D.Invoke(D.Target(4),4);
    Exit;
  B172:
    v1 := D.Argument();
    if v1=0 then begin D.Step(197); goto B197 end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(4)];
    v4 := D.Pool()+17;
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 187;
    D.Invoke(D.Target(12),5);
    Exit;
  B187:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 192;
    D.Invoke(D.Target(2),1);
    Exit;
  B192:
    D.Finished^ := True;
    Exit;
  B195:
    begin D.Step(241); goto B241 end;
  B197:
    v1 := D.Pool()+19;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 208;
    D.Invoke(D.Target(3),1);
    Exit;
  B208:
    v1 := D.Pool()+24;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 219;
    D.Invoke(D.Target(3),1);
    Exit;
  B219:
    v1 := D.Pool()+30;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 230;
    D.Invoke(D.Target(3),1);
    Exit;
  B230:
    v1 := D.Pool()+35;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 241;
    D.Invoke(D.Target(3),1);
    Exit;
  B241:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    4..241: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

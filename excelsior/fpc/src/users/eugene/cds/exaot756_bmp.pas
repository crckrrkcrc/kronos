unit ExAot756_bmp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/bmp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init756(var Image: TCodeModule);
procedure Run756(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init756(var Image: TCodeModule);
  const DataBytes: array[0..299] of Byte = (
    98,109,112,0,98,109,112,32,60,109,111,100,101,108,32,110,97,109,101,62,32,45,112,32,32,208,197,222,193,212,216,32,
    207,212,210,201,211,207,215,193,206,206,207,199,207,32,198,193,202,204,193,46,0,0,0,0,98,109,112,32,60,109,111,100,
    101,108,32,110,97,109,101,62,32,45,99,32,32,207,212,210,201,211,207,215,203,193,32,207,207,212,211,213,212,211,212,215,
    213,192,221,201,200,32,211,215,209,218,197,202,46,0,0,0,98,109,112,32,60,109,111,100,101,108,32,110,97,109,101,62,
    32,45,100,32,32,207,212,210,201,211,207,215,203,193,32,211,194,207,210,207,222,206,207,199,207,32,222,197,210,212,197,214,
    193,46,0,0,98,109,112,32,60,109,111,100,101,108,32,110,97,109,101,62,32,32,32,32,32,207,212,210,201,211,207,215,
    203,193,32,205,197,212,193,204,201,218,193,195,201,201,46,0,98,109,112,32,60,109,111,100,101,108,32,110,97,109,101,62,
    32,60,115,105,103,110,97,108,62,32,207,212,210,201,211,207,215,203,193,32,205,197,212,193,204,201,218,193,195,201,201,32,
    211,201,199,206,193,204,193,46,0,0,0,0,0,0,0,0,4,0,0,0,4,0,0,0,20,0,0,0,3,0,0,0,
    20,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'bmp'; Path := Name+'.pas';
    Pool := 68; Procs := 1; Code := Procs;
    Multi := 3; Extra := 51;
    Globals := 16; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 845;
    Imports[1].Target := 851;
    Imports[2].Target := 850;
    Imports[3].Target := 558;
    Imports[4].Target := 871;
    Imports[5].Target := 55;
    Imports[6].Target := 556;
    Imports[7].Target := 563;
    Imports[8].Target := 847;
  end end;

procedure Run756(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4, B9, B15, B21, B25, B27, B35, B38, B44, B49, B51, B59, B67, B75, B83, B91, B94, B96, B101, B103, B109, B111, B116, B118, B124, B130, B132, B137, B139, B145, B151, B153, B159, B168, B172, B180;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4: goto B4;
      9: goto B9;
      15: goto B15;
      21: goto B21;
      25: goto B25;
      27: goto B27;
      35: goto B35;
      38: goto B38;
      44: goto B44;
      49: goto B49;
      51: goto B51;
      59: goto B59;
      67: goto B67;
      75: goto B75;
      83: goto B83;
      91: goto B91;
      94: goto B94;
      96: goto B96;
      101: goto B101;
      103: goto B103;
      109: goto B109;
      111: goto B111;
      116: goto B116;
      118: goto B118;
      124: goto B124;
      130: goto B130;
      132: goto B132;
      137: goto B137;
      139: goto B139;
      145: goto B145;
      151: goto B151;
      153: goto B153;
      159: goto B159;
      168: goto B168;
      172: goto B172;
      180: goto B180;
    else D.Trap('invalid continuation') end;
  B4:
    D.Words[D.Global(5)] := 2147483520;
    PC := 9;
    D.Invoke(D.Target(9),3);
    Exit;
  B9:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 15;
    D.Invoke(D.Target(9),1);
    Exit;
  B15:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 21;
    D.Invoke(D.Target(9),1);
    Exit;
  B21:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 25;
    D.Invoke(D.Target(7),1);
    Exit;
  B25:
    v1 := D.Argument();
    if v1=0 then begin D.Step(38); goto B38 end else begin D.Step(27); goto B27 end;
  B27:
    v1 := D.ExternalWord(D.Target(7),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 35;
    D.Invoke(D.Target(1),5);
    Exit;
  B35:
    D.Finished^ := True;
    Exit;
  B38:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(49); goto B49 end end else begin D.Step(44); goto B44 end;
  B44:
    D.ResultWord(104);
    PC := 49;
    D.Invoke(D.Target(9),4);
    Exit;
  B49:
    v1 := D.Argument();
    if v1=0 then begin D.Step(96); goto B96 end else begin D.Step(51); goto B51 end;
  B51:
    v1 := D.Pool()+1;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 59;
    D.Invoke(D.Target(1),5);
    Exit;
  B59:
    v1 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(53);
    PC := 67;
    D.Invoke(D.Target(1),5);
    Exit;
  B67:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(50);
    PC := 75;
    D.Invoke(D.Target(1),5);
    Exit;
  B75:
    v1 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 83;
    D.Invoke(D.Target(1),5);
    Exit;
  B83:
    v1 := D.Pool()+52;
    D.ResultWord(v1);
    D.ResultWord(56);
    PC := 91;
    D.Invoke(D.Target(1),5);
    Exit;
  B91:
    D.Finished^ := True;
    Exit;
  B94:
    begin D.Step(180); goto B180 end;
  B96:
    D.ResultWord(112);
    PC := 101;
    D.Invoke(D.Target(9),4);
    Exit;
  B101:
    v1 := D.Argument();
    if v1=0 then begin D.Step(111); goto B111 end else begin D.Step(103); goto B103 end;
  B103:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 109;
    D.Invoke(D.Target(5),1);
    Exit;
  B109:
    begin D.Step(180); goto B180 end;
  B111:
    D.ResultWord(99);
    PC := 116;
    D.Invoke(D.Target(9),4);
    Exit;
  B116:
    v1 := D.Argument();
    if v1=0 then begin D.Step(132); goto B132 end else begin D.Step(118); goto B118 end;
  B118:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 124;
    D.Invoke(D.Target(6),1);
    Exit;
  B124:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 130;
    D.Invoke(D.Target(2),2);
    Exit;
  B130:
    begin D.Step(180); goto B180 end;
  B132:
    D.ResultWord(100);
    PC := 137;
    D.Invoke(D.Target(9),4);
    Exit;
  B137:
    v1 := D.Argument();
    if v1=0 then begin D.Step(153); goto B153 end else begin D.Step(139); goto B139 end;
  B139:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 145;
    D.Invoke(D.Target(6),1);
    Exit;
  B145:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 151;
    D.Invoke(D.Target(2),3);
    Exit;
  B151:
    begin D.Step(180); goto B180 end;
  B153:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 159;
    D.Invoke(D.Target(6),1);
    Exit;
  B159:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Pool()+67;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(172); goto B172 end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 42;
    begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 180;
    D.Invoke(D.Target(2),1);
    Exit;
  B180:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    4..180: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

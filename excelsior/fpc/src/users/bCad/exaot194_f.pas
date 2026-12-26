unit ExAot194_f;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bCad/f.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init194(var Image: TCodeModule);
procedure Run194(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init194(var Image: TCodeModule);
  const DataBytes: array[0..87] of Byte = (
    102,0,0,0,92,110,32,32,48,37,36,56,104,104,44,0,48,37,36,56,104,104,44,0,67,79,78,83,84,32,77,65,
    73,78,32,61,32,65,82,82,65,89,32,79,70,32,73,78,84,69,71,69,82,32,123,92,110,0,0,0,32,32,48,37,
    56,36,104,104,44,48,37,56,36,104,104,44,0,0,0,0,50,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'f'; Path := Name+'.pas';
    Pool := 20; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 21; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 7;
    Imports[2].Target := 41;
    Imports[3].Target := 34;
    Imports[4].Target := 36;
    Imports[5].Target := 37;
    Imports[6].Target := 67;
    Imports[7].Target := 68;
    Imports[8].Target := 134;
    Imports[9].Target := 191;
  end end;

procedure Run194(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8, B13, B25, B29, B41, B43;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8: goto B8;
      13: goto B13;
      25: goto B25;
      29: goto B29;
      41: goto B41;
      43: goto B43;
    else D.Trap('invalid continuation') end;
  B8:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(29); goto B29 end else begin D.Step(13); goto B13 end;
  B13:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 25;
    D.Invoke(D.Target(8),12);
    Exit;
  B25:
    D.Release(1);
    begin D.Step(43); goto B43 end;
  B29:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 41;
    D.Invoke(D.Target(8),12);
    Exit;
  B41:
    D.Release(1);
    begin D.Step(43); goto B43 end;
  B43:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := KronosDivide(v2,7,kdMod);
    D.Words[D.Global(4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B50, B59, B62, B82, B93, B114, B121, B135, B149, B158, B165, B186, B202, B211, B220;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      50: goto B50;
      59: goto B59;
      62: goto B62;
      82: goto B82;
      93: goto B93;
      114: goto B114;
      121: goto B121;
      135: goto B135;
      149: goto B149;
      158: goto B158;
      165: goto B165;
      186: goto B186;
      202: goto B202;
      211: goto B211;
      220: goto B220;
    else D.Trap('invalid continuation') end;
  B50:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(62); goto B62 end else begin D.Step(59); goto B59 end;
  B59:
    D.Finished^ := True;
    Exit;
  B62:
    v1 := D.Global(2);
    v2 := D.ExternalWord(D.Target(10),2);
    v3 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 82;
    D.Invoke(D.Target(1),8);
    Exit;
  B82:
    v1 := D.Pool()+6;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 93;
    D.Invoke(D.Target(8),12);
    Exit;
  B93:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Pool()+15;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Store(v7);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 114;
    D.Invoke(D.Target(8),12);
    Exit;
  B114:
    D.Release(2);
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(8)] := 255;
    begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 135;
    D.Enter(1,D.Frame^);
    Exit;
  B135:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    PC := 149;
    D.Enter(1,D.Frame^);
    Exit;
  B149:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(121); goto B121 end else begin D.Step(158); goto B158 end;
  B158:
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(8)] := 255;
    begin D.Step(165); goto B165 end;
  B165:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(9)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(211); goto B211 end else begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(5)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.ResultWord(v9);
    PC := 202;
    D.Enter(1,D.Frame^);
    Exit;
  B202:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(186); goto B186 end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(165); goto B165 end else begin D.Step(220); goto B220 end;
  B220:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    8..43: Routine1;
    50..220: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

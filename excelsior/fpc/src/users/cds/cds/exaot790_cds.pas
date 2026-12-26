unit ExAot790_cds;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/cds.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init790(var Image: TCodeModule);
procedure Run790(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init790(var Image: TCodeModule);
  const DataBytes: array[0..191] of Byte = (
    99,100,115,0,0,0,0,0,201,205,209,32,205,207,196,197,204,201,0,0,0,0,0,0,0,0,0,0,201,205,209,32,
    198,193,202,204,193,0,0,0,0,0,0,0,0,0,0,0,201,205,209,32,198,193,202,204,193,0,0,0,0,0,0,0,
    37,115,0,0,6,1,0,0,9,1,0,0,12,1,0,0,22,1,0,0,27,1,0,0,32,1,0,0,32,67,68,83,
    92,110,208,210,207,222,197,211,212,216,32,80,67,66,92,110,211,207,218,196,193,212,216,32,80,67,66,92,110,218,193,203,
    207,206,222,201,212,216,32,210,193,194,207,212,213,92,110,204,213,208,193,92,110,210,193,196,213,199,193,92,110,208,210,207,
    222,197,211,212,216,32,77,68,76,0,0,0,44,1,0,0,20,0,0,0,81,0,0,0,137,0,0,0,193,0,0,0);

  begin with Image do begin
    Name := 'cds'; Path := Name+'.pas';
    Pool := 43; Procs := 5; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 11; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 539;
    Imports[1].Target := 538;
    Imports[2].Target := 544;
    Imports[3].Target := 541;
    Imports[4].Target := 0;
    Imports[5].Target := 543;
    Imports[6].Target := 723;
    Imports[7].Target := 534;
  end end;

procedure Run790(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B20, B51, B61, B62, B67, B76, B80;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      20: goto B20;
      51: goto B51;
      61: goto B61;
      62: goto B62;
      67: goto B67;
      76: goto B76;
      80: goto B80;
    else D.Trap('invalid continuation') end;
  B20:
    D.Reserve(2);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+1;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := -(10000);
    D.Store(v5);
    v6 := -(10000);
    v7 := D.Pool()+2;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(10);
    D.ResultWord(v8);
    D.ResultWord(15);
    PC := 51;
    D.Invoke(D.Target(1),6);
    Exit;
  B51:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+5;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(62); goto B62 end else begin D.Step(61); goto B61 end;
  B61:
    D.ReturnFrame();
    Exit;
  B62:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 67;
    D.Invoke(D.Target(5),1);
    Exit;
  B67:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+12)] := 3;
    begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 80;
    D.Invoke(D.Target(7),1);
    Exit;
  B80:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B81, B114, B124, B125, B131, B136;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      81: goto B81;
      114: goto B114;
      124: goto B124;
      125: goto B125;
      131: goto B131;
      136: goto B136;
    else D.Trap('invalid continuation') end;
  B81:
    D.Reserve(2);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+6;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := -(10000);
    D.Store(v5);
    v6 := -(10000);
    v7 := D.Pool()+7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(9);
    D.ResultWord(v8);
    D.ResultWord(79);
    PC := 114;
    D.Invoke(D.Target(1),6);
    Exit;
  B114:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+10;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(125); goto B125 end else begin D.Step(124); goto B124 end;
  B124:
    D.ReturnFrame();
    Exit;
  B125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 131;
    D.Invoke(D.Target(5),9);
    Exit;
  B131:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 136;
    D.Invoke(D.Target(7),1);
    Exit;
  B136:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B137, B170, B180, B181, B187, B192;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      137: goto B137;
      170: goto B170;
      180: goto B180;
      181: goto B181;
      187: goto B187;
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B137:
    D.Reserve(2);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+11;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := -(10000);
    D.Store(v5);
    v6 := -(10000);
    v7 := D.Pool()+12;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(9);
    D.ResultWord(v8);
    D.ResultWord(79);
    PC := 170;
    D.Invoke(D.Target(1),6);
    Exit;
  B170:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+15;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(181); goto B181 end else begin D.Step(180); goto B180 end;
  B180:
    D.ReturnFrame();
    Exit;
  B181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 187;
    D.Invoke(D.Target(8),1);
    Exit;
  B187:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 192;
    D.Invoke(D.Target(7),1);
    Exit;
  B192:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B193, B210, B212, B248, B251, B259, B262, B263, B265, B266, B268, B273, B276, B278, B281, B283, B286, B288, B289, B291, B295, B299;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      193: goto B193;
      210: goto B210;
      212: goto B212;
      248: goto B248;
      251: goto B251;
      259: goto B259;
      262: goto B262;
      263: goto B263;
      265: goto B265;
      266: goto B266;
      268: goto B268;
      273: goto B273;
      276: goto B276;
      278: goto B278;
      281: goto B281;
      283: goto B283;
      286: goto B286;
      288: goto B288;
      289: goto B289;
      291: goto B291;
      295: goto B295;
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B193:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+17;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(78);
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.ResultWord(v5);
    PC := 210;
    D.Invoke(D.Target(3),1);
    Exit;
  B210:
    v1 := D.Argument();
    if v1=0 then begin D.Step(251); goto B251 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(3);
    v3 := -(10000);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := -(10000);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v5 := D.Pool()+16;
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (14));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 248;
    D.Invoke(D.Target(1),3);
    Exit;
  B248:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(291); goto B291 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B262:
    PC := 263;
    D.Enter(2,D.Frame^);
    Exit;
  B263:
    begin D.Step(295); goto B295 end;
  B265:
    PC := 266;
    D.Enter(1,D.Frame^);
    Exit;
  B266:
    begin D.Step(295); goto B295 end;
  B268:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 273;
    D.Invoke(D.Target(2),2);
    Exit;
  B273:
    D.Finished^ := True;
    Exit;
  B276:
    begin D.Step(295); goto B295 end;
  B278:
    PC := 281;
    D.Invoke(D.Target(1),10);
    Exit;
  B281:
    begin D.Step(295); goto B295 end;
  B283:
    PC := 286;
    D.Invoke(D.Target(1),11);
    Exit;
  B286:
    begin D.Step(295); goto B295 end;
  B288:
    PC := 289;
    D.Enter(3,D.Frame^);
    Exit;
  B289:
    begin D.Step(295); goto B295 end;
  B291:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 299;
    D.Invoke(D.Target(3),2);
    Exit;
  B299:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B300, B323, B328;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      300: goto B300;
      323: goto B323;
      328: goto B328;
    else D.Trap('invalid continuation') end;
  B300:
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 100;
    D.Words[D.Check(Int64(v1)+1)] := 100;
    v2 := D.Token(0,4);
    v3 := D.Pool()+23;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(77);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 323;
    D.Invoke(D.Target(1),4);
    Exit;
  B323:
    D.Release(2);
    PC := 328;
    D.Invoke(D.Target(2),10);
    Exit;
  B328:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    20..80: Routine1;
    81..136: Routine2;
    137..192: Routine3;
    193..299: Routine4;
    300..328: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

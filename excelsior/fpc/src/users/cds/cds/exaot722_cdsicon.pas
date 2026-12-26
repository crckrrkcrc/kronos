unit ExAot722_cdsIcon;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/cdsIcon.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init722(var Image: TCodeModule);
procedure Run722(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init722(var Image: TCodeModule);
  const DataBytes: array[0..123] of Byte = (
    99,100,115,73,99,111,110,0,111,110,0,0,111,102,102,0,37,100,0,0,37,100,46,37,36,50,100,0,42,42,42,42,
    42,42,42,0,120,49,46,50,53,0,0,0,205,205,0,0,105,7,0,0,113,7,0,0,121,7,0,0,168,7,0,0,
    64,0,0,0,66,0,0,0,19,1,0,0,24,3,0,0,249,6,0,0,55,7,0,0,140,7,0,0,86,0,0,0,
    246,0,0,0,54,2,0,0,69,1,0,0,113,5,0,0,100,3,0,0,72,4,0,0,229,6,0,0);

  begin with Image do begin
    Name := 'cdsIcon'; Path := Name+'.pas';
    Pool := 15; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 7; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 544;
    Imports[2].Target := 533;
    Imports[3].Target := 723;
  end end;

procedure Run722(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B64;
  begin
    case PC of
      64: goto B64;
    else D.Trap('invalid continuation') end;
  B64:
    D.SaveValues();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B66, B73, B85;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      66: goto B66;
      73: goto B73;
      85: goto B85;
    else D.Trap('invalid continuation') end;
  B66:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(85); goto B85 end else begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    begin D.Step(85); goto B85 end;
  B85:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B86, B95, B104, B109, B131, B136, B141, B165, B170, B175, B197, B202, B207, B212, B228, B229, B245;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      86: goto B86;
      95: goto B95;
      104: goto B104;
      109: goto B109;
      131: goto B131;
      136: goto B136;
      141: goto B141;
      165: goto B165;
      170: goto B170;
      175: goto B175;
      197: goto B197;
      202: goto B202;
      207: goto B207;
      212: goto B212;
      228: goto B228;
      229: goto B229;
      245: goto B245;
    else D.Trap('invalid continuation') end;
  B86:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 95;
    D.Invoke(D.Target(2),4);
    Exit;
  B95:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 104;
    D.Invoke(D.Target(2),1);
    Exit;
  B104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 109;
    D.Invoke(D.Target(2),2);
    Exit;
  B109:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    PC := 131;
    D.Invoke(D.Target(2),11);
    Exit;
  B131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 136;
    D.Invoke(D.Target(2),1);
    Exit;
  B136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 141;
    D.Invoke(D.Target(2),2);
    Exit;
  B141:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (2));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v18);
    PC := 165;
    D.Invoke(D.Target(2),11);
    Exit;
  B165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 170;
    D.Invoke(D.Target(2),1);
    Exit;
  B170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 175;
    D.Invoke(D.Target(2),2);
    Exit;
  B175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    PC := 197;
    D.Invoke(D.Target(2),10);
    Exit;
  B197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 202;
    D.Invoke(D.Target(2),1);
    Exit;
  B202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 207;
    D.Invoke(D.Target(2),2);
    Exit;
  B207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(229); goto B229 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2);
    PC := 228;
    D.Invoke(D.Target(2),17);
    Exit;
  B228:
    D.ReturnFrame();
    Exit;
  B229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(3);
    PC := 245;
    D.Invoke(D.Target(2),17);
    Exit;
  B245:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B246, B253, B255, B265, B273;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      246: goto B246;
      253: goto B253;
      255: goto B255;
      265: goto B265;
      273: goto B273;
    else D.Trap('invalid continuation') end;
  B246:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 141);
    if v2=0 then begin D.Step(255); goto B255 end else begin D.Step(253); goto B253 end;
  B253:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B255:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 265;
    D.Enter(8,D.Frame^);
    Exit;
  B265:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 273;
    D.Invoke(D.Target(1),3);
    Exit;
  B273:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B275, B284, B324;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      275: goto B275;
      284: goto B284;
      324: goto B324;
    else D.Trap('invalid continuation') end;
  B275:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 284;
    D.Invoke(D.Target(3),1);
    Exit;
  B284:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v16)+4)] := 31;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v18)+5)] := 15;
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    D.Words[D.Check(Int64(v20)+6)] := 2;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v22)+7)] := v23;
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.ResultWord(v24);
    D.ResultWord(v26);
    PC := 324;
    D.Enter(8,D.Frame^);
    Exit;
  B324:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B325, B339, B350, B356, B385, B391, B397, B428, B434, B463, B489, B499, B510, B519, B525, B533, B565;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      325: goto B325;
      339: goto B339;
      350: goto B350;
      356: goto B356;
      385: goto B385;
      391: goto B391;
      397: goto B397;
      428: goto B428;
      434: goto B434;
      463: goto B463;
      489: goto B489;
      499: goto B499;
      510: goto B510;
      519: goto B519;
      525: goto B525;
      533: goto B533;
      565: goto B565;
    else D.Trap('invalid continuation') end;
  B325:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 339;
    D.Invoke(D.Target(2),4);
    Exit;
  B339:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 350;
    D.Invoke(D.Target(2),1);
    Exit;
  B350:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 356;
    D.Invoke(D.Target(2),2);
    Exit;
  B356:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := LongInt(Int64(v11) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+7)];
    v22 := D.Words[D.Check(Int64(v21)+5)];
    v23 := LongInt(Int64(v19) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v16);
    D.ResultWord(v24);
    PC := 385;
    D.Invoke(D.Target(2),11);
    Exit;
  B385:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 391;
    D.Invoke(D.Target(2),1);
    Exit;
  B391:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 397;
    D.Invoke(D.Target(2),2);
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := LongInt(Int64(v12) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+7)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    v24 := LongInt(Int64(v20) + (v23));
    v25 := LongInt(Int64(v24) - (2));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v17);
    D.ResultWord(v25);
    PC := 428;
    D.Invoke(D.Target(2),11);
    Exit;
  B428:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 434;
    D.Invoke(D.Target(2),2);
    Exit;
  B434:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := LongInt(Int64(v11) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+7)];
    v22 := D.Words[D.Check(Int64(v21)+5)];
    v23 := LongInt(Int64(v19) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v16);
    D.ResultWord(v24);
    PC := 463;
    D.Invoke(D.Target(2),10);
    Exit;
  B463:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+4;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 489;
    D.Invoke(D.Target(4),4);
    Exit;
  B489:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    PC := 499;
    D.Invoke(D.Target(2),20);
    Exit;
  B499:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) - (4));
    v6 := Ord(v1 <= v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(519); goto B519 end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,10,kdQuot);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(463); goto B463 end;
  B519:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 525;
    D.Invoke(D.Target(2),1);
    Exit;
  B525:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 2 xor (v3);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 533;
    D.Invoke(D.Target(2),2);
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    v19 := D.ExternalWord(D.Target(2),3);
    v20 := LongInt(Int64(v18) - (v19));
    v21 := SarLongInt(v20,1 and 31);
    v22 := LongInt(Int64(v15) + (v21));
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v12);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(79);
    PC := 565;
    D.Invoke(D.Target(2),17);
    Exit;
  B565:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B566, B574, B578, B580, B586, B588, B591, B593, B597, B605, B608, B617, B620, B623, B628, B632, B634, B640, B646, B650, B653, B658, B665, B671, B678, B683, B689, B693, B699, B705, B710, B719, B730, B739, B750, B758, B765, B773, B778, B782, B790;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      566: goto B566;
      574: goto B574;
      578: goto B578;
      580: goto B580;
      586: goto B586;
      588: goto B588;
      591: goto B591;
      593: goto B593;
      597: goto B597;
      605: goto B605;
      608: goto B608;
      617: goto B617;
      620: goto B620;
      623: goto B623;
      628: goto B628;
      632: goto B632;
      634: goto B634;
      640: goto B640;
      646: goto B646;
      650: goto B650;
      653: goto B653;
      658: goto B658;
      665: goto B665;
      671: goto B671;
      678: goto B678;
      683: goto B683;
      689: goto B689;
      693: goto B693;
      699: goto B699;
      705: goto B705;
      710: goto B710;
      719: goto B719;
      730: goto B730;
      739: goto B739;
      750: goto B750;
      758: goto B758;
      765: goto B765;
      773: goto B773;
      778: goto B778;
      782: goto B782;
      790: goto B790;
    else D.Trap('invalid continuation') end;
  B566:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(580); goto B580 end else begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 578;
    D.Enter(11,D.Frame^);
    Exit;
  B578:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B580:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 141);
    if v2=0 then begin D.Step(588); goto B588 end else begin D.Step(586); goto B586 end;
  B586:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B588:
    PC := 591;
    D.Invoke(D.Target(1),12);
    Exit;
  B591:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 597;
    D.Enter(11,D.Frame^);
    Exit;
  B597:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 605;
    D.Invoke(D.Target(1),3);
    Exit;
  B605:
    PC := 608;
    D.Invoke(D.Target(1),15);
    Exit;
  B608:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 617;
    D.Invoke(D.Target(1),16);
    Exit;
  B617:
    PC := 620;
    D.Invoke(D.Target(1),17);
    Exit;
  B620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(605); goto B605 end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(632); goto B632 end end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    D.ResultWord(v2);
    begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Argument();
    if v1=0 then begin D.Step(640); goto B640 end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(750); goto B750 end;
  B640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(650); goto B650 end end else begin D.Step(646); goto B646 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(750); goto B750 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(665); goto B665 end else begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := KronosDivide(v1,10,kdQuot);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(593); goto B593 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(683); goto B683 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(593); goto B593 end else begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(593); goto B593 end;
  B683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(693); goto B693 end else begin D.Step(689); goto B689 end;
  B689:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(593); goto B593 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(593); goto B593 end else begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(593); goto B593 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(730); goto B730 end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 214748368);
    if v2=0 then begin D.Step(593); goto B593 end else begin D.Step(719); goto B719 end;
  B719:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(593); goto B593 end;
  B730:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > -214748368);
    if v2=0 then begin D.Step(593); goto B593 end else begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(593); goto B593 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(765); goto B765 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(778); goto B778 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(778); goto B778 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 782;
    D.Enter(11,D.Frame^);
    Exit;
  B782:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 790;
    D.Invoke(D.Target(1),3);
    Exit;
  B790:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B792, B801, B866;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      792: goto B792;
      801: goto B801;
      866: goto B866;
    else D.Trap('invalid continuation') end;
  B792:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 801;
    D.Invoke(D.Target(3),1);
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^-2)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v13)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^-2)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v16)+4)] := v17;
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    D.Words[D.Check(Int64(v19)+5)] := 15;
    v20 := D.Words[D.Check(D.Frame^-2)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    D.Words[D.Check(Int64(v21)+6)] := 0;
    v22 := D.Words[D.Check(D.Frame^-2)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v23)+7)] := v24;
    v25 := D.Words[D.Check(D.Frame^-2)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    v27 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v26)+8)] := v27;
    v28 := D.Words[D.Check(D.Frame^-2)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v29)+9)] := v30;
    v31 := D.Words[D.Check(D.Frame^-3)];
    v32 := D.Words[D.Check(D.Frame^-2)];
    v33 := D.Words[D.Check(Int64(v32)+0)];
    D.ResultWord(v31);
    D.ResultWord(v33);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 866;
    D.Enter(10,D.Frame^);
    Exit;
  B866:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B868, B885, B900, B908, B925, B933, B941, B958, B966, B974, B993, B1003, B1040, B1050, B1057, B1075, B1076, B1095;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      868: goto B868;
      885: goto B885;
      900: goto B900;
      908: goto B908;
      925: goto B925;
      933: goto B933;
      941: goto B941;
      958: goto B958;
      966: goto B966;
      974: goto B974;
      993: goto B993;
      1003: goto B1003;
      1040: goto B1040;
      1050: goto B1050;
      1057: goto B1057;
      1075: goto B1075;
      1076: goto B1076;
      1095: goto B1095;
    else D.Trap('invalid continuation') end;
  B868:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 885;
    D.Invoke(D.Target(2),4);
    Exit;
  B885:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    D.ResultWord(3);
    PC := 900;
    D.Invoke(D.Target(2),1);
    Exit;
  B900:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 908;
    D.Invoke(D.Target(2),2);
    Exit;
  B908:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(Int64(v7)+74);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v10) + (14));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 925;
    D.Invoke(D.Target(2),11);
    Exit;
  B925:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 933;
    D.Invoke(D.Target(2),1);
    Exit;
  B933:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 941;
    D.Invoke(D.Target(2),2);
    Exit;
  B941:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(Int64(v7)+74);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v10) + (14));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 958;
    D.Invoke(D.Target(2),10);
    Exit;
  B958:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 966;
    D.Invoke(D.Target(2),1);
    Exit;
  B966:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 974;
    D.Invoke(D.Target(2),2);
    Exit;
  B974:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(Int64(v8)+74);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v11) + (13));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 993;
    D.Invoke(D.Target(2),11);
    Exit;
  B993:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 2 xor (v4);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1003;
    D.Invoke(D.Target(2),2);
    Exit;
  B1003:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+5;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := KronosDivide(v6,100,kdQuot);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := KronosDivide(v8,100,kdRem);
    v10 := Abs(v9);
    D.Words[D.Check(Int64(v5)+1)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1040;
    D.Invoke(D.Target(4),4);
    Exit;
  B1040:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    PC := 1050;
    D.Invoke(D.Target(2),20);
    Exit;
  B1050:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 > 72);
    if v2=0 then begin D.Step(1076); goto B1076 end else begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Pool()+7;
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(7);
    PC := 1075;
    D.Invoke(D.Target(2),17);
    Exit;
  B1075:
    D.ReturnFrame();
    Exit;
  B1076:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+73);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(79);
    PC := 1095;
    D.Invoke(D.Target(2),17);
    Exit;
  B1095:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1096, B1105, B1112, B1122, B1125, B1134, B1137, B1140, B1145, B1149, B1151, B1153, B1159, B1163, B1165, B1167, B1172, B1181, B1187, B1195, B1202, B1208, B1213, B1219, B1225, B1238, B1244, B1250, B1253, B1280, B1295, B1310, B1316, B1326, B1353, B1365;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1096: goto B1096;
      1105: goto B1105;
      1112: goto B1112;
      1122: goto B1122;
      1125: goto B1125;
      1134: goto B1134;
      1137: goto B1137;
      1140: goto B1140;
      1145: goto B1145;
      1149: goto B1149;
      1151: goto B1151;
      1153: goto B1153;
      1159: goto B1159;
      1163: goto B1163;
      1165: goto B1165;
      1167: goto B1167;
      1172: goto B1172;
      1181: goto B1181;
      1187: goto B1187;
      1195: goto B1195;
      1202: goto B1202;
      1208: goto B1208;
      1213: goto B1213;
      1219: goto B1219;
      1225: goto B1225;
      1238: goto B1238;
      1244: goto B1244;
      1250: goto B1250;
      1253: goto B1253;
      1280: goto B1280;
      1295: goto B1295;
      1310: goto B1310;
      1316: goto B1316;
      1326: goto B1326;
      1353: goto B1353;
      1365: goto B1365;
    else D.Trap('invalid continuation') end;
  B1096:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    PC := 1105;
    D.Invoke(D.Target(1),12);
    Exit;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 1112;
    D.Enter(13,v4);
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(15);
    PC := 1122;
    D.Invoke(D.Target(1),3);
    Exit;
  B1122:
    PC := 1125;
    D.Invoke(D.Target(1),15);
    Exit;
  B1125:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1134;
    D.Invoke(D.Target(1),16);
    Exit;
  B1134:
    PC := 1137;
    D.Invoke(D.Target(1),17);
    Exit;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1122); goto B1122 end else begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1149); goto B1149 end end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 141);
    D.ResultWord(v2);
    begin D.Step(1149); goto B1149 end;
  B1149:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1151); goto B1151 end;
  B1151:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1163); goto B1163 end end else begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 150);
    D.ResultWord(v2);
    begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1167); goto B1167 end else begin D.Step(1165); goto B1165 end;
  B1165:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,10,kdQuot);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1105); goto B1105 end;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1105); goto B1105 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1208); goto B1208 end;
  B1208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1105); goto B1105 end;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+9)] := v2;
    if v2=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdQuot);
    v4 := LongInt(Int64(v3) * (100));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(1105); goto B1105 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(1310); goto B1310 end else begin D.Step(1253); goto B1253 end;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdRem);
    v4 := Abs(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := LongInt(Int64(v4) * (10));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (48));
    v9 := KronosDivide(v8,100,kdRem);
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(1295); goto B1295 end else begin D.Step(1280); goto B1280 end;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdQuot);
    v4 := LongInt(Int64(v3) * (100));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    begin D.Step(1105); goto B1105 end;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdQuot);
    v4 := LongInt(Int64(v3) * (100));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    begin D.Step(1105); goto B1105 end;
  B1310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 1000000);
    if v3=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdRem);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := KronosDivide(v5,100,kdQuot);
    v7 := LongInt(Int64(v6) * (10));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) - (48));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) * (100));
    v12 := LongInt(Int64(v3) + (v11));
    D.Words[D.Check(Int64(v1)+0)] := v12;
    begin D.Step(1105); goto B1105 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    v4 := Ord(v3 < 1000000);
    if v4=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := KronosDivide(v2,100,kdRem);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := KronosDivide(v5,100,kdQuot);
    v7 := LongInt(Int64(v6) * (10));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) - (48));
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) * (100));
    v12 := LongInt(Int64(v3) + (v11));
    D.Words[D.Check(Int64(v1)+0)] := v12;
    begin D.Step(1105); goto B1105 end;
  end;
  procedure Routine12;
  label B1393, B1398, B1400, B1405, B1411, B1417, B1432, B1438, B1444, B1459, B1465, B1471, B1477, B1493, B1509, B1523, B1539, B1541, B1546, B1551, B1553, B1555, B1561, B1569, B1575, B1579, B1585, B1598, B1600, B1605, B1607, B1618, B1632, B1648, B1655, B1657, B1665, B1673, B1679, B1683, B1689, B1702, B1704, B1711, B1713, B1724, B1738, B1754, B1761, B1763;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1393: goto B1393;
      1398: goto B1398;
      1400: goto B1400;
      1405: goto B1405;
      1411: goto B1411;
      1417: goto B1417;
      1432: goto B1432;
      1438: goto B1438;
      1444: goto B1444;
      1459: goto B1459;
      1465: goto B1465;
      1471: goto B1471;
      1477: goto B1477;
      1493: goto B1493;
      1509: goto B1509;
      1523: goto B1523;
      1539: goto B1539;
      1541: goto B1541;
      1546: goto B1546;
      1551: goto B1551;
      1553: goto B1553;
      1555: goto B1555;
      1561: goto B1561;
      1569: goto B1569;
      1575: goto B1575;
      1579: goto B1579;
      1585: goto B1585;
      1598: goto B1598;
      1600: goto B1600;
      1605: goto B1605;
      1607: goto B1607;
      1618: goto B1618;
      1632: goto B1632;
      1648: goto B1648;
      1655: goto B1655;
      1657: goto B1657;
      1665: goto B1665;
      1673: goto B1673;
      1679: goto B1679;
      1683: goto B1683;
      1689: goto B1689;
      1702: goto B1702;
      1704: goto B1704;
      1711: goto B1711;
      1713: goto B1713;
      1724: goto B1724;
      1738: goto B1738;
      1754: goto B1754;
      1761: goto B1761;
      1763: goto B1763;
    else D.Trap('invalid continuation') end;
  B1393:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1398); goto B1398 end;
  B1398:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1405); goto B1405 end;
  B1405:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1411;
    D.Invoke(D.Target(2),1);
    Exit;
  B1411:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1417;
    D.Invoke(D.Target(2),2);
    Exit;
  B1417:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Check(Int64(v4)+219);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (14));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1432;
    D.Invoke(D.Target(2),11);
    Exit;
  B1432:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1438;
    D.Invoke(D.Target(2),1);
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1444;
    D.Invoke(D.Target(2),2);
    Exit;
  B1444:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Check(Int64(v4)+219);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (14));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1459;
    D.Invoke(D.Target(2),11);
    Exit;
  B1459:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1465;
    D.Invoke(D.Target(2),1);
    Exit;
  B1465:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1471;
    D.Invoke(D.Target(2),2);
    Exit;
  B1471:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1477;
    D.Invoke(D.Target(2),4);
    Exit;
  B1477:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+76);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    PC := 1493;
    D.Invoke(D.Target(2),17);
    Exit;
  B1493:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+201);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 1509;
    D.Invoke(D.Target(2),17);
    Exit;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := LongInt(Int64(v3) + (12));
    v5 := KronosDivide(v4,24,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1523;
    D.Enter(13,D.Frame^);
    Exit;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (125));
    v4 := D.Check(Int64(v3)+24);
    v5 := KronosDivide(v4,48,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Check(Int64(v6)+125);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1539;
    D.Enter(13,D.Frame^);
    Exit;
  B1539:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1551); goto B1551 end end else begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (15));
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(1551); goto B1551 end;
  B1551:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1553); goto B1553 end;
  B1553:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+75);
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1569); goto B1569 end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1575); goto B1575 end;
  B1575:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1600); goto B1600 end;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(1598); goto B1598 end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := LongInt(Int64(v3) + (12));
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(1600); goto B1600 end;
  B1598:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1600:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1605;
    D.Enter(14,D.Frame^);
    Exit;
  B1605:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1607); goto B1607 end;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (24));
    v4 := D.Check(Int64(v3)+25);
    v5 := KronosDivide(v4,50,kdDiv);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := LongInt(Int64(v3) + (12));
    v5 := KronosDivide(v4,24,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1632;
    D.Enter(13,D.Frame^);
    Exit;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (125));
    v4 := D.Check(Int64(v3)+24);
    v5 := KronosDivide(v4,48,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Check(Int64(v6)+125);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1648;
    D.Enter(13,D.Frame^);
    Exit;
  B1648:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1655;
    D.Invoke(D.Target(1),3);
    Exit;
  B1655:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+125);
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1763); goto B1763 end else begin D.Step(1665); goto B1665 end;
  B1665:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+200);
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1763); goto B1763 end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1683); goto B1683 end else begin D.Step(1679); goto B1679 end;
  B1679:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1704); goto B1704 end;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 141);
    if v2=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1689); goto B1689 end;
  B1689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (125));
    v4 := D.Check(Int64(v3)+24);
    v5 := KronosDivide(v4,48,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(1704); goto B1704 end;
  B1702:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1704:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+125);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1711;
    D.Enter(14,D.Frame^);
    Exit;
  B1711:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1724); goto B1724 end else begin D.Step(1713); goto B1713 end;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (48));
    v4 := D.Check(Int64(v3)+62);
    v5 := KronosDivide(v4,125,kdDiv);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(1724); goto B1724 end;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := LongInt(Int64(v3) + (12));
    v5 := KronosDivide(v4,24,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1738;
    D.Enter(13,D.Frame^);
    Exit;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (125));
    v4 := D.Check(Int64(v3)+24);
    v5 := KronosDivide(v4,48,kdDiv);
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Check(Int64(v6)+125);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1754;
    D.Enter(13,D.Frame^);
    Exit;
  B1754:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1761;
    D.Invoke(D.Target(1),3);
    Exit;
  B1761:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1763:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1765, B1782;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1765: goto B1765;
      1782: goto B1782;
    else D.Trap('invalid continuation') end;
  B1765:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 1782;
    D.Enter(12,D.Frame^);
    Exit;
  B1782:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1785, B1794, B1843;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      1785: goto B1785;
      1794: goto B1794;
      1843: goto B1843;
    else D.Trap('invalid continuation') end;
  B1785:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1794;
    D.Invoke(D.Target(3),1);
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v16)+4)] := 220;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v18)+5)] := 15;
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    D.Words[D.Check(Int64(v20)+6)] := 1;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v22)+7)] := v23;
    v24 := D.Reserve(2);
    v25 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v24)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v24)+1)] := v26;
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v27);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v28);
    PC := 1843;
    D.Enter(12,D.Frame^);
    Exit;
  B1843:
    D.Release(2);
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1847, B1852, B1857, B1863, B1872, B1878, B1887, B1894, B1897, B1904, B1905, B1912, B1913, B1920, B1921, B1925, B1930;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1847: goto B1847;
      1852: goto B1852;
      1857: goto B1857;
      1863: goto B1863;
      1872: goto B1872;
      1878: goto B1878;
      1887: goto B1887;
      1894: goto B1894;
      1897: goto B1897;
      1904: goto B1904;
      1905: goto B1905;
      1912: goto B1912;
      1913: goto B1913;
      1920: goto B1920;
      1921: goto B1921;
      1925: goto B1925;
      1930: goto B1930;
    else D.Trap('invalid continuation') end;
  B1847:
    D.SaveValues();
    v1 := D.Pool()+12;
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1930); goto B1930 end else begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1872); goto B1872 end;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1878); goto B1878 end;
  B1878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1921); goto B1921 end else begin D.Step(1894); goto B1894 end;
  B1894:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1904;
    D.Enter(10,D.Frame^);
    Exit;
  B1904:
    D.ReturnFrame();
    Exit;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1912;
    D.Enter(15,D.Frame^);
    Exit;
  B1912:
    D.ReturnFrame();
    Exit;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1920;
    D.Enter(9,D.Frame^);
    Exit;
  B1920:
    D.ReturnFrame();
    Exit;
  B1921:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1852); goto B1852 end;
  B1930:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1932, B1937, B1943, B1957, B1959;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1932: goto B1932;
      1937: goto B1937;
      1943: goto B1943;
      1957: goto B1957;
      1959: goto B1959;
    else D.Trap('invalid continuation') end;
  B1932:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(1937); goto B1937 end;
  B1937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1943); goto B1943 end;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    D.ResultWord(10);
    PC := 1957;
    D.Invoke(D.Target(3),2);
    Exit;
  B1957:
    begin D.Step(1937); goto B1937 end;
  B1959:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1960;
  begin
    case PC of
      1960: goto B1960;
    else D.Trap('invalid continuation') end;
  B1960:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..64: Routine1;
    66..85: Routine2;
    86..245: Routine8;
    246..273: Routine9;
    275..324: Routine3;
    325..565: Routine11;
    566..790: Routine10;
    792..866: Routine4;
    868..1095: Routine13;
    1096..1365: Routine14;
    1393..1763: Routine12;
    1765..1782: Routine15;
    1785..1843: Routine5;
    1847..1930: Routine6;
    1932..1959: Routine7;
    1960..1960: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot80_visCode;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cool/visCode.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init80(var Image: TCodeModule);
procedure Run80(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init80(var Image: TCodeModule);
  const DataBytes: array[0..1799] of Byte = (
    118,105,115,67,111,100,101,0,16,1,17,2,18,4,20,1,21,1,22,1,32,1,33,1,35,1,48,1,49,1,51,1,
    23,2,34,2,50,2,24,2,25,2,26,1,27,1,28,2,29,2,30,1,31,1,159,1,182,1,183,1,184,3,185,3,
    186,2,190,1,191,1,235,2,194,2,196,1,201,1,227,1,204,2,205,1,207,1,241,1,242,1,243,1,76,73,48,32,
    32,32,76,73,49,32,32,32,76,73,50,32,32,32,76,73,51,32,32,32,76,73,52,32,32,32,76,73,53,32,32,32,
    76,73,54,32,32,32,76,73,55,32,32,32,0,0,0,0,76,73,56,32,32,32,76,73,57,32,32,32,76,73,48,65,
    32,32,76,73,48,66,32,32,76,73,48,67,32,32,76,73,48,68,32,32,76,73,48,69,32,32,76,73,48,70,32,32,
    0,0,0,0,76,73,66,32,32,32,76,73,68,32,32,32,76,73,87,32,32,32,76,73,78,32,32,32,76,76,65,32,
    32,32,76,71,65,32,32,32,76,83,65,32,32,32,76,69,65,32,32,32,0,0,0,0,74,70,76,67,32,32,74,70,
    76,32,32,32,74,70,83,67,32,32,74,70,83,32,32,32,74,66,76,67,32,32,74,66,76,32,32,32,74,66,83,67,
    32,32,74,66,83,32,32,32,0,0,0,0,76,76,87,32,32,32,76,71,87,32,32,32,76,69,87,32,32,32,76,83,
    87,32,32,32,76,76,87,52,32,32,76,76,87,53,32,32,76,76,87,54,32,32,76,76,87,55,32,32,0,0,0,0,
    76,76,87,56,32,32,76,76,87,57,32,32,76,76,87,48,65,32,76,76,87,48,66,32,76,76,87,48,67,32,76,76,
    87,48,68,32,76,76,87,48,69,32,76,76,87,48,70,32,0,0,0,0,83,76,87,32,32,32,83,71,87,32,32,32,
    83,69,87,32,32,32,83,83,87,32,32,32,83,76,87,52,32,32,83,76,87,53,32,32,83,76,87,54,32,32,83,76,
    87,55,32,32,0,0,0,0,83,76,87,56,32,32,83,76,87,57,32,32,83,76,87,48,65,32,83,76,87,48,66,32,
    83,76,87,48,67,32,83,76,87,48,68,32,83,76,87,48,69,32,83,76,87,48,70,32,0,0,0,0,76,88,66,32,
    32,32,76,88,87,32,32,32,76,71,87,50,32,32,76,71,87,51,32,32,76,71,87,52,32,32,76,71,87,53,32,32,
    76,71,87,54,32,32,76,71,87,55,32,32,0,0,0,0,76,71,87,56,32,32,76,71,87,57,32,32,76,71,87,48,
    65,32,76,71,87,48,66,32,76,71,87,48,67,32,76,71,87,48,68,32,76,71,87,48,69,32,76,71,87,48,70,32,
    0,0,0,0,83,88,66,32,32,32,83,88,87,32,32,32,83,71,87,50,32,32,83,71,87,51,32,32,83,71,87,52,
    32,32,83,71,87,53,32,32,83,71,87,54,32,32,83,71,87,55,32,32,0,0,0,0,83,71,87,56,32,32,83,71,
    87,57,32,32,83,71,87,48,65,32,83,71,87,48,66,32,83,71,87,48,67,32,83,71,87,48,68,32,83,71,87,48,
    69,32,83,71,87,48,70,32,0,0,0,0,76,83,87,48,32,32,76,83,87,49,32,32,76,83,87,50,32,32,76,83,
    87,51,32,32,76,83,87,52,32,32,76,83,87,53,32,32,76,83,87,54,32,32,76,83,87,55,32,32,0,0,0,0,
    76,83,87,56,32,32,76,83,87,57,32,32,76,83,87,48,65,32,76,83,87,48,66,32,76,83,87,48,67,32,76,83,
    87,48,68,32,76,83,87,48,69,32,76,83,87,48,70,32,0,0,0,0,83,83,87,48,32,32,83,83,87,49,32,32,
    83,83,87,50,32,32,83,83,87,51,32,32,83,83,87,52,32,32,83,83,87,53,32,32,83,83,87,54,32,32,83,83,
    87,55,32,32,0,0,0,0,83,83,87,56,32,32,83,83,87,57,32,32,83,83,87,48,65,32,83,83,87,48,66,32,
    83,83,87,48,67,32,83,83,87,48,68,32,83,83,87,48,69,32,83,83,87,48,70,32,0,0,0,0,82,69,83,69,
    84,32,81,85,73,84,32,32,71,69,84,77,32,32,83,69,84,77,32,32,84,82,65,80,32,32,84,82,65,32,32,32,
    84,82,32,32,32,32,73,68,76,69,32,32,0,0,0,0,65,68,68,32,32,32,83,85,66,32,32,32,77,85,76,32,
    32,32,68,73,86,32,32,32,83,72,76,32,32,32,83,72,82,32,32,32,82,79,76,32,32,32,82,79,82,32,32,32,
    0,0,0,0,73,78,80,32,32,32,79,85,84,32,32,32,42,57,50,42,32,32,84,82,66,32,32,32,42,57,52,42,
    32,32,42,57,53,42,32,32,42,57,54,42,32,32,42,57,55,42,32,32,0,0,0,0,70,65,68,68,32,32,70,83,
    85,66,32,32,70,77,85,76,32,32,70,68,73,86,32,32,70,67,77,80,32,32,70,65,66,83,32,32,70,78,69,71,
    32,32,70,70,67,84,32,32,0,0,0,0,76,83,83,32,32,32,76,69,81,32,32,32,71,84,82,32,32,32,71,69,
    81,32,32,32,69,81,85,32,32,32,78,69,81,32,32,32,65,66,83,32,32,32,78,69,71,32,32,32,0,0,0,0,
    79,82,32,32,32,32,65,78,68,32,32,32,88,79,82,32,32,32,66,73,67,32,32,32,73,78,32,32,32,32,66,73,
    84,32,32,32,78,79,84,32,32,32,77,79,68,32,32,32,0,0,0,0,68,69,67,83,32,32,68,82,79,80,32,32,
    76,79,68,70,86,32,83,84,79,82,69,32,83,84,79,70,86,32,67,79,80,84,32,32,67,80,67,79,80,32,80,67,
    79,80,32,32,0,0,0,0,70,79,82,49,32,32,70,79,82,50,32,32,69,78,84,67,32,32,88,73,84,32,32,32,
    65,68,68,80,67,32,74,85,77,80,32,32,79,82,74,80,32,32,65,78,68,74,80,32,0,0,0,0,77,79,86,69,
    32,32,67,72,75,78,73,76,76,83,84,65,32,32,67,79,77,80,32,32,71,66,32,32,32,32,71,66,49,32,32,32,
    67,72,75,32,32,32,67,72,75,90,32,32,0,0,0,0,65,76,76,79,67,32,69,78,84,82,32,32,82,84,78,32,
    32,32,78,79,80,32,32,32,67,88,32,32,32,32,67,73,32,32,32,32,67,70,32,32,32,32,67,76,32,32,32,32,
    0,0,0,0,67,76,48,32,32,32,67,76,49,32,32,32,67,76,50,32,32,32,67,76,51,32,32,32,67,76,52,32,
    32,32,67,76,53,32,32,32,67,76,54,32,32,32,67,76,55,32,32,32,0,0,0,0,67,76,56,32,32,32,67,76,
    57,32,32,32,67,76,48,65,32,32,67,76,48,66,32,32,67,76,48,67,32,32,67,76,48,68,32,32,67,76,48,69,
    32,32,67,76,48,70,32,32,0,0,0,0,73,78,67,76,32,32,69,88,67,76,32,32,73,78,76,32,32,32,81,85,
    79,84,32,32,73,78,67,49,32,32,68,69,67,49,32,32,73,78,67,32,32,32,68,69,67,32,32,32,0,0,0,0,
    83,84,79,84,32,32,76,79,68,84,32,32,76,88,65,32,32,32,76,80,67,32,32,32,66,66,85,32,32,32,66,66,
    80,32,32,32,66,66,76,84,32,32,80,68,88,32,32,32,0,0,0,0,83,87,65,80,32,32,76,80,65,32,32,32,
    76,80,87,32,32,32,83,80,87,32,32,32,83,83,87,85,32,32,82,67,72,75,32,32,82,67,72,75,90,32,67,77,
    32,32,32,32,0,0,0,0,42,70,56,42,32,32,66,77,71,32,32,32,65,67,84,73,86,32,85,83,82,32,32,32,
    83,89,83,32,32,32,78,73,73,32,32,32,68,79,84,32,32,32,73,78,86,76,68,32,0,0,0,0,241,2,0,0,
    138,0,0,0,133,1,0,0,197,2,0,0,28,0,0,0,198,1,0,0,162,1,0,0,5,0,0,0,128,1,0,0,
    4,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'visCode'; Path := Name+'.pas';
    Pool := 439; Procs := 7; Code := Procs;
    Multi := 2; Extra := 448;
    Globals := 12; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 34;
    Imports[2].Target := 56;
    Imports[3].Target := 55;
    Imports[4].Target := 54;
  end end;

procedure Run80(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B28, B49, B63, B69, B70, B85, B90, B92, B100, B105, B120, B123, B137;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      28: goto B28;
      49: goto B49;
      63: goto B63;
      69: goto B69;
      70: goto B70;
      85: goto B85;
      90: goto B90;
      92: goto B92;
      100: goto B100;
      105: goto B105;
      120: goto B120;
      123: goto B123;
      137: goto B137;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 1+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+4)] := v6;
    D.CopyWords(v6,v4,v5);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(63); goto B63 end else begin D.Step(49); goto B49 end;
  B49:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    D.Words[D.Check(Int64(v4)+(v2))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(49); goto B49 end else begin D.Step(63); goto B63 end;
  B63:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(70); goto B70 end else begin D.Step(69); goto B69 end;
  B69:
    D.ReturnFrame();
    Exit;
  B70:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v10)],1);
    begin D.Step(85); goto B85 end;
  B85:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(137); goto B137 end else begin D.Step(90); goto B90 end;
  B90:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(92); goto B92 end;
  B92:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(105); goto B105 end else begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(92); goto B92 end;
  B105:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v3) + (2));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v6 >= v7);
    if v8=0 then begin D.Step(123); goto B123 end else begin D.Step(120); goto B120 end;
  B120:
    D.Trap('TRAP 72');
    Exit;
  B123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+(v2))] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v8)],1);
    begin D.Step(85); goto B85 end;
  B137:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B138, B158, B162, B168, B174, B178, B279, B357, B365, B371, B375, B386;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69: LongInt;
  begin
    case PC of
      138: goto B138;
      158: goto B158;
      162: goto B162;
      168: goto B168;
      174: goto B174;
      178: goto B178;
      279: goto B279;
      357: goto B357;
      365: goto B365;
      371: goto B371;
      375: goto B375;
      386: goto B386;
    else D.Trap('invalid continuation') end;
  B138:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := v5 and (255);
    v7 := Ord(v6 <> 2);
    if v7=0 then begin D.Step(162); goto B162 end else begin D.Step(158); goto B158 end;
  B158:
    D.Words[D.Global(3)] := 140;
    D.ReturnFrame();
    Exit;
  B162:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 168;
    D.Invoke(D.Target(5),4);
    Exit;
  B168:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(178); goto B178 end else begin D.Step(174); goto B174 end;
  B174:
    D.Words[D.Global(3)] := 128;
    D.ReturnFrame();
    Exit;
  B178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (255);
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.Words[D.Check(Int64(v11)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+8)];
    v20 := LongInt(Int64(v17) - (v19));
    D.Words[D.Check(Int64(v15)+5)] := v20;
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(Int64(v23)+13)];
    D.Words[D.Check(Int64(v22)+8)] := v24;
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := D.Words[D.Check(Int64(v27)+5)];
    D.Words[D.Check(Int64(v26)+7)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := D.Words[D.Check(D.Frame^+7)];
    v32 := D.Words[D.Check(Int64(v31)+6)];
    D.Words[D.Check(Int64(v30)+6)] := v32;
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.Words[D.Check(Int64(v33)+0)];
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := LongInt(Int64(v35) + (12));
    D.Words[D.Check(Int64(v34)+1)] := v36;
    v37 := D.Words[D.Check(D.Frame^+6)];
    v38 := D.Words[D.Check(Int64(v37)+0)];
    D.Words[D.Check(Int64(v38)+2)] := 3;
    v39 := D.Words[D.Check(D.Frame^+5)];
    v40 := D.Check(Int64(v39)+16);
    D.Words[D.Check(D.Frame^+8)] := v40;
    v41 := D.Words[D.Check(D.Frame^+6)];
    v42 := D.Words[D.Check(Int64(v41)+0)];
    v43 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v42)+13)] := v43;
    v44 := D.Words[D.Check(D.Frame^+6)];
    v45 := D.Words[D.Check(Int64(v44)+0)];
    v46 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v45)+11)] := v46;
    v47 := D.Words[D.Check(D.Frame^+6)];
    v48 := D.Words[D.Check(Int64(v47)+0)];
    v49 := D.Words[D.Check(D.Frame^+7)];
    v50 := D.Words[D.Check(Int64(v49)+3)];
    v51 := LongInt(Int64(v50) - (1));
    D.Words[D.Check(Int64(v48)+14)] := v51;
    v52 := D.Words[D.Check(D.Frame^+6)];
    v53 := D.Words[D.Check(Int64(v52)+0)];
    v54 := D.Words[D.Check(D.Frame^+7)];
    v55 := D.Words[D.Check(Int64(v54)+3)];
    v56 := LongInt(Cardinal(v55) shl (2 and 31));
    v57 := LongInt(Int64(v56) - (1));
    D.Words[D.Check(Int64(v53)+12)] := v57;
    v58 := D.Words[D.Check(D.Frame^+6)];
    v59 := D.Words[D.Check(Int64(v58)+0)];
    v60 := LongInt(Int64(v59) + (9));
    v61 := D.Words[D.Check(D.Frame^+6)];
    v62 := D.Words[D.Check(Int64(v61)+0)];
    v63 := LongInt(Int64(v62) + (11));
    D.ForwardWords(v60,v63,2);
    v64 := D.Words[D.Check(D.Frame^+6)];
    v65 := D.Words[D.Check(Int64(v64)+0)];
    D.ResultWord(v65);
    D.SaveValues();
    v66 := D.Words[D.Check(D.Frame^+6)];
    v67 := D.Words[D.Check(Int64(v66)+0)];
    v68 := D.Words[D.Check(Int64(v67)+9)];
    v69 := D.Words[D.Check(Int64(v67)+10)];
    D.ResultWord(v68);
    D.ResultWord(v69);
    PC := 279;
    D.Invoke(D.Target(4),1);
    Exit;
  B279:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+10)] := v3;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+15)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := LongInt(Int64(v15) - (1));
    D.Words[D.Check(Int64(v13)+16)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v18)+17)] := v19;
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+4)];
    v24 := LongInt(Cardinal(v23) shl (2 and 31));
    v25 := LongInt(Int64(v24) - (1));
    D.Words[D.Check(Int64(v21)+18)] := v25;
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := D.Words[D.Check(Int64(v27)+4)];
    v29 := LongInt(Int64(v26) + (v28));
    D.Words[D.Check(D.Frame^+8)] := v29;
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := D.Words[D.Check(Int64(v30)+0)];
    v32 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v31)+19)] := v32;
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.Words[D.Check(Int64(v33)+0)];
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := D.Words[D.Check(Int64(v35)+10)];
    v37 := LongInt(Int64(v36) - (1));
    D.Words[D.Check(Int64(v34)+20)] := v37;
    v38 := D.Words[D.Check(D.Frame^+8)];
    v39 := D.Words[D.Check(D.Frame^+7)];
    v40 := D.Words[D.Check(Int64(v39)+10)];
    v41 := LongInt(Int64(v40) + (v40));
    v42 := LongInt(Int64(v38) + (v41));
    D.Words[D.Check(D.Frame^+8)] := v42;
    v43 := D.Words[D.Check(D.Frame^+6)];
    v44 := D.Words[D.Check(Int64(v43)+0)];
    v45 := D.Check(Int64(v44)+21);
    v46 := LongInt(Int64(v45) + (1));
    v47 := -(1);
    D.Words[D.Check(Int64(v46)+0)] := v47;
    v48 := D.Words[D.Check(D.Frame^+7)];
    v49 := D.Words[D.Check(Int64(v48)+8)];
    D.ResultWord(v45);
    D.ResultWord(v46);
    D.ResultWord(v49);
    D.ResultWord(4);
    PC := 357;
    D.Invoke(D.Target(5),6);
    Exit;
  B357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(375); goto B375 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 371;
    D.Invoke(D.Target(5),5);
    Exit;
  B371:
    D.Words[D.Global(3)] := 128;
    D.ReturnFrame();
    Exit;
  B375:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Check(Int64(v7)+21);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 386;
    D.Enter(4,D.Frame^);
    Exit;
  B386:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B389, B396, B399, B411, B417;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      389: goto B389;
      396: goto B396;
      399: goto B399;
      411: goto B411;
      417: goto B417;
    else D.Trap('invalid continuation') end;
  B389:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(399); goto B399 end else begin D.Step(396); goto B396 end;
  B396:
    D.Trap('TRAP 72');
    Exit;
  B399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+21);
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 411;
    D.Invoke(D.Target(5),6);
    Exit;
  B411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 417;
    D.Invoke(D.Target(5),5);
    Exit;
  B417:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B418, B424, B431, B453;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      418: goto B418;
      424: goto B424;
      431: goto B431;
      453: goto B453;
    else D.Trap('invalid continuation') end;
  B418:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(453); goto B453 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if (v3<0) or (v3>1535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (4));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(424); goto B424 end;
  B453:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B454, B461, B477, B482, B514, B522, B528, B534, B540, B546, B552, B558, B564, B570, B576, B582, B588, B594, B600, B606, B612, B618, B624, B630, B636, B642, B648, B654, B660, B666, B672, B678, B684, B690, B696, B702, B708;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      454: goto B454;
      461: goto B461;
      477: goto B477;
      482: goto B482;
      514: goto B514;
      522: goto B522;
      528: goto B528;
      534: goto B534;
      540: goto B540;
      546: goto B546;
      552: goto B552;
      558: goto B558;
      564: goto B564;
      570: goto B570;
      576: goto B576;
      582: goto B582;
      588: goto B588;
      594: goto B594;
      600: goto B600;
      606: goto B606;
      612: goto B612;
      618: goto B618;
      624: goto B624;
      630: goto B630;
      636: goto B636;
      642: goto B642;
      648: goto B648;
      654: goto B654;
      660: goto B660;
      666: goto B666;
      672: goto B672;
      678: goto B678;
      684: goto B684;
      690: goto B690;
      696: goto B696;
      702: goto B702;
      708: goto B708;
    else D.Trap('invalid continuation') end;
  B454:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 255;
    begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(461); goto B461 end else begin D.Step(477); goto B477 end;
  B477:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 83;
    begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>83) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Pool()+2;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>83) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (2));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(482); goto B482 end else begin D.Step(514); goto B514 end;
  B514:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 522;
    D.Enter(6,D.Frame^);
    Exit;
  B522:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 528;
    D.Enter(6,D.Frame^);
    Exit;
  B528:
    v1 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 534;
    D.Enter(6,D.Frame^);
    Exit;
  B534:
    v1 := D.Pool()+62;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 540;
    D.Enter(6,D.Frame^);
    Exit;
  B540:
    v1 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 546;
    D.Enter(6,D.Frame^);
    Exit;
  B546:
    v1 := D.Pool()+88;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 552;
    D.Enter(6,D.Frame^);
    Exit;
  B552:
    v1 := D.Pool()+101;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 558;
    D.Enter(6,D.Frame^);
    Exit;
  B558:
    v1 := D.Pool()+114;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 564;
    D.Enter(6,D.Frame^);
    Exit;
  B564:
    v1 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 570;
    D.Enter(6,D.Frame^);
    Exit;
  B570:
    v1 := D.Pool()+140;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 576;
    D.Enter(6,D.Frame^);
    Exit;
  B576:
    v1 := D.Pool()+153;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 582;
    D.Enter(6,D.Frame^);
    Exit;
  B582:
    v1 := D.Pool()+166;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 588;
    D.Enter(6,D.Frame^);
    Exit;
  B588:
    v1 := D.Pool()+179;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 594;
    D.Enter(6,D.Frame^);
    Exit;
  B594:
    v1 := D.Pool()+192;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 600;
    D.Enter(6,D.Frame^);
    Exit;
  B600:
    v1 := D.Pool()+205;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 606;
    D.Enter(6,D.Frame^);
    Exit;
  B606:
    v1 := D.Pool()+218;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 612;
    D.Enter(6,D.Frame^);
    Exit;
  B612:
    v1 := D.Pool()+231;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 618;
    D.Enter(6,D.Frame^);
    Exit;
  B618:
    v1 := D.Pool()+244;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 624;
    D.Enter(6,D.Frame^);
    Exit;
  B624:
    v1 := D.Pool()+257;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 630;
    D.Enter(6,D.Frame^);
    Exit;
  B630:
    v1 := D.Pool()+270;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 636;
    D.Enter(6,D.Frame^);
    Exit;
  B636:
    v1 := D.Pool()+283;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 642;
    D.Enter(6,D.Frame^);
    Exit;
  B642:
    v1 := D.Pool()+296;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 648;
    D.Enter(6,D.Frame^);
    Exit;
  B648:
    v1 := D.Pool()+309;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 654;
    D.Enter(6,D.Frame^);
    Exit;
  B654:
    v1 := D.Pool()+322;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 660;
    D.Enter(6,D.Frame^);
    Exit;
  B660:
    v1 := D.Pool()+335;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 666;
    D.Enter(6,D.Frame^);
    Exit;
  B666:
    v1 := D.Pool()+348;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 672;
    D.Enter(6,D.Frame^);
    Exit;
  B672:
    v1 := D.Pool()+361;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 678;
    D.Enter(6,D.Frame^);
    Exit;
  B678:
    v1 := D.Pool()+374;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 684;
    D.Enter(6,D.Frame^);
    Exit;
  B684:
    v1 := D.Pool()+387;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 690;
    D.Enter(6,D.Frame^);
    Exit;
  B690:
    v1 := D.Pool()+400;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 696;
    D.Enter(6,D.Frame^);
    Exit;
  B696:
    v1 := D.Pool()+413;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 702;
    D.Enter(6,D.Frame^);
    Exit;
  B702:
    v1 := D.Pool()+426;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 708;
    D.Enter(6,D.Frame^);
    Exit;
  B708:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B709, B722, B746;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      709: goto B709;
      722: goto B722;
      746: goto B746;
    else D.Trap('invalid continuation') end;
  B709:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) * (6));
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 5;
    begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>1535) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(722); goto B722 end else begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (6<0) or (6>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,6)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B753, B754;
  begin
    case PC of
      753: goto B753;
      754: goto B754;
    else D.Trap('invalid continuation') end;
  B753:
    PC := 754;
    D.Enter(5,D.Frame^);
    Exit;
  B754:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..137: Routine4;
    138..386: Routine1;
    389..417: Routine2;
    418..453: Routine6;
    454..708: Routine5;
    709..746: Routine3;
    753..754: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

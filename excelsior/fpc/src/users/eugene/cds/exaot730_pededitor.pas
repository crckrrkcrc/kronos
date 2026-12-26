unit ExAot730_pedEditor;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedEditor.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init730(var Image: TCodeModule);
procedure Run730(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init730(var Image: TCodeModule);
  const DataBytes: array[0..2719] of Byte = (
    112,101,100,69,100,105,116,111,114,0,0,0,46,46,46,46,46,46,32,87,111,114,107,105,110,103,32,46,46,46,46,46,
    46,0,0,0,46,46,46,46,46,46,32,87,111,114,107,105,110,103,32,46,46,46,46,46,46,0,0,0,67,97,110,39,
    116,32,102,105,110,100,32,97,110,121,32,99,111,110,100,117,99,116,111,114,32,97,116,32,116,104,105,115,32,112,111,105,
    110,116,46,0,37,115,44,32,115,105,122,101,32,37,100,109,107,109,40,37,100,41,0,0,44,32,102,105,120,101,100,0,
    44,32,118,97,114,105,97,98,108,101,0,0,44,32,100,114,105,108,108,105,110,103,32,116,111,111,108,32,35,37,100,0,
    32,32,40,37,100,44,37,100,41,45,40,37,100,44,37,100,41,0,0,0,83,105,103,110,97,108,32,110,97,109,101,58,
    32,0,0,0,83,104,111,116,32,99,117,114,99,117,116,46,0,0,0,0,37,115,34,37,100,0,0,0,65,98,115,101,
    110,116,32,115,105,103,110,97,108,32,110,97,109,101,46,0,73,108,108,101,103,97,108,32,116,111,111,108,46,0,0,0,
    83,104,111,114,116,32,99,117,114,99,117,116,46,0,0,0,73,108,108,101,103,97,108,32,116,111,111,108,46,0,0,0,
    83,104,111,114,116,32,99,117,114,99,117,116,46,0,0,0,65,98,115,101,110,116,32,115,105,103,110,97,108,32,110,97,
    109,101,46,0,65,98,115,101,110,116,32,115,105,103,110,97,108,32,110,97,109,101,46,0,37,115,32,45,32,100,101,108,
    101,116,101,32,97,108,108,32,115,101,103,109,101,110,116,115,63,0,0,0,37,115,0,0,32,91,32,37,100,32,93,32,
    0,0,0,0,37,100,0,0,92,114,73,110,118,97,108,105,100,32,110,117,109,98,101,114,46,0,0,0,67,104,105,112,
    32,110,97,109,101,32,38,32,112,105,110,32,110,111,58,32,0,0,0,0,92,110,0,0,73,110,118,97,108,105,100,32,
    112,105,110,32,110,111,58,32,37,115,59,32,112,114,101,115,32,97,110,121,32,107,101,121,46,46,46,0,67,104,105,112,
    32,37,115,32,110,111,116,32,102,111,117,110,100,59,32,112,114,101,115,32,97,110,121,32,107,101,121,46,46,46,0,0,
    211,212,210,197,204,203,201,32,201,32,195,201,198,210,217,32,49,46,46,52,44,54,46,46,57,32,45,32,196,215,201,214,
    197,206,201,197,32,203,213,210,211,207,210,193,92,110,0,0,103,111,108,100,32,43,32,211,212,210,197,204,203,193,32,32,
    32,32,32,32,32,32,32,32,32,32,45,32,196,215,201,214,197,206,201,197,32,207,203,206,193,92,110,0,32,43,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,213,215,197,204,201,222,197,206,
    201,197,32,219,193,199,193,32,203,213,210,211,207,210,193,92,110,0,0,0,32,45,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,213,205,197,206,216,219,197,206,201,197,32,219,193,199,193,32,
    203,213,210,211,207,210,193,92,110,0,0,0,32,42,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,45,32,213,211,212,193,206,207,215,203,193,32,203,213,210,211,207,210,193,32,215,32,194,204,201,214,
    193,202,219,201,202,32,213,218,197,204,32,211,197,212,203,201,92,110,0,0,112,97,103,101,32,100,111,119,110,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,197,210,197,200,207,196,32,206,193,32,211,204,207,202,32,
    48,92,110,0,112,97,103,101,32,117,112,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,
    208,197,210,197,200,207,196,32,206,193,32,211,204,207,202,32,49,92,110,0,105,110,115,101,114,116,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,206,193,222,193,204,207,32,212,210,193,211,211,217,92,110,0,
    100,101,108,101,116,101,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,206,193,222,193,
    204,207,32,213,196,193,204,197,206,201,209,32,212,210,193,211,211,217,92,110,0,0,0,0,67,82,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,212,207,222,203,193,32,208,207,215,207,210,207,
    212,193,92,110,0,0,0,0,105,110,115,32,108,105,110,101,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,45,32,208,197,210,197,200,207,196,206,207,197,32,207,212,215,197,210,211,212,201,197,92,110,0,0,76,70,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,203,207,206,197,195,32,212,210,
    193,211,211,217,92,110,0,0,32,102,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,45,32,208,207,201,211,203,32,211,201,199,206,193,204,193,32,208,207,32,203,213,210,211,207,210,213,92,110,0,0,
    32,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,207,201,211,
    203,32,211,201,199,206,193,204,193,32,208,207,32,201,205,197,206,201,92,110,0,0,0,0,32,113,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,197,210,197,201,205,197,206,207,215,193,206,
    201,197,32,211,197,199,205,197,206,212,193,92,110,0,0,0,32,119,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,45,32,215,217,215,207,196,32,201,206,198,207,210,205,193,195,201,201,32,207,32,211,
    197,199,205,197,206,212,197,92,110,0,0,0,32,114,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,45,32,208,197,210,197,205,197,221,197,206,201,197,32,203,213,210,211,207,210,193,32,206,193,32,218,
    193,196,193,206,206,217,202,32,208,201,206,92,110,0,0,0,42,42,42,42,32,196,204,209,32,208,210,207,196,207,204,214,
    197,206,201,209,32,206,193,214,205,201,212,197,32,204,192,194,213,192,32,203,204,193,215,201,219,213,32,42,42,42,42,42,
    0,0,0,0,32,105,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,215,211,212,193,215,204,197,206,201,197,32,
    205,193,203,210,207,211,193,92,110,0,0,0,32,111,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,215,211,212,
    193,215,204,197,206,201,197,32,205,193,203,210,207,211,193,32,211,32,208,197,210,197,201,205,197,206,207,215,193,206,201,197,
    205,92,110,0,32,100,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,206,193,222,193,204,207,32,207,208,210,197,
    196,197,204,197,206,201,209,32,205,193,203,210,207,211,193,92,110,0,0,0,32,115,32,32,32,32,32,32,32,32,32,32,
    32,32,32,45,32,203,207,206,197,195,32,207,208,210,197,196,197,204,197,206,201,209,32,205,193,203,210,207,211,193,92,110,
    0,0,0,0,32,91,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,206,193,222,193,204,207,32,213,196,193,204,
    209,197,205,207,202,32,207,194,204,193,211,212,201,92,110,0,32,93,32,32,32,32,32,32,32,32,32,32,32,32,32,45,
    32,203,207,206,197,195,32,213,196,193,204,209,197,205,207,202,32,207,194,204,193,211,212,201,92,110,0,0,32,112,32,32,
    32,32,32,32,32,32,32,32,32,32,32,45,32,211,207,218,196,193,206,201,197,32,208,204,207,221,193,196,207,203,32,208,
    207,196,32,208,201,206,217,92,110,0,0,0,32,116,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,211,205,197,
    206,193,32,201,211,212,210,213,205,197,206,212,193,92,110,0,32,107,32,32,32,32,32,32,32,32,32,32,32,32,32,45,
    32,213,196,193,204,197,206,201,197,32,215,211,197,202,32,205,197,212,193,204,201,218,193,195,201,201,32,212,197,203,46,32,
    211,201,199,206,193,204,193,92,110,0,0,0,32,101,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,215,217,200,
    207,196,32,215,32,203,207,205,193,206,196,206,217,202,32,210,197,214,201,205,92,110,0,0,32,117,32,32,32,32,32,32,
    32,32,32,32,32,32,32,45,32,215,203,204,192,222,197,206,201,197,47,215,217,203,204,192,222,197,206,201,197,32,102,105,
    120,101,100,92,110,0,0,0,32,103,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,207,201,211,203,32,206,
    197,208,207,196,203,204,192,222,197,206,206,217,200,32,208,201,206,207,215,92,110,0,0,0,68,101,108,101,116,101,32,97,
    108,108,32,99,111,110,100,117,99,116,111,114,115,32,105,110,32,98,111,120,63,0,0,0,0,0,0,0,83,105,103,110,
    97,108,32,110,97,109,101,58,32,0,0,0,73,108,108,101,103,97,108,32,116,111,111,108,46,0,0,0,84,111,111,108,
    32,102,111,114,32,116,114,101,99,107,115,0,84,111,111,108,32,102,111,114,32,112,105,110,115,0,0,0,102,8,0,0,
    87,8,0,0,117,8,0,0,173,8,0,0,26,8,0,0,26,8,0,0,165,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,26,8,0,0,26,8,0,0,29,9,0,0,26,8,0,0,54,9,0,0,26,8,0,0,26,8,0,0,
    26,8,0,0,237,9,0,0,26,8,0,0,181,8,0,0,233,8,0,0,220,9,0,0,190,8,0,0,254,9,0,0,
    39,10,0,0,209,8,0,0,26,8,0,0,216,9,0,0,26,8,0,0,26,8,0,0,110,9,0,0,221,8,0,0,
    149,9,0,0,199,8,0,0,205,8,0,0,1,9,0,0,183,9,0,0,227,9,0,0,26,8,0,0,202,8,0,0,
    78,111,32,109,111,100,101,108,32,102,111,114,32,101,100,105,116,46,92,110,0,0,0,0,158,10,0,0,68,10,0,0,
    80,0,0,0,95,0,0,0,135,0,0,0,157,0,0,0,186,0,0,0,174,1,0,0,115,2,0,0,26,3,0,0,
    59,3,0,0,234,3,0,0,243,3,0,0,144,4,0,0,177,4,0,0,8,5,0,0,213,5,0,0,234,5,0,0,
    167,6,0,0,0,8,0,0,8,0,0,0,4,0,0,0,7,0,0,0,20,0,0,0,3,0,0,0,50,0,0,0);

  begin with Image do begin
    Name := 'pedEditor'; Path := Name+'.pas';
    Pool := 654; Procs := 20; Code := Procs;
    Multi := 3; Extra := 74;
    Globals := 27; SetLength(Imports,16);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 570;
    Imports[1].Target := 859;
    Imports[2].Target := 846;
    Imports[3].Target := 848;
    Imports[4].Target := 847;
    Imports[5].Target := 852;
    Imports[6].Target := 565;
    Imports[7].Target := 564;
    Imports[8].Target := 559;
    Imports[9].Target := 568;
    Imports[10].Target := 566;
    Imports[11].Target := 569;
    Imports[12].Target := 729;
    Imports[13].Target := 567;
    Imports[14].Target := 55;
    Imports[15].Target := 556;
  end end;

procedure Run730(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B80, B94;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      80: goto B80;
      94: goto B94;
    else D.Trap('invalid continuation') end;
  B80:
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
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 94;
    D.Invoke(D.Target(4),5);
    Exit;
  B94:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B95, B100, B101, B110, B114, B126;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      95: goto B95;
      100: goto B100;
      101: goto B101;
      110: goto B110;
      114: goto B114;
      126: goto B126;
    else D.Trap('invalid continuation') end;
  B95:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(101); goto B101 end else begin D.Step(100); goto B100 end;
  B100:
    D.ReturnFrame();
    Exit;
  B101:
    v1 := D.Pool()+3;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 110;
    D.Invoke(D.Target(4),5);
    Exit;
  B110:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Store(v1);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    PC := 126;
    D.Invoke(D.Target(5),10);
    Exit;
  B126:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(8),13);
    D.Words[D.ExternalAddress(D.Target(3),6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B135, B140, B142, B143, B151, B152;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      135: goto B135;
      140: goto B140;
      142: goto B142;
      143: goto B143;
      151: goto B151;
      152: goto B152;
    else D.Trap('invalid continuation') end;
  B135:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 140;
    D.Invoke(D.Target(1),1);
    Exit;
  B140:
    v1 := D.Argument();
    if v1=0 then begin D.Step(143); goto B143 end else begin D.Step(142); goto B142 end;
  B142:
    D.ReturnFrame();
    Exit;
  B143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(7)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(152); goto B152 end else begin D.Step(151); goto B151 end;
  B151:
    D.ReturnFrame();
    Exit;
  B152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(3),6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B157, B162, B163, B172, B185;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      157: goto B157;
      162: goto B162;
      163: goto B163;
      172: goto B172;
      185: goto B185;
    else D.Trap('invalid continuation') end;
  B157:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(163); goto B163 end else begin D.Step(162); goto B162 end;
  B162:
    D.ReturnFrame();
    Exit;
  B163:
    v1 := D.Pool()+9;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 172;
    D.Invoke(D.Target(4),5);
    Exit;
  B172:
    D.Words[D.ExternalAddress(D.Target(3),6)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 185;
    D.Invoke(D.Target(1),9);
    Exit;
  B185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B186, B207, B216, B235, B239, B293, B300, B318, B322, B340, B342, B347, B375, B377, B420, B422, B429;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      186: goto B186;
      207: goto B207;
      216: goto B216;
      235: goto B235;
      239: goto B239;
      293: goto B293;
      300: goto B300;
      318: goto B318;
      322: goto B322;
      340: goto B340;
      342: goto B342;
      347: goto B347;
      375: goto B375;
      377: goto B377;
      420: goto B420;
      422: goto B422;
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B186:
    D.Reserve(2);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(3),3);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(3),4);
    v4 := D.ExternalWord(D.Target(3),2);
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(2147483520);
    PC := 207;
    D.Invoke(D.Target(5),10);
    Exit;
  B207:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(8),13);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(239); goto B239 end else begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 199;
    v3 := D.Pool()+15;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(39);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 235;
    D.Invoke(D.Target(14),1);
    Exit;
  B235:
    D.Release(2);
    begin D.Step(422); goto B422 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),13);
    v3 := LongInt(Int64(v2) + (11));
    D.ForwardWords(v1,v3,4);
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 199;
    v7 := D.Pool()+25;
    D.ResultWord(v7);
    D.ResultWord(18);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.ExternalWord(D.Target(8),6);
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v11) * (25000));
    v13 := KronosDivide(v12,960,kdDiv);
    D.Words[D.Check(Int64(v8)+1)] := v13;
    v14 := D.ExternalWord(D.Target(8),6);
    D.Words[D.Check(Int64(v8)+2)] := v14;
    D.RestoreValues(v8);
    D.ResultWord(2);
    PC := 293;
    D.Invoke(D.Target(14),1);
    Exit;
  B293:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=0 then begin D.Step(322); goto B322 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 199;
    v3 := D.Pool()+30;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 318;
    D.Invoke(D.Target(14),2);
    Exit;
  B318:
    D.Release(2);
    begin D.Step(342); goto B342 end;
  B322:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 199;
    v3 := D.Pool()+32;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 340;
    D.Invoke(D.Target(14),2);
    Exit;
  B340:
    D.Release(2);
    begin D.Step(342); goto B342 end;
  B342:
    v1 := D.ExternalWord(D.Target(8),7);
    if v1=0 then begin D.Step(377); goto B377 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 199;
    v4 := D.Pool()+35;
    D.ResultWord(v4);
    D.ResultWord(19);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(8),7);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 375;
    D.Invoke(D.Target(14),2);
    Exit;
  B375:
    D.Release(3);
    begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 199;
    v4 := D.Pool()+40;
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.ExternalWord(D.Target(8),4);
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.ExternalWord(D.Target(8),5);
    D.Words[D.Check(Int64(v5)+3)] := v9;
    D.RestoreValues(v5);
    D.ResultWord(3);
    PC := 420;
    D.Invoke(D.Target(14),2);
    Exit;
  B420:
    D.Release(6);
    begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(199);
    PC := 429;
    D.Invoke(D.Target(4),5);
    Exit;
  B429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B430, B439, B440, B456, B467, B502, B505, B515, B516, B529, B536, B543, B563, B568, B573, B582, B586, B591, B601, B603, B608, B616, B617, B626;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      430: goto B430;
      439: goto B439;
      440: goto B440;
      456: goto B456;
      467: goto B467;
      502: goto B502;
      505: goto B505;
      515: goto B515;
      516: goto B516;
      529: goto B529;
      536: goto B536;
      543: goto B543;
      563: goto B563;
      568: goto B568;
      573: goto B573;
      582: goto B582;
      586: goto B586;
      591: goto B591;
      601: goto B601;
      603: goto B603;
      608: goto B608;
      616: goto B616;
      617: goto B617;
      626: goto B626;
    else D.Trap('invalid continuation') end;
  B430:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(440); goto B440 end else begin D.Step(439); goto B439 end;
  B439:
    D.ReturnFrame();
    Exit;
  B440:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    PC := 456;
    D.Invoke(D.Target(5),10);
    Exit;
  B456:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(8),13);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(626); goto B626 end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(8),4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(8),5);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(8),6);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.ExternalWord(D.Target(8),7);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.ExternalWord(D.Target(8),9);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.ExternalWord(D.Target(8),8);
    D.Words[D.Check(D.Frame^+12)] := v8;
    PC := 502;
    D.Invoke(D.Target(4),3);
    Exit;
  B502:
    PC := 505;
    D.Invoke(D.Target(12),7);
    Exit;
  B505:
    v1 := D.Pool()+45;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 515;
    D.Invoke(D.Target(13),1);
    Exit;
  B515:
    PC := 516;
    D.Enter(5,D.Frame^);
    Exit;
  B516:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 529;
    D.Invoke(D.Target(4),1);
    Exit;
  B529:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(626); goto B626 end else begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(3),6);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(626); goto B626 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(5),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(5),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(573); goto B573 end else begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 573;
    D.Invoke(D.Target(5),7);
    Exit;
  B573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(563); goto B563 end else begin D.Step(582); goto B582 end;
  B582:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(617); goto B617 end else begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(4)];
    v5 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 601;
    D.Invoke(D.Target(5),6);
    Exit;
  B601:
    v1 := D.Argument();
    if v1=0 then begin D.Step(617); goto B617 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 608;
    D.Enter(2,D.Frame^);
    Exit;
  B608:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 616;
    D.Invoke(D.Target(5),6);
    Exit;
  B616:
    v1 := D.Argument();
    begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(586); goto B586 end else begin D.Step(626); goto B626 end;
  B626:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B627, B636, B640, B641, B649, B657, B661, B672, B679, B714, B716, B764, B792;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      627: goto B627;
      636: goto B636;
      640: goto B640;
      641: goto B641;
      649: goto B649;
      657: goto B657;
      661: goto B661;
      672: goto B672;
      679: goto B679;
      714: goto B714;
      716: goto B716;
      764: goto B764;
      792: goto B792;
    else D.Trap('invalid continuation') end;
  B627:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 636;
    D.Invoke(D.Target(1),1);
    Exit;
  B636:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(641); goto B641 end else begin D.Step(640); goto B640 end;
  B640:
    D.ReturnFrame();
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 649;
    D.Invoke(D.Target(8),1);
    Exit;
  B649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(716); goto B716 end else begin D.Step(657); goto B657 end;
  B657:
    D.ResultWord(0);
    PC := 661;
    D.Invoke(D.Target(1),14);
    Exit;
  B661:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 672;
    D.Invoke(D.Target(1),7);
    Exit;
  B672:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 679;
    D.Invoke(D.Target(1),7);
    Exit;
  B679:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (11));
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v5 := D.Pool()+53;
    D.ResultWord(v5);
    D.ResultWord(5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) + (11));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(Int64(v6)+1)] := v12;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 714;
    D.Invoke(D.Target(14),1);
    Exit;
  B714:
    D.Release(4);
    begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.ExternalAddress(D.Target(5),2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.ExternalWord(D.Target(7),2);
    v10 := D.Words[D.Global(6)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.ExternalAddress(D.Target(5),3)] := v14;
    v15 := D.ExternalWord(D.Target(5),2);
    D.Words[D.ExternalAddress(D.Target(5),4)] := v15;
    v16 := D.ExternalWord(D.Target(5),3);
    D.Words[D.ExternalAddress(D.Target(5),5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v17);
    PC := 764;
    D.Invoke(D.Target(5),9);
    Exit;
  B764:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.ExternalWord(D.Target(7),2);
    v7 := D.Words[D.Global(6)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(1);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 792;
    D.Invoke(D.Target(5),8);
    Exit;
  B792:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B794, B801, B807, B808;
  var v1, v2: LongInt;
  begin
    case PC of
      794: goto B794;
      801: goto B801;
      807: goto B807;
      808: goto B808;
    else D.Trap('invalid continuation') end;
  B794:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(808); goto B808 end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Pool()+55;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 807;
    D.Enter(2,D.Frame^);
    Exit;
  B807:
    D.ReturnFrame();
    Exit;
  B808:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(16),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(16),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(16),2)] := 1;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B827, B833, B834, B849, B924, B938, B943, B948, B972, B974, B979, B980, B989;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      827: goto B827;
      833: goto B833;
      834: goto B834;
      849: goto B849;
      924: goto B924;
      938: goto B938;
      943: goto B943;
      948: goto B948;
      972: goto B972;
      974: goto B974;
      979: goto B979;
      980: goto B980;
      989: goto B989;
    else D.Trap('invalid continuation') end;
  B827:
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(834); goto B834 end else begin D.Step(833); goto B833 end;
  B833:
    D.ReturnFrame();
    Exit;
  B834:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 849;
    D.Invoke(D.Target(4),4);
    Exit;
  B849:
    v1 := D.ExternalWord(D.Target(16),7);
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.ExternalAddress(D.Target(5),2)] := v7;
    v8 := D.ExternalWord(D.Target(16),8);
    v9 := D.ExternalWord(D.Target(7),2);
    v10 := D.Words[D.Global(5)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.ExternalAddress(D.Target(5),3)] := v14;
    v15 := D.ExternalWord(D.Target(3),3);
    v16 := D.ExternalWord(D.Target(7),2);
    v17 := D.Words[D.Global(5)];
    if (v17<0) or (v17>31) then D.Trap('range');
    v18 := LongInt(Cardinal(v17) shl (3 and 31));
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := LongInt(Int64(v15) + (v20));
    D.Words[D.ExternalAddress(D.Target(5),4)] := v21;
    v22 := D.ExternalWord(D.Target(3),4);
    v23 := D.ExternalWord(D.Target(7),2);
    v24 := D.Words[D.Global(5)];
    if (v24<0) or (v24>31) then D.Trap('range');
    v25 := LongInt(Cardinal(v24) shl (3 and 31));
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Words[D.Check(Int64(v26)+4)];
    v28 := LongInt(Int64(v22) + (v27));
    D.Words[D.ExternalAddress(D.Target(5),5)] := v28;
    v29 := D.Words[D.Global(2)];
    if v29=0 then begin D.Step(980); goto B980 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(948); goto B948 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 943;
    D.Enter(2,D.Frame^);
    Exit;
  B943:
    D.Words[D.ExternalAddress(D.Target(16),2)] := 0;
    D.ReturnFrame();
    Exit;
  B948:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.ExternalWord(D.Target(3),2);
    v7 := D.ExternalWord(D.Target(3),5);
    v8 := D.Words[D.Global(4)];
    v9 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 972;
    D.Invoke(D.Target(5),6);
    Exit;
  B972:
    v1 := D.Argument();
    if v1=0 then begin D.Step(989); goto B989 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 979;
    D.Enter(2,D.Frame^);
    Exit;
  B979:
    D.ReturnFrame();
    Exit;
  B980:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 989;
    D.Invoke(D.Target(5),7);
    Exit;
  B989:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(16),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(16),8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1002, B1005, B1006;
  var v1: LongInt;
  begin
    case PC of
      1002: goto B1002;
      1005: goto B1005;
      1006: goto B1006;
    else D.Trap('invalid continuation') end;
  B1002:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1006); goto B1006 end else begin D.Step(1005); goto B1005 end;
  B1005:
    PC := 1006;
    D.Enter(10,D.Frame^);
    Exit;
  B1006:
    D.Words[D.ExternalAddress(D.Target(16),2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1011, B1017, B1018, B1019, B1028, B1035, B1037, B1038, B1089, B1103, B1108, B1113, B1145, B1147, B1152, B1153, B1159;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1011: goto B1011;
      1017: goto B1017;
      1018: goto B1018;
      1019: goto B1019;
      1028: goto B1028;
      1035: goto B1035;
      1037: goto B1037;
      1038: goto B1038;
      1089: goto B1089;
      1103: goto B1103;
      1108: goto B1108;
      1113: goto B1113;
      1145: goto B1145;
      1147: goto B1147;
      1152: goto B1152;
      1153: goto B1153;
      1159: goto B1159;
    else D.Trap('invalid continuation') end;
  B1011:
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1017); goto B1017 end;
  B1017:
    D.ReturnFrame();
    Exit;
  B1018:
    PC := 1019;
    D.Enter(10,D.Frame^);
    Exit;
  B1019:
    v1 := D.ExternalWord(D.Target(16),7);
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1035); goto B1035 end end else begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.ExternalWord(D.Target(16),8);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1037); goto B1037 end;
  B1037:
    D.ReturnFrame();
    Exit;
  B1038:
    v1 := D.ExternalWord(D.Target(16),7);
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.ExternalAddress(D.Target(5),2)] := v7;
    v8 := D.ExternalWord(D.Target(16),8);
    v9 := D.ExternalWord(D.Target(7),2);
    v10 := D.Words[D.Global(5)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.ExternalAddress(D.Target(5),3)] := v14;
    v15 := D.ExternalWord(D.Target(5),2);
    D.Words[D.ExternalAddress(D.Target(5),4)] := v15;
    v16 := D.ExternalWord(D.Target(5),3);
    D.Words[D.ExternalAddress(D.Target(5),5)] := v16;
    v17 := D.Words[D.Global(2)];
    if v17=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1113); goto B1113 end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Pool()+68;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1108;
    D.Enter(2,D.Frame^);
    Exit;
  B1108:
    D.Words[D.ExternalAddress(D.Target(16),2)] := 0;
    D.ReturnFrame();
    Exit;
  B1113:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.ExternalWord(D.Target(7),2);
    v7 := D.Words[D.Global(5)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.ExternalWord(D.Target(3),5);
    v12 := D.Words[D.Global(4)];
    v13 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 1145;
    D.Invoke(D.Target(5),8);
    Exit;
  B1145:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1159); goto B1159 end else begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Pool()+72;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1152;
    D.Enter(2,D.Frame^);
    Exit;
  B1152:
    D.ReturnFrame();
    Exit;
  B1153:
    v1 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    PC := 1159;
    D.Invoke(D.Target(5),9);
    Exit;
  B1159:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := LongInt(Int64(1) - (v1));
    D.Words[D.ExternalAddress(D.Target(3),2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1168, B1175, B1181, B1182;
  var v1, v2: LongInt;
  begin
    case PC of
      1168: goto B1168;
      1175: goto B1175;
      1181: goto B1181;
      1182: goto B1182;
    else D.Trap('invalid continuation') end;
  B1168:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1182); goto B1182 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Pool()+76;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1181;
    D.Enter(2,D.Frame^);
    Exit;
  B1181:
    D.ReturnFrame();
    Exit;
  B1182:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(16),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(16),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(16),2)] := 1;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1201, B1210, B1211, B1218, B1224, B1225, B1228, B1231, B1248, B1253, B1260, B1266, B1267, B1273, B1279, B1282, B1285, B1287;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1201: goto B1201;
      1210: goto B1210;
      1211: goto B1211;
      1218: goto B1218;
      1224: goto B1224;
      1225: goto B1225;
      1228: goto B1228;
      1231: goto B1231;
      1248: goto B1248;
      1253: goto B1253;
      1260: goto B1260;
      1266: goto B1266;
      1267: goto B1267;
      1273: goto B1273;
      1279: goto B1279;
      1282: goto B1282;
      1285: goto B1285;
      1287: goto B1287;
    else D.Trap('invalid continuation') end;
  B1201:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1210); goto B1210 end;
  B1210:
    PC := 1211;
    D.Enter(3,D.Frame^);
    Exit;
  B1211:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Pool()+81;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1224;
    D.Enter(2,D.Frame^);
    Exit;
  B1224:
    D.ReturnFrame();
    Exit;
  B1225:
    PC := 1228;
    D.Invoke(D.Target(4),3);
    Exit;
  B1228:
    PC := 1231;
    D.Invoke(D.Target(12),7);
    Exit;
  B1231:
    v1 := D.Pool()+86;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(3),6);
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1248;
    D.Invoke(D.Target(12),1);
    Exit;
  B1248:
    D.Release(1);
    PC := 1253;
    D.Invoke(D.Target(12),11);
    Exit;
  B1253:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 <> 121);
    if v2=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1260); goto B1260 end;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 89);
    if v2=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1266); goto B1266 end;
  B1266:
    D.ReturnFrame();
    Exit;
  B1267:
    v1 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    PC := 1273;
    D.Invoke(D.Target(8),2);
    Exit;
  B1273:
    v1 := D.ExternalWord(D.Target(8),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1279); goto B1279 end;
  B1279:
    PC := 1282;
    D.Invoke(D.Target(5),2);
    Exit;
  B1282:
    PC := 1285;
    D.Invoke(D.Target(8),3);
    Exit;
  B1285:
    begin D.Step(1273); goto B1273 end;
  B1287:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1288, B1309, B1312, B1324, B1352, B1380, B1391, B1395, B1406, B1411, B1420, B1421, B1432, B1443, B1462, B1470, B1481, B1484, B1487, B1489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1288: goto B1288;
      1309: goto B1309;
      1312: goto B1312;
      1324: goto B1324;
      1352: goto B1352;
      1380: goto B1380;
      1391: goto B1391;
      1395: goto B1395;
      1406: goto B1406;
      1411: goto B1411;
      1420: goto B1420;
      1421: goto B1421;
      1432: goto B1432;
      1443: goto B1443;
      1462: goto B1462;
      1470: goto B1470;
      1481: goto B1481;
      1484: goto B1484;
      1487: goto B1487;
      1489: goto B1489;
    else D.Trap('invalid continuation') end;
  B1288:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v9;
    D.ResultWord(13);
    PC := 1309;
    D.Invoke(D.Target(12),2);
    Exit;
  B1309:
    PC := 1312;
    D.Invoke(D.Target(12),7);
    Exit;
  B1312:
    v1 := D.Pool()+93;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1324;
    D.Invoke(D.Target(12),1);
    Exit;
  B1324:
    D.Release(1);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+94;
    D.ResultWord(v4);
    D.ResultWord(8);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1352;
    D.Invoke(D.Target(14),1);
    Exit;
  B1352:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+97;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1380;
    D.Invoke(D.Target(14),1);
    Exit;
  B1380:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1391;
    D.Invoke(D.Target(13),1);
    Exit;
  B1391:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1395); goto B1395 end;
  B1411:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1420); goto B1420 end;
  B1420:
    D.ReturnFrame();
    Exit;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 48);
    if v4=0 then begin D.Step(1462); goto B1462 end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(1462); goto B1462 end else begin D.Step(1443); goto B1443 end;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>79) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) - (48));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(1421); goto B1421 end;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1489); goto B1489 end else begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Pool()+98;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1481;
    D.Invoke(D.Target(12),1);
    Exit;
  B1481:
    PC := 1484;
    D.Invoke(D.Target(12),7);
    Exit;
  B1484:
    PC := 1487;
    D.Invoke(D.Target(12),11);
    Exit;
  B1487:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.ReturnFrame();
    Exit;
  B1489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1493, B1498, B1502, B1503, B1511, B1513;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1493: goto B1493;
      1498: goto B1498;
      1502: goto B1502;
      1503: goto B1503;
      1511: goto B1511;
      1513: goto B1513;
    else D.Trap('invalid continuation') end;
  B1493:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1498;
    D.Invoke(D.Target(1),1);
    Exit;
  B1498:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(1503); goto B1503 end else begin D.Step(1502); goto B1502 end;
  B1502:
    D.ReturnFrame();
    Exit;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(8)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1511); goto B1511 end;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v1;
    begin D.Step(1513); goto B1513 end;
  B1513:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1514, B1527, B1538, B1548, B1556, B1561, B1572, B1577, B1586, B1595, B1599, B1604, B1613, B1617, B1626, B1635, B1649, B1662, B1667, B1670, B1683, B1688, B1689, B1702;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1514: goto B1514;
      1527: goto B1527;
      1538: goto B1538;
      1548: goto B1548;
      1556: goto B1556;
      1561: goto B1561;
      1572: goto B1572;
      1577: goto B1577;
      1586: goto B1586;
      1595: goto B1595;
      1599: goto B1599;
      1604: goto B1604;
      1613: goto B1613;
      1617: goto B1617;
      1626: goto B1626;
      1635: goto B1635;
      1649: goto B1649;
      1662: goto B1662;
      1667: goto B1667;
      1670: goto B1670;
      1683: goto B1683;
      1688: goto B1688;
      1689: goto B1689;
      1702: goto B1702;
    else D.Trap('invalid continuation') end;
  B1514:
    D.Reserve(4);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1527;
    D.Invoke(D.Target(4),3);
    Exit;
  B1527:
    v1 := D.Pool()+103;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1538;
    D.Invoke(D.Target(13),1);
    Exit;
  B1538:
    v1 := D.Pool()+109;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1548;
    D.Invoke(D.Target(12),1);
    Exit;
  B1548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1556;
    D.Invoke(D.Target(11),10);
    Exit;
  B1556:
    v1 := D.Words[D.Global(8)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(1689); goto B1689 end else begin D.Step(1561); goto B1561 end;
  B1561:
    D.Words[D.Global(9)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1572;
    D.Invoke(D.Target(1),9);
    Exit;
  B1572:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1670); goto B1670 end else begin D.Step(1577); goto B1577 end;
  B1577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1586;
    D.Invoke(D.Target(11),10);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1595;
    D.Invoke(D.Target(14),3);
    Exit;
  B1595:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1599); goto B1599 end;
  B1599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1613;
    D.Invoke(D.Target(1),11);
    Exit;
  B1613:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1626;
    D.Invoke(D.Target(1),11);
    Exit;
  B1626:
    v1 := D.ExternalAddress(D.Target(3),3);
    v2 := D.ExternalAddress(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1635;
    D.Invoke(D.Target(8),1);
    Exit;
  B1635:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(4),4)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(4),5)] := v2;
    begin D.Step(1689); goto B1689 end;
  B1649:
    v1 := D.Pool()+110;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1662;
    D.Invoke(D.Target(12),1);
    Exit;
  B1662:
    D.Release(1);
    PC := 1667;
    D.Invoke(D.Target(12),11);
    Exit;
  B1667:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1689); goto B1689 end;
  B1670:
    v1 := D.Pool()+119;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1683;
    D.Invoke(D.Target(12),1);
    Exit;
  B1683:
    D.Release(1);
    PC := 1688;
    D.Invoke(D.Target(12),11);
    Exit;
  B1688:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1689); goto B1689 end;
  B1689:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1702;
    D.Invoke(D.Target(4),1);
    Exit;
  B1702:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1703, B1706, B1717, B1728, B1739, B1750, B1761, B1772, B1783, B1794, B1805, B1816, B1827, B1838, B1849, B1860, B1871, B1882, B1893, B1904, B1907, B1912, B1915, B1926, B1937, B1948, B1959, B1970, B1981, B1992, B2003, B2014, B2025, B2036, B2047;
  var v1, v2: LongInt;
  begin
    case PC of
      1703: goto B1703;
      1706: goto B1706;
      1717: goto B1717;
      1728: goto B1728;
      1739: goto B1739;
      1750: goto B1750;
      1761: goto B1761;
      1772: goto B1772;
      1783: goto B1783;
      1794: goto B1794;
      1805: goto B1805;
      1816: goto B1816;
      1827: goto B1827;
      1838: goto B1838;
      1849: goto B1849;
      1860: goto B1860;
      1871: goto B1871;
      1882: goto B1882;
      1893: goto B1893;
      1904: goto B1904;
      1907: goto B1907;
      1912: goto B1912;
      1915: goto B1915;
      1926: goto B1926;
      1937: goto B1937;
      1948: goto B1948;
      1959: goto B1959;
      1970: goto B1970;
      1981: goto B1981;
      1992: goto B1992;
      2003: goto B2003;
      2014: goto B2014;
      2025: goto B2025;
      2036: goto B2036;
      2047: goto B2047;
    else D.Trap('invalid continuation') end;
  B1703:
    PC := 1706;
    D.Invoke(D.Target(12),9);
    Exit;
  B1706:
    v1 := D.Pool()+128;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1717;
    D.Invoke(D.Target(12),1);
    Exit;
  B1717:
    v1 := D.Pool()+140;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1728;
    D.Invoke(D.Target(12),1);
    Exit;
  B1728:
    v1 := D.Pool()+151;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1739;
    D.Invoke(D.Target(12),1);
    Exit;
  B1739:
    v1 := D.Pool()+165;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1750;
    D.Invoke(D.Target(12),1);
    Exit;
  B1750:
    v1 := D.Pool()+179;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1761;
    D.Invoke(D.Target(12),1);
    Exit;
  B1761:
    v1 := D.Pool()+197;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1772;
    D.Invoke(D.Target(12),1);
    Exit;
  B1772:
    v1 := D.Pool()+209;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1783;
    D.Invoke(D.Target(12),1);
    Exit;
  B1783:
    v1 := D.Pool()+221;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1794;
    D.Invoke(D.Target(12),1);
    Exit;
  B1794:
    v1 := D.Pool()+232;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1805;
    D.Invoke(D.Target(12),1);
    Exit;
  B1805:
    v1 := D.Pool()+246;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1816;
    D.Invoke(D.Target(12),1);
    Exit;
  B1816:
    v1 := D.Pool()+258;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1827;
    D.Invoke(D.Target(12),1);
    Exit;
  B1827:
    v1 := D.Pool()+271;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1838;
    D.Invoke(D.Target(12),1);
    Exit;
  B1838:
    v1 := D.Pool()+282;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1849;
    D.Invoke(D.Target(12),1);
    Exit;
  B1849:
    v1 := D.Pool()+296;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1860;
    D.Invoke(D.Target(12),1);
    Exit;
  B1860:
    v1 := D.Pool()+310;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1871;
    D.Invoke(D.Target(12),1);
    Exit;
  B1871:
    v1 := D.Pool()+324;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(57);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1882;
    D.Invoke(D.Target(12),1);
    Exit;
  B1882:
    v1 := D.Pool()+339;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(65);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1893;
    D.Invoke(D.Target(12),1);
    Exit;
  B1893:
    v1 := D.Pool()+356;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1904;
    D.Invoke(D.Target(12),1);
    Exit;
  B1904:
    PC := 1907;
    D.Invoke(D.Target(12),11);
    Exit;
  B1907:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    PC := 1912;
    D.Invoke(D.Target(12),9);
    Exit;
  B1912:
    PC := 1915;
    D.Invoke(D.Target(12),8);
    Exit;
  B1915:
    v1 := D.Pool()+369;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1926;
    D.Invoke(D.Target(12),1);
    Exit;
  B1926:
    v1 := D.Pool()+379;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1937;
    D.Invoke(D.Target(12),1);
    Exit;
  B1937:
    v1 := D.Pool()+393;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1948;
    D.Invoke(D.Target(12),1);
    Exit;
  B1948:
    v1 := D.Pool()+405;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1959;
    D.Invoke(D.Target(12),1);
    Exit;
  B1959:
    v1 := D.Pool()+417;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1970;
    D.Invoke(D.Target(12),1);
    Exit;
  B1970:
    v1 := D.Pool()+428;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1981;
    D.Invoke(D.Target(12),1);
    Exit;
  B1981:
    v1 := D.Pool()+439;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1992;
    D.Invoke(D.Target(12),1);
    Exit;
  B1992:
    v1 := D.Pool()+451;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2003;
    D.Invoke(D.Target(12),1);
    Exit;
  B2003:
    v1 := D.Pool()+460;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(57);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2014;
    D.Invoke(D.Target(12),1);
    Exit;
  B2014:
    v1 := D.Pool()+475;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2025;
    D.Invoke(D.Target(12),1);
    Exit;
  B2025:
    v1 := D.Pool()+486;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2036;
    D.Invoke(D.Target(12),1);
    Exit;
  B2036:
    v1 := D.Pool()+498;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2047;
    D.Invoke(D.Target(12),1);
    Exit;
  B2047:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2048, B2074, B2077, B2082, B2085, B2087, B2102, B2104, B2119, B2122, B2132, B2135, B2140, B2141, B2147, B2148, B2150, B2155, B2156, B2162, B2163, B2165, B2170, B2171, B2172, B2174, B2180, B2184, B2186, B2192, B2196, B2198, B2210, B2213, B2218, B2219, B2221, B2226, B2227, B2229, B2238, B2243, B2244, B2245, B2247, B2248, B2250, B2251, B2253, B2255, B2257, B2267, B2269, B2279, B2281, B2286, B2287, B2305, B2310, B2330, B2333, B2338, B2339, B2358, B2364, B2377, B2380, B2387, B2403, B2411, B2414, B2419, B2420, B2423, B2426, B2436, B2437, B2450, B2453, B2467, B2472, B2475, B2484, B2487, B2490, B2497, B2504, B2517, B2520, B2521, B2524, B2529, B2530, B2531, B2541, B2549;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2048: goto B2048;
      2074: goto B2074;
      2077: goto B2077;
      2082: goto B2082;
      2085: goto B2085;
      2087: goto B2087;
      2102: goto B2102;
      2104: goto B2104;
      2119: goto B2119;
      2122: goto B2122;
      2132: goto B2132;
      2135: goto B2135;
      2140: goto B2140;
      2141: goto B2141;
      2147: goto B2147;
      2148: goto B2148;
      2150: goto B2150;
      2155: goto B2155;
      2156: goto B2156;
      2162: goto B2162;
      2163: goto B2163;
      2165: goto B2165;
      2170: goto B2170;
      2171: goto B2171;
      2172: goto B2172;
      2174: goto B2174;
      2180: goto B2180;
      2184: goto B2184;
      2186: goto B2186;
      2192: goto B2192;
      2196: goto B2196;
      2198: goto B2198;
      2210: goto B2210;
      2213: goto B2213;
      2218: goto B2218;
      2219: goto B2219;
      2221: goto B2221;
      2226: goto B2226;
      2227: goto B2227;
      2229: goto B2229;
      2238: goto B2238;
      2243: goto B2243;
      2244: goto B2244;
      2245: goto B2245;
      2247: goto B2247;
      2248: goto B2248;
      2250: goto B2250;
      2251: goto B2251;
      2253: goto B2253;
      2255: goto B2255;
      2257: goto B2257;
      2267: goto B2267;
      2269: goto B2269;
      2279: goto B2279;
      2281: goto B2281;
      2286: goto B2286;
      2287: goto B2287;
      2305: goto B2305;
      2310: goto B2310;
      2330: goto B2330;
      2333: goto B2333;
      2338: goto B2338;
      2339: goto B2339;
      2358: goto B2358;
      2364: goto B2364;
      2377: goto B2377;
      2380: goto B2380;
      2387: goto B2387;
      2403: goto B2403;
      2411: goto B2411;
      2414: goto B2414;
      2419: goto B2419;
      2420: goto B2420;
      2423: goto B2423;
      2426: goto B2426;
      2436: goto B2436;
      2437: goto B2437;
      2450: goto B2450;
      2453: goto B2453;
      2467: goto B2467;
      2472: goto B2472;
      2475: goto B2475;
      2484: goto B2484;
      2487: goto B2487;
      2490: goto B2490;
      2497: goto B2497;
      2504: goto B2504;
      2517: goto B2517;
      2520: goto B2520;
      2521: goto B2521;
      2524: goto B2524;
      2529: goto B2529;
      2530: goto B2530;
      2531: goto B2531;
      2541: goto B2541;
      2549: goto B2549;
    else D.Trap('invalid continuation') end;
  B2048:
    D.Reserve(5);
    v1 := D.Pool()+535;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Pool()+538;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.ExternalAddress(D.Target(3),2)] := 0;
    D.Words[D.ExternalAddress(D.Target(16),2)] := 0;
    D.Words[D.ExternalAddress(D.Target(3),6)] := 2147483520;
    D.Words[D.ExternalAddress(D.Target(16),3)] := 0;
    begin D.Step(2074); goto B2074 end;
  B2074:
    PC := 2077;
    D.Invoke(D.Target(3),1);
    Exit;
  B2077:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2085); goto B2085 end end else begin D.Step(2082); goto B2082 end;
  B2082:
    v1 := D.ExternalWord(D.Target(16),3);
    D.ResultWord(v1);
    begin D.Step(2085); goto B2085 end;
  B2085:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.ExternalWord(D.Target(16),7);
    v2 := D.ExternalWord(D.Target(16),8);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2102;
    D.Invoke(D.Target(4),4);
    Exit;
  B2102:
    begin D.Step(2119); goto B2119 end;
  B2104:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2119;
    D.Invoke(D.Target(4),4);
    Exit;
  B2119:
    PC := 2122;
    D.Invoke(D.Target(16),1);
    Exit;
  B2122:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(Int64(v1) - (136));
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2174); goto B2174 end else begin D.Step(2132); goto B2132 end;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2135:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2141); goto B2141 end else begin D.Step(2140); goto B2140 end;
  B2140:
    PC := 2141;
    D.Enter(11,D.Frame^);
    Exit;
  B2141:
    v1 := D.ExternalWord(D.Target(16),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2147); goto B2147 end;
  B2147:
    PC := 2148;
    D.Enter(9,D.Frame^);
    Exit;
  B2148:
    begin D.Step(2074); goto B2074 end;
  B2150:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2156); goto B2156 end else begin D.Step(2155); goto B2155 end;
  B2155:
    PC := 2156;
    D.Enter(11,D.Frame^);
    Exit;
  B2156:
    v1 := D.ExternalWord(D.Target(16),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2162); goto B2162 end;
  B2162:
    PC := 2163;
    D.Enter(13,D.Frame^);
    Exit;
  B2163:
    begin D.Step(2074); goto B2074 end;
  B2165:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2170); goto B2170 end;
  B2170:
    PC := 2171;
    D.Enter(10,D.Frame^);
    Exit;
  B2171:
    PC := 2172;
    D.Enter(12,D.Frame^);
    Exit;
  B2172:
    begin D.Step(2074); goto B2074 end;
  B2174:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2184); goto B2184 end end else begin D.Step(2180); goto B2180 end;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 126);
    D.ResultWord(v2);
    begin D.Step(2184); goto B2184 end;
  B2184:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2196); goto B2196 end end else begin D.Step(2186); goto B2186 end;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 160);
    if v2=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2192); goto B2192 end;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2196); goto B2196 end;
  B2196:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2198); goto B2198 end;
  B2198:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (10));
    v3 := Ord((v2>=0) and (v2<=109));
    D.ResultWord(v2);
    if v3=0 then begin PC := 2624; Exit end else begin D.Step(2210); goto B2210 end;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2213:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2218); goto B2218 end;
  B2218:
    PC := 2219;
    D.Enter(10,D.Frame^);
    Exit;
  B2219:
    begin D.Step(2074); goto B2074 end;
  B2221:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2226); goto B2226 end;
  B2226:
    PC := 2227;
    D.Enter(11,D.Frame^);
    Exit;
  B2227:
    begin D.Step(2074); goto B2074 end;
  B2229:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := Ord(v1=0);
    D.Words[D.ExternalAddress(D.Target(5),6)] := v2;
    begin D.Step(2074); goto B2074 end;
  B2238:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2244); goto B2244 end else begin D.Step(2243); goto B2243 end;
  B2243:
    PC := 2244;
    D.Enter(11,D.Frame^);
    Exit;
  B2244:
    PC := 2245;
    D.Enter(3,D.Frame^);
    Exit;
  B2245:
    begin D.Step(2074); goto B2074 end;
  B2247:
    PC := 2248;
    D.Enter(7,D.Frame^);
    Exit;
  B2248:
    begin D.Step(2074); goto B2074 end;
  B2250:
    PC := 2251;
    D.Enter(6,D.Frame^);
    Exit;
  B2251:
    begin D.Step(2074); goto B2074 end;
  B2253:
    PC := 2255;
    D.Enter(17,D.Frame^);
    Exit;
  B2255:
    begin D.Step(2074); goto B2074 end;
  B2257:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2267;
    D.Invoke(D.Target(6),2);
    Exit;
  B2267:
    begin D.Step(2074); goto B2074 end;
  B2269:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2279;
    D.Invoke(D.Target(6),3);
    Exit;
  B2279:
    begin D.Step(2074); goto B2074 end;
  B2281:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2287); goto B2287 end else begin D.Step(2286); goto B2286 end;
  B2286:
    PC := 2287;
    D.Enter(11,D.Frame^);
    Exit;
  B2287:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(16),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(16),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(16),3)] := 1;
    begin D.Step(2074); goto B2074 end;
  B2305:
    v1 := D.ExternalWord(D.Target(16),3);
    if v1=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2310); goto B2310 end;
  B2310:
    D.Words[D.ExternalAddress(D.Target(16),3)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(16),7);
    v3 := D.ExternalWord(D.Target(16),8);
    v4 := D.ExternalWord(D.Target(3),3);
    v5 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2330;
    D.Invoke(D.Target(6),1);
    Exit;
  B2330:
    begin D.Step(2074); goto B2074 end;
  B2333:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2339); goto B2339 end else begin D.Step(2338); goto B2338 end;
  B2338:
    PC := 2339;
    D.Enter(11,D.Frame^);
    Exit;
  B2339:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(16),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(16),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(16),3)] := 1;
    begin D.Step(2074); goto B2074 end;
  B2358:
    v1 := D.ExternalWord(D.Target(16),3);
    if v1=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2364); goto B2364 end;
  B2364:
    D.Words[D.ExternalAddress(D.Target(16),3)] := 0;
    v1 := D.Pool()+510;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 2377;
    D.Invoke(D.Target(4),5);
    Exit;
  B2377:
    PC := 2380;
    D.Invoke(D.Target(12),11);
    Exit;
  B2380:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2387); goto B2387 end;
  B2387:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(16),7);
    v3 := D.ExternalWord(D.Target(16),8);
    v4 := D.ExternalWord(D.Target(3),3);
    v5 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2403;
    D.Invoke(D.Target(6),4);
    Exit;
  B2403:
    v1 := D.Pool()+518;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2411;
    D.Invoke(D.Target(4),5);
    Exit;
  B2411:
    begin D.Step(2074); goto B2074 end;
  B2414:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2420); goto B2420 end else begin D.Step(2419); goto B2419 end;
  B2419:
    PC := 2420;
    D.Enter(11,D.Frame^);
    Exit;
  B2420:
    PC := 2423;
    D.Invoke(D.Target(4),3);
    Exit;
  B2423:
    PC := 2426;
    D.Invoke(D.Target(12),7);
    Exit;
  B2426:
    v1 := D.Pool()+519;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 2436;
    D.Invoke(D.Target(13),1);
    Exit;
  B2436:
    PC := 2437;
    D.Enter(5,D.Frame^);
    Exit;
  B2437:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2450;
    D.Invoke(D.Target(4),1);
    Exit;
  B2450:
    begin D.Step(2074); goto B2074 end;
  B2453:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2475); goto B2475 end else begin D.Step(2467); goto B2467 end;
  B2467:
    v1 := D.Pool()+523;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 2472;
    D.Enter(2,D.Frame^);
    Exit;
  B2472:
    begin D.Step(2074); goto B2074 end;
  B2475:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2484;
    D.Invoke(D.Target(1),9);
    Exit;
  B2484:
    begin D.Step(2074); goto B2074 end;
  B2487:
    PC := 2490;
    D.Invoke(D.Target(4),3);
    Exit;
  B2490:
    v1 := D.Pool()+527;
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 2497;
    D.Enter(15,D.Frame^);
    Exit;
  B2497:
    v1 := D.Pool()+531;
    v2 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    PC := 2504;
    D.Enter(15,D.Frame^);
    Exit;
  B2504:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2517;
    D.Invoke(D.Target(4),1);
    Exit;
  B2517:
    begin D.Step(2074); goto B2074 end;
  B2520:
    PC := 2521;
    D.Enter(14,D.Frame^);
    Exit;
  B2521:
    begin D.Step(2074); goto B2074 end;
  B2524:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2529); goto B2529 end;
  B2529:
    PC := 2530;
    D.Enter(11,D.Frame^);
    Exit;
  B2530:
    D.ReturnFrame();
    Exit;
  B2531:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := Ord(v1=0);
    D.Words[D.ExternalAddress(D.Target(3),5)] := v2;
    begin D.Step(2074); goto B2074 end;
  B2541:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2549); goto B2549 end;
  B2549:
    v1 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    PC := 2555;
    D.Invoke(D.Target(9),3);
    Exit;
  end;
  procedure Routine19_1;
  label B2555, B2558, B2566, B2578, B2596, B2599, B2602, B2604, B2607, B2621, B2624;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2555: goto B2555;
      2558: goto B2558;
      2566: goto B2566;
      2578: goto B2578;
      2596: goto B2596;
      2599: goto B2599;
      2602: goto B2602;
      2604: goto B2604;
      2607: goto B2607;
      2621: goto B2621;
      2624: goto B2624;
    else D.Trap('invalid continuation') end;
  B2555:
    begin PC := 2074; Exit end;
  B2558:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 2074; Exit end else begin D.Step(2566); goto B2566 end;
  B2566:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := D.ExternalAddress(D.Target(3),3);
    v3 := D.ExternalAddress(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2578;
    D.Invoke(D.Target(10),1);
    Exit;
  B2578:
    v1 := D.ExternalWord(D.Target(16),4);
    v2 := D.ExternalWord(D.Target(16),6);
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.ExternalWord(D.Target(3),3);
    v5 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2596;
    D.Invoke(D.Target(4),2);
    Exit;
  B2596:
    begin PC := 2074; Exit end;
  B2599:
    PC := 2602;
    D.Invoke(D.Target(4),3);
    Exit;
  B2602:
    PC := 2604;
    D.Enter(18,D.Frame^);
    Exit;
  B2604:
    PC := 2607;
    D.Invoke(D.Target(12),11);
    Exit;
  B2607:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := D.ExternalWord(D.Target(4),4);
    v5 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2621;
    D.Invoke(D.Target(4),1);
    Exit;
  B2621:
    begin PC := 2074; Exit end;
  B2624:
    v1 := D.Argument();
    begin PC := 2074; Exit end;
  end;
  procedure Routine1;
  label B2628, B2634, B2645, B2646, B2651, B2691, B2712, B2714, B2717;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2628: goto B2628;
      2634: goto B2634;
      2645: goto B2645;
      2646: goto B2646;
      2651: goto B2651;
      2691: goto B2691;
      2712: goto B2712;
      2714: goto B2714;
      2717: goto B2717;
    else D.Trap('invalid continuation') end;
  B2628:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2646); goto B2646 end else begin D.Step(2634); goto B2634 end;
  B2634:
    v1 := D.Pool()+648;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2645;
    D.Invoke(D.Target(12),1);
    Exit;
  B2645:
    D.ReturnFrame();
    Exit;
  B2646:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2651); goto B2651 end;
  B2651:
    D.Words[D.ExternalAddress(D.Target(16),6)] := 2;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.ExternalAddress(D.Target(3),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.ExternalAddress(D.Target(3),4)] := v6;
    v7 := D.ExternalWord(D.Target(3),3);
    v8 := KronosDivide(v7,48,kdMod);
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.ExternalAddress(D.Target(3),3)] := v9;
    v10 := D.ExternalWord(D.Target(3),4);
    v11 := KronosDivide(v10,48,kdMod);
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.ExternalAddress(D.Target(3),4)] := v12;
    begin D.Step(2691); goto B2691 end;
  B2691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(16),4);
    v3 := D.ExternalWord(D.Target(16),6);
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.ExternalWord(D.Target(3),3);
    v6 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2712;
    D.Invoke(D.Target(4),1);
    Exit;
  B2712:
    PC := 2714;
    D.Enter(19,D.Frame^);
    Exit;
  B2714:
    PC := 2717;
    D.Invoke(D.Target(4),3);
    Exit;
  B2717:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2718;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2718: goto B2718;
    else D.Trap('invalid continuation') end;
  B2718:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.ExternalAddress(D.Target(16),5)] := 48;
    D.Words[D.ExternalAddress(D.Target(16),6)] := 2;
    v1 := D.ExternalWord(D.Target(16),4);
    D.Words[D.Check(Int64(v1)+0)] := 48;
    v2 := D.ExternalWord(D.Target(16),4);
    D.Words[D.Check(Int64(v2)+1)] := 24;
    v3 := D.ExternalWord(D.Target(16),4);
    D.Words[D.Check(Int64(v3)+2)] := 12;
    v4 := D.ExternalWord(D.Target(16),4);
    D.Words[D.Check(Int64(v4)+3)] := 6;
    v5 := D.ExternalWord(D.Target(16),4);
    D.Words[D.Check(Int64(v5)+4)] := 3;
    v6 := D.ExternalWord(D.Target(16),4);
    D.Words[D.Check(Int64(v6)+5)] := 1;
    D.Words[D.Global(5)] := 4;
    D.Words[D.Global(6)] := 5;
    D.Words[D.ExternalAddress(D.Target(3),5)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    80..94: Routine2;
    95..126: Routine3;
    135..152: Routine4;
    157..185: Routine5;
    186..429: Routine6;
    430..626: Routine7;
    627..792: Routine8;
    794..808: Routine9;
    827..989: Routine10;
    1002..1006: Routine11;
    1011..1159: Routine12;
    1168..1182: Routine13;
    1201..1287: Routine14;
    1288..1489: Routine15;
    1493..1513: Routine16;
    1514..1702: Routine17;
    1703..2047: Routine18;
    2048..2549: Routine19;
    2555..2624: Routine19_1;
    2628..2717: Routine1;
    2718..2718: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

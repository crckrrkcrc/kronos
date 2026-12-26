unit ExAot741_pedEditor;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.9/pedEditor.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init741(var Image: TCodeModule);
procedure Run741(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init741(var Image: TCodeModule);
  const DataBytes: array[0..2695] of Byte = (
    112,101,100,69,100,105,116,111,114,0,0,0,46,46,46,46,46,46,32,87,111,114,107,105,110,103,32,46,46,46,46,46,
    46,0,0,0,67,97,110,39,116,32,102,105,110,100,32,97,110,121,32,99,111,110,100,117,99,116,111,114,32,97,116,32,
    116,104,105,115,32,112,111,105,110,116,46,0,37,115,44,32,115,105,122,101,32,37,100,109,107,109,40,37,100,41,0,0,
    44,32,102,105,120,101,100,0,44,32,118,97,114,105,97,98,108,101,0,0,44,32,100,114,105,108,108,105,110,103,32,116,
    111,111,108,32,35,37,100,0,32,32,40,37,100,44,37,100,41,45,40,37,100,44,37,100,41,0,0,0,83,105,103,110,
    97,108,32,110,97,109,101,58,32,0,0,0,83,104,111,116,32,99,117,114,99,117,116,46,0,0,0,0,179,2,0,0,
    210,2,0,0,241,2,0,0,16,3,0,0,65,98,115,101,110,116,32,115,105,103,110,97,108,32,110,97,109,101,46,0,
    73,108,108,101,103,97,108,32,116,111,111,108,46,0,0,0,83,104,111,114,116,32,99,117,114,99,117,116,46,0,0,0,
    73,108,108,101,103,97,108,32,116,111,111,108,46,0,0,0,83,104,111,114,116,32,99,117,114,99,117,116,46,0,0,0,
    65,98,115,101,110,116,32,115,105,103,110,97,108,32,110,97,109,101,46,0,65,98,115,101,110,116,32,115,105,103,110,97,
    108,32,110,97,109,101,46,0,37,115,32,45,32,100,101,108,101,116,101,32,97,108,108,32,115,101,103,109,101,110,116,115,
    63,0,0,0,37,115,0,0,32,91,32,37,100,32,93,32,0,0,0,0,37,100,0,0,92,114,73,110,118,97,108,105,
    100,32,110,117,109,98,101,114,46,0,0,0,67,104,105,112,32,110,97,109,101,32,38,32,112,105,110,32,110,111,58,32,
    0,0,0,0,92,110,0,0,0,0,0,0,73,110,118,97,108,105,100,32,112,105,110,32,110,111,58,32,37,115,59,32,
    112,114,101,115,32,97,110,121,32,107,101,121,46,46,46,0,67,104,105,112,32,37,115,32,110,111,116,32,102,111,117,110,
    100,59,32,112,114,101,115,32,97,110,121,32,107,101,121,46,46,46,0,0,211,212,210,197,204,203,201,32,201,32,195,201,
    198,210,217,32,49,46,46,52,44,54,46,46,57,32,45,32,196,215,201,214,197,206,201,197,32,203,213,210,211,207,210,193,
    92,110,0,0,103,111,108,100,32,43,32,211,212,210,197,204,203,193,32,32,32,32,32,32,32,32,32,32,32,32,45,32,
    196,215,201,214,197,206,201,197,32,207,203,206,193,92,110,0,32,43,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,45,32,213,215,197,204,201,222,197,206,201,197,32,219,193,199,193,32,203,213,210,211,
    207,210,193,92,110,0,0,0,32,45,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,45,32,213,205,197,206,216,219,197,206,201,197,32,219,193,199,193,32,203,213,210,211,207,210,193,92,110,0,0,0,
    32,42,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,213,211,212,193,
    206,207,215,203,193,32,203,213,210,211,207,210,193,32,215,32,194,204,201,214,193,202,219,201,202,32,213,218,197,204,32,211,
    197,212,203,201,92,110,0,0,112,97,103,101,32,100,111,119,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,45,32,208,197,210,197,200,207,196,32,206,193,32,211,204,207,202,32,48,92,110,0,112,97,103,101,32,117,112,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,197,210,197,200,207,196,32,206,193,32,211,
    204,207,202,32,49,92,110,0,105,110,115,101,114,116,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,45,32,206,193,222,193,204,207,32,212,210,193,211,211,217,92,110,0,100,101,108,101,116,101,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,206,193,222,193,204,207,32,213,196,193,204,197,206,201,209,32,
    212,210,193,211,211,217,92,110,0,0,0,0,67,82,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,45,32,212,207,222,203,193,32,208,207,215,207,210,207,212,193,92,110,0,0,0,0,105,110,115,32,
    108,105,110,101,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,197,210,197,200,207,196,206,
    207,197,32,207,212,215,197,210,211,212,201,197,92,110,0,0,76,70,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,45,32,203,207,206,197,195,32,212,210,193,211,211,217,92,110,0,0,32,102,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,207,201,211,203,32,211,201,
    199,206,193,204,193,32,208,207,32,203,213,210,211,207,210,213,92,110,0,0,32,110,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,207,201,211,203,32,211,201,199,206,193,204,193,32,208,207,
    32,201,205,197,206,201,92,110,0,0,0,0,32,113,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,45,32,208,197,210,197,201,205,197,206,207,215,193,206,201,197,32,211,197,199,205,197,206,212,193,92,
    110,0,0,0,32,119,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,
    215,217,215,207,196,32,201,206,198,207,210,205,193,195,201,201,32,207,32,211,197,199,205,197,206,212,197,92,110,0,0,0,
    32,114,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,197,210,197,
    205,197,221,197,206,201,197,32,203,213,210,211,207,210,193,32,206,193,32,218,193,196,193,206,206,217,202,32,208,201,206,92,
    110,0,0,0,42,42,42,42,32,196,204,209,32,208,210,207,196,207,204,214,197,206,201,209,32,206,193,214,205,201,212,197,
    32,204,192,194,213,192,32,203,204,193,215,201,219,213,32,42,42,42,42,42,0,0,0,0,32,105,32,32,32,32,32,32,
    32,32,32,32,32,32,32,45,32,215,211,212,193,215,204,197,206,201,197,32,205,193,203,210,207,211,193,92,110,0,0,0,
    32,111,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,215,211,212,193,215,204,197,206,201,197,32,205,193,203,210,
    207,211,193,32,211,32,208,197,210,197,201,205,197,206,207,215,193,206,201,197,205,92,110,0,32,100,32,32,32,32,32,32,
    32,32,32,32,32,32,32,45,32,206,193,222,193,204,207,32,207,208,210,197,196,197,204,197,206,201,209,32,205,193,203,210,
    207,211,193,92,110,0,0,0,32,115,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,203,207,206,197,195,32,207,
    208,210,197,196,197,204,197,206,201,209,32,205,193,203,210,207,211,193,92,110,0,0,0,0,32,91,32,32,32,32,32,32,
    32,32,32,32,32,32,32,45,32,206,193,222,193,204,207,32,213,196,193,204,209,197,205,207,202,32,207,194,204,193,211,212,
    201,92,110,0,32,93,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,203,207,206,197,195,32,213,196,193,204,209,
    197,205,207,202,32,207,194,204,193,211,212,201,92,110,0,0,32,112,32,32,32,32,32,32,32,32,32,32,32,32,32,45,
    32,211,207,218,196,193,206,201,197,32,208,204,207,221,193,196,207,203,32,208,207,196,32,208,201,206,217,92,110,0,0,0,
    32,116,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,211,205,197,206,193,32,201,211,212,210,213,205,197,206,212,
    193,92,110,0,32,107,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,213,196,193,204,197,206,201,197,32,215,211,
    197,202,32,205,197,212,193,204,201,218,193,195,201,201,32,212,197,203,46,32,211,201,199,206,193,204,193,92,110,0,0,0,
    32,101,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,215,217,200,207,196,32,215,32,203,207,205,193,206,196,206,
    217,202,32,210,197,214,201,205,92,110,0,0,32,117,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,215,203,204,
    192,222,197,206,201,197,47,215,217,203,204,192,222,197,206,201,197,32,102,105,120,101,100,92,110,0,0,0,32,103,32,32,
    32,32,32,32,32,32,32,32,32,32,32,45,32,208,207,201,211,203,32,206,197,208,207,196,203,204,192,222,197,206,206,217,
    200,32,208,201,206,207,215,92,110,0,0,0,68,101,108,101,116,101,32,97,108,108,32,99,111,110,100,117,99,116,111,114,
    115,32,105,110,32,98,111,120,63,0,0,0,0,0,0,0,83,105,103,110,97,108,32,110,97,109,101,58,32,0,0,0,
    73,108,108,101,103,97,108,32,116,111,111,108,46,0,0,0,84,111,111,108,32,102,111,114,32,116,114,101,99,107,115,0,
    84,111,111,108,32,102,111,114,32,112,105,110,115,0,0,0,242,8,0,0,227,8,0,0,1,9,0,0,57,9,0,0,
    166,8,0,0,166,8,0,0,49,9,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    159,9,0,0,166,8,0,0,184,9,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,166,8,0,0,
    166,8,0,0,108,9,0,0,151,10,0,0,65,9,0,0,166,8,0,0,168,10,0,0,84,9,0,0,166,8,0,0,
    147,10,0,0,166,8,0,0,166,8,0,0,240,9,0,0,96,9,0,0,22,10,0,0,74,9,0,0,80,9,0,0,
    132,9,0,0,114,10,0,0,158,10,0,0,166,8,0,0,77,9,0,0,78,111,32,109,111,100,101,108,32,102,111,114,
    32,101,100,105,116,46,92,110,0,0,0,0,242,10,0,0,197,10,0,0,76,0,0,0,91,0,0,0,131,0,0,0,
    194,0,0,0,182,1,0,0,122,2,0,0,52,3,0,0,152,3,0,0,185,3,0,0,104,4,0,0,113,4,0,0,
    14,5,0,0,47,5,0,0,134,5,0,0,83,6,0,0,51,7,0,0,140,8,0,0,7,0,0,0,4,0,0,0,
    3,0,0,0,50,0,0,0);

  begin with Image do begin
    Name := 'pedEditor'; Path := Name+'.pas';
    Pool := 651; Procs := 19; Code := Procs;
    Multi := 2; Extra := 54;
    Globals := 21; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 671;
    Imports[1].Target := 859;
    Imports[2].Target := 846;
    Imports[3].Target := 848;
    Imports[4].Target := 847;
    Imports[5].Target := 852;
    Imports[6].Target := 669;
    Imports[7].Target := 739;
    Imports[8].Target := 740;
    Imports[9].Target := 668;
    Imports[10].Target := 670;
    Imports[11].Target := 667;
  end end;

procedure Run741(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B76, B90;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      76: goto B76;
      90: goto B90;
    else D.Trap('invalid continuation') end;
  B76:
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
    PC := 90;
    D.Invoke(D.Target(4),5);
    Exit;
  B90:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B91, B96, B97, B106, B110, B122;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      91: goto B91;
      96: goto B96;
      97: goto B97;
      106: goto B106;
      110: goto B110;
      122: goto B122;
    else D.Trap('invalid continuation') end;
  B91:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(97); goto B97 end else begin D.Step(96); goto B96 end;
  B96:
    D.ReturnFrame();
    Exit;
  B97:
    v1 := D.Pool()+3;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 106;
    D.Invoke(D.Target(4),5);
    Exit;
  B106:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Store(v1);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    PC := 122;
    D.Invoke(D.Target(2),14);
    Exit;
  B122:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(2),17);
    D.Words[D.ExternalAddress(D.Target(3),6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B131, B140, B141, B160, B174, B184, B193;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      131: goto B131;
      140: goto B140;
      141: goto B141;
      160: goto B160;
      174: goto B174;
      184: goto B184;
      193: goto B193;
    else D.Trap('invalid continuation') end;
  B131:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(141); goto B141 end else begin D.Step(140); goto B140 end;
  B140:
    D.ReturnFrame();
    Exit;
  B141:
    D.Words[D.ExternalAddress(D.Target(3),6)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(193); goto B193 end else begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Global(7)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(184); goto B184 end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.ExternalAddress(D.Target(3),6)] := v3;
    begin D.Step(184); goto B184 end;
  B184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(160); goto B160 end else begin D.Step(193); goto B193 end;
  B193:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B194, B215, B224, B243, B247, B301, B308, B326, B330, B348, B350, B355, B383, B385, B428, B430, B437;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      194: goto B194;
      215: goto B215;
      224: goto B224;
      243: goto B243;
      247: goto B247;
      301: goto B301;
      308: goto B308;
      326: goto B326;
      330: goto B330;
      348: goto B348;
      350: goto B350;
      355: goto B355;
      383: goto B383;
      385: goto B385;
      428: goto B428;
      430: goto B430;
      437: goto B437;
    else D.Trap('invalid continuation') end;
  B194:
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
    PC := 215;
    D.Invoke(D.Target(2),14);
    Exit;
  B215:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(247); goto B247 end else begin D.Step(224); goto B224 end;
  B224:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 199;
    v3 := D.Pool()+9;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(39);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 243;
    D.Invoke(D.Target(10),1);
    Exit;
  B243:
    D.Release(2);
    begin D.Step(430); goto B430 end;
  B247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),17);
    v3 := LongInt(Int64(v2) + (7));
    D.ForwardWords(v1,v3,4);
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 199;
    v7 := D.Pool()+19;
    D.ResultWord(v7);
    D.ResultWord(18);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.ExternalWord(D.Target(2),6);
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v11) * (25000));
    v13 := KronosDivide(v12,960,kdDiv);
    D.Words[D.Check(Int64(v8)+1)] := v13;
    v14 := D.ExternalWord(D.Target(2),6);
    D.Words[D.Check(Int64(v8)+2)] := v14;
    D.RestoreValues(v8);
    D.ResultWord(2);
    PC := 301;
    D.Invoke(D.Target(10),1);
    Exit;
  B301:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(2),13);
    if v1=0 then begin D.Step(330); goto B330 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 199;
    v3 := D.Pool()+24;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 326;
    D.Invoke(D.Target(10),2);
    Exit;
  B326:
    D.Release(2);
    begin D.Step(350); goto B350 end;
  B330:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 199;
    v3 := D.Pool()+26;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 348;
    D.Invoke(D.Target(10),2);
    Exit;
  B348:
    D.Release(2);
    begin D.Step(350); goto B350 end;
  B350:
    v1 := D.ExternalWord(D.Target(2),7);
    if v1=0 then begin D.Step(385); goto B385 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 199;
    v4 := D.Pool()+29;
    D.ResultWord(v4);
    D.ResultWord(19);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 383;
    D.Invoke(D.Target(10),2);
    Exit;
  B383:
    D.Release(3);
    begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 199;
    v4 := D.Pool()+34;
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.ExternalWord(D.Target(2),4);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.ExternalWord(D.Target(2),5);
    D.Words[D.Check(Int64(v5)+3)] := v9;
    D.RestoreValues(v5);
    D.ResultWord(3);
    PC := 428;
    D.Invoke(D.Target(10),2);
    Exit;
  B428:
    D.Release(6);
    begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(199);
    PC := 437;
    D.Invoke(D.Target(4),5);
    Exit;
  B437:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B438, B447, B448, B464, B475, B510, B513, B522, B523, B536, B543, B550, B570, B575, B580, B589, B593, B598, B608, B610, B615, B623, B624, B633;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      438: goto B438;
      447: goto B447;
      448: goto B448;
      464: goto B464;
      475: goto B475;
      510: goto B510;
      513: goto B513;
      522: goto B522;
      523: goto B523;
      536: goto B536;
      543: goto B543;
      550: goto B550;
      570: goto B570;
      575: goto B575;
      580: goto B580;
      589: goto B589;
      593: goto B593;
      598: goto B598;
      608: goto B608;
      610: goto B610;
      615: goto B615;
      623: goto B623;
      624: goto B624;
      633: goto B633;
    else D.Trap('invalid continuation') end;
  B438:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(448); goto B448 end else begin D.Step(447); goto B447 end;
  B447:
    D.ReturnFrame();
    Exit;
  B448:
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
    PC := 464;
    D.Invoke(D.Target(2),14);
    Exit;
  B464:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(2),17);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(633); goto B633 end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(2),4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(2),5);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(2),6);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.ExternalWord(D.Target(2),13);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.ExternalWord(D.Target(2),8);
    D.Words[D.Check(D.Frame^+12)] := v8;
    PC := 510;
    D.Invoke(D.Target(4),3);
    Exit;
  B510:
    PC := 513;
    D.Invoke(D.Target(8),7);
    Exit;
  B513:
    v1 := D.Pool()+39;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 522;
    D.Invoke(D.Target(9),1);
    Exit;
  B522:
    PC := 523;
    D.Enter(4,D.Frame^);
    Exit;
  B523:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 536;
    D.Invoke(D.Target(4),1);
    Exit;
  B536:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(633); goto B633 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(3),6);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(633); goto B633 end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(2),9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(2),11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(2),10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(2),12)] := v4;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(580); goto B580 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 580;
    D.Invoke(D.Target(2),11);
    Exit;
  B580:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(570); goto B570 end else begin D.Step(589); goto B589 end;
  B589:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(624); goto B624 end else begin D.Step(598); goto B598 end;
  B598:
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
    PC := 608;
    D.Invoke(D.Target(2),10);
    Exit;
  B608:
    v1 := D.Argument();
    if v1=0 then begin D.Step(624); goto B624 end else begin D.Step(610); goto B610 end;
  B610:
    v1 := D.Pool()+43;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 615;
    D.Enter(2,D.Frame^);
    Exit;
  B615:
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
    PC := 623;
    D.Invoke(D.Target(2),10);
    Exit;
  B623:
    v1 := D.Argument();
    begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(593); goto B593 end else begin D.Step(633); goto B633 end;
  B633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B634, B656, B657, B663, B666, B688, B691, B722, B753, B784, B815, B819;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      634: goto B634;
      656: goto B656;
      657: goto B657;
      663: goto B663;
      666: goto B666;
      688: goto B688;
      691: goto B691;
      722: goto B722;
      753: goto B753;
      784: goto B784;
      815: goto B815;
      819: goto B819;
    else D.Trap('invalid continuation') end;
  B634:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+47;
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(657); goto B657 end else begin D.Step(656); goto B656 end;
  B656:
    D.ReturnFrame();
    Exit;
  B657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(666); goto B666 end else begin D.Step(663); goto B663 end;
  B663:
    D.Trap('TRAP 72');
    Exit;
  B666:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := v12 and (3);
    v14 := Ord((v13>=0) and (v13<=3));
    D.ResultWord(v13);
    if v14=0 then begin D.Step(815); goto B815 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*5);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v2) + (v8));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (10));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Check(Int64(v13)+Int64(v15)*5);
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v11) + (v17));
    D.Words[D.Check(Int64(v10)+0)] := v18;
    D.ReturnFrame();
    Exit;
  B722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*5);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v2) + (v8));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (10));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Check(Int64(v13)+Int64(v15)*5);
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v11) - (v17));
    D.Words[D.Check(Int64(v10)+0)] := v18;
    D.ReturnFrame();
    Exit;
  B753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*5);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v2) - (v8));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (10));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Check(Int64(v13)+Int64(v15)*5);
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v11) - (v17));
    D.Words[D.Check(Int64(v10)+0)] := v18;
    D.ReturnFrame();
    Exit;
  B784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*5);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v2) - (v8));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (10));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Check(Int64(v13)+Int64(v15)*5);
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v11) + (v17));
    D.Words[D.Check(Int64(v10)+0)] := v18;
    D.ReturnFrame();
    Exit;
  B815:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B819:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B820, B831, B839, B842, B890, B918;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      820: goto B820;
      831: goto B831;
      839: goto B839;
      842: goto B842;
      890: goto B890;
      918: goto B918;
    else D.Trap('invalid continuation') end;
  B820:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 831;
    D.Enter(7,D.Frame^);
    Exit;
  B831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(842); goto B842 end else begin D.Step(839); goto B839 end;
  B839:
    D.Trap('TRAP 72');
    Exit;
  B842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.ExternalAddress(D.Target(2),9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.ExternalWord(D.Target(6),2);
    v10 := D.Words[D.Global(6)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.ExternalAddress(D.Target(2),10)] := v14;
    v15 := D.ExternalWord(D.Target(2),9);
    D.Words[D.ExternalAddress(D.Target(2),11)] := v15;
    v16 := D.ExternalWord(D.Target(2),10);
    D.Words[D.ExternalAddress(D.Target(2),12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v17);
    PC := 890;
    D.Invoke(D.Target(2),13);
    Exit;
  B890:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.ExternalWord(D.Target(6),2);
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
    PC := 918;
    D.Invoke(D.Target(2),12);
    Exit;
  B918:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B920, B927, B933, B934;
  var v1, v2: LongInt;
  begin
    case PC of
      920: goto B920;
      927: goto B927;
      933: goto B933;
      934: goto B934;
    else D.Trap('invalid continuation') end;
  B920:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(934); goto B934 end else begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 933;
    D.Enter(2,D.Frame^);
    Exit;
  B933:
    D.ReturnFrame();
    Exit;
  B934:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(12),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(12),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(12),2)] := 1;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B953, B959, B960, B975, B1050, B1064, B1069, B1074, B1098, B1100, B1105, B1106, B1115;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      953: goto B953;
      959: goto B959;
      960: goto B960;
      975: goto B975;
      1050: goto B1050;
      1064: goto B1064;
      1069: goto B1069;
      1074: goto B1074;
      1098: goto B1098;
      1100: goto B1100;
      1105: goto B1105;
      1106: goto B1106;
      1115: goto B1115;
    else D.Trap('invalid continuation') end;
  B953:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(960); goto B960 end else begin D.Step(959); goto B959 end;
  B959:
    D.ReturnFrame();
    Exit;
  B960:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 975;
    D.Invoke(D.Target(4),4);
    Exit;
  B975:
    v1 := D.ExternalWord(D.Target(12),7);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.ExternalAddress(D.Target(2),9)] := v7;
    v8 := D.ExternalWord(D.Target(12),8);
    v9 := D.ExternalWord(D.Target(6),2);
    v10 := D.Words[D.Global(5)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.ExternalAddress(D.Target(2),10)] := v14;
    v15 := D.ExternalWord(D.Target(3),3);
    v16 := D.ExternalWord(D.Target(6),2);
    v17 := D.Words[D.Global(5)];
    if (v17<0) or (v17>31) then D.Trap('range');
    v18 := LongInt(Cardinal(v17) shl (3 and 31));
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := LongInt(Int64(v15) + (v20));
    D.Words[D.ExternalAddress(D.Target(2),11)] := v21;
    v22 := D.ExternalWord(D.Target(3),4);
    v23 := D.ExternalWord(D.Target(6),2);
    v24 := D.Words[D.Global(5)];
    if (v24<0) or (v24>31) then D.Trap('range');
    v25 := LongInt(Cardinal(v24) shl (3 and 31));
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Words[D.Check(Int64(v26)+4)];
    v28 := LongInt(Int64(v22) + (v27));
    D.Words[D.ExternalAddress(D.Target(2),12)] := v28;
    v29 := D.Words[D.Global(2)];
    if v29=0 then begin D.Step(1106); goto B1106 end else begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1074); goto B1074 end else begin D.Step(1064); goto B1064 end;
  B1064:
    v1 := D.Pool()+56;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1069;
    D.Enter(2,D.Frame^);
    Exit;
  B1069:
    D.Words[D.ExternalAddress(D.Target(12),2)] := 0;
    D.ReturnFrame();
    Exit;
  B1074:
    v1 := D.ExternalWord(D.Target(6),2);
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
    PC := 1098;
    D.Invoke(D.Target(2),10);
    Exit;
  B1098:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1115); goto B1115 end else begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1105;
    D.Enter(2,D.Frame^);
    Exit;
  B1105:
    D.ReturnFrame();
    Exit;
  B1106:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1115;
    D.Invoke(D.Target(2),11);
    Exit;
  B1115:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(12),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(12),8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1128, B1131, B1132;
  var v1: LongInt;
  begin
    case PC of
      1128: goto B1128;
      1131: goto B1131;
      1132: goto B1132;
    else D.Trap('invalid continuation') end;
  B1128:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1131); goto B1131 end;
  B1131:
    PC := 1132;
    D.Enter(10,D.Frame^);
    Exit;
  B1132:
    D.Words[D.ExternalAddress(D.Target(12),2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1137, B1143, B1144, B1145, B1154, B1161, B1163, B1164, B1215, B1229, B1234, B1239, B1271, B1273, B1278, B1279, B1285;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1137: goto B1137;
      1143: goto B1143;
      1144: goto B1144;
      1145: goto B1145;
      1154: goto B1154;
      1161: goto B1161;
      1163: goto B1163;
      1164: goto B1164;
      1215: goto B1215;
      1229: goto B1229;
      1234: goto B1234;
      1239: goto B1239;
      1271: goto B1271;
      1273: goto B1273;
      1278: goto B1278;
      1279: goto B1279;
      1285: goto B1285;
    else D.Trap('invalid continuation') end;
  B1137:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1143); goto B1143 end;
  B1143:
    D.ReturnFrame();
    Exit;
  B1144:
    PC := 1145;
    D.Enter(10,D.Frame^);
    Exit;
  B1145:
    v1 := D.ExternalWord(D.Target(12),7);
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1161); goto B1161 end end else begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.ExternalWord(D.Target(12),8);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1163); goto B1163 end;
  B1163:
    D.ReturnFrame();
    Exit;
  B1164:
    v1 := D.ExternalWord(D.Target(12),7);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.ExternalAddress(D.Target(2),9)] := v7;
    v8 := D.ExternalWord(D.Target(12),8);
    v9 := D.ExternalWord(D.Target(6),2);
    v10 := D.Words[D.Global(5)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.ExternalAddress(D.Target(2),10)] := v14;
    v15 := D.ExternalWord(D.Target(2),9);
    D.Words[D.ExternalAddress(D.Target(2),11)] := v15;
    v16 := D.ExternalWord(D.Target(2),10);
    D.Words[D.ExternalAddress(D.Target(2),12)] := v16;
    v17 := D.Words[D.Global(2)];
    if v17=0 then begin D.Step(1279); goto B1279 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1239); goto B1239 end else begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1234;
    D.Enter(2,D.Frame^);
    Exit;
  B1234:
    D.Words[D.ExternalAddress(D.Target(12),2)] := 0;
    D.ReturnFrame();
    Exit;
  B1239:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.ExternalWord(D.Target(6),2);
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
    PC := 1271;
    D.Invoke(D.Target(2),12);
    Exit;
  B1271:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1285); goto B1285 end else begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Pool()+68;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1278;
    D.Enter(2,D.Frame^);
    Exit;
  B1278:
    D.ReturnFrame();
    Exit;
  B1279:
    v1 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    PC := 1285;
    D.Invoke(D.Target(2),13);
    Exit;
  B1285:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := LongInt(Int64(1) - (v1));
    D.Words[D.ExternalAddress(D.Target(3),2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1294, B1301, B1307, B1308;
  var v1, v2: LongInt;
  begin
    case PC of
      1294: goto B1294;
      1301: goto B1301;
      1307: goto B1307;
      1308: goto B1308;
    else D.Trap('invalid continuation') end;
  B1294:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1308); goto B1308 end else begin D.Step(1301); goto B1301 end;
  B1301:
    v1 := D.Pool()+72;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1307;
    D.Enter(2,D.Frame^);
    Exit;
  B1307:
    D.ReturnFrame();
    Exit;
  B1308:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(12),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(12),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(12),2)] := 1;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1327, B1336, B1337, B1344, B1350, B1351, B1354, B1357, B1374, B1379, B1386, B1392, B1393, B1399, B1405, B1408, B1411, B1413;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1327: goto B1327;
      1336: goto B1336;
      1337: goto B1337;
      1344: goto B1344;
      1350: goto B1350;
      1351: goto B1351;
      1354: goto B1354;
      1357: goto B1357;
      1374: goto B1374;
      1379: goto B1379;
      1386: goto B1386;
      1392: goto B1392;
      1393: goto B1393;
      1399: goto B1399;
      1405: goto B1405;
      1408: goto B1408;
      1411: goto B1411;
      1413: goto B1413;
    else D.Trap('invalid continuation') end;
  B1327:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1336); goto B1336 end;
  B1336:
    PC := 1337;
    D.Enter(3,D.Frame^);
    Exit;
  B1337:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Pool()+77;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1350;
    D.Enter(2,D.Frame^);
    Exit;
  B1350:
    D.ReturnFrame();
    Exit;
  B1351:
    PC := 1354;
    D.Invoke(D.Target(4),3);
    Exit;
  B1354:
    PC := 1357;
    D.Invoke(D.Target(8),7);
    Exit;
  B1357:
    v1 := D.Pool()+82;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(3),6);
    v4 := LongInt(Int64(v3) + (7));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1374;
    D.Invoke(D.Target(8),1);
    Exit;
  B1374:
    D.Release(1);
    PC := 1379;
    D.Invoke(D.Target(8),11);
    Exit;
  B1379:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 <> 121);
    if v2=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1386); goto B1386 end;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 89);
    if v2=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1392); goto B1392 end;
  B1392:
    D.ReturnFrame();
    Exit;
  B1393:
    v1 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v1);
    PC := 1399;
    D.Invoke(D.Target(2),1);
    Exit;
  B1399:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1405); goto B1405 end;
  B1405:
    PC := 1408;
    D.Invoke(D.Target(2),5);
    Exit;
  B1408:
    PC := 1411;
    D.Invoke(D.Target(2),2);
    Exit;
  B1411:
    begin D.Step(1399); goto B1399 end;
  B1413:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1414, B1435, B1438, B1450, B1478, B1506, B1517, B1521, B1532, B1537, B1546, B1547, B1558, B1569, B1588, B1596, B1607, B1610, B1613, B1615;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1414: goto B1414;
      1435: goto B1435;
      1438: goto B1438;
      1450: goto B1450;
      1478: goto B1478;
      1506: goto B1506;
      1517: goto B1517;
      1521: goto B1521;
      1532: goto B1532;
      1537: goto B1537;
      1546: goto B1546;
      1547: goto B1547;
      1558: goto B1558;
      1569: goto B1569;
      1588: goto B1588;
      1596: goto B1596;
      1607: goto B1607;
      1610: goto B1610;
      1613: goto B1613;
      1615: goto B1615;
    else D.Trap('invalid continuation') end;
  B1414:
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
    PC := 1435;
    D.Invoke(D.Target(8),2);
    Exit;
  B1435:
    PC := 1438;
    D.Invoke(D.Target(8),7);
    Exit;
  B1438:
    v1 := D.Pool()+89;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1450;
    D.Invoke(D.Target(8),1);
    Exit;
  B1450:
    D.Release(1);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+90;
    D.ResultWord(v4);
    D.ResultWord(8);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1478;
    D.Invoke(D.Target(10),1);
    Exit;
  B1478:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+93;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1506;
    D.Invoke(D.Target(10),1);
    Exit;
  B1506:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1517;
    D.Invoke(D.Target(9),1);
    Exit;
  B1517:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1521); goto B1521 end;
  B1521:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1521); goto B1521 end;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1547); goto B1547 end else begin D.Step(1546); goto B1546 end;
  B1546:
    D.ReturnFrame();
    Exit;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 48);
    if v4=0 then begin D.Step(1588); goto B1588 end else begin D.Step(1558); goto B1558 end;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(1588); goto B1588 end else begin D.Step(1569); goto B1569 end;
  B1569:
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
    begin D.Step(1547); goto B1547 end;
  B1588:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1615); goto B1615 end else begin D.Step(1596); goto B1596 end;
  B1596:
    v1 := D.Pool()+94;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1607;
    D.Invoke(D.Target(8),1);
    Exit;
  B1607:
    PC := 1610;
    D.Invoke(D.Target(8),7);
    Exit;
  B1610:
    PC := 1613;
    D.Invoke(D.Target(8),11);
    Exit;
  B1613:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.ReturnFrame();
    Exit;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1619, B1637, B1648, B1658, B1666, B1674, B1686, B1701, B1710, B1719, B1724, B1733, B1742, B1746, B1751, B1757, B1775, B1789, B1802, B1807, B1810, B1823, B1828, B1829, B1842;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1619: goto B1619;
      1637: goto B1637;
      1648: goto B1648;
      1658: goto B1658;
      1666: goto B1666;
      1674: goto B1674;
      1686: goto B1686;
      1701: goto B1701;
      1710: goto B1710;
      1719: goto B1719;
      1724: goto B1724;
      1733: goto B1733;
      1742: goto B1742;
      1746: goto B1746;
      1751: goto B1751;
      1757: goto B1757;
      1775: goto B1775;
      1789: goto B1789;
      1802: goto B1802;
      1807: goto B1807;
      1810: goto B1810;
      1823: goto B1823;
      1828: goto B1828;
      1829: goto B1829;
      1842: goto B1842;
    else D.Trap('invalid continuation') end;
  B1619:
    D.Reserve(8);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v3;
    PC := 1637;
    D.Invoke(D.Target(4),3);
    Exit;
  B1637:
    v1 := D.Pool()+99;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1648;
    D.Invoke(D.Target(9),1);
    Exit;
  B1648:
    v1 := D.Pool()+105;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1658;
    D.Invoke(D.Target(8),1);
    Exit;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1666;
    D.Invoke(D.Target(7),10);
    Exit;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+106;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1674); goto B1674 end;
  B1674:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1719); goto B1719 end else begin D.Step(1686); goto B1686 end;
  B1686:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1710); goto B1710 end else begin D.Step(1701); goto B1701 end;
  B1701:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(1710); goto B1710 end;
  B1710:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1686); goto B1686 end else begin D.Step(1719); goto B1719 end;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1810); goto B1810 end else begin D.Step(1724); goto B1724 end;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1733;
    D.Invoke(D.Target(7),10);
    Exit;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1742;
    D.Invoke(D.Target(10),3);
    Exit;
  B1742:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1746); goto B1746 end;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1751); goto B1751 end;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1757); goto B1757 end;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*3);
    v6 := D.ExternalAddress(D.Target(3),3);
    v7 := D.ExternalAddress(D.Target(3),4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1775;
    D.Enter(7,D.Frame^);
    Exit;
  B1775:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(4),4)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(4),5)] := v2;
    begin D.Step(1829); goto B1829 end;
  B1789:
    v1 := D.Pool()+107;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1802;
    D.Invoke(D.Target(8),1);
    Exit;
  B1802:
    D.Release(1);
    PC := 1807;
    D.Invoke(D.Target(8),11);
    Exit;
  B1807:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1829); goto B1829 end;
  B1810:
    v1 := D.Pool()+116;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1823;
    D.Invoke(D.Target(8),1);
    Exit;
  B1823:
    D.Release(1);
    PC := 1828;
    D.Invoke(D.Target(8),11);
    Exit;
  B1828:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1842;
    D.Invoke(D.Target(4),1);
    Exit;
  B1842:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1843, B1846, B1857, B1868, B1879, B1890, B1901, B1912, B1923, B1934, B1945, B1956, B1967, B1978, B1989, B2000, B2011, B2022, B2033, B2044, B2047, B2052, B2055, B2066, B2077, B2088, B2099, B2110, B2121, B2132, B2143, B2154, B2165, B2176, B2187;
  var v1, v2: LongInt;
  begin
    case PC of
      1843: goto B1843;
      1846: goto B1846;
      1857: goto B1857;
      1868: goto B1868;
      1879: goto B1879;
      1890: goto B1890;
      1901: goto B1901;
      1912: goto B1912;
      1923: goto B1923;
      1934: goto B1934;
      1945: goto B1945;
      1956: goto B1956;
      1967: goto B1967;
      1978: goto B1978;
      1989: goto B1989;
      2000: goto B2000;
      2011: goto B2011;
      2022: goto B2022;
      2033: goto B2033;
      2044: goto B2044;
      2047: goto B2047;
      2052: goto B2052;
      2055: goto B2055;
      2066: goto B2066;
      2077: goto B2077;
      2088: goto B2088;
      2099: goto B2099;
      2110: goto B2110;
      2121: goto B2121;
      2132: goto B2132;
      2143: goto B2143;
      2154: goto B2154;
      2165: goto B2165;
      2176: goto B2176;
      2187: goto B2187;
    else D.Trap('invalid continuation') end;
  B1843:
    PC := 1846;
    D.Invoke(D.Target(8),9);
    Exit;
  B1846:
    v1 := D.Pool()+125;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1857;
    D.Invoke(D.Target(8),1);
    Exit;
  B1857:
    v1 := D.Pool()+137;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1868;
    D.Invoke(D.Target(8),1);
    Exit;
  B1868:
    v1 := D.Pool()+148;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1879;
    D.Invoke(D.Target(8),1);
    Exit;
  B1879:
    v1 := D.Pool()+162;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1890;
    D.Invoke(D.Target(8),1);
    Exit;
  B1890:
    v1 := D.Pool()+176;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1901;
    D.Invoke(D.Target(8),1);
    Exit;
  B1901:
    v1 := D.Pool()+194;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1912;
    D.Invoke(D.Target(8),1);
    Exit;
  B1912:
    v1 := D.Pool()+206;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1923;
    D.Invoke(D.Target(8),1);
    Exit;
  B1923:
    v1 := D.Pool()+218;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1934;
    D.Invoke(D.Target(8),1);
    Exit;
  B1934:
    v1 := D.Pool()+229;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1945;
    D.Invoke(D.Target(8),1);
    Exit;
  B1945:
    v1 := D.Pool()+243;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1956;
    D.Invoke(D.Target(8),1);
    Exit;
  B1956:
    v1 := D.Pool()+255;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1967;
    D.Invoke(D.Target(8),1);
    Exit;
  B1967:
    v1 := D.Pool()+268;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1978;
    D.Invoke(D.Target(8),1);
    Exit;
  B1978:
    v1 := D.Pool()+279;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1989;
    D.Invoke(D.Target(8),1);
    Exit;
  B1989:
    v1 := D.Pool()+293;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2000;
    D.Invoke(D.Target(8),1);
    Exit;
  B2000:
    v1 := D.Pool()+307;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2011;
    D.Invoke(D.Target(8),1);
    Exit;
  B2011:
    v1 := D.Pool()+321;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(57);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2022;
    D.Invoke(D.Target(8),1);
    Exit;
  B2022:
    v1 := D.Pool()+336;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(65);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2033;
    D.Invoke(D.Target(8),1);
    Exit;
  B2033:
    v1 := D.Pool()+353;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2044;
    D.Invoke(D.Target(8),1);
    Exit;
  B2044:
    PC := 2047;
    D.Invoke(D.Target(8),11);
    Exit;
  B2047:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    PC := 2052;
    D.Invoke(D.Target(8),9);
    Exit;
  B2052:
    PC := 2055;
    D.Invoke(D.Target(8),8);
    Exit;
  B2055:
    v1 := D.Pool()+366;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2066;
    D.Invoke(D.Target(8),1);
    Exit;
  B2066:
    v1 := D.Pool()+376;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2077;
    D.Invoke(D.Target(8),1);
    Exit;
  B2077:
    v1 := D.Pool()+390;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2088;
    D.Invoke(D.Target(8),1);
    Exit;
  B2088:
    v1 := D.Pool()+402;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2099;
    D.Invoke(D.Target(8),1);
    Exit;
  B2099:
    v1 := D.Pool()+414;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2110;
    D.Invoke(D.Target(8),1);
    Exit;
  B2110:
    v1 := D.Pool()+425;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2121;
    D.Invoke(D.Target(8),1);
    Exit;
  B2121:
    v1 := D.Pool()+436;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2132;
    D.Invoke(D.Target(8),1);
    Exit;
  B2132:
    v1 := D.Pool()+448;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2143;
    D.Invoke(D.Target(8),1);
    Exit;
  B2143:
    v1 := D.Pool()+457;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(57);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2154;
    D.Invoke(D.Target(8),1);
    Exit;
  B2154:
    v1 := D.Pool()+472;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2165;
    D.Invoke(D.Target(8),1);
    Exit;
  B2165:
    v1 := D.Pool()+483;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2176;
    D.Invoke(D.Target(8),1);
    Exit;
  B2176:
    v1 := D.Pool()+495;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2187;
    D.Invoke(D.Target(8),1);
    Exit;
  B2187:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2188, B2214, B2217, B2222, B2225, B2227, B2242, B2244, B2259, B2262, B2272, B2275, B2280, B2281, B2287, B2288, B2290, B2295, B2296, B2302, B2303, B2305, B2310, B2311, B2312, B2314, B2320, B2324, B2326, B2332, B2336, B2338, B2350, B2353, B2358, B2359, B2361, B2366, B2367, B2369, B2374, B2375, B2376, B2378, B2379, B2381, B2382, B2384, B2386, B2388, B2398, B2400, B2410, B2412, B2417, B2418, B2436, B2441, B2461, B2463, B2468, B2469, B2488, B2494, B2507, B2510, B2517, B2533, B2541, B2544, B2549, B2550, B2553, B2556, B2565, B2566, B2579, B2582, B2596, B2601, B2604, B2617, B2636, B2653, B2662, B2671, B2674, B2677, B2684, B2691, B2704, B2707, B2708, B2711, B2716, B2717;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2188: goto B2188;
      2214: goto B2214;
      2217: goto B2217;
      2222: goto B2222;
      2225: goto B2225;
      2227: goto B2227;
      2242: goto B2242;
      2244: goto B2244;
      2259: goto B2259;
      2262: goto B2262;
      2272: goto B2272;
      2275: goto B2275;
      2280: goto B2280;
      2281: goto B2281;
      2287: goto B2287;
      2288: goto B2288;
      2290: goto B2290;
      2295: goto B2295;
      2296: goto B2296;
      2302: goto B2302;
      2303: goto B2303;
      2305: goto B2305;
      2310: goto B2310;
      2311: goto B2311;
      2312: goto B2312;
      2314: goto B2314;
      2320: goto B2320;
      2324: goto B2324;
      2326: goto B2326;
      2332: goto B2332;
      2336: goto B2336;
      2338: goto B2338;
      2350: goto B2350;
      2353: goto B2353;
      2358: goto B2358;
      2359: goto B2359;
      2361: goto B2361;
      2366: goto B2366;
      2367: goto B2367;
      2369: goto B2369;
      2374: goto B2374;
      2375: goto B2375;
      2376: goto B2376;
      2378: goto B2378;
      2379: goto B2379;
      2381: goto B2381;
      2382: goto B2382;
      2384: goto B2384;
      2386: goto B2386;
      2388: goto B2388;
      2398: goto B2398;
      2400: goto B2400;
      2410: goto B2410;
      2412: goto B2412;
      2417: goto B2417;
      2418: goto B2418;
      2436: goto B2436;
      2441: goto B2441;
      2461: goto B2461;
      2463: goto B2463;
      2468: goto B2468;
      2469: goto B2469;
      2488: goto B2488;
      2494: goto B2494;
      2507: goto B2507;
      2510: goto B2510;
      2517: goto B2517;
      2533: goto B2533;
      2541: goto B2541;
      2544: goto B2544;
      2549: goto B2549;
      2550: goto B2550;
      2553: goto B2553;
      2556: goto B2556;
      2565: goto B2565;
      2566: goto B2566;
      2579: goto B2579;
      2582: goto B2582;
      2596: goto B2596;
      2601: goto B2601;
      2604: goto B2604;
      2617: goto B2617;
      2636: goto B2636;
      2653: goto B2653;
      2662: goto B2662;
      2671: goto B2671;
      2674: goto B2674;
      2677: goto B2677;
      2684: goto B2684;
      2691: goto B2691;
      2704: goto B2704;
      2707: goto B2707;
      2708: goto B2708;
      2711: goto B2711;
      2716: goto B2716;
      2717: goto B2717;
    else D.Trap('invalid continuation') end;
  B2188:
    D.Reserve(8);
    v1 := D.Pool()+532;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Pool()+535;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.ExternalAddress(D.Target(3),2)] := 0;
    D.Words[D.ExternalAddress(D.Target(12),2)] := 0;
    D.Words[D.ExternalAddress(D.Target(3),6)] := 2147483520;
    D.Words[D.ExternalAddress(D.Target(12),3)] := 0;
    begin D.Step(2214); goto B2214 end;
  B2214:
    PC := 2217;
    D.Invoke(D.Target(3),1);
    Exit;
  B2217:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2225); goto B2225 end end else begin D.Step(2222); goto B2222 end;
  B2222:
    v1 := D.ExternalWord(D.Target(12),3);
    D.ResultWord(v1);
    begin D.Step(2225); goto B2225 end;
  B2225:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2244); goto B2244 end else begin D.Step(2227); goto B2227 end;
  B2227:
    v1 := D.ExternalWord(D.Target(12),7);
    v2 := D.ExternalWord(D.Target(12),8);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2242;
    D.Invoke(D.Target(4),4);
    Exit;
  B2242:
    begin D.Step(2259); goto B2259 end;
  B2244:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2259;
    D.Invoke(D.Target(4),4);
    Exit;
  B2259:
    PC := 2262;
    D.Invoke(D.Target(12),1);
    Exit;
  B2262:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := LongInt(Int64(v1) - (136));
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2314); goto B2314 end else begin D.Step(2272); goto B2272 end;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2275:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2281); goto B2281 end else begin D.Step(2280); goto B2280 end;
  B2280:
    PC := 2281;
    D.Enter(11,D.Frame^);
    Exit;
  B2281:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2287); goto B2287 end;
  B2287:
    PC := 2288;
    D.Enter(9,D.Frame^);
    Exit;
  B2288:
    begin D.Step(2214); goto B2214 end;
  B2290:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2296); goto B2296 end else begin D.Step(2295); goto B2295 end;
  B2295:
    PC := 2296;
    D.Enter(11,D.Frame^);
    Exit;
  B2296:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2302); goto B2302 end;
  B2302:
    PC := 2303;
    D.Enter(13,D.Frame^);
    Exit;
  B2303:
    begin D.Step(2214); goto B2214 end;
  B2305:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2310); goto B2310 end;
  B2310:
    PC := 2311;
    D.Enter(10,D.Frame^);
    Exit;
  B2311:
    PC := 2312;
    D.Enter(12,D.Frame^);
    Exit;
  B2312:
    begin D.Step(2214); goto B2214 end;
  B2314:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2324); goto B2324 end end else begin D.Step(2320); goto B2320 end;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 126);
    D.ResultWord(v2);
    begin D.Step(2324); goto B2324 end;
  B2324:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2336); goto B2336 end end else begin D.Step(2326); goto B2326 end;
  B2326:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 160);
    if v2=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2336); goto B2336 end;
  B2336:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2338); goto B2338 end;
  B2338:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (10));
    v3 := Ord((v2>=0) and (v2<=109));
    D.ResultWord(v2);
    if v3=0 then begin PC := 2753; Exit end else begin D.Step(2350); goto B2350 end;
  B2350:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2353:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2358); goto B2358 end;
  B2358:
    PC := 2359;
    D.Enter(10,D.Frame^);
    Exit;
  B2359:
    begin D.Step(2214); goto B2214 end;
  B2361:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2366); goto B2366 end;
  B2366:
    PC := 2367;
    D.Enter(11,D.Frame^);
    Exit;
  B2367:
    begin D.Step(2214); goto B2214 end;
  B2369:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2375); goto B2375 end else begin D.Step(2374); goto B2374 end;
  B2374:
    PC := 2375;
    D.Enter(11,D.Frame^);
    Exit;
  B2375:
    PC := 2376;
    D.Enter(3,D.Frame^);
    Exit;
  B2376:
    begin D.Step(2214); goto B2214 end;
  B2378:
    PC := 2379;
    D.Enter(6,D.Frame^);
    Exit;
  B2379:
    begin D.Step(2214); goto B2214 end;
  B2381:
    PC := 2382;
    D.Enter(5,D.Frame^);
    Exit;
  B2382:
    begin D.Step(2214); goto B2214 end;
  B2384:
    PC := 2386;
    D.Enter(16,D.Frame^);
    Exit;
  B2386:
    begin D.Step(2214); goto B2214 end;
  B2388:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2398;
    D.Invoke(D.Target(5),2);
    Exit;
  B2398:
    begin D.Step(2214); goto B2214 end;
  B2400:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2410;
    D.Invoke(D.Target(5),3);
    Exit;
  B2410:
    begin D.Step(2214); goto B2214 end;
  B2412:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2418); goto B2418 end else begin D.Step(2417); goto B2417 end;
  B2417:
    PC := 2418;
    D.Enter(11,D.Frame^);
    Exit;
  B2418:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(12),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(12),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(12),3)] := 1;
    begin D.Step(2214); goto B2214 end;
  B2436:
    v1 := D.ExternalWord(D.Target(12),3);
    if v1=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2441); goto B2441 end;
  B2441:
    D.Words[D.ExternalAddress(D.Target(12),3)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(12),7);
    v3 := D.ExternalWord(D.Target(12),8);
    v4 := D.ExternalWord(D.Target(3),3);
    v5 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2461;
    D.Invoke(D.Target(5),1);
    Exit;
  B2461:
    begin D.Step(2214); goto B2214 end;
  B2463:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2469); goto B2469 end else begin D.Step(2468); goto B2468 end;
  B2468:
    PC := 2469;
    D.Enter(11,D.Frame^);
    Exit;
  B2469:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.ExternalAddress(D.Target(12),7)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.ExternalAddress(D.Target(12),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(12),3)] := 1;
    begin D.Step(2214); goto B2214 end;
  B2488:
    v1 := D.ExternalWord(D.Target(12),3);
    if v1=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2494); goto B2494 end;
  B2494:
    D.Words[D.ExternalAddress(D.Target(12),3)] := 0;
    v1 := D.Pool()+507;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 2507;
    D.Invoke(D.Target(4),5);
    Exit;
  B2507:
    PC := 2510;
    D.Invoke(D.Target(8),11);
    Exit;
  B2510:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(2533); goto B2533 end else begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(12),7);
    v3 := D.ExternalWord(D.Target(12),8);
    v4 := D.ExternalWord(D.Target(3),3);
    v5 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2533;
    D.Invoke(D.Target(5),4);
    Exit;
  B2533:
    v1 := D.Pool()+515;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2541;
    D.Invoke(D.Target(4),5);
    Exit;
  B2541:
    begin D.Step(2214); goto B2214 end;
  B2544:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2550); goto B2550 end else begin D.Step(2549); goto B2549 end;
  B2549:
    PC := 2550;
    D.Enter(11,D.Frame^);
    Exit;
  B2550:
    PC := 2553;
    D.Invoke(D.Target(4),3);
    Exit;
  B2553:
    PC := 2556;
    D.Invoke(D.Target(8),7);
    Exit;
  B2556:
    v1 := D.Pool()+516;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 2565;
    D.Invoke(D.Target(9),1);
    Exit;
  B2565:
    PC := 2566;
    D.Enter(4,D.Frame^);
    Exit;
  B2566:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2579;
    D.Invoke(D.Target(4),1);
    Exit;
  B2579:
    begin D.Step(2214); goto B2214 end;
  B2582:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2596); goto B2596 end;
  B2596:
    v1 := D.Pool()+520;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 2601;
    D.Enter(2,D.Frame^);
    Exit;
  B2601:
    begin D.Step(2214); goto B2214 end;
  B2604:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2617); goto B2617 end;
  B2617:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2662); goto B2662 end else begin D.Step(2636); goto B2636 end;
  B2636:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) + (9));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    D.ResultWord(v7);
    PC := 2653;
    D.Enter(8,D.Frame^);
    Exit;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2636); goto B2636 end else begin D.Step(2662); goto B2662 end;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2617); goto B2617 end else begin D.Step(2671); goto B2671 end;
  B2671:
    begin D.Step(2214); goto B2214 end;
  B2674:
    PC := 2677;
    D.Invoke(D.Target(4),3);
    Exit;
  B2677:
    v1 := D.Pool()+524;
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 2684;
    D.Enter(15,D.Frame^);
    Exit;
  B2684:
    v1 := D.Pool()+528;
    v2 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    PC := 2691;
    D.Enter(15,D.Frame^);
    Exit;
  B2691:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2704;
    D.Invoke(D.Target(4),1);
    Exit;
  B2704:
    begin D.Step(2214); goto B2214 end;
  B2707:
    PC := 2708;
    D.Enter(14,D.Frame^);
    Exit;
  B2708:
    begin D.Step(2214); goto B2214 end;
  B2711:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(2717); goto B2717 end else begin D.Step(2716); goto B2716 end;
  B2716:
    PC := 2717;
    D.Enter(11,D.Frame^);
    Exit;
  B2717:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18_1;
  label B2718, B2728, B2731, B2733, B2736, B2750, B2753;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2718: goto B2718;
      2728: goto B2728;
      2731: goto B2731;
      2733: goto B2733;
      2736: goto B2736;
      2750: goto B2750;
      2753: goto B2753;
    else D.Trap('invalid continuation') end;
  B2718:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := Ord(v1=0);
    D.Words[D.ExternalAddress(D.Target(3),5)] := v2;
    begin PC := 2214; Exit end;
  B2728:
    PC := 2731;
    D.Invoke(D.Target(4),3);
    Exit;
  B2731:
    PC := 2733;
    D.Enter(17,D.Frame^);
    Exit;
  B2733:
    PC := 2736;
    D.Invoke(D.Target(8),11);
    Exit;
  B2736:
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
    PC := 2750;
    D.Invoke(D.Target(4),1);
    Exit;
  B2750:
    begin PC := 2214; Exit end;
  B2753:
    v1 := D.Argument();
    begin PC := 2214; Exit end;
  end;
  procedure Routine1;
  label B2757, B2763, B2774, B2775, B2796, B2798, B2801;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2757: goto B2757;
      2763: goto B2763;
      2774: goto B2774;
      2775: goto B2775;
      2796: goto B2796;
      2798: goto B2798;
      2801: goto B2801;
    else D.Trap('invalid continuation') end;
  B2757:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2775); goto B2775 end else begin D.Step(2763); goto B2763 end;
  B2763:
    v1 := D.Pool()+645;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2774;
    D.Invoke(D.Target(8),1);
    Exit;
  B2774:
    D.ReturnFrame();
    Exit;
  B2775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(12),4);
    v3 := D.ExternalWord(D.Target(12),6);
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.ExternalWord(D.Target(3),3);
    v6 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2796;
    D.Invoke(D.Target(4),1);
    Exit;
  B2796:
    PC := 2798;
    D.Enter(18,D.Frame^);
    Exit;
  B2798:
    PC := 2801;
    D.Invoke(D.Target(4),3);
    Exit;
  B2801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2802;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2802: goto B2802;
    else D.Trap('invalid continuation') end;
  B2802:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.ExternalAddress(D.Target(12),5)] := 48;
    D.Words[D.ExternalAddress(D.Target(12),6)] := 3;
    v1 := D.ExternalWord(D.Target(12),4);
    D.Words[D.Check(Int64(v1)+0)] := 48;
    v2 := D.ExternalWord(D.Target(12),4);
    D.Words[D.Check(Int64(v2)+1)] := 24;
    v3 := D.ExternalWord(D.Target(12),4);
    D.Words[D.Check(Int64(v3)+2)] := 12;
    v4 := D.ExternalWord(D.Target(12),4);
    D.Words[D.Check(Int64(v4)+3)] := 6;
    v5 := D.ExternalWord(D.Target(12),4);
    D.Words[D.Check(Int64(v5)+4)] := 3;
    v6 := D.ExternalWord(D.Target(12),4);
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
    76..90: Routine2;
    91..122: Routine3;
    131..193: Routine4;
    194..437: Routine5;
    438..633: Routine6;
    634..819: Routine7;
    820..918: Routine8;
    920..934: Routine9;
    953..1115: Routine10;
    1128..1132: Routine11;
    1137..1285: Routine12;
    1294..1308: Routine13;
    1327..1413: Routine14;
    1414..1615: Routine15;
    1619..1842: Routine16;
    1843..2187: Routine17;
    2188..2717: Routine18;
    2718..2753: Routine18_1;
    2757..2801: Routine1;
    2802..2802: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

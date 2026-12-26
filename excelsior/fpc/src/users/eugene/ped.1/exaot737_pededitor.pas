unit ExAot737_pedEditor;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/pedEditor.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init737(var Image: TCodeModule);
procedure Run737(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init737(var Image: TCodeModule);
  const DataBytes: array[0..2683] of Byte = (
    112,101,100,69,100,105,116,111,114,0,0,0,67,97,110,39,116,32,102,105,110,100,32,97,110,121,32,99,111,110,100,117,
    99,116,111,114,32,97,116,32,116,104,105,115,32,112,111,105,110,116,46,0,37,115,44,32,115,105,122,101,32,37,100,109,
    107,109,40,37,100,41,0,0,44,32,102,105,120,101,100,0,44,32,118,97,114,105,97,98,108,101,0,0,44,32,112,105,
    112,101,32,35,37,100,109,107,109,0,0,0,32,32,40,37,100,44,37,100,41,45,40,37,100,44,37,100,41,0,0,0,
    83,105,103,110,97,108,32,110,97,109,101,58,32,0,0,0,83,104,111,116,32,99,117,114,99,117,116,46,0,0,0,0,
    187,2,0,0,218,2,0,0,249,2,0,0,24,3,0,0,65,98,115,101,110,116,32,115,105,103,110,97,108,32,110,97,
    109,101,46,0,73,108,108,101,103,97,108,32,116,111,111,108,46,0,0,0,83,104,111,114,116,32,99,117,114,99,117,116,
    46,0,0,0,73,108,108,101,103,97,108,32,116,111,111,108,46,0,0,0,83,104,111,114,116,32,99,117,114,99,117,116,
    46,0,0,0,83,104,111,114,116,32,99,117,114,99,117,116,46,0,0,0,65,98,115,101,110,116,32,115,105,103,110,97,
    108,32,110,97,109,101,46,0,65,98,115,101,110,116,32,115,105,103,110,97,108,32,110,97,109,101,46,0,37,115,32,45,
    32,100,101,108,101,116,101,32,97,108,108,32,115,101,103,109,101,110,116,115,63,0,0,0,37,115,0,0,32,91,32,37,
    100,32,93,32,0,0,0,0,37,100,0,0,92,114,73,110,118,97,108,105,100,32,110,117,109,98,101,114,46,0,0,0,
    67,104,105,112,32,110,97,109,101,32,38,32,112,105,110,32,110,111,58,32,0,0,0,0,92,110,0,0,0,0,0,0,
    73,110,118,97,108,105,100,32,112,105,110,32,110,111,58,32,37,115,59,32,112,114,101,115,32,97,110,121,32,107,101,121,
    46,46,46,0,67,104,105,112,32,37,115,32,110,111,116,32,102,111,117,110,100,59,32,112,114,101,115,32,97,110,121,32,
    107,101,121,46,46,46,0,0,211,212,210,197,204,203,201,32,201,32,195,201,198,210,217,32,49,46,46,52,44,54,46,46,
    57,32,45,32,196,215,201,214,197,206,201,197,32,203,213,210,211,207,210,193,92,110,0,0,103,111,108,100,32,43,32,211,
    212,210,197,204,203,193,32,32,32,32,32,32,32,32,32,32,32,32,45,32,196,215,201,214,197,206,201,197,32,207,203,206,
    193,92,110,0,32,43,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,
    213,215,197,204,201,222,197,206,201,197,32,219,193,199,193,32,203,213,210,211,207,210,193,92,110,0,0,0,32,45,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,213,205,197,206,216,219,197,206,
    201,197,32,219,193,199,193,32,203,213,210,211,207,210,193,92,110,0,0,0,32,42,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,213,211,212,193,206,207,215,203,193,32,203,213,210,211,207,210,
    193,32,215,32,194,204,201,214,193,202,219,201,202,32,213,218,197,204,32,211,197,212,203,201,92,110,0,0,112,97,103,101,
    32,100,111,119,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,197,210,197,200,207,196,32,
    206,193,32,211,204,207,202,32,48,92,110,0,112,97,103,101,32,117,112,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,45,32,208,197,210,197,200,207,196,32,206,193,32,211,204,207,202,32,49,92,110,0,105,110,115,101,
    114,116,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,206,193,222,193,204,207,32,212,
    210,193,211,211,217,92,110,0,100,101,108,101,116,101,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,45,32,206,193,222,193,204,207,32,213,196,193,204,197,206,201,209,32,212,210,193,211,211,217,92,110,0,0,0,0,
    67,82,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,212,207,222,203,
    193,32,208,207,215,207,210,207,212,193,92,110,0,0,0,0,105,110,115,32,108,105,110,101,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,45,32,208,197,210,197,200,207,196,206,207,197,32,207,212,215,197,210,211,212,201,197,
    92,110,0,0,76,70,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,
    203,207,206,197,195,32,212,210,193,211,211,217,92,110,0,0,32,102,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,45,32,208,207,201,211,203,32,211,201,199,206,193,204,193,32,208,207,32,203,213,210,
    211,207,210,213,92,110,0,0,32,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,45,32,208,207,201,211,203,32,211,201,199,206,193,204,193,32,208,207,32,201,205,197,206,201,92,110,0,0,0,0,
    32,113,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,197,210,197,
    201,205,197,206,207,215,193,206,201,197,32,211,197,199,205,197,206,212,193,92,110,0,0,0,32,119,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,215,217,215,207,196,32,201,206,198,207,210,205,
    193,195,201,201,32,207,32,211,197,199,205,197,206,212,197,92,110,0,0,0,32,114,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,208,197,210,197,205,197,221,197,206,201,197,32,203,213,210,211,
    207,210,193,32,206,193,32,218,193,196,193,206,206,217,202,32,208,201,206,92,110,0,0,0,42,42,42,42,32,196,204,209,
    32,208,210,207,196,207,204,214,197,206,201,209,32,206,193,214,205,201,212,197,32,204,192,194,213,192,32,203,204,193,215,201,
    219,213,32,42,42,42,42,42,0,0,0,0,32,105,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,215,211,212,
    193,215,204,197,206,201,197,32,205,193,203,210,207,211,193,92,110,0,0,0,32,111,32,32,32,32,32,32,32,32,32,32,
    32,32,32,45,32,215,211,212,193,215,204,197,206,201,197,32,205,193,203,210,207,211,193,32,211,32,208,197,210,197,201,205,
    197,206,207,215,193,206,201,197,205,92,110,0,32,100,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,206,193,222,
    193,204,207,32,207,208,210,197,196,197,204,197,206,201,209,32,205,193,203,210,207,211,193,92,110,0,0,0,32,115,32,32,
    32,32,32,32,32,32,32,32,32,32,32,45,32,203,207,206,197,195,32,207,208,210,197,196,197,204,197,206,201,209,32,205,
    193,203,210,207,211,193,92,110,0,0,0,0,32,91,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,206,193,222,
    193,204,207,32,213,196,193,204,209,197,205,207,202,32,207,194,204,193,211,212,201,92,110,0,32,93,32,32,32,32,32,32,
    32,32,32,32,32,32,32,45,32,203,207,206,197,195,32,213,196,193,204,209,197,205,207,202,32,207,194,204,193,211,212,201,
    92,110,0,0,32,112,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,211,207,218,196,193,206,201,197,32,208,204,
    207,221,193,196,207,203,32,208,207,196,32,208,201,206,217,92,110,0,0,0,32,116,32,32,32,32,32,32,32,32,32,32,
    32,32,32,45,32,211,205,197,206,193,32,201,211,212,210,213,205,197,206,212,193,92,110,0,32,107,32,32,32,32,32,32,
    32,32,32,32,32,32,32,45,32,213,196,193,204,197,206,201,197,32,215,211,197,202,32,205,197,212,193,204,201,218,193,195,
    201,201,32,212,197,203,46,32,211,201,199,206,193,204,193,92,110,0,0,0,32,101,32,32,32,32,32,32,32,32,32,32,
    32,32,32,45,32,215,217,200,207,196,32,215,32,203,207,205,193,206,196,206,217,202,32,210,197,214,201,205,92,110,0,0,
    32,117,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,215,203,204,192,222,197,206,201,197,47,215,217,203,204,192,
    222,197,206,201,197,32,102,105,120,101,100,92,110,0,0,0,32,103,32,32,32,32,32,32,32,32,32,32,32,32,32,45,
    32,208,207,201,211,203,32,206,197,208,207,196,203,204,192,222,197,206,206,217,200,32,208,201,206,207,215,92,110,0,0,0,
    68,101,108,101,116,101,32,97,108,108,32,99,111,110,100,117,99,116,111,114,115,32,105,110,32,98,111,120,63,0,0,0,
    0,0,0,0,83,105,103,110,97,108,32,110,97,109,101,58,32,0,0,0,73,108,108,101,103,97,108,32,116,111,111,108,
    46,0,0,0,84,111,111,108,32,102,111,114,32,116,114,101,99,107,115,0,84,111,111,108,32,102,111,114,32,112,105,110,
    115,0,0,0,34,9,0,0,19,9,0,0,49,9,0,0,105,9,0,0,214,8,0,0,214,8,0,0,97,9,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,207,9,0,0,214,8,0,0,232,9,0,0,
    214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,214,8,0,0,156,9,0,0,199,10,0,0,
    113,9,0,0,214,8,0,0,216,10,0,0,132,9,0,0,214,8,0,0,195,10,0,0,214,8,0,0,214,8,0,0,
    32,10,0,0,144,9,0,0,70,10,0,0,122,9,0,0,128,9,0,0,180,9,0,0,162,10,0,0,206,10,0,0,
    214,8,0,0,125,9,0,0,78,111,32,109,111,100,101,108,32,102,111,114,32,101,100,105,116,46,92,110,0,0,0,0,
    34,11,0,0,245,10,0,0,76,0,0,0,91,0,0,0,127,0,0,0,190,0,0,0,190,1,0,0,130,2,0,0,
    60,3,0,0,161,3,0,0,194,3,0,0,119,4,0,0,128,4,0,0,62,5,0,0,95,5,0,0,182,5,0,0,
    131,6,0,0,99,7,0,0,188,8,0,0,7,0,0,0,4,0,0,0,3,0,0,0,50,0,0,0);

  begin with Image do begin
    Name := 'pedEditor'; Path := Name+'.pas';
    Pool := 648; Procs := 19; Code := Procs;
    Multi := 2; Extra := 54;
    Globals := 22; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 624;
    Imports[1].Target := 859;
    Imports[2].Target := 846;
    Imports[3].Target := 848;
    Imports[4].Target := 847;
    Imports[5].Target := 852;
    Imports[6].Target := 622;
    Imports[7].Target := 735;
    Imports[8].Target := 736;
    Imports[9].Target := 621;
    Imports[10].Target := 618;
    Imports[11].Target := 623;
    Imports[12].Target := 620;
  end end;

procedure Run737(var PC: Integer; const D: TDirectContext);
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
    D.Invoke(D.Target(5),5);
    Exit;
  B90:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B91, B98, B99, B109, B115, B121;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      91: goto B91;
      98: goto B98;
      99: goto B99;
      109: goto B109;
      115: goto B115;
      121: goto B121;
    else D.Trap('invalid continuation') end;
  B91:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(99); goto B99 end else begin D.Step(98); goto B98 end;
  B98:
    D.ReturnFrame();
    Exit;
  B99:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v3 := D.ExternalWord(D.Target(4),3);
    D.ResultWord(v3);
    begin D.Step(109); goto B109 end;
  B109:
    v1 := D.ExternalWord(D.Target(4),4);
    v2 := D.ExternalWord(D.Target(4),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 121;
    D.Invoke(D.Target(3),14);
    Exit;
  B121:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.ExternalAddress(D.Target(4),6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B127, B136, B137, B156, B170, B180, B189;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      127: goto B127;
      136: goto B136;
      137: goto B137;
      156: goto B156;
      170: goto B170;
      180: goto B180;
      189: goto B189;
    else D.Trap('invalid continuation') end;
  B127:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(137); goto B137 end else begin D.Step(136); goto B136 end;
  B136:
    D.ReturnFrame();
    Exit;
  B137:
    D.Words[D.ExternalAddress(D.Target(4),6)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(189); goto B189 end else begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Global(7)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(180); goto B180 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.ExternalAddress(D.Target(4),6)] := v3;
    begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(156); goto B156 end else begin D.Step(189); goto B189 end;
  B189:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B190, B222, B230, B249, B253, B265, B309, B315, B333, B337, B355, B357, B361, B395, B397, B436, B438, B445;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      190: goto B190;
      222: goto B222;
      230: goto B230;
      249: goto B249;
      253: goto B253;
      265: goto B265;
      309: goto B309;
      315: goto B315;
      333: goto B333;
      337: goto B337;
      355: goto B355;
      357: goto B357;
      361: goto B361;
      395: goto B395;
      397: goto B397;
      436: goto B436;
      438: goto B438;
      445: goto B445;
    else D.Trap('invalid continuation') end;
  B190:
    D.Reserve(5);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v5 := D.ExternalWord(D.Target(4),3);
    v6 := D.ExternalWord(D.Target(4),4);
    v7 := D.ExternalWord(D.Target(4),2);
    v8 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 222;
    D.Invoke(D.Target(3),14);
    Exit;
  B222:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(253); goto B253 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 199;
    v3 := D.Pool()+3;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(39);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 249;
    D.Invoke(D.Target(11),1);
    Exit;
  B249:
    D.Release(2);
    begin D.Step(438); goto B438 end;
  B253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (7));
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 265;
    D.Invoke(D.Target(3),1);
    Exit;
  B265:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 199;
    v4 := D.Pool()+13;
    D.ResultWord(v4);
    D.ResultWord(18);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v9) * (25000));
    v11 := KronosDivide(v10,960,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Words[D.Check(Int64(v5)+2)] := v13;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 309;
    D.Invoke(D.Target(11),1);
    Exit;
  B309:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(337); goto B337 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 199;
    v3 := D.Pool()+18;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 333;
    D.Invoke(D.Target(11),2);
    Exit;
  B333:
    D.Release(2);
    begin D.Step(357); goto B357 end;
  B337:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 199;
    v3 := D.Pool()+20;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 355;
    D.Invoke(D.Target(11),2);
    Exit;
  B355:
    D.Release(2);
    begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(397); goto B397 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 199;
    v4 := D.Pool()+23;
    D.ResultWord(v4);
    D.ResultWord(13);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v7) * (50000));
    v9 := KronosDivide(v8,960,kdDiv);
    D.Words[D.Check(Int64(v5)+0)] := v9;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 395;
    D.Invoke(D.Target(11),2);
    Exit;
  B395:
    D.Release(3);
    begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 199;
    v4 := D.Pool()+27;
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v5)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    D.Words[D.Check(Int64(v5)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.Words[D.Check(Int64(v5)+3)] := v13;
    D.RestoreValues(v5);
    D.ResultWord(3);
    PC := 436;
    D.Invoke(D.Target(11),2);
    Exit;
  B436:
    D.Release(6);
    begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(199);
    PC := 445;
    D.Invoke(D.Target(5),5);
    Exit;
  B445:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B446, B455, B456, B472, B483, B518, B521, B530, B531, B544, B551, B558, B578, B583, B588, B597, B601, B606, B616, B618, B623, B631, B632, B641;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      446: goto B446;
      455: goto B455;
      456: goto B456;
      472: goto B472;
      483: goto B483;
      518: goto B518;
      521: goto B521;
      530: goto B530;
      531: goto B531;
      544: goto B544;
      551: goto B551;
      558: goto B558;
      578: goto B578;
      583: goto B583;
      588: goto B588;
      597: goto B597;
      601: goto B601;
      606: goto B606;
      616: goto B616;
      618: goto B618;
      623: goto B623;
      631: goto B631;
      632: goto B632;
      641: goto B641;
    else D.Trap('invalid continuation') end;
  B446:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(456); goto B456 end else begin D.Step(455); goto B455 end;
  B455:
    D.ReturnFrame();
    Exit;
  B456:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    PC := 472;
    D.Invoke(D.Target(2),14);
    Exit;
  B472:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(2),17);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(641); goto B641 end else begin D.Step(483); goto B483 end;
  B483:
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
    PC := 518;
    D.Invoke(D.Target(5),3);
    Exit;
  B518:
    PC := 521;
    D.Invoke(D.Target(9),7);
    Exit;
  B521:
    v1 := D.Pool()+32;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 530;
    D.Invoke(D.Target(10),1);
    Exit;
  B530:
    PC := 531;
    D.Enter(4,D.Frame^);
    Exit;
  B531:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 544;
    D.Invoke(D.Target(5),1);
    Exit;
  B544:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(641); goto B641 end else begin D.Step(551); goto B551 end;
  B551:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(641); goto B641 end else begin D.Step(558); goto B558 end;
  B558:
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
    begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(588); goto B588 end else begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 588;
    D.Invoke(D.Target(2),11);
    Exit;
  B588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(578); goto B578 end else begin D.Step(597); goto B597 end;
  B597:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 1;
    begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(632); goto B632 end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(4)];
    v5 := D.ExternalWord(D.Target(4),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 616;
    D.Invoke(D.Target(2),10);
    Exit;
  B616:
    v1 := D.Argument();
    if v1=0 then begin D.Step(632); goto B632 end else begin D.Step(618); goto B618 end;
  B618:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 623;
    D.Enter(2,D.Frame^);
    Exit;
  B623:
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
    PC := 631;
    D.Invoke(D.Target(2),10);
    Exit;
  B631:
    v1 := D.Argument();
    begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(601); goto B601 end else begin D.Step(641); goto B641 end;
  B641:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B642, B664, B665, B671, B674, B696, B699, B730, B761, B792, B823, B827;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      642: goto B642;
      664: goto B664;
      665: goto B665;
      671: goto B671;
      674: goto B674;
      696: goto B696;
      699: goto B699;
      730: goto B730;
      761: goto B761;
      792: goto B792;
      823: goto B823;
      827: goto B827;
    else D.Trap('invalid continuation') end;
  B642:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+40;
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(665); goto B665 end else begin D.Step(664); goto B664 end;
  B664:
    D.ReturnFrame();
    Exit;
  B665:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(674); goto B674 end else begin D.Step(671); goto B671 end;
  B671:
    D.Trap('TRAP 72');
    Exit;
  B674:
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
    if v14=0 then begin D.Step(823); goto B823 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B699:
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
  B730:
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
  B761:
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
  B792:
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
  B823:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B827:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B828, B839, B847, B850, B910, B925;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      828: goto B828;
      839: goto B839;
      847: goto B847;
      850: goto B850;
      910: goto B910;
      925: goto B925;
    else D.Trap('invalid continuation') end;
  B828:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 839;
    D.Enter(7,D.Frame^);
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(850); goto B850 end else begin D.Step(847); goto B847 end;
  B847:
    D.Trap('TRAP 72');
    Exit;
  B850:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.ExternalWord(D.Target(7),2);
    v10 := D.Words[D.Global(6)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.ExternalWord(D.Target(7),2);
    v16 := D.Words[D.Global(6)];
    if (v16<0) or (v16>31) then D.Trap('range');
    v17 := LongInt(Cardinal(v16) shl (3 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(Int64(v18)+1)];
    D.Words[D.Check(D.Frame^+8)] := v19;
    v20 := D.ExternalWord(D.Target(7),2);
    v21 := D.Words[D.Global(6)];
    if (v21<0) or (v21>31) then D.Trap('range');
    v22 := LongInt(Cardinal(v21) shl (3 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+2)];
    D.Words[D.Check(D.Frame^+9)] := v24;
    D.Words[D.Check(D.Frame^+11)] := 3;
    v25 := D.Words[D.Check(D.Frame^+10)];
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v25);
    D.ResultWord(v26);
    D.ResultWord(v27);
    PC := 910;
    D.Invoke(D.Target(3),13);
    Exit;
  B910:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 925;
    D.Invoke(D.Target(3),10);
    Exit;
  B925:
    D.Release(2);
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B929, B936, B942, B943;
  var v1, v2: LongInt;
  begin
    case PC of
      929: goto B929;
      936: goto B936;
      942: goto B942;
      943: goto B943;
    else D.Trap('invalid continuation') end;
  B929:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(943); goto B943 end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Pool()+44;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 942;
    D.Enter(2,D.Frame^);
    Exit;
  B942:
    D.ReturnFrame();
    Exit;
  B943:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.ExternalAddress(D.Target(13),7)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.ExternalAddress(D.Target(13),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(13),2)] := 1;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B962, B973, B974, B989, B1060, B1074, B1079, B1084, B1110, B1114, B1119, B1120, B1130;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      962: goto B962;
      973: goto B973;
      974: goto B974;
      989: goto B989;
      1060: goto B1060;
      1074: goto B1074;
      1079: goto B1079;
      1084: goto B1084;
      1110: goto B1110;
      1114: goto B1114;
      1119: goto B1119;
      1120: goto B1120;
      1130: goto B1130;
    else D.Trap('invalid continuation') end;
  B962:
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(13),2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(974); goto B974 end else begin D.Step(973); goto B973 end;
  B973:
    D.ReturnFrame();
    Exit;
  B974:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 989;
    D.Invoke(D.Target(5),4);
    Exit;
  B989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(13),7);
    v3 := D.ExternalWord(D.Target(7),2);
    v4 := D.Words[D.Global(5)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.ExternalWord(D.Target(13),8);
    v11 := D.ExternalWord(D.Target(7),2);
    v12 := D.Words[D.Global(5)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.Check(Int64(v9)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.ExternalWord(D.Target(4),3);
    v19 := D.ExternalWord(D.Target(7),2);
    v20 := D.Words[D.Global(5)];
    if (v20<0) or (v20>31) then D.Trap('range');
    v21 := LongInt(Cardinal(v20) shl (3 and 31));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := LongInt(Int64(v18) + (v23));
    D.Words[D.Check(Int64(v17)+2)] := v24;
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.ExternalWord(D.Target(4),4);
    v27 := D.ExternalWord(D.Target(7),2);
    v28 := D.Words[D.Global(5)];
    if (v28<0) or (v28>31) then D.Trap('range');
    v29 := LongInt(Cardinal(v28) shl (3 and 31));
    v30 := LongInt(Int64(v27) + (v29));
    v31 := D.Words[D.Check(Int64(v30)+4)];
    v32 := LongInt(Int64(v26) + (v31));
    D.Words[D.Check(Int64(v25)+3)] := v32;
    v33 := D.Words[D.Global(2)];
    if v33=0 then begin D.Step(1120); goto B1120 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1074); goto B1074 end;
  B1074:
    v1 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1079;
    D.Enter(2,D.Frame^);
    Exit;
  B1079:
    D.Words[D.ExternalAddress(D.Target(13),2)] := 0;
    D.ReturnFrame();
    Exit;
  B1084:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(7),2);
    v5 := D.Words[D.Global(5)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.ExternalWord(D.Target(4),2);
    v10 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1110;
    D.Invoke(D.Target(3),9);
    Exit;
  B1110:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1130); goto B1130 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Pool()+53;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1119;
    D.Enter(2,D.Frame^);
    Exit;
  B1119:
    D.ReturnFrame();
    Exit;
  B1120:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(4),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1130;
    D.Invoke(D.Target(3),12);
    Exit;
  B1130:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.ExternalAddress(D.Target(13),7)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.ExternalAddress(D.Target(13),8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1143, B1146, B1147;
  var v1: LongInt;
  begin
    case PC of
      1143: goto B1143;
      1146: goto B1146;
      1147: goto B1147;
    else D.Trap('invalid continuation') end;
  B1143:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1146); goto B1146 end;
  B1146:
    PC := 1147;
    D.Enter(10,D.Frame^);
    Exit;
  B1147:
    D.Words[D.ExternalAddress(D.Target(13),2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1152, B1160, B1161, B1162, B1171, B1178, B1180, B1181, B1218, B1232, B1237, B1242, B1271, B1288, B1292, B1297, B1298, B1315, B1319, B1324, B1325, B1333;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1152: goto B1152;
      1160: goto B1160;
      1161: goto B1161;
      1162: goto B1162;
      1171: goto B1171;
      1178: goto B1178;
      1180: goto B1180;
      1181: goto B1181;
      1218: goto B1218;
      1232: goto B1232;
      1237: goto B1237;
      1242: goto B1242;
      1271: goto B1271;
      1288: goto B1288;
      1292: goto B1292;
      1297: goto B1297;
      1298: goto B1298;
      1315: goto B1315;
      1319: goto B1319;
      1324: goto B1324;
      1325: goto B1325;
      1333: goto B1333;
    else D.Trap('invalid continuation') end;
  B1152:
    D.Reserve(5);
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1161); goto B1161 end else begin D.Step(1160); goto B1160 end;
  B1160:
    D.ReturnFrame();
    Exit;
  B1161:
    PC := 1162;
    D.Enter(10,D.Frame^);
    Exit;
  B1162:
    v1 := D.ExternalWord(D.Target(13),7);
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1178); goto B1178 end end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.ExternalWord(D.Target(13),8);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1180); goto B1180 end;
  B1180:
    D.ReturnFrame();
    Exit;
  B1181:
    v1 := D.ExternalWord(D.Target(13),7);
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.ExternalWord(D.Target(13),8);
    v9 := D.ExternalWord(D.Target(7),2);
    v10 := D.Words[D.Global(5)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.Check(D.Frame^+5)] := v14;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v15 := D.Words[D.Global(2)];
    if v15=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Pool()+57;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1237;
    D.Enter(2,D.Frame^);
    Exit;
  B1237:
    D.Words[D.ExternalAddress(D.Target(13),2)] := 0;
    D.ReturnFrame();
    Exit;
  B1242:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.ExternalWord(D.Target(7),2);
    v7 := D.Words[D.Global(5)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.ExternalWord(D.Target(4),5);
    if v11=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1288;
    D.Invoke(D.Target(3),10);
    Exit;
  B1288:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1333); goto B1333 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1297;
    D.Enter(2,D.Frame^);
    Exit;
  B1297:
    D.ReturnFrame();
    Exit;
  B1298:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1315;
    D.Invoke(D.Target(3),11);
    Exit;
  B1315:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1333); goto B1333 end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Pool()+65;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1324;
    D.Enter(2,D.Frame^);
    Exit;
  B1324:
    D.ReturnFrame();
    Exit;
  B1325:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1333;
    D.Invoke(D.Target(3),13);
    Exit;
  B1333:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := LongInt(Int64(1) - (v1));
    D.Words[D.ExternalAddress(D.Target(4),2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1342, B1349, B1355, B1356;
  var v1, v2: LongInt;
  begin
    case PC of
      1342: goto B1342;
      1349: goto B1349;
      1355: goto B1355;
      1356: goto B1356;
    else D.Trap('invalid continuation') end;
  B1342:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1356); goto B1356 end else begin D.Step(1349); goto B1349 end;
  B1349:
    v1 := D.Pool()+69;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1355;
    D.Enter(2,D.Frame^);
    Exit;
  B1355:
    D.ReturnFrame();
    Exit;
  B1356:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.ExternalAddress(D.Target(13),7)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.ExternalAddress(D.Target(13),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(13),2)] := 1;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1375, B1384, B1385, B1392, B1398, B1399, B1402, B1405, B1422, B1427, B1434, B1440, B1441, B1447, B1453, B1456, B1459, B1461;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1375: goto B1375;
      1384: goto B1384;
      1385: goto B1385;
      1392: goto B1392;
      1398: goto B1398;
      1399: goto B1399;
      1402: goto B1402;
      1405: goto B1405;
      1422: goto B1422;
      1427: goto B1427;
      1434: goto B1434;
      1440: goto B1440;
      1441: goto B1441;
      1447: goto B1447;
      1453: goto B1453;
      1456: goto B1456;
      1459: goto B1459;
      1461: goto B1461;
    else D.Trap('invalid continuation') end;
  B1375:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1384); goto B1384 end;
  B1384:
    PC := 1385;
    D.Enter(3,D.Frame^);
    Exit;
  B1385:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Pool()+74;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1398;
    D.Enter(2,D.Frame^);
    Exit;
  B1398:
    D.ReturnFrame();
    Exit;
  B1399:
    PC := 1402;
    D.Invoke(D.Target(5),3);
    Exit;
  B1402:
    PC := 1405;
    D.Invoke(D.Target(9),7);
    Exit;
  B1405:
    v1 := D.Pool()+79;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),6);
    v4 := LongInt(Int64(v3) + (7));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1422;
    D.Invoke(D.Target(9),1);
    Exit;
  B1422:
    D.Release(1);
    PC := 1427;
    D.Invoke(D.Target(9),11);
    Exit;
  B1427:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 <> 121);
    if v2=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 89);
    if v2=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1440); goto B1440 end;
  B1440:
    D.ReturnFrame();
    Exit;
  B1441:
    v1 := D.ExternalWord(D.Target(4),6);
    D.ResultWord(v1);
    PC := 1447;
    D.Invoke(D.Target(2),1);
    Exit;
  B1447:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1461); goto B1461 end else begin D.Step(1453); goto B1453 end;
  B1453:
    PC := 1456;
    D.Invoke(D.Target(2),5);
    Exit;
  B1456:
    PC := 1459;
    D.Invoke(D.Target(2),2);
    Exit;
  B1459:
    begin D.Step(1447); goto B1447 end;
  B1461:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1462, B1483, B1486, B1498, B1526, B1554, B1565, B1569, B1580, B1585, B1594, B1595, B1606, B1617, B1636, B1644, B1655, B1658, B1661, B1663;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1462: goto B1462;
      1483: goto B1483;
      1486: goto B1486;
      1498: goto B1498;
      1526: goto B1526;
      1554: goto B1554;
      1565: goto B1565;
      1569: goto B1569;
      1580: goto B1580;
      1585: goto B1585;
      1594: goto B1594;
      1595: goto B1595;
      1606: goto B1606;
      1617: goto B1617;
      1636: goto B1636;
      1644: goto B1644;
      1655: goto B1655;
      1658: goto B1658;
      1661: goto B1661;
      1663: goto B1663;
    else D.Trap('invalid continuation') end;
  B1462:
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
    PC := 1483;
    D.Invoke(D.Target(9),2);
    Exit;
  B1483:
    PC := 1486;
    D.Invoke(D.Target(9),7);
    Exit;
  B1486:
    v1 := D.Pool()+86;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1498;
    D.Invoke(D.Target(9),1);
    Exit;
  B1498:
    D.Release(1);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+87;
    D.ResultWord(v4);
    D.ResultWord(8);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1526;
    D.Invoke(D.Target(11),1);
    Exit;
  B1526:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+90;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1554;
    D.Invoke(D.Target(11),1);
    Exit;
  B1554:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1565;
    D.Invoke(D.Target(10),1);
    Exit;
  B1565:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1569); goto B1569 end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1569); goto B1569 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1595); goto B1595 end else begin D.Step(1594); goto B1594 end;
  B1594:
    D.ReturnFrame();
    Exit;
  B1595:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 48);
    if v4=0 then begin D.Step(1636); goto B1636 end else begin D.Step(1606); goto B1606 end;
  B1606:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(1636); goto B1636 end else begin D.Step(1617); goto B1617 end;
  B1617:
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
    begin D.Step(1595); goto B1595 end;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Pool()+91;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1655;
    D.Invoke(D.Target(9),1);
    Exit;
  B1655:
    PC := 1658;
    D.Invoke(D.Target(9),7);
    Exit;
  B1658:
    PC := 1661;
    D.Invoke(D.Target(9),11);
    Exit;
  B1661:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.ReturnFrame();
    Exit;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1667, B1685, B1696, B1706, B1714, B1722, B1734, B1749, B1758, B1767, B1772, B1781, B1790, B1794, B1799, B1805, B1823, B1837, B1850, B1855, B1858, B1871, B1876, B1877, B1890;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1667: goto B1667;
      1685: goto B1685;
      1696: goto B1696;
      1706: goto B1706;
      1714: goto B1714;
      1722: goto B1722;
      1734: goto B1734;
      1749: goto B1749;
      1758: goto B1758;
      1767: goto B1767;
      1772: goto B1772;
      1781: goto B1781;
      1790: goto B1790;
      1794: goto B1794;
      1799: goto B1799;
      1805: goto B1805;
      1823: goto B1823;
      1837: goto B1837;
      1850: goto B1850;
      1855: goto B1855;
      1858: goto B1858;
      1871: goto B1871;
      1876: goto B1876;
      1877: goto B1877;
      1890: goto B1890;
    else D.Trap('invalid continuation') end;
  B1667:
    D.Reserve(8);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v3;
    PC := 1685;
    D.Invoke(D.Target(5),3);
    Exit;
  B1685:
    v1 := D.Pool()+96;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1696;
    D.Invoke(D.Target(10),1);
    Exit;
  B1696:
    v1 := D.Pool()+102;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1706;
    D.Invoke(D.Target(9),1);
    Exit;
  B1706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1714;
    D.Invoke(D.Target(8),10);
    Exit;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+103;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1722); goto B1722 end;
  B1722:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1767); goto B1767 end else begin D.Step(1734); goto B1734 end;
  B1734:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1758); goto B1758 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(1758); goto B1758 end;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1734); goto B1734 end else begin D.Step(1767); goto B1767 end;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1858); goto B1858 end else begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1781;
    D.Invoke(D.Target(8),10);
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1790;
    D.Invoke(D.Target(11),3);
    Exit;
  B1790:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1794); goto B1794 end;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*3);
    v6 := D.ExternalAddress(D.Target(4),3);
    v7 := D.ExternalAddress(D.Target(4),4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1823;
    D.Enter(7,D.Frame^);
    Exit;
  B1823:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.ExternalAddress(D.Target(5),4)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.ExternalAddress(D.Target(5),5)] := v2;
    begin D.Step(1877); goto B1877 end;
  B1837:
    v1 := D.Pool()+104;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1850;
    D.Invoke(D.Target(9),1);
    Exit;
  B1850:
    D.Release(1);
    PC := 1855;
    D.Invoke(D.Target(9),11);
    Exit;
  B1855:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1877); goto B1877 end;
  B1858:
    v1 := D.Pool()+113;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1871;
    D.Invoke(D.Target(9),1);
    Exit;
  B1871:
    D.Release(1);
    PC := 1876;
    D.Invoke(D.Target(9),11);
    Exit;
  B1876:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1890;
    D.Invoke(D.Target(5),1);
    Exit;
  B1890:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1891, B1894, B1905, B1916, B1927, B1938, B1949, B1960, B1971, B1982, B1993, B2004, B2015, B2026, B2037, B2048, B2059, B2070, B2081, B2092, B2095, B2100, B2103, B2114, B2125, B2136, B2147, B2158, B2169, B2180, B2191, B2202, B2213, B2224, B2235;
  var v1, v2: LongInt;
  begin
    case PC of
      1891: goto B1891;
      1894: goto B1894;
      1905: goto B1905;
      1916: goto B1916;
      1927: goto B1927;
      1938: goto B1938;
      1949: goto B1949;
      1960: goto B1960;
      1971: goto B1971;
      1982: goto B1982;
      1993: goto B1993;
      2004: goto B2004;
      2015: goto B2015;
      2026: goto B2026;
      2037: goto B2037;
      2048: goto B2048;
      2059: goto B2059;
      2070: goto B2070;
      2081: goto B2081;
      2092: goto B2092;
      2095: goto B2095;
      2100: goto B2100;
      2103: goto B2103;
      2114: goto B2114;
      2125: goto B2125;
      2136: goto B2136;
      2147: goto B2147;
      2158: goto B2158;
      2169: goto B2169;
      2180: goto B2180;
      2191: goto B2191;
      2202: goto B2202;
      2213: goto B2213;
      2224: goto B2224;
      2235: goto B2235;
    else D.Trap('invalid continuation') end;
  B1891:
    PC := 1894;
    D.Invoke(D.Target(9),9);
    Exit;
  B1894:
    v1 := D.Pool()+122;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1905;
    D.Invoke(D.Target(9),1);
    Exit;
  B1905:
    v1 := D.Pool()+134;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1916;
    D.Invoke(D.Target(9),1);
    Exit;
  B1916:
    v1 := D.Pool()+145;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1927;
    D.Invoke(D.Target(9),1);
    Exit;
  B1927:
    v1 := D.Pool()+159;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1938;
    D.Invoke(D.Target(9),1);
    Exit;
  B1938:
    v1 := D.Pool()+173;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1949;
    D.Invoke(D.Target(9),1);
    Exit;
  B1949:
    v1 := D.Pool()+191;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1960;
    D.Invoke(D.Target(9),1);
    Exit;
  B1960:
    v1 := D.Pool()+203;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1971;
    D.Invoke(D.Target(9),1);
    Exit;
  B1971:
    v1 := D.Pool()+215;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1982;
    D.Invoke(D.Target(9),1);
    Exit;
  B1982:
    v1 := D.Pool()+226;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1993;
    D.Invoke(D.Target(9),1);
    Exit;
  B1993:
    v1 := D.Pool()+240;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2004;
    D.Invoke(D.Target(9),1);
    Exit;
  B2004:
    v1 := D.Pool()+252;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2015;
    D.Invoke(D.Target(9),1);
    Exit;
  B2015:
    v1 := D.Pool()+265;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2026;
    D.Invoke(D.Target(9),1);
    Exit;
  B2026:
    v1 := D.Pool()+276;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2037;
    D.Invoke(D.Target(9),1);
    Exit;
  B2037:
    v1 := D.Pool()+290;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2048;
    D.Invoke(D.Target(9),1);
    Exit;
  B2048:
    v1 := D.Pool()+304;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2059;
    D.Invoke(D.Target(9),1);
    Exit;
  B2059:
    v1 := D.Pool()+318;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(57);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2070;
    D.Invoke(D.Target(9),1);
    Exit;
  B2070:
    v1 := D.Pool()+333;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(65);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2081;
    D.Invoke(D.Target(9),1);
    Exit;
  B2081:
    v1 := D.Pool()+350;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2092;
    D.Invoke(D.Target(9),1);
    Exit;
  B2092:
    PC := 2095;
    D.Invoke(D.Target(9),11);
    Exit;
  B2095:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    PC := 2100;
    D.Invoke(D.Target(9),9);
    Exit;
  B2100:
    PC := 2103;
    D.Invoke(D.Target(9),8);
    Exit;
  B2103:
    v1 := D.Pool()+363;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2114;
    D.Invoke(D.Target(9),1);
    Exit;
  B2114:
    v1 := D.Pool()+373;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2125;
    D.Invoke(D.Target(9),1);
    Exit;
  B2125:
    v1 := D.Pool()+387;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2136;
    D.Invoke(D.Target(9),1);
    Exit;
  B2136:
    v1 := D.Pool()+399;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2147;
    D.Invoke(D.Target(9),1);
    Exit;
  B2147:
    v1 := D.Pool()+411;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2158;
    D.Invoke(D.Target(9),1);
    Exit;
  B2158:
    v1 := D.Pool()+422;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2169;
    D.Invoke(D.Target(9),1);
    Exit;
  B2169:
    v1 := D.Pool()+433;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2180;
    D.Invoke(D.Target(9),1);
    Exit;
  B2180:
    v1 := D.Pool()+445;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2191;
    D.Invoke(D.Target(9),1);
    Exit;
  B2191:
    v1 := D.Pool()+454;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(57);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2202;
    D.Invoke(D.Target(9),1);
    Exit;
  B2202:
    v1 := D.Pool()+469;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2213;
    D.Invoke(D.Target(9),1);
    Exit;
  B2213:
    v1 := D.Pool()+480;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2224;
    D.Invoke(D.Target(9),1);
    Exit;
  B2224:
    v1 := D.Pool()+492;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2235;
    D.Invoke(D.Target(9),1);
    Exit;
  B2235:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2236, B2262, B2265, B2270, B2273, B2275, B2290, B2292, B2307, B2310, B2320, B2323, B2328, B2329, B2335, B2336, B2338, B2343, B2344, B2350, B2351, B2353, B2358, B2359, B2360, B2362, B2368, B2372, B2374, B2380, B2384, B2386, B2398, B2401, B2406, B2407, B2409, B2414, B2415, B2417, B2422, B2423, B2424, B2426, B2427, B2429, B2430, B2432, B2434, B2436, B2446, B2448, B2458, B2460, B2465, B2466, B2484, B2489, B2509, B2511, B2516, B2517, B2536, B2542, B2555, B2558, B2565, B2581, B2589, B2592, B2597, B2598, B2601, B2604, B2613, B2614, B2627, B2630, B2644, B2649, B2652, B2665, B2684, B2701, B2710, B2719, B2722, B2725, B2732, B2739, B2752, B2755, B2756, B2759, B2764, B2765;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2236: goto B2236;
      2262: goto B2262;
      2265: goto B2265;
      2270: goto B2270;
      2273: goto B2273;
      2275: goto B2275;
      2290: goto B2290;
      2292: goto B2292;
      2307: goto B2307;
      2310: goto B2310;
      2320: goto B2320;
      2323: goto B2323;
      2328: goto B2328;
      2329: goto B2329;
      2335: goto B2335;
      2336: goto B2336;
      2338: goto B2338;
      2343: goto B2343;
      2344: goto B2344;
      2350: goto B2350;
      2351: goto B2351;
      2353: goto B2353;
      2358: goto B2358;
      2359: goto B2359;
      2360: goto B2360;
      2362: goto B2362;
      2368: goto B2368;
      2372: goto B2372;
      2374: goto B2374;
      2380: goto B2380;
      2384: goto B2384;
      2386: goto B2386;
      2398: goto B2398;
      2401: goto B2401;
      2406: goto B2406;
      2407: goto B2407;
      2409: goto B2409;
      2414: goto B2414;
      2415: goto B2415;
      2417: goto B2417;
      2422: goto B2422;
      2423: goto B2423;
      2424: goto B2424;
      2426: goto B2426;
      2427: goto B2427;
      2429: goto B2429;
      2430: goto B2430;
      2432: goto B2432;
      2434: goto B2434;
      2436: goto B2436;
      2446: goto B2446;
      2448: goto B2448;
      2458: goto B2458;
      2460: goto B2460;
      2465: goto B2465;
      2466: goto B2466;
      2484: goto B2484;
      2489: goto B2489;
      2509: goto B2509;
      2511: goto B2511;
      2516: goto B2516;
      2517: goto B2517;
      2536: goto B2536;
      2542: goto B2542;
      2555: goto B2555;
      2558: goto B2558;
      2565: goto B2565;
      2581: goto B2581;
      2589: goto B2589;
      2592: goto B2592;
      2597: goto B2597;
      2598: goto B2598;
      2601: goto B2601;
      2604: goto B2604;
      2613: goto B2613;
      2614: goto B2614;
      2627: goto B2627;
      2630: goto B2630;
      2644: goto B2644;
      2649: goto B2649;
      2652: goto B2652;
      2665: goto B2665;
      2684: goto B2684;
      2701: goto B2701;
      2710: goto B2710;
      2719: goto B2719;
      2722: goto B2722;
      2725: goto B2725;
      2732: goto B2732;
      2739: goto B2739;
      2752: goto B2752;
      2755: goto B2755;
      2756: goto B2756;
      2759: goto B2759;
      2764: goto B2764;
      2765: goto B2765;
    else D.Trap('invalid continuation') end;
  B2236:
    D.Reserve(8);
    v1 := D.Pool()+529;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Pool()+532;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.ExternalAddress(D.Target(4),2)] := 0;
    D.Words[D.ExternalAddress(D.Target(13),2)] := 0;
    D.Words[D.ExternalAddress(D.Target(4),6)] := 2147483520;
    D.Words[D.ExternalAddress(D.Target(13),3)] := 0;
    begin D.Step(2262); goto B2262 end;
  B2262:
    PC := 2265;
    D.Invoke(D.Target(4),1);
    Exit;
  B2265:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2273); goto B2273 end end else begin D.Step(2270); goto B2270 end;
  B2270:
    v1 := D.ExternalWord(D.Target(13),3);
    D.ResultWord(v1);
    begin D.Step(2273); goto B2273 end;
  B2273:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2275); goto B2275 end;
  B2275:
    v1 := D.ExternalWord(D.Target(13),7);
    v2 := D.ExternalWord(D.Target(13),8);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2290;
    D.Invoke(D.Target(5),4);
    Exit;
  B2290:
    begin D.Step(2307); goto B2307 end;
  B2292:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2307;
    D.Invoke(D.Target(5),4);
    Exit;
  B2307:
    PC := 2310;
    D.Invoke(D.Target(13),1);
    Exit;
  B2310:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := LongInt(Int64(v1) - (136));
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2362); goto B2362 end else begin D.Step(2320); goto B2320 end;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2323:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2328); goto B2328 end;
  B2328:
    PC := 2329;
    D.Enter(11,D.Frame^);
    Exit;
  B2329:
    v1 := D.ExternalWord(D.Target(13),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2335); goto B2335 end;
  B2335:
    PC := 2336;
    D.Enter(9,D.Frame^);
    Exit;
  B2336:
    begin D.Step(2262); goto B2262 end;
  B2338:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2344); goto B2344 end else begin D.Step(2343); goto B2343 end;
  B2343:
    PC := 2344;
    D.Enter(11,D.Frame^);
    Exit;
  B2344:
    v1 := D.ExternalWord(D.Target(13),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2350); goto B2350 end;
  B2350:
    PC := 2351;
    D.Enter(13,D.Frame^);
    Exit;
  B2351:
    begin D.Step(2262); goto B2262 end;
  B2353:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2358); goto B2358 end;
  B2358:
    PC := 2359;
    D.Enter(10,D.Frame^);
    Exit;
  B2359:
    PC := 2360;
    D.Enter(12,D.Frame^);
    Exit;
  B2360:
    begin D.Step(2262); goto B2262 end;
  B2362:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2372); goto B2372 end end else begin D.Step(2368); goto B2368 end;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 126);
    D.ResultWord(v2);
    begin D.Step(2372); goto B2372 end;
  B2372:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2384); goto B2384 end end else begin D.Step(2374); goto B2374 end;
  B2374:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 160);
    if v2=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2384); goto B2384 end;
  B2384:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2386); goto B2386 end;
  B2386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (10));
    v3 := Ord((v2>=0) and (v2<=109));
    D.ResultWord(v2);
    if v3=0 then begin PC := 2801; Exit end else begin D.Step(2398); goto B2398 end;
  B2398:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2401:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2406); goto B2406 end;
  B2406:
    PC := 2407;
    D.Enter(10,D.Frame^);
    Exit;
  B2407:
    begin D.Step(2262); goto B2262 end;
  B2409:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2414); goto B2414 end;
  B2414:
    PC := 2415;
    D.Enter(11,D.Frame^);
    Exit;
  B2415:
    begin D.Step(2262); goto B2262 end;
  B2417:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2423); goto B2423 end else begin D.Step(2422); goto B2422 end;
  B2422:
    PC := 2423;
    D.Enter(11,D.Frame^);
    Exit;
  B2423:
    PC := 2424;
    D.Enter(3,D.Frame^);
    Exit;
  B2424:
    begin D.Step(2262); goto B2262 end;
  B2426:
    PC := 2427;
    D.Enter(6,D.Frame^);
    Exit;
  B2427:
    begin D.Step(2262); goto B2262 end;
  B2429:
    PC := 2430;
    D.Enter(5,D.Frame^);
    Exit;
  B2430:
    begin D.Step(2262); goto B2262 end;
  B2432:
    PC := 2434;
    D.Enter(16,D.Frame^);
    Exit;
  B2434:
    begin D.Step(2262); goto B2262 end;
  B2436:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2446;
    D.Invoke(D.Target(6),2);
    Exit;
  B2446:
    begin D.Step(2262); goto B2262 end;
  B2448:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2458;
    D.Invoke(D.Target(6),3);
    Exit;
  B2458:
    begin D.Step(2262); goto B2262 end;
  B2460:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2466); goto B2466 end else begin D.Step(2465); goto B2465 end;
  B2465:
    PC := 2466;
    D.Enter(11,D.Frame^);
    Exit;
  B2466:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.ExternalAddress(D.Target(13),7)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.ExternalAddress(D.Target(13),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(13),3)] := 1;
    begin D.Step(2262); goto B2262 end;
  B2484:
    v1 := D.ExternalWord(D.Target(13),3);
    if v1=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2489); goto B2489 end;
  B2489:
    D.Words[D.ExternalAddress(D.Target(13),3)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(13),7);
    v3 := D.ExternalWord(D.Target(13),8);
    v4 := D.ExternalWord(D.Target(4),3);
    v5 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2509;
    D.Invoke(D.Target(6),1);
    Exit;
  B2509:
    begin D.Step(2262); goto B2262 end;
  B2511:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2517); goto B2517 end else begin D.Step(2516); goto B2516 end;
  B2516:
    PC := 2517;
    D.Enter(11,D.Frame^);
    Exit;
  B2517:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.ExternalAddress(D.Target(13),7)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.ExternalAddress(D.Target(13),8)] := v2;
    D.Words[D.ExternalAddress(D.Target(13),3)] := 1;
    begin D.Step(2262); goto B2262 end;
  B2536:
    v1 := D.ExternalWord(D.Target(13),3);
    if v1=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2542); goto B2542 end;
  B2542:
    D.Words[D.ExternalAddress(D.Target(13),3)] := 0;
    v1 := D.Pool()+504;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 2555;
    D.Invoke(D.Target(5),5);
    Exit;
  B2555:
    PC := 2558;
    D.Invoke(D.Target(9),11);
    Exit;
  B2558:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2565); goto B2565 end;
  B2565:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(13),7);
    v3 := D.ExternalWord(D.Target(13),8);
    v4 := D.ExternalWord(D.Target(4),3);
    v5 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2581;
    D.Invoke(D.Target(6),4);
    Exit;
  B2581:
    v1 := D.Pool()+512;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2589;
    D.Invoke(D.Target(5),5);
    Exit;
  B2589:
    begin D.Step(2262); goto B2262 end;
  B2592:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2598); goto B2598 end else begin D.Step(2597); goto B2597 end;
  B2597:
    PC := 2598;
    D.Enter(11,D.Frame^);
    Exit;
  B2598:
    PC := 2601;
    D.Invoke(D.Target(5),3);
    Exit;
  B2601:
    PC := 2604;
    D.Invoke(D.Target(9),7);
    Exit;
  B2604:
    v1 := D.Pool()+513;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 2613;
    D.Invoke(D.Target(10),1);
    Exit;
  B2613:
    PC := 2614;
    D.Enter(4,D.Frame^);
    Exit;
  B2614:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2627;
    D.Invoke(D.Target(5),1);
    Exit;
  B2627:
    begin D.Step(2262); goto B2262 end;
  B2630:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2652); goto B2652 end else begin D.Step(2644); goto B2644 end;
  B2644:
    v1 := D.Pool()+517;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 2649;
    D.Enter(2,D.Frame^);
    Exit;
  B2649:
    begin D.Step(2262); goto B2262 end;
  B2652:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2665); goto B2665 end;
  B2665:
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
    if v7=0 then begin D.Step(2710); goto B2710 end else begin D.Step(2684); goto B2684 end;
  B2684:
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
    PC := 2701;
    D.Enter(8,D.Frame^);
    Exit;
  B2701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2684); goto B2684 end else begin D.Step(2710); goto B2710 end;
  B2710:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2665); goto B2665 end else begin D.Step(2719); goto B2719 end;
  B2719:
    begin D.Step(2262); goto B2262 end;
  B2722:
    PC := 2725;
    D.Invoke(D.Target(5),3);
    Exit;
  B2725:
    v1 := D.Pool()+521;
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 2732;
    D.Enter(15,D.Frame^);
    Exit;
  B2732:
    v1 := D.Pool()+525;
    v2 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    PC := 2739;
    D.Enter(15,D.Frame^);
    Exit;
  B2739:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2752;
    D.Invoke(D.Target(5),1);
    Exit;
  B2752:
    begin D.Step(2262); goto B2262 end;
  B2755:
    PC := 2756;
    D.Enter(14,D.Frame^);
    Exit;
  B2756:
    begin D.Step(2262); goto B2262 end;
  B2759:
    v1 := D.ExternalWord(D.Target(13),2);
    if v1=0 then begin D.Step(2765); goto B2765 end else begin D.Step(2764); goto B2764 end;
  B2764:
    PC := 2765;
    D.Enter(11,D.Frame^);
    Exit;
  B2765:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18_1;
  label B2766, B2776, B2779, B2781, B2784, B2798, B2801;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2766: goto B2766;
      2776: goto B2776;
      2779: goto B2779;
      2781: goto B2781;
      2784: goto B2784;
      2798: goto B2798;
      2801: goto B2801;
    else D.Trap('invalid continuation') end;
  B2766:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := Ord(v1=0);
    D.Words[D.ExternalAddress(D.Target(4),5)] := v2;
    begin PC := 2262; Exit end;
  B2776:
    PC := 2779;
    D.Invoke(D.Target(5),3);
    Exit;
  B2779:
    PC := 2781;
    D.Enter(17,D.Frame^);
    Exit;
  B2781:
    PC := 2784;
    D.Invoke(D.Target(9),11);
    Exit;
  B2784:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.ExternalWord(D.Target(5),2);
    v4 := D.ExternalWord(D.Target(5),4);
    v5 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2798;
    D.Invoke(D.Target(5),1);
    Exit;
  B2798:
    begin PC := 2262; Exit end;
  B2801:
    v1 := D.Argument();
    begin PC := 2262; Exit end;
  end;
  procedure Routine1;
  label B2805, B2811, B2822, B2823, B2844, B2846, B2849;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2805: goto B2805;
      2811: goto B2811;
      2822: goto B2822;
      2823: goto B2823;
      2844: goto B2844;
      2846: goto B2846;
      2849: goto B2849;
    else D.Trap('invalid continuation') end;
  B2805:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2823); goto B2823 end else begin D.Step(2811); goto B2811 end;
  B2811:
    v1 := D.Pool()+642;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2822;
    D.Invoke(D.Target(9),1);
    Exit;
  B2822:
    D.ReturnFrame();
    Exit;
  B2823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(13),4);
    v3 := D.ExternalWord(D.Target(13),6);
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.ExternalWord(D.Target(4),3);
    v6 := D.ExternalWord(D.Target(4),4);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2844;
    D.Invoke(D.Target(5),1);
    Exit;
  B2844:
    PC := 2846;
    D.Enter(18,D.Frame^);
    Exit;
  B2846:
    PC := 2849;
    D.Invoke(D.Target(5),3);
    Exit;
  B2849:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2850;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2850: goto B2850;
    else D.Trap('invalid continuation') end;
  B2850:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.ExternalAddress(D.Target(13),5)] := 48;
    D.Words[D.ExternalAddress(D.Target(13),6)] := 3;
    v1 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Check(Int64(v1)+0)] := 48;
    v2 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Check(Int64(v2)+1)] := 24;
    v3 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Check(Int64(v3)+2)] := 12;
    v4 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Check(Int64(v4)+3)] := 6;
    v5 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Check(Int64(v5)+4)] := 3;
    v6 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Check(Int64(v6)+5)] := 1;
    D.Words[D.Global(5)] := 4;
    D.Words[D.Global(6)] := 5;
    D.Words[D.ExternalAddress(D.Target(4),5)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..90: Routine2;
    91..121: Routine3;
    127..189: Routine4;
    190..445: Routine5;
    446..641: Routine6;
    642..827: Routine7;
    828..925: Routine8;
    929..943: Routine9;
    962..1130: Routine10;
    1143..1147: Routine11;
    1152..1333: Routine12;
    1342..1356: Routine13;
    1375..1461: Routine14;
    1462..1663: Routine15;
    1667..1890: Routine16;
    1891..2235: Routine17;
    2236..2765: Routine18;
    2766..2801: Routine18_1;
    2805..2849: Routine1;
    2850..2850: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

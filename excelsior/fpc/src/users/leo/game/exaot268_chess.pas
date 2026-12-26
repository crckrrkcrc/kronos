unit ExAot268_chess;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/chess.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init268(var Image: TCodeModule);
procedure Run268(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init268(var Image: TCodeModule);
  const DataBytes: array[0..2499] of Byte = (
    99,104,101,115,115,0,0,0,247,255,255,255,245,255,255,255,9,0,0,0,11,0,0,0,1,0,0,0,10,0,0,0,
    255,255,255,255,246,255,255,255,8,0,0,0,12,0,0,0,19,0,0,0,21,0,0,0,248,255,255,255,244,255,255,255,
    237,255,255,255,235,255,255,255,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,
    87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,
    87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,50,0,0,0,
    33,0,0,0,35,0,0,0,90,0,0,0,132,3,0,0,35,0,0,0,33,0,0,0,50,0,0,0,87,4,0,0,
    87,4,0,0,10,0,0,0,10,0,0,0,10,0,0,0,10,0,0,0,10,0,0,0,10,0,0,0,10,0,0,0,
    10,0,0,0,87,4,0,0,87,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,87,4,0,0,87,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,87,4,0,0,87,4,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,87,4,0,0,
    87,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,87,4,0,0,87,4,0,0,246,255,255,255,246,255,255,255,246,255,255,255,246,255,255,255,246,255,255,255,
    246,255,255,255,246,255,255,255,246,255,255,255,87,4,0,0,87,4,0,0,206,255,255,255,223,255,255,255,221,255,255,255,
    166,255,255,255,124,252,255,255,221,255,255,255,223,255,255,255,206,255,255,255,87,4,0,0,87,4,0,0,87,4,0,0,
    87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,
    87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,87,4,0,0,
    87,4,0,0,87,4,0,0,36,0,0,0,35,0,0,0,23,0,0,0,28,0,0,0,34,0,0,0,37,0,0,0,
    24,0,0,0,27,0,0,0,25,0,0,0,22,0,0,0,29,0,0,0,33,0,0,0,38,0,0,0,32,0,0,0,
    39,0,0,0,26,0,0,0,6,0,0,0,6,0,0,0,4,0,0,0,4,0,0,0,6,0,0,0,6,0,0,0,
    3,0,0,0,3,0,0,0,1,0,0,0,2,0,0,0,2,0,0,0,6,0,0,0,6,0,0,0,6,0,0,0,
    6,0,0,0,5,0,0,0,90,0,0,0,50,0,0,0,35,0,0,0,33,0,0,0,132,3,0,0,10,0,0,0,
    86,0,0,0,85,0,0,0,93,0,0,0,98,0,0,0,84,0,0,0,87,0,0,0,94,0,0,0,97,0,0,0,
    95,0,0,0,92,0,0,0,99,0,0,0,83,0,0,0,88,0,0,0,82,0,0,0,89,0,0,0,96,0,0,0,
    6,0,0,0,6,0,0,0,4,0,0,0,4,0,0,0,6,0,0,0,6,0,0,0,3,0,0,0,3,0,0,0,
    1,0,0,0,2,0,0,0,2,0,0,0,6,0,0,0,6,0,0,0,6,0,0,0,6,0,0,0,5,0,0,0,
    166,255,255,255,206,255,255,255,221,255,255,255,223,255,255,255,124,252,255,255,246,255,255,255,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,
    2,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,3,0,0,0,4,0,0,0,
    5,0,0,0,5,0,0,0,4,0,0,0,3,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,
    4,0,0,0,6,0,0,0,7,0,0,0,7,0,0,0,6,0,0,0,4,0,0,0,2,0,0,0,0,0,0,0,
    0,0,0,0,3,0,0,0,5,0,0,0,7,0,0,0,8,0,0,0,8,0,0,0,7,0,0,0,5,0,0,0,
    3,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,5,0,0,0,7,0,0,0,8,0,0,0,8,0,0,0,
    7,0,0,0,5,0,0,0,3,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,4,0,0,0,6,0,0,0,
    7,0,0,0,7,0,0,0,6,0,0,0,4,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,
    3,0,0,0,4,0,0,0,5,0,0,0,5,0,0,0,4,0,0,0,3,0,0,0,1,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,1,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,2,0,0,0,1,0,0,0,
    0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,3,0,0,0,4,0,0,0,0,0,0,0,1,0,0,0,
    10,0,0,0,8,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,174,4,0,0,190,4,0,0,206,4,0,0,222,4,0,0,238,4,0,0,253,4,0,0,
    145,8,0,0,161,8,0,0,177,8,0,0,193,8,0,0,209,8,0,0,224,8,0,0,232,207,210,207,219,207,44,209,
    32,211,207,199,204,193,211,206,193,32,211,32,215,193,219,201,205,32,208,210,197,196,204,207,214,197,206,201,197,205,0,0,
    241,32,207,212,203,204,207,206,209,192,32,215,193,219,197,32,208,210,197,196,204,207,214,197,206,201,197,0,247,217,32,196,
    207,204,214,206,207,32,194,217,212,216,32,219,213,212,206,201,203,0,0,0,240,225,244,0,240,207,218,196,210,193,215,204,
    209,192,33,32,237,225,244,33,0,0,0,0,240,197,219,203,193,32,208,210,197,215,210,193,212,201,204,193,211,216,32,215,
    32,230,197,210,218,209,0,0,240,225,244,0,247,193,205,32,237,225,244,46,46,46,32,226,204,193,199,207,196,193,210,192,
    32,218,193,32,215,206,201,205,193,206,201,197,46,0,0,0,251,225,232,0,236,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,232,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,169,29,0,0,121,29,0,0,205,29,0,0,131,29,0,0,89,29,0,0,141,29,0,0,151,29,0,0,
    111,29,0,0,187,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,227,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,
    89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,89,29,0,0,223,29,0,0,
    0,0,0,0,191,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,
    235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,187,30,0,0,
    235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,
    235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,
    235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,235,30,0,0,139,30,0,0,96,30,0,0,171,30,0,0,
    105,30,0,0,235,30,0,0,114,30,0,0,123,30,0,0,87,30,0,0,155,30,0,0,242,207,203,201,210,207,215,203,
    193,32,206,197,215,207,218,205,207,214,206,193,0,0,0,0,232,207,196,32,208,207,196,32,251,225,232,33,92,110,0,0,
    238,197,208,210,193,215,201,204,216,206,217,202,32,200,207,196,92,110,0,0,240,197,219,203,193,32,208,210,197,215,210,193,
    212,201,204,193,211,216,32,215,32,230,197,210,218,209,0,0,251,225,232,0,4,32,0,0,192,0,0,0,152,0,0,0,
    81,1,0,0,152,3,0,0,111,1,0,0,168,1,0,0,205,1,0,0,61,2,0,0,167,2,0,0,114,7,0,0,
    17,5,0,0,74,5,0,0,111,5,0,0,245,5,0,0,117,6,0,0,244,8,0,0,186,11,0,0,188,12,0,0,
    101,14,0,0,148,22,0,0,192,19,0,0,7,20,0,0,120,20,0,0,253,20,0,0,110,21,0,0,228,21,0,0,
    72,23,0,0,76,24,0,0,228,25,0,0,62,26,0,0,47,26,0,0,236,27,0,0,47,28,0,0,1,31,0,0,
    80,29,0,0,52,30,0,0,18,30,0,0,27,0,0,0,144,1,0,0,25,0,0,0,100,0,0,0,22,0,0,0,
    6,0,0,0,21,0,0,0,10,0,0,0,20,0,0,0,100,0,0,0,19,0,0,0,100,0,0,0,18,0,0,0,
    16,0,0,0,12,0,0,0,6,0,0,0,11,0,0,0,16,0,0,0,10,0,0,0,16,0,0,0,6,0,0,0,
    6,0,0,0,5,0,0,0,16,0,0,0,4,0,0,0,16,0,0,0,3,0,0,0,120,0,0,0,2,0,0,0,
    120,0,0,0);

  begin with Image do begin
    Name := 'chess'; Path := Name+'.pas';
    Pool := 557; Procs := 38; Code := Procs;
    Multi := 15; Extra := 1048;
    Globals := 211; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 269;
  end end;

procedure Run268(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B152, B160, B163, B172, B191;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      152: goto B152;
      160: goto B160;
      163: goto B163;
      172: goto B172;
      191: goto B191;
    else D.Trap('invalid continuation') end;
  B152:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(163); goto B163 end else begin D.Step(160); goto B160 end;
  B160:
    D.Trap('TRAP 72');
    Exit;
  B163:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(191); goto B191 end else begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(172); goto B172 end else begin D.Step(191); goto B191 end;
  B191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B192, B199, B203, B218, B254, B263, B270, B277, B284, B291, B298, B305, B315, B323, B331;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      192: goto B192;
      199: goto B199;
      203: goto B203;
      218: goto B218;
      254: goto B254;
      263: goto B263;
      270: goto B270;
      277: goto B277;
      284: goto B284;
      291: goto B291;
      298: goto B298;
      305: goto B305;
      315: goto B315;
      323: goto B323;
      331: goto B331;
    else D.Trap('invalid continuation') end;
  B192:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 100;
    begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    begin D.Step(203); goto B203 end;
  B203:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(199); goto B199 end else begin D.Step(218); goto B218 end;
  B218:
    D.Words[D.Global(13)] := 16;
    D.Words[D.Global(14)] := 1;
    D.Words[D.Global(15)] := 1;
    D.Words[D.Global(7)] := 16;
    D.Words[D.Global(8)] := 1;
    D.Words[D.Global(9)] := 1;
    D.Words[D.Global(23)] := 0;
    D.Words[D.Global(24)] := 1090;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(26)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 254;
    D.Enter(2,D.Frame^);
    Exit;
  B254:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(119);
    D.ResultWord(v2);
    D.ResultWord(119);
    PC := 263;
    D.Enter(2,D.Frame^);
    Exit;
  B263:
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+138;
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 270;
    D.Enter(2,D.Frame^);
    Exit;
  B270:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 277;
    D.Enter(2,D.Frame^);
    Exit;
  B277:
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+170;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 284;
    D.Enter(2,D.Frame^);
    Exit;
  B284:
    v1 := D.Words[D.Global(10)];
    v2 := D.Pool()+176;
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 291;
    D.Enter(2,D.Frame^);
    Exit;
  B291:
    v1 := D.Words[D.Global(11)];
    v2 := D.Pool()+192;
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 298;
    D.Enter(2,D.Frame^);
    Exit;
  B298:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+208;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 305;
    D.Enter(2,D.Frame^);
    Exit;
  B305:
    v1 := D.Words[D.Global(20)];
    v2 := D.Pool()+214;
    D.ResultWord(v1);
    D.ResultWord(99);
    D.ResultWord(v2);
    D.ResultWord(99);
    PC := 315;
    D.Enter(2,D.Frame^);
    Exit;
  B315:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+314;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 323;
    D.Enter(2,D.Frame^);
    Exit;
  B323:
    v1 := D.Words[D.Global(21)];
    v2 := D.Pool()+320;
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 331;
    D.Enter(2,D.Frame^);
    Exit;
  B331:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ForwardWords(v1,v2,120);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B337, B350, B366;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      337: goto B337;
      350: goto B350;
      366: goto B366;
    else D.Trap('invalid continuation') end;
  B337:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(366); goto B366 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(350); goto B350 end else begin D.Step(366); goto B366 end;
  B366:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B367;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      367: goto B367;
    else D.Trap('invalid continuation') end;
  B367:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (7));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (4));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v1)+(v6))] := v10;
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) - (5));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) - (1));
    if (v16<0) or (v16>119) then D.Trap('range');
    D.Words[D.Check(Int64(v11)+(v16))] := 0;
    v17 := D.Words[D.Global(2)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) - (4));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := LongInt(Int64(v21) - (1));
    if (v22<0) or (v22>119) then D.Trap('range');
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := LongInt(Int64(v23) - (6));
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.Words[D.Check(Int64(v17)+(v22))] := v26;
    v27 := D.Words[D.Global(16)];
    v28 := D.Words[D.Check(D.Frame^)];
    v29 := LongInt(Int64(v28) - (3));
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := D.Words[D.Check(Int64(v30)+0)];
    v32 := LongInt(Int64(v27) - (v31));
    D.Words[D.Global(16)] := v32;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B424, B460;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      424: goto B424;
      460: goto B460;
    else D.Trap('invalid continuation') end;
  B424:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Global(16)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) - (6));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Global(6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Global(5)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := LongInt(Int64(v14) - (7));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v17) - (1));
    if (v18<0) or (v18>15) then D.Trap('range');
    D.Words[D.Check(Int64(v13)+(v18))] := 1;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+6)];
    D.Words[D.Check(Int64(v20)+0)] := 1;
    v21 := D.Words[D.Check(D.Frame^)];
    PC := 460;
    D.Enter(5,v21);
    Exit;
  B460:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B461, B483, B488, B543, B552, B560, B564, B566, B569, B571;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      461: goto B461;
      483: goto B483;
      488: goto B488;
      543: goto B543;
      552: goto B552;
      560: goto B560;
      564: goto B564;
      566: goto B566;
      569: goto B569;
      571: goto B571;
    else D.Trap('invalid continuation') end;
  B461:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := Ord(v9 > v13);
    if v14=0 then begin D.Step(488); goto B488 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B488:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (1));
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v3)+(v8))];
    D.Words[D.Check(Int64(v2)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (4));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (5));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+8)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := LongInt(Int64(v16) + (v19));
    D.Words[D.Check(Int64(v12)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := LongInt(Int64(v21) - (3));
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := D.Words[D.Global(2)];
    v25 := D.Words[D.Check(D.Frame^)];
    v26 := LongInt(Int64(v25) - (4));
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := LongInt(Int64(v28) - (1));
    if (v29<0) or (v29>119) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v24)+(v29))];
    D.Words[D.Check(Int64(v23)+0)] := v30;
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := LongInt(Int64(v31) - (3));
    v33 := D.Words[D.Check(Int64(v32)+0)];
    v34 := D.Words[D.Check(Int64(v33)+0)];
    v35 := Ord(v34 <= 0);
    if v35=0 then begin D.Step(461); goto B461 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(564); goto B564 end end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(571); goto B571 end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Argument();
    if v1=0 then begin D.Step(571); goto B571 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 569;
    D.Enter(5,v1);
    Exit;
  B569:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B571:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B573, B595, B600, B649, B658, B666, B670, B672, B675, B677;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      573: goto B573;
      595: goto B595;
      600: goto B600;
      649: goto B649;
      658: goto B658;
      666: goto B666;
      670: goto B670;
      672: goto B672;
      675: goto B675;
      677: goto B677;
    else D.Trap('invalid continuation') end;
  B573:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := Ord(v9 > v13);
    if v14=0 then begin D.Step(600); goto B600 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B600:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(18)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v8)+(v13))];
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(Int64(v3)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := LongInt(Int64(v16) - (3));
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Global(2)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := LongInt(Int64(v20) - (4));
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v23) - (1));
    if (v24<0) or (v24>119) then D.Trap('range');
    v25 := D.Words[D.Check(Int64(v19)+(v24))];
    D.Words[D.Check(Int64(v18)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := LongInt(Int64(v26) - (3));
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := Ord(v29 <= 0);
    if v30=0 then begin D.Step(573); goto B573 end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(670); goto B670 end end else begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(677); goto B677 end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Argument();
    if v1=0 then begin D.Step(677); goto B677 end else begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 675;
    D.Enter(5,v1);
    Exit;
  B675:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B677:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B679, B697, B702, B711, B748, B758, B761, B763, B769, B772, B774, B782, B791, B801, B838, B844, B847, B849, B898, B900, B908, B911, B913, B916, B918;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      679: goto B679;
      697: goto B697;
      702: goto B702;
      711: goto B711;
      748: goto B748;
      758: goto B758;
      761: goto B761;
      763: goto B763;
      769: goto B769;
      772: goto B772;
      774: goto B774;
      782: goto B782;
      791: goto B791;
      801: goto B801;
      838: goto B838;
      844: goto B844;
      847: goto B847;
      849: goto B849;
      898: goto B898;
      900: goto B900;
      908: goto B908;
      911: goto B911;
      913: goto B913;
      916: goto B916;
      918: goto B918;
    else D.Trap('invalid continuation') end;
  B679:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 > 4);
    if v10=0 then begin D.Step(702); goto B702 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B702:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 2);
    if v5=0 then begin D.Step(782); goto B782 end else begin D.Step(711); goto B711 end;
  B711:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (10));
    D.Words[D.Check(Int64(v3)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (3));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (4));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) - (1));
    if (v17<0) or (v17>119) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v12)+(v17))];
    D.Words[D.Check(Int64(v11)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) - (3));
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := Ord(v22=0);
    if v23=0 then begin D.Step(774); goto B774 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 >= 90);
    if v5=0 then begin D.Step(763); goto B763 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 761;
    D.Enter(6,v1);
    Exit;
  B761:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(918); goto B918 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 772;
    D.Enter(5,v1);
    Exit;
  B772:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B774:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v3)+0)] := 2;
    begin D.Step(679); goto B679 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(849); goto B849 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <= 40);
    if v5=0 then begin D.Step(679); goto B679 end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Check(Int64(v7)+20);
    D.Words[D.Check(Int64(v3)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (3));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (4));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) - (1));
    if (v17<0) or (v17>119) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v12)+(v17))];
    D.Words[D.Check(Int64(v11)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) - (3));
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := Ord(v22=0);
    if v23=0 then begin D.Step(679); goto B679 end else begin D.Step(838); goto B838 end;
  B838:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(918); goto B918 end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 847;
    D.Enter(5,v1);
    Exit;
  B847:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(18)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v8)+(v13))];
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(Int64(v3)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := LongInt(Int64(v16) - (3));
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Global(2)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := LongInt(Int64(v20) - (4));
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v23) - (1));
    if (v24<0) or (v24>119) then D.Trap('range');
    v25 := D.Words[D.Check(Int64(v19)+(v24))];
    D.Words[D.Check(Int64(v18)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := LongInt(Int64(v26) - (3));
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := Ord(v29 < 0);
    if v30=0 then begin D.Step(679); goto B679 end else begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(4);
    begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 < 90);
    if v6=0 then begin D.Step(913); goto B913 end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 911;
    D.Enter(5,v1);
    Exit;
  B911:
    begin D.Step(916); goto B916 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 916;
    D.Enter(6,v1);
    Exit;
  B916:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B918:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B920, B934, B940, B968, B1020, B1021, B1025, B1033, B1037, B1043, B1049, B1077, B1084, B1090, B1093, B1095, B1096, B1097, B1098, B1100, B1101, B1102, B1104, B1105, B1110, B1111, B1113, B1114, B1115, B1117, B1118, B1120, B1134, B1139, B1187, B1195, B1198, B1211, B1214, B1227, B1230, B1243, B1246, B1259, B1262, B1274, B1277, B1285, B1288, B1292, B1296;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      920: goto B920;
      934: goto B934;
      940: goto B940;
      968: goto B968;
      1020: goto B1020;
      1021: goto B1021;
      1025: goto B1025;
      1033: goto B1033;
      1037: goto B1037;
      1043: goto B1043;
      1049: goto B1049;
      1077: goto B1077;
      1084: goto B1084;
      1090: goto B1090;
      1093: goto B1093;
      1095: goto B1095;
      1096: goto B1096;
      1097: goto B1097;
      1098: goto B1098;
      1100: goto B1100;
      1101: goto B1101;
      1102: goto B1102;
      1104: goto B1104;
      1105: goto B1105;
      1110: goto B1110;
      1111: goto B1111;
      1113: goto B1113;
      1114: goto B1114;
      1115: goto B1115;
      1117: goto B1117;
      1118: goto B1118;
      1120: goto B1120;
      1134: goto B1134;
      1139: goto B1139;
      1187: goto B1187;
      1195: goto B1195;
      1198: goto B1198;
      1211: goto B1211;
      1214: goto B1214;
      1227: goto B1227;
      1230: goto B1230;
      1243: goto B1243;
      1246: goto B1246;
      1259: goto B1259;
      1262: goto B1262;
      1274: goto B1274;
      1277: goto B1277;
      1285: goto B1285;
      1288: goto B1288;
      1292: goto B1292;
      1296: goto B1296;
    else D.Trap('invalid continuation') end;
  B920:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Pool()+330;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(1025); goto B1025 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(968); goto B968 end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Global(16)] := v7;
    v8 := D.Words[D.Check(D.Frame^-6)];
    v9 := D.Words[D.Global(6)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Global(5)];
    v12 := D.Words[D.Check(D.Frame^-7)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) - (1));
    if (v14<0) or (v14>15) then D.Trap('range');
    D.Words[D.Check(Int64(v11)+(v14))] := 6;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+0)] := 0;
    begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^-7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^-5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v1)+(v4))] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^-5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>119) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^-6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v7)+(v10))] := v12;
    v13 := D.Words[D.Global(2)];
    v14 := D.Words[D.Check(D.Frame^-4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) - (1));
    if (v16<0) or (v16>119) then D.Trap('range');
    v17 := D.Words[D.Check(D.Frame^-3)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v13)+(v16))] := v18;
    v19 := D.Words[D.Global(16)];
    v20 := D.Words[D.Check(D.Frame^-3)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := LongInt(Int64(v19) + (v21));
    D.Words[D.Global(16)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := Ord(v24 <= 0);
    if v25=0 then begin D.Step(1021); goto B1021 end else begin D.Step(1020); goto B1020 end;
  B1020:
    D.ReturnFrame();
    Exit;
  B1021:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1033); goto B1033 end;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^-4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>119) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v7)+(v10))];
    D.Words[D.Check(Int64(v6)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^-3)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := Ord(v13 <= 0);
    if v14=0 then begin D.Step(1097); goto B1097 end else begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1093); goto B1093 end end else begin D.Step(1084); goto B1084 end;
  B1084:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1090); goto B1090 end;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1095); goto B1095 end;
  B1095:
    PC := 1096;
    D.Enter(5,D.Frame^);
    Exit;
  B1096:
    D.ReturnFrame();
    Exit;
  B1097:
    PC := 1098;
    D.Enter(7,D.Frame^);
    Exit;
  B1098:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1100); goto B1100 end;
  B1100:
    D.ReturnFrame();
    Exit;
  B1101:
    PC := 1102;
    D.Enter(7,D.Frame^);
    Exit;
  B1102:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1104); goto B1104 end;
  B1104:
    D.ReturnFrame();
    Exit;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1110); goto B1110 end;
  B1110:
    PC := 1111;
    D.Enter(8,D.Frame^);
    Exit;
  B1111:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1113); goto B1113 end;
  B1113:
    D.ReturnFrame();
    Exit;
  B1114:
    PC := 1115;
    D.Enter(9,D.Frame^);
    Exit;
  B1115:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1117); goto B1117 end;
  B1117:
    D.ReturnFrame();
    Exit;
  B1118:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Check(D.Frame^-7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1134); goto B1134 end;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1139:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^-7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v5))];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^-6)];
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^-5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>119) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v8)+(v11))];
    D.Words[D.Check(Int64(v7)+0)] := v12;
    v13 := D.Words[D.Global(5)];
    v14 := D.Words[D.Check(D.Frame^-7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) - (1));
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v13)+(v16))];
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^-6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Global(6)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := LongInt(Int64(v21) - (1));
    if (v22<0) or (v22>5) then D.Trap('range');
    v23 := D.Words[D.Check(Int64(v20)+(v22))];
    v24 := Ord(v19 = v23);
    if v24=0 then begin D.Step(1120); goto B1120 end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1288); goto B1288 end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1198:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    PC := 1211;
    D.Enter(7,D.Frame^);
    Exit;
  B1211:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1292); goto B1292 end;
  B1214:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    PC := 1227;
    D.Enter(7,D.Frame^);
    Exit;
  B1227:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1292); goto B1292 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    PC := 1243;
    D.Enter(7,D.Frame^);
    Exit;
  B1243:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1292); goto B1292 end;
  B1246:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 16;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    PC := 1259;
    D.Enter(8,D.Frame^);
    Exit;
  B1259:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1292); goto B1292 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    PC := 1274;
    D.Enter(8,D.Frame^);
    Exit;
  B1274:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1292); goto B1292 end;
  B1277:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    PC := 1285;
    D.Enter(9,D.Frame^);
    Exit;
  B1285:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1292); goto B1292 end;
  B1288:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1296); goto B1296 end;
  B1296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1297;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      1297: goto B1297;
    else D.Trap('invalid continuation') end;
  B1297:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (7));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (4));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v1)+(v6))] := v10;
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) - (5));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) - (1));
    if (v16<0) or (v16>119) then D.Trap('range');
    D.Words[D.Check(Int64(v11)+(v16))] := 0;
    v17 := D.Words[D.Global(2)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) - (4));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := LongInt(Int64(v21) - (1));
    if (v22<0) or (v22>119) then D.Trap('range');
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := LongInt(Int64(v23) - (6));
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.Words[D.Check(Int64(v17)+(v22))] := v26;
    v27 := D.Words[D.Global(16)];
    v28 := D.Words[D.Check(D.Frame^)];
    v29 := LongInt(Int64(v28) - (3));
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := D.Words[D.Check(Int64(v30)+0)];
    v32 := LongInt(Int64(v27) - (v31));
    D.Words[D.Global(16)] := v32;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1354, B1390;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1354: goto B1354;
      1390: goto B1390;
    else D.Trap('invalid continuation') end;
  B1354:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Global(16)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) - (6));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Global(12)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Global(11)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := LongInt(Int64(v14) - (7));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v17) - (1));
    if (v18<0) or (v18>15) then D.Trap('range');
    D.Words[D.Check(Int64(v13)+(v18))] := 1;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+6)];
    D.Words[D.Check(Int64(v20)+0)] := 1;
    v21 := D.Words[D.Check(D.Frame^)];
    PC := 1390;
    D.Enter(11,v21);
    Exit;
  B1390:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1391, B1413, B1418, B1473, B1484, B1493, B1502, B1504, B1512, B1516, B1518, B1521, B1523;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      1391: goto B1391;
      1413: goto B1413;
      1418: goto B1418;
      1473: goto B1473;
      1484: goto B1484;
      1493: goto B1493;
      1502: goto B1502;
      1504: goto B1504;
      1512: goto B1512;
      1516: goto B1516;
      1518: goto B1518;
      1521: goto B1521;
      1523: goto B1523;
    else D.Trap('invalid continuation') end;
  B1391:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := Ord(v9 > v13);
    if v14=0 then begin D.Step(1418); goto B1418 end else begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1418:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (1));
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v3)+(v8))];
    D.Words[D.Check(Int64(v2)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (4));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (5));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+8)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := LongInt(Int64(v16) + (v19));
    D.Words[D.Check(Int64(v12)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := LongInt(Int64(v21) - (3));
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := D.Words[D.Global(2)];
    v25 := D.Words[D.Check(D.Frame^)];
    v26 := LongInt(Int64(v25) - (4));
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := LongInt(Int64(v28) - (1));
    if (v29<0) or (v29>119) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v24)+(v29))];
    D.Words[D.Check(Int64(v23)+0)] := v30;
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := LongInt(Int64(v31) - (3));
    v33 := D.Words[D.Check(Int64(v32)+0)];
    v34 := D.Words[D.Check(Int64(v33)+0)];
    v35 := Ord(v34 >= 0);
    if v35=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1473); goto B1473 end;
  B1473:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 1000);
    if v5=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1502); goto B1502 end end else begin D.Step(1493); goto B1493 end;
  B1493:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 1000);
    D.ResultWord(v5);
    begin D.Step(1502); goto B1502 end;
  B1502:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1516); goto B1516 end end else begin D.Step(1504); goto B1504 end;
  B1504:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(1516); goto B1516 end;
  B1516:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1518); goto B1518 end;
  B1518:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1521;
    D.Enter(11,v1);
    Exit;
  B1521:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1523:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1525, B1547, B1552, B1601, B1612, B1621, B1630, B1632, B1640, B1644, B1646, B1649, B1651;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      1525: goto B1525;
      1547: goto B1547;
      1552: goto B1552;
      1601: goto B1601;
      1612: goto B1612;
      1621: goto B1621;
      1630: goto B1630;
      1632: goto B1632;
      1640: goto B1640;
      1644: goto B1644;
      1646: goto B1646;
      1649: goto B1649;
      1651: goto B1651;
    else D.Trap('invalid continuation') end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := Ord(v9 > v13);
    if v14=0 then begin D.Step(1552); goto B1552 end else begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1552:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(18)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v8)+(v13))];
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(Int64(v3)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := LongInt(Int64(v16) - (3));
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Global(2)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := LongInt(Int64(v20) - (4));
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v23) - (1));
    if (v24<0) or (v24>119) then D.Trap('range');
    v25 := D.Words[D.Check(Int64(v19)+(v24))];
    D.Words[D.Check(Int64(v18)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := LongInt(Int64(v26) - (3));
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := Ord(v29 >= 0);
    if v30=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 1000);
    if v5=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1630); goto B1630 end end else begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 1000);
    D.ResultWord(v5);
    begin D.Step(1630); goto B1630 end;
  B1630:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1644); goto B1644 end end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1649;
    D.Enter(11,v1);
    Exit;
  B1649:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1651:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1653, B1671, B1676, B1685, B1722, B1732, B1735, B1737, B1743, B1746, B1748, B1756, B1765, B1775, B1813, B1819, B1822, B1824, B1873, B1884, B1894, B1897, B1899, B1902, B1904;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      1653: goto B1653;
      1671: goto B1671;
      1676: goto B1676;
      1685: goto B1685;
      1722: goto B1722;
      1732: goto B1732;
      1735: goto B1735;
      1737: goto B1737;
      1743: goto B1743;
      1746: goto B1746;
      1748: goto B1748;
      1756: goto B1756;
      1765: goto B1765;
      1775: goto B1775;
      1813: goto B1813;
      1819: goto B1819;
      1822: goto B1822;
      1824: goto B1824;
      1873: goto B1873;
      1884: goto B1884;
      1894: goto B1894;
      1897: goto B1897;
      1899: goto B1899;
      1902: goto B1902;
      1904: goto B1904;
    else D.Trap('invalid continuation') end;
  B1653:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 > 4);
    if v10=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1671); goto B1671 end;
  B1671:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1676:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 2);
    if v5=0 then begin D.Step(1756); goto B1756 end else begin D.Step(1685); goto B1685 end;
  B1685:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (10));
    D.Words[D.Check(Int64(v3)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (3));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (4));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) - (1));
    if (v17<0) or (v17>119) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v12)+(v17))];
    D.Words[D.Check(Int64(v11)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) - (3));
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := Ord(v22=0);
    if v23=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <= 30);
    if v5=0 then begin D.Step(1737); goto B1737 end else begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1735;
    D.Enter(12,v1);
    Exit;
  B1735:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1737:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1743); goto B1743 end;
  B1743:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1746;
    D.Enter(11,v1);
    Exit;
  B1746:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1748:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v3)+0)] := 2;
    begin D.Step(1653); goto B1653 end;
  B1756:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 >= 80);
    if v5=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1775); goto B1775 end;
  B1775:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (20));
    D.Words[D.Check(Int64(v3)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (3));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (4));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) - (1));
    if (v17<0) or (v17>119) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v12)+(v17))];
    D.Words[D.Check(Int64(v11)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) - (3));
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := Ord(v22=0);
    if v23=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1813); goto B1813 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1822;
    D.Enter(11,v1);
    Exit;
  B1822:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1824:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(18)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v8)+(v13))];
    v15 := LongInt(Int64(v7) - (v14));
    D.Words[D.Check(Int64(v3)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := LongInt(Int64(v16) - (3));
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Global(2)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := LongInt(Int64(v20) - (4));
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v23) - (1));
    if (v24<0) or (v24>119) then D.Trap('range');
    v25 := D.Words[D.Check(Int64(v19)+(v24))];
    D.Words[D.Check(Int64(v18)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := LongInt(Int64(v26) - (3));
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := Ord(v29 > 0);
    if v30=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1873); goto B1873 end;
  B1873:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 1000);
    if v5=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <= 30);
    if v5=0 then begin D.Step(1899); goto B1899 end else begin D.Step(1894); goto B1894 end;
  B1894:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1897;
    D.Enter(12,v1);
    Exit;
  B1897:
    begin D.Step(1902); goto B1902 end;
  B1899:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1902;
    D.Enter(11,v1);
    Exit;
  B1902:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1904:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1906, B1920, B1926, B1954, B2006, B2007, B2011, B2019, B2023, B2029, B2035, B2063, B2072, B2079, B2085, B2088, B2090, B2091, B2092, B2093, B2095, B2096, B2097, B2099, B2100, B2105, B2106, B2108, B2109, B2110, B2112, B2113, B2115, B2129, B2134, B2182, B2190, B2193, B2206, B2209, B2222, B2225, B2238, B2241, B2254, B2257, B2269, B2272, B2280, B2283, B2287, B2291;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      1906: goto B1906;
      1920: goto B1920;
      1926: goto B1926;
      1954: goto B1954;
      2006: goto B2006;
      2007: goto B2007;
      2011: goto B2011;
      2019: goto B2019;
      2023: goto B2023;
      2029: goto B2029;
      2035: goto B2035;
      2063: goto B2063;
      2072: goto B2072;
      2079: goto B2079;
      2085: goto B2085;
      2088: goto B2088;
      2090: goto B2090;
      2091: goto B2091;
      2092: goto B2092;
      2093: goto B2093;
      2095: goto B2095;
      2096: goto B2096;
      2097: goto B2097;
      2099: goto B2099;
      2100: goto B2100;
      2105: goto B2105;
      2106: goto B2106;
      2108: goto B2108;
      2109: goto B2109;
      2110: goto B2110;
      2112: goto B2112;
      2113: goto B2113;
      2115: goto B2115;
      2129: goto B2129;
      2134: goto B2134;
      2182: goto B2182;
      2190: goto B2190;
      2193: goto B2193;
      2206: goto B2206;
      2209: goto B2209;
      2222: goto B2222;
      2225: goto B2225;
      2238: goto B2238;
      2241: goto B2241;
      2254: goto B2254;
      2257: goto B2257;
      2269: goto B2269;
      2272: goto B2272;
      2280: goto B2280;
      2283: goto B2283;
      2287: goto B2287;
      2291: goto B2291;
    else D.Trap('invalid continuation') end;
  B1906:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Pool()+336;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2011); goto B2011 end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1954); goto B1954 end else begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Global(16)] := v7;
    v8 := D.Words[D.Check(D.Frame^-6)];
    v9 := D.Words[D.Global(12)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Check(D.Frame^-7)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) - (1));
    if (v14<0) or (v14>15) then D.Trap('range');
    D.Words[D.Check(Int64(v11)+(v14))] := 6;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+0)] := 0;
    begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^-7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^-5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v1)+(v4))] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^-5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>119) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^-6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v7)+(v10))] := v12;
    v13 := D.Words[D.Global(2)];
    v14 := D.Words[D.Check(D.Frame^-4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) - (1));
    if (v16<0) or (v16>119) then D.Trap('range');
    v17 := D.Words[D.Check(D.Frame^-3)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v13)+(v16))] := v18;
    v19 := D.Words[D.Global(16)];
    v20 := D.Words[D.Check(D.Frame^-3)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := LongInt(Int64(v19) + (v21));
    D.Words[D.Global(16)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := Ord(v24 <= 0);
    if v25=0 then begin D.Step(2007); goto B2007 end else begin D.Step(2006); goto B2006 end;
  B2006:
    D.ReturnFrame();
    Exit;
  B2007:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2019); goto B2019 end;
  B2011:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(2019); goto B2019 end;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2113); goto B2113 end else begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2096); goto B2096 end else begin D.Step(2035); goto B2035 end;
  B2035:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^-4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>119) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v7)+(v10))];
    D.Words[D.Check(Int64(v6)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^-3)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := Ord(v13 >= 0);
    if v14=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2063); goto B2063 end;
  B2063:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 1000);
    if v3=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2072); goto B2072 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2088); goto B2088 end end else begin D.Step(2079); goto B2079 end;
  B2079:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2085); goto B2085 end;
  B2085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2088); goto B2088 end;
  B2088:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2090); goto B2090 end;
  B2090:
    PC := 2091;
    D.Enter(11,D.Frame^);
    Exit;
  B2091:
    D.ReturnFrame();
    Exit;
  B2092:
    PC := 2093;
    D.Enter(13,D.Frame^);
    Exit;
  B2093:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2095); goto B2095 end;
  B2095:
    D.ReturnFrame();
    Exit;
  B2096:
    PC := 2097;
    D.Enter(13,D.Frame^);
    Exit;
  B2097:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2099); goto B2099 end;
  B2099:
    D.ReturnFrame();
    Exit;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2109); goto B2109 end else begin D.Step(2105); goto B2105 end;
  B2105:
    PC := 2106;
    D.Enter(14,D.Frame^);
    Exit;
  B2106:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2108); goto B2108 end;
  B2108:
    D.ReturnFrame();
    Exit;
  B2109:
    PC := 2110;
    D.Enter(15,D.Frame^);
    Exit;
  B2110:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2112); goto B2112 end;
  B2112:
    D.ReturnFrame();
    Exit;
  B2113:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2115); goto B2115 end;
  B2115:
    v1 := D.Words[D.Check(D.Frame^-7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2129); goto B2129 end;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B2134:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^-7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v5))];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^-6)];
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^-5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>119) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v8)+(v11))];
    D.Words[D.Check(Int64(v7)+0)] := v12;
    v13 := D.Words[D.Global(11)];
    v14 := D.Words[D.Check(D.Frame^-7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) - (1));
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v13)+(v16))];
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^-6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Global(12)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := LongInt(Int64(v21) - (1));
    if (v22<0) or (v22>5) then D.Trap('range');
    v23 := D.Words[D.Check(Int64(v20)+(v22))];
    v24 := Ord(v19 = v23);
    if v24=0 then begin D.Step(2115); goto B2115 end else begin D.Step(2182); goto B2182 end;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2190); goto B2190 end;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2193:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    PC := 2206;
    D.Enter(13,D.Frame^);
    Exit;
  B2206:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2287); goto B2287 end;
  B2209:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    PC := 2222;
    D.Enter(13,D.Frame^);
    Exit;
  B2222:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2287); goto B2287 end;
  B2225:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    PC := 2238;
    D.Enter(13,D.Frame^);
    Exit;
  B2238:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2287); goto B2287 end;
  B2241:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 16;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    PC := 2254;
    D.Enter(14,D.Frame^);
    Exit;
  B2254:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2287); goto B2287 end;
  B2257:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    PC := 2269;
    D.Enter(14,D.Frame^);
    Exit;
  B2269:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2287); goto B2287 end;
  B2272:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    PC := 2280;
    D.Enter(15,D.Frame^);
    Exit;
  B2280:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2287); goto B2287 end;
  B2283:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2291); goto B2291 end;
  B2291:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2292, B2302, B2309, B2315, B2338, B2341, B2350, B2362, B2371, B2383, B2392, B2401, B2403, B2409, B2432, B2435, B2444, B2456, B2465, B2477, B2486, B2495, B2497, B2502, B2505, B2507, B2512, B2525, B2530, B2536, B2559, B2601, B2614, B2619, B2647, B2673, B2676, B2685, B2697, B2706, B2718, B2727, B2736, B2737, B2744, B2771, B2774, B2783, B2795, B2804, B2816, B2825, B2834, B2835, B2887, B2890, B2892, B2897, B2910, B2915, B2926, B2934, B2960;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      2292: goto B2292;
      2302: goto B2302;
      2309: goto B2309;
      2315: goto B2315;
      2338: goto B2338;
      2341: goto B2341;
      2350: goto B2350;
      2362: goto B2362;
      2371: goto B2371;
      2383: goto B2383;
      2392: goto B2392;
      2401: goto B2401;
      2403: goto B2403;
      2409: goto B2409;
      2432: goto B2432;
      2435: goto B2435;
      2444: goto B2444;
      2456: goto B2456;
      2465: goto B2465;
      2477: goto B2477;
      2486: goto B2486;
      2495: goto B2495;
      2497: goto B2497;
      2502: goto B2502;
      2505: goto B2505;
      2507: goto B2507;
      2512: goto B2512;
      2525: goto B2525;
      2530: goto B2530;
      2536: goto B2536;
      2559: goto B2559;
      2601: goto B2601;
      2614: goto B2614;
      2619: goto B2619;
      2647: goto B2647;
      2673: goto B2673;
      2676: goto B2676;
      2685: goto B2685;
      2697: goto B2697;
      2706: goto B2706;
      2718: goto B2718;
      2727: goto B2727;
      2736: goto B2736;
      2737: goto B2737;
      2744: goto B2744;
      2771: goto B2771;
      2774: goto B2774;
      2783: goto B2783;
      2795: goto B2795;
      2804: goto B2804;
      2816: goto B2816;
      2825: goto B2825;
      2834: goto B2834;
      2835: goto B2835;
      2887: goto B2887;
      2890: goto B2890;
      2892: goto B2892;
      2897: goto B2897;
      2910: goto B2910;
      2915: goto B2915;
      2926: goto B2926;
      2934: goto B2934;
      2960: goto B2960;
    else D.Trap('invalid continuation') end;
  B2292:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2302); goto B2302 end;
  B2302:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2601); goto B2601 end else begin D.Step(2309); goto B2309 end;
  B2309:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2315); goto B2315 end;
  B2315:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+25)] := v3;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+26)] := 0;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+27)] := 0;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+28)] := v8;
    v9 := D.Words[D.Global(7)];
    v10 := Ord(v9 <= 0);
    if v10=0 then begin D.Step(2341); goto B2341 end else begin D.Step(2338); goto B2338 end;
  B2338:
    D.Trap('TRAP 72');
    Exit;
  B2341:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(2601); goto B2601 end else begin D.Step(2350); goto B2350 end;
  B2350:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 28);
    if v5=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2362); goto B2362 end;
  B2362:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 26;
    begin D.Step(2371); goto B2371 end;
  B2371:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 27);
    if v5=0 then begin D.Step(2392); goto B2392 end else begin D.Step(2383); goto B2383 end;
  B2383:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 29;
    begin D.Step(2392); goto B2392 end;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2350); goto B2350 end else begin D.Step(2401); goto B2401 end;
  B2401:
    begin D.Step(2601); goto B2601 end;
  B2403:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2497); goto B2497 end else begin D.Step(2409); goto B2409 end;
  B2409:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+21)] := v3;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+23)] := 0;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+24)] := 0;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v6)+25)] := v8;
    v9 := D.Words[D.Global(7)];
    v10 := Ord(v9 <= 0);
    if v10=0 then begin D.Step(2435); goto B2435 end else begin D.Step(2432); goto B2432 end;
  B2432:
    D.Trap('TRAP 72');
    Exit;
  B2435:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(2601); goto B2601 end else begin D.Step(2444); goto B2444 end;
  B2444:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 24);
    if v5=0 then begin D.Step(2465); goto B2465 end else begin D.Step(2456); goto B2456 end;
  B2456:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 26;
    begin D.Step(2465); goto B2465 end;
  B2465:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 25);
    if v5=0 then begin D.Step(2486); goto B2486 end else begin D.Step(2477); goto B2477 end;
  B2477:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 22;
    begin D.Step(2486); goto B2486 end;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2495); goto B2495 end;
  B2495:
    begin D.Step(2601); goto B2601 end;
  B2497:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2505); goto B2505 end else begin D.Step(2502); goto B2502 end;
  B2502:
    D.Trap('TRAP 72');
    Exit;
  B2505:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(2507); goto B2507 end;
  B2507:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2512); goto B2512 end;
  B2512:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2507); goto B2507 end;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2559); goto B2559 end else begin D.Step(2536); goto B2536 end;
  B2536:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Global(16)] := v7;
    v8 := D.Words[D.Check(D.Frame^-3)];
    v9 := D.Words[D.Global(6)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Global(5)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>15) then D.Trap('range');
    D.Words[D.Check(Int64(v11)+(v13))] := 6;
    begin D.Step(2559); goto B2559 end;
  B2559:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    v6 := D.Words[D.Global(16)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Global(16)] := v9;
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^-2)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>119) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^-3)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v10)+(v13))] := v15;
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Check(D.Frame^-1)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := LongInt(Int64(v18) - (1));
    if (v19<0) or (v19>119) then D.Trap('range');
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    D.Words[D.Check(Int64(v16)+(v19))] := v21;
    begin D.Step(2601); goto B2601 end;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(26)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2614); goto B2614 end;
  B2614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B2619:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^-3)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(2737); goto B2737 end else begin D.Step(2647); goto B2647 end;
  B2647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+25)] := 0;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+26)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v6)+27)] := v8;
    v9 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+28)] := 0;
    v10 := D.Words[D.Global(7)];
    v11 := Ord(v10 <= 0);
    if v11=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2673); goto B2673 end;
  B2673:
    D.Trap('TRAP 72');
    Exit;
  B2676:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(2736); goto B2736 end else begin D.Step(2685); goto B2685 end;
  B2685:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 26);
    if v5=0 then begin D.Step(2706); goto B2706 end else begin D.Step(2697); goto B2697 end;
  B2697:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 28;
    begin D.Step(2706); goto B2706 end;
  B2706:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 29);
    if v5=0 then begin D.Step(2727); goto B2727 end else begin D.Step(2718); goto B2718 end;
  B2718:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 27;
    begin D.Step(2727); goto B2727 end;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2685); goto B2685 end else begin D.Step(2736); goto B2736 end;
  B2736:
    D.ReturnFrame();
    Exit;
  B2737:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2835); goto B2835 end else begin D.Step(2744); goto B2744 end;
  B2744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+21)] := 0;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+23)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+24)] := v9;
    v10 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v10)+25)] := 0;
    v11 := D.Words[D.Global(7)];
    v12 := Ord(v11 <= 0);
    if v12=0 then begin D.Step(2774); goto B2774 end else begin D.Step(2771); goto B2771 end;
  B2771:
    D.Trap('TRAP 72');
    Exit;
  B2774:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(2834); goto B2834 end else begin D.Step(2783); goto B2783 end;
  B2783:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 26);
    if v5=0 then begin D.Step(2804); goto B2804 end else begin D.Step(2795); goto B2795 end;
  B2795:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 24;
    begin D.Step(2804); goto B2804 end;
  B2804:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 22);
    if v5=0 then begin D.Step(2825); goto B2825 end else begin D.Step(2816); goto B2816 end;
  B2816:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 25;
    begin D.Step(2825); goto B2825 end;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2783); goto B2783 end else begin D.Step(2834); goto B2834 end;
  B2834:
    D.ReturnFrame();
    Exit;
  B2835:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Global(27)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>99) then D.Trap('range');
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+2)];
    D.Words[D.Check(Int64(v9)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Global(27)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := LongInt(Int64(v20) - (1));
    if (v21<0) or (v21>99) then D.Trap('range');
    v22 := LongInt(Cardinal(v21) shl (2 and 31));
    v23 := LongInt(Int64(v18) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+3)];
    D.Words[D.Check(Int64(v17)+0)] := v24;
    v25 := D.Words[D.Global(7)];
    v26 := Ord(v25 <= 0);
    if v26=0 then begin D.Step(2890); goto B2890 end else begin D.Step(2887); goto B2887 end;
  B2887:
    D.Trap('TRAP 72');
    Exit;
  B2890:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(2892); goto B2892 end;
  B2892:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2915); goto B2915 end else begin D.Step(2897); goto B2897 end;
  B2897:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(2915); goto B2915 end else begin D.Step(2910); goto B2910 end;
  B2910:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2892); goto B2892 end;
  B2915:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 6);
    if v5=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2926); goto B2926 end;
  B2926:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 90);
    if v3=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2934); goto B2934 end;
  B2934:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Global(16)] := v7;
    v8 := D.Words[D.Check(D.Frame^-3)];
    v9 := D.Words[D.Global(6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Global(5)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>15) then D.Trap('range');
    D.Words[D.Check(Int64(v11)+(v13))] := 1;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+0)] := 1;
    begin D.Step(2960); goto B2960 end;
  B2960:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>119) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+(v9))] := 0;
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>119) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^-3)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v10)+(v13))] := v15;
    v16 := D.Words[D.Global(16)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := LongInt(Int64(v16) - (v18));
    D.Words[D.Global(16)] := v19;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B3002, B3007, B3013, B3019, B3025, B3028, B3067, B3076, B3083, B3090, B3095, B3101, B3134, B3139, B3145, B3151, B3154, B3193, B3202, B3209, B3216, B3221, B3227, B3259;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3002: goto B3002;
      3007: goto B3007;
      3013: goto B3013;
      3019: goto B3019;
      3025: goto B3025;
      3028: goto B3028;
      3067: goto B3067;
      3076: goto B3076;
      3083: goto B3083;
      3090: goto B3090;
      3095: goto B3095;
      3101: goto B3101;
      3134: goto B3134;
      3139: goto B3139;
      3145: goto B3145;
      3151: goto B3151;
      3154: goto B3154;
      3193: goto B3193;
      3202: goto B3202;
      3209: goto B3209;
      3216: goto B3216;
      3221: goto B3221;
      3227: goto B3227;
      3259: goto B3259;
    else D.Trap('invalid continuation') end;
  B3002:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3007); goto B3007 end;
  B3007:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3013); goto B3013 end;
  B3013:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3019); goto B3019 end;
  B3019:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3025); goto B3025 end;
  B3025:
    D.Words[D.Global(28)] := 0;
    begin D.Step(3028); goto B3028 end;
  B3028:
    v1 := D.Reserve(7);
    v2 := D.Global(28);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(29);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(35);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(36);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(30);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(37);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(38);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(32);
    v10 := D.Global(33);
    v11 := D.Global(34);
    v12 := D.Global(31);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 3067;
    D.Enter(10,D.Frame^);
    Exit;
  B3067:
    D.Release(7);
    v1 := D.Words[D.Global(31)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3095); goto B3095 end else begin D.Step(3076); goto B3076 end;
  B3076:
    v1 := D.Words[D.Global(36)];
    v2 := Ord(v1 >= 24);
    if v2=0 then begin D.Step(3028); goto B3028 end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Words[D.Global(36)];
    v2 := Ord(v1 <= 26);
    if v2=0 then begin D.Step(3028); goto B3028 end else begin D.Step(3090); goto B3090 end;
  B3090:
    D.Words[D.Global(31)] := 0;
    begin D.Step(3028); goto B3028 end;
  B3095:
    v1 := D.Words[D.Global(31)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3101); goto B3101 end;
  B3101:
    v1 := D.Words[D.Global(26)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(26)] := v2;
    v3 := D.Words[D.Global(27)];
    v4 := D.Words[D.Global(26)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Global(25)];
    v10 := D.Words[D.Global(26)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>99) then D.Trap('range');
    D.Words[D.Check(Int64(v9)+(v11))] := 40;
    begin D.Step(3134); goto B3134 end;
  B3134:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3259); goto B3259 end else begin D.Step(3139); goto B3139 end;
  B3139:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3259); goto B3259 end else begin D.Step(3145); goto B3145 end;
  B3145:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+27)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3259); goto B3259 end else begin D.Step(3151); goto B3151 end;
  B3151:
    D.Words[D.Global(28)] := 0;
    begin D.Step(3154); goto B3154 end;
  B3154:
    v1 := D.Reserve(7);
    v2 := D.Global(28);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(29);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(35);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(36);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(30);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(37);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(38);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(32);
    v10 := D.Global(33);
    v11 := D.Global(34);
    v12 := D.Global(31);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 3193;
    D.Enter(10,D.Frame^);
    Exit;
  B3193:
    D.Release(7);
    v1 := D.Words[D.Global(31)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3221); goto B3221 end else begin D.Step(3202); goto B3202 end;
  B3202:
    v1 := D.Words[D.Global(36)];
    v2 := Ord(v1 >= 26);
    if v2=0 then begin D.Step(3154); goto B3154 end else begin D.Step(3209); goto B3209 end;
  B3209:
    v1 := D.Words[D.Global(36)];
    v2 := Ord(v1 <= 28);
    if v2=0 then begin D.Step(3154); goto B3154 end else begin D.Step(3216); goto B3216 end;
  B3216:
    D.Words[D.Global(31)] := 0;
    begin D.Step(3154); goto B3154 end;
  B3221:
    v1 := D.Words[D.Global(31)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(3259); goto B3259 end else begin D.Step(3227); goto B3227 end;
  B3227:
    v1 := D.Words[D.Global(26)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(26)] := v2;
    v3 := D.Words[D.Global(27)];
    v4 := D.Words[D.Global(26)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Global(25)];
    v9 := D.Words[D.Global(26)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>99) then D.Trap('range');
    D.Words[D.Check(Int64(v8)+(v10))] := 90;
    begin D.Step(3259); goto B3259 end;
  B3259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3260, B3269, B3270, B3276, B3281, B3285, B3291, B3301, B3305, B3314, B3317, B3356, B3364, B3368, B3375, B3382, B3389, B3394, B3417, B3420, B3429, B3441, B3450, B3462, B3471, B3480, B3481, B3486, B3490, B3496, B3506, B3510, B3519, B3522, B3561, B3568, B3572, B3579, B3586, B3593, B3598, B3621, B3624, B3633, B3645, B3654, B3666, B3675, B3684;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3260: goto B3260;
      3269: goto B3269;
      3270: goto B3270;
      3276: goto B3276;
      3281: goto B3281;
      3285: goto B3285;
      3291: goto B3291;
      3301: goto B3301;
      3305: goto B3305;
      3314: goto B3314;
      3317: goto B3317;
      3356: goto B3356;
      3364: goto B3364;
      3368: goto B3368;
      3375: goto B3375;
      3382: goto B3382;
      3389: goto B3389;
      3394: goto B3394;
      3417: goto B3417;
      3420: goto B3420;
      3429: goto B3429;
      3441: goto B3441;
      3450: goto B3450;
      3462: goto B3462;
      3471: goto B3471;
      3480: goto B3480;
      3481: goto B3481;
      3486: goto B3486;
      3490: goto B3490;
      3496: goto B3496;
      3506: goto B3506;
      3510: goto B3510;
      3519: goto B3519;
      3522: goto B3522;
      3561: goto B3561;
      3568: goto B3568;
      3572: goto B3572;
      3579: goto B3579;
      3586: goto B3586;
      3593: goto B3593;
      3598: goto B3598;
      3621: goto B3621;
      3624: goto B3624;
      3633: goto B3633;
      3645: goto B3645;
      3654: goto B3654;
      3666: goto B3666;
      3675: goto B3675;
      3684: goto B3684;
    else D.Trap('invalid continuation') end;
  B3260:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3270); goto B3270 end else begin D.Step(3269); goto B3269 end;
  B3269:
    D.ReturnFrame();
    Exit;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3276); goto B3276 end;
  B3276:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3285); goto B3285 end else begin D.Step(3281); goto B3281 end;
  B3281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3285:
    D.Words[D.Check(D.Frame^+6)] := 93;
    D.Words[D.Check(D.Frame^+7)] := 95;
    begin D.Step(3291); goto B3291 end;
  B3291:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>119) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if v4=0 then begin D.Step(3305); goto B3305 end else begin D.Step(3301); goto B3301 end;
  B3301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3291); goto B3291 end else begin D.Step(3314); goto B3314 end;
  B3314:
    D.Words[D.Global(40)] := 0;
    begin D.Step(3317); goto B3317 end;
  B3317:
    v1 := D.Reserve(7);
    v2 := D.Global(40);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(39);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(41);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(42);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(43);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(44);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(45);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(46);
    v10 := D.Global(47);
    v11 := D.Global(48);
    v12 := D.Global(49);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 3356;
    D.Enter(4,D.Frame^);
    Exit;
  B3356:
    D.Release(7);
    v1 := D.Words[D.Global(49)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3368); goto B3368 end else begin D.Step(3364); goto B3364 end;
  B3364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3368:
    v1 := D.Words[D.Global(49)];
    v2 := Ord(v1 < 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3394); goto B3394 end else begin D.Step(3375); goto B3375 end;
  B3375:
    v1 := D.Words[D.Global(42)];
    v2 := Ord(v1 >= 94);
    if v2=0 then begin D.Step(3317); goto B3317 end else begin D.Step(3382); goto B3382 end;
  B3382:
    v1 := D.Words[D.Global(42)];
    v2 := Ord(v1 <= 96);
    if v2=0 then begin D.Step(3317); goto B3317 end else begin D.Step(3389); goto B3389 end;
  B3389:
    D.Words[D.Global(49)] := 0;
    begin D.Step(3317); goto B3317 end;
  B3394:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+91)] := 0;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+93)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v5)+94)] := v7;
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v8)+95)] := 0;
    v9 := D.Words[D.Global(13)];
    v10 := Ord(v9 <= 0);
    if v10=0 then begin D.Step(3420); goto B3420 end else begin D.Step(3417); goto B3417 end;
  B3417:
    D.Trap('TRAP 72');
    Exit;
  B3420:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(3480); goto B3480 end else begin D.Step(3429); goto B3429 end;
  B3429:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 96);
    if v5=0 then begin D.Step(3450); goto B3450 end else begin D.Step(3441); goto B3441 end;
  B3441:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 94;
    begin D.Step(3450); goto B3450 end;
  B3450:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 92);
    if v5=0 then begin D.Step(3471); goto B3471 end else begin D.Step(3462); goto B3462 end;
  B3462:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 95;
    begin D.Step(3471); goto B3471 end;
  B3471:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3429); goto B3429 end else begin D.Step(3480); goto B3480 end;
  B3480:
    D.ReturnFrame();
    Exit;
  B3481:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3490); goto B3490 end else begin D.Step(3486); goto B3486 end;
  B3486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3490:
    D.Words[D.Check(D.Frame^+6)] := 97;
    D.Words[D.Check(D.Frame^+7)] := 98;
    begin D.Step(3496); goto B3496 end;
  B3496:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>119) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if v4=0 then begin D.Step(3510); goto B3510 end else begin D.Step(3506); goto B3506 end;
  B3506:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3496); goto B3496 end else begin D.Step(3519); goto B3519 end;
  B3519:
    D.Words[D.Global(40)] := 0;
    begin D.Step(3522); goto B3522 end;
  B3522:
    v1 := D.Reserve(7);
    v2 := D.Global(40);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(39);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(41);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(42);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(43);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(44);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(45);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(46);
    v10 := D.Global(47);
    v11 := D.Global(48);
    v12 := D.Global(49);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 3561;
    D.Enter(4,D.Frame^);
    Exit;
  B3561:
    D.Release(7);
    v1 := D.Words[D.Global(49)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3572); goto B3572 end else begin D.Step(3568); goto B3568 end;
  B3568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3572:
    v1 := D.Words[D.Global(49)];
    v2 := Ord(v1 < 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3598); goto B3598 end else begin D.Step(3579); goto B3579 end;
  B3579:
    v1 := D.Words[D.Global(42)];
    v2 := Ord(v1 >= 96);
    if v2=0 then begin D.Step(3522); goto B3522 end else begin D.Step(3586); goto B3586 end;
  B3586:
    v1 := D.Words[D.Global(42)];
    v2 := Ord(v1 <= 98);
    if v2=0 then begin D.Step(3522); goto B3522 end else begin D.Step(3593); goto B3593 end;
  B3593:
    D.Words[D.Global(49)] := 0;
    begin D.Step(3522); goto B3522 end;
  B3598:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+95)] := 0;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+96)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+97)] := v7;
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v8)+98)] := 0;
    v9 := D.Words[D.Global(13)];
    v10 := Ord(v9 <= 0);
    if v10=0 then begin D.Step(3624); goto B3624 end else begin D.Step(3621); goto B3621 end;
  B3621:
    D.Trap('TRAP 72');
    Exit;
  B3624:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(3684); goto B3684 end else begin D.Step(3633); goto B3633 end;
  B3633:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 96);
    if v5=0 then begin D.Step(3654); goto B3654 end else begin D.Step(3645); goto B3645 end;
  B3645:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 98;
    begin D.Step(3654); goto B3654 end;
  B3654:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 99);
    if v5=0 then begin D.Step(3675); goto B3675 end else begin D.Step(3666); goto B3666 end;
  B3666:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 97;
    begin D.Step(3675); goto B3675 end;
  B3675:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3633); goto B3633 end else begin D.Step(3684); goto B3684 end;
  B3684:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B3685, B3701, B3707, B3719, B3725, B3733, B3736, B3745, B3772, B3781, B3789, B3792, B3801, B3828, B3837, B3858, B3877, B3879, B3884, B3895, B3900, B3905, B3908, B3932, B3938, B3944, B3958, B3961, B3973, B3984, B3988, B4021, B4032, B4036, B4069, B4080, B4084, B4117, B4128, B4132, B4165, B4167, B4172, B4175, B4214, B4224, B4374, B4379, B4387, B4395, B4407, B4413, B4416, B4422, B4430, B4436, B4450, B4455, B4459, B4475, B4481, B4497, B4505, B4513, B4521, B4533, B4539, B4541, B4546, B4553, B4558, B4565, B4570, B4572, B4576, B4583, B4588, B4590, B4595, B4601, B4607, B4614, B4619, B4621, B4625, B4632, B4640, B4645, B4652, B4660, B4665, B4671, B4678, B4684, B4690, B4697;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60: LongInt;
  begin
    case PC of
      3685: goto B3685;
      3701: goto B3701;
      3707: goto B3707;
      3719: goto B3719;
      3725: goto B3725;
      3733: goto B3733;
      3736: goto B3736;
      3745: goto B3745;
      3772: goto B3772;
      3781: goto B3781;
      3789: goto B3789;
      3792: goto B3792;
      3801: goto B3801;
      3828: goto B3828;
      3837: goto B3837;
      3858: goto B3858;
      3877: goto B3877;
      3879: goto B3879;
      3884: goto B3884;
      3895: goto B3895;
      3900: goto B3900;
      3905: goto B3905;
      3908: goto B3908;
      3932: goto B3932;
      3938: goto B3938;
      3944: goto B3944;
      3958: goto B3958;
      3961: goto B3961;
      3973: goto B3973;
      3984: goto B3984;
      3988: goto B3988;
      4021: goto B4021;
      4032: goto B4032;
      4036: goto B4036;
      4069: goto B4069;
      4080: goto B4080;
      4084: goto B4084;
      4117: goto B4117;
      4128: goto B4128;
      4132: goto B4132;
      4165: goto B4165;
      4167: goto B4167;
      4172: goto B4172;
      4175: goto B4175;
      4214: goto B4214;
      4224: goto B4224;
      4374: goto B4374;
      4379: goto B4379;
      4387: goto B4387;
      4395: goto B4395;
      4407: goto B4407;
      4413: goto B4413;
      4416: goto B4416;
      4422: goto B4422;
      4430: goto B4430;
      4436: goto B4436;
      4450: goto B4450;
      4455: goto B4455;
      4459: goto B4459;
      4475: goto B4475;
      4481: goto B4481;
      4497: goto B4497;
      4505: goto B4505;
      4513: goto B4513;
      4521: goto B4521;
      4533: goto B4533;
      4539: goto B4539;
      4541: goto B4541;
      4546: goto B4546;
      4553: goto B4553;
      4558: goto B4558;
      4565: goto B4565;
      4570: goto B4570;
      4572: goto B4572;
      4576: goto B4576;
      4583: goto B4583;
      4588: goto B4588;
      4590: goto B4590;
      4595: goto B4595;
      4601: goto B4601;
      4607: goto B4607;
      4614: goto B4614;
      4619: goto B4619;
      4621: goto B4621;
      4625: goto B4625;
      4632: goto B4632;
      4640: goto B4640;
      4645: goto B4645;
      4652: goto B4652;
      4660: goto B4660;
      4665: goto B4665;
      4671: goto B4671;
      4678: goto B4678;
      4684: goto B4684;
      4690: goto B4690;
      4697: goto B4697;
    else D.Trap('invalid continuation') end;
  B3685:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 >= 9);
    if v7=0 then begin D.Step(4167); goto B4167 end else begin D.Step(3701); goto B3701 end;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(3719); goto B3719 end else begin D.Step(3707); goto B3707 end;
  B3707:
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v2)+1)] := 2;
    v3 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v3)+5)] := 3;
    begin D.Step(3719); goto B3719 end;
  B3719:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(3877); goto B3877 end else begin D.Step(3725); goto B3725 end;
  B3725:
    D.Words[D.Global(65)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3736); goto B3736 end else begin D.Step(3733); goto B3733 end;
  B3733:
    D.Trap('TRAP 72');
    Exit;
  B3736:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(3772); goto B3772 end else begin D.Step(3745); goto B3745 end;
  B3745:
    v1 := D.Words[D.Global(65)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>5) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v2)+(v7))];
    v9 := LongInt(Int64(v1) + (v8));
    D.Words[D.Global(65)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(3745); goto B3745 end else begin D.Step(3772); goto B3772 end;
  B3772:
    v1 := D.Words[D.Global(65)];
    v2 := D.Words[D.Global(24)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(3858); goto B3858 end else begin D.Step(3781); goto B3781 end;
  B3781:
    D.Words[D.Global(66)] := 0;
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3792); goto B3792 end else begin D.Step(3789); goto B3789 end;
  B3789:
    D.Trap('TRAP 72');
    Exit;
  B3792:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(3828); goto B3828 end else begin D.Step(3801); goto B3801 end;
  B3801:
    v1 := D.Words[D.Global(66)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>5) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v2)+(v7))];
    v9 := LongInt(Int64(v1) + (v8));
    D.Words[D.Global(66)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(3801); goto B3801 end else begin D.Step(3828); goto B3828 end;
  B3828:
    v1 := D.Words[D.Global(66)];
    v2 := D.Words[D.Global(24)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3877); goto B3877 end else begin D.Step(3837); goto B3837 end;
  B3837:
    D.Words[D.Global(23)] := 1;
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v3)+4)] := 4;
    v4 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    begin D.Step(3877); goto B3877 end;
  B3858:
    D.Words[D.Global(23)] := 1;
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v3)+4)] := 4;
    v4 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    begin D.Step(3877); goto B3877 end;
  B3877:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(3879); goto B3879 end;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3900); goto B3900 end else begin D.Step(3884); goto B3884 end;
  B3884:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 <> 5);
    if v5=0 then begin D.Step(3900); goto B3900 end else begin D.Step(3895); goto B3895 end;
  B3895:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3879); goto B3879 end;
  B3900:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3908); goto B3908 end else begin D.Step(3905); goto B3905 end;
  B3905:
    D.Trap('TRAP 72');
    Exit;
  B3908:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Global(50)] := v4;
    v5 := D.Words[D.Global(19)];
    v6 := D.Words[D.Global(50)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 99;
    D.Words[D.Global(51)] := 1;
    begin D.Step(3932); goto B3932 end;
  B3932:
    v1 := D.Words[D.Global(51)];
    v2 := Ord(v1 <= 10);
    if v2=0 then begin D.Step(3958); goto B3958 end else begin D.Step(3938); goto B3938 end;
  B3938:
    v1 := D.Words[D.Global(50)];
    v2 := Ord(v1 > 10);
    if v2=0 then begin D.Step(3958); goto B3958 end else begin D.Step(3944); goto B3944 end;
  B3944:
    v1 := D.Words[D.Global(50)];
    v2 := LongInt(Int64(v1) - (10));
    D.Words[D.Global(50)] := v2;
    v3 := D.Words[D.Global(51)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(51)] := v4;
    begin D.Step(3932); goto B3932 end;
  B3958:
    D.Words[D.Global(54)] := 0;
    begin D.Step(3961); goto B3961 end;
  B3961:
    v1 := D.Words[D.Global(54)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(54)] := v2;
    v3 := Ord(v2 > 10);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4167); goto B4167 end else begin D.Step(3973); goto B3973 end;
  B3973:
    v1 := D.Words[D.Global(50)];
    v2 := D.Words[D.Global(54)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(4021); goto B4021 end else begin D.Step(3984); goto B3984 end;
  B3984:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 10;
    begin D.Step(3988); goto B3988 end;
  B3988:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := LongInt(Int64(10) * (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Global(21)];
    v9 := D.Words[D.Global(54)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>9) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    D.Words[D.Check(Int64(v1)+(v7))] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(3988); goto B3988 end else begin D.Step(4021); goto B4021 end;
  B4021:
    v1 := D.Words[D.Global(50)];
    v2 := D.Words[D.Global(54)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <= 10);
    if v4=0 then begin D.Step(4069); goto B4069 end else begin D.Step(4032); goto B4032 end;
  B4032:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 10;
    begin D.Step(4036); goto B4036 end;
  B4036:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := LongInt(Int64(10) * (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Global(21)];
    v9 := D.Words[D.Global(54)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>9) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    D.Words[D.Check(Int64(v1)+(v7))] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(4036); goto B4036 end else begin D.Step(4069); goto B4069 end;
  B4069:
    v1 := D.Words[D.Global(51)];
    v2 := D.Words[D.Global(54)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(4117); goto B4117 end else begin D.Step(4080); goto B4080 end;
  B4080:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 10;
    begin D.Step(4084); goto B4084 end;
  B4084:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := LongInt(Int64(10) * (v3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Global(21)];
    v9 := D.Words[D.Global(54)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>9) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    D.Words[D.Check(Int64(v1)+(v7))] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(4084); goto B4084 end else begin D.Step(4117); goto B4117 end;
  B4117:
    v1 := D.Words[D.Global(51)];
    v2 := D.Words[D.Global(54)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 <= 10);
    if v4=0 then begin D.Step(3961); goto B3961 end else begin D.Step(4128); goto B4128 end;
  B4128:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 10;
    begin D.Step(4132); goto B4132 end;
  B4132:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := LongInt(Int64(10) * (v3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Global(21)];
    v9 := D.Words[D.Global(54)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>9) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    D.Words[D.Check(Int64(v1)+(v7))] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(4132); goto B4132 end else begin D.Step(4165); goto B4165 end;
  B4165:
    begin D.Step(3961); goto B3961 end;
  B4167:
    D.Words[D.Global(26)] := 0;
    PC := 4172;
    D.Enter(17,D.Frame^);
    Exit;
  B4172:
    D.Words[D.Global(53)] := 0;
    begin D.Step(4175); goto B4175 end;
  B4175:
    v1 := D.Reserve(7);
    v2 := D.Global(53);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(55);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(61);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(62);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(56);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(63);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(64);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(67);
    v10 := D.Global(68);
    v11 := D.Global(69);
    v12 := D.Global(74);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 4214;
    D.Enter(4,D.Frame^);
    Exit;
  B4214:
    D.Release(7);
    v1 := D.Words[D.Global(74)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin PC := 4870; Exit end else begin D.Step(4224); goto B4224 end;
  B4224:
    v1 := D.Words[D.Global(26)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(26)] := v2;
    v3 := D.Words[D.Global(27)];
    v4 := D.Words[D.Global(26)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Global(55)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Global(27)];
    v10 := D.Words[D.Global(26)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>99) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Global(61)];
    D.Words[D.Check(Int64(v13)+1)] := v14;
    v15 := D.Words[D.Global(27)];
    v16 := D.Words[D.Global(26)];
    v17 := LongInt(Int64(v16) - (1));
    if (v17<0) or (v17>99) then D.Trap('range');
    v18 := LongInt(Cardinal(v17) shl (2 and 31));
    v19 := LongInt(Int64(v15) + (v18));
    v20 := D.Words[D.Global(62)];
    D.Words[D.Check(Int64(v19)+2)] := v20;
    v21 := D.Words[D.Global(27)];
    v22 := D.Words[D.Global(26)];
    v23 := LongInt(Int64(v22) - (1));
    if (v23<0) or (v23>99) then D.Trap('range');
    v24 := LongInt(Cardinal(v23) shl (2 and 31));
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Words[D.Global(56)];
    D.Words[D.Check(Int64(v25)+3)] := v26;
    v27 := D.Words[D.Global(5)];
    v28 := D.Words[D.Global(53)];
    v29 := LongInt(Int64(v28) - (1));
    if (v29<0) or (v29>15) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v27)+(v29))];
    D.Words[D.Global(52)] := v30;
    v31 := D.Words[D.Global(25)];
    v32 := D.Words[D.Global(26)];
    v33 := LongInt(Int64(v32) - (1));
    if (v33<0) or (v33>99) then D.Trap('range');
    v34 := D.Words[D.Global(22)];
    v35 := D.Words[D.Global(52)];
    v36 := LongInt(Int64(v35) - (1));
    if (v36<0) or (v36>5) then D.Trap('range');
    v37 := D.Words[D.Check(Int64(v34)+(v36))];
    v38 := D.Words[D.Global(20)];
    v39 := D.Words[D.Global(62)];
    v40 := LongInt(Int64(v39) - (1));
    if (v40<0) or (v40>99) then D.Trap('range');
    v41 := D.Words[D.Check(Int64(v38)+(v40))];
    v42 := D.Words[D.Global(20)];
    v43 := D.Words[D.Global(61)];
    v44 := LongInt(Int64(v43) - (1));
    if (v44<0) or (v44>99) then D.Trap('range');
    v45 := D.Words[D.Check(Int64(v42)+(v44))];
    v46 := LongInt(Int64(v41) - (v45));
    v47 := D.Words[D.Global(19)];
    v48 := D.Words[D.Global(62)];
    v49 := LongInt(Int64(v48) - (1));
    if (v49<0) or (v49>99) then D.Trap('range');
    v50 := D.Words[D.Check(Int64(v47)+(v49))];
    v51 := LongInt(Int64(v46) + (v50));
    v52 := D.Words[D.Global(19)];
    v53 := D.Words[D.Global(61)];
    v54 := LongInt(Int64(v53) - (1));
    if (v54<0) or (v54>99) then D.Trap('range');
    v55 := D.Words[D.Check(Int64(v52)+(v54))];
    v56 := LongInt(Int64(v51) - (v55));
    v57 := LongInt(Int64(v37) * (v56));
    D.Words[D.Check(Int64(v31)+(v33))] := v57;
    D.Words[D.Global(78)] := 0;
    v58 := D.Words[D.Global(52)];
    v59 := LongInt(Int64(v58) - (6));
    v60 := Ord(v59 >= 0);
    if v60=0 then begin D.Step(4595); goto B4595 end else begin D.Step(4374); goto B4374 end;
  B4374:
    v1 := D.Words[D.Global(56)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4505); goto B4505 end else begin D.Step(4379); goto B4379 end;
  B4379:
    v1 := D.Words[D.Global(62)];
    v2 := LongInt(Int64(v1) - (56));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4387); goto B4387 end;
  B4387:
    v1 := D.Words[D.Global(61)];
    v2 := LongInt(Int64(v1) - (36));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4422); goto B4422 end else begin D.Step(4395); goto B4395 end;
  B4395:
    D.Words[D.Global(78)] := 30;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+64)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4413); goto B4413 end end else begin D.Step(4407); goto B4407 end;
  B4407:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    D.ResultWord(v5);
    begin D.Step(4413); goto B4413 end;
  B4413:
    v1 := D.Argument();
    if v1=0 then begin PC := 4703; Exit end else begin D.Step(4416); goto B4416 end;
  B4416:
    D.Words[D.Global(78)] := 5;
    begin PC := 4703; Exit end;
  B4422:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin PC := 4703; Exit end else begin D.Step(4430); goto B4430 end;
  B4430:
    D.Words[D.Global(78)] := 2;
    begin PC := 4703; Exit end;
  B4436:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(26)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(4455); goto B4455 end else begin D.Step(4450); goto B4450 end;
  B4450:
    D.Words[D.Global(78)] := 5;
    begin D.Step(4459); goto B4459 end;
  B4455:
    v1 := -(5);
    D.Words[D.Global(78)] := v1;
    begin D.Step(4459); goto B4459 end;
  B4459:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(62)];
    v3 := LongInt(Int64(v2) - (10));
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>119) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(4481); goto B4481 end else begin D.Step(4475); goto B4475 end;
  B4475:
    v1 := D.Words[D.Global(78)];
    v2 := LongInt(Int64(v1) - (10));
    D.Words[D.Global(78)] := v2;
    begin D.Step(4481); goto B4481 end;
  B4481:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(62)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>119) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin PC := 4703; Exit end else begin D.Step(4497); goto B4497 end;
  B4497:
    v1 := D.Words[D.Global(78)];
    v2 := LongInt(Int64(v1) - (10));
    D.Words[D.Global(78)] := v2;
    begin PC := 4703; Exit end;
  B4505:
    v1 := D.Words[D.Global(62)];
    v2 := LongInt(Int64(v1) - (55));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4558); goto B4558 end else begin D.Step(4513); goto B4513 end;
  B4513:
    v1 := D.Words[D.Global(61)];
    v2 := LongInt(Int64(v1) - (35));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4546); goto B4546 end else begin D.Step(4521); goto B4521 end;
  B4521:
    D.Words[D.Global(78)] := 20;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+63)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4539); goto B4539 end end else begin D.Step(4533); goto B4533 end;
  B4533:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+65)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    D.ResultWord(v5);
    begin D.Step(4539); goto B4539 end;
  B4539:
    v1 := D.Argument();
    if v1=0 then begin PC := 4703; Exit end else begin D.Step(4541); goto B4541 end;
  B4541:
    D.Words[D.Global(78)] := 5;
    begin PC := 4703; Exit end;
  B4546:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin PC := 4703; Exit end else begin D.Step(4553); goto B4553 end;
  B4553:
    D.Words[D.Global(78)] := 2;
    begin PC := 4703; Exit end;
  B4558:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4570); goto B4570 end end else begin D.Step(4565); goto B4565 end;
  B4565:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 39);
    D.ResultWord(v2);
    begin D.Step(4570); goto B4570 end;
  B4570:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4576); goto B4576 end else begin D.Step(4572); goto B4572 end;
  B4572:
    v1 := -(5);
    D.Words[D.Global(78)] := v1;
    begin D.Step(4576); goto B4576 end;
  B4576:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 51);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4588); goto B4588 end end else begin D.Step(4583); goto B4583 end;
  B4583:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 36);
    D.ResultWord(v2);
    begin D.Step(4588); goto B4588 end;
  B4588:
    v1 := D.Argument();
    if v1=0 then begin PC := 4703; Exit end else begin D.Step(4590); goto B4590 end;
  B4590:
    D.Words[D.Global(78)] := 10;
    begin PC := 4703; Exit end;
  B4595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 9);
    if v3=0 then begin PC := 4703; Exit end else begin D.Step(4601); goto B4601 end;
  B4601:
    v1 := D.Words[D.Global(52)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(4625); goto B4625 end else begin D.Step(4607); goto B4607 end;
  B4607:
    v1 := D.Words[D.Global(62)];
    v2 := Ord(v1 = 42);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4619); goto B4619 end end else begin D.Step(4614); goto B4614 end;
  B4614:
    v1 := D.Words[D.Global(62)];
    v2 := Ord(v1 = 49);
    D.ResultWord(v2);
    begin D.Step(4619); goto B4619 end;
  B4619:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4625); goto B4625 end else begin D.Step(4621); goto B4621 end;
  B4621:
    v1 := -(15);
    D.Words[D.Global(78)] := v1;
    begin D.Step(4625); goto B4625 end;
  B4625:
    v1 := D.Words[D.Global(62)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(4645); goto B4645 end else begin D.Step(4632); goto B4632 end;
  B4632:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+34)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4645); goto B4645 end else begin D.Step(4640); goto B4640 end;
  B4640:
    v1 := -(50);
    D.Words[D.Global(78)] := v1;
    begin D.Step(4645); goto B4645 end;
  B4645:
    v1 := D.Words[D.Global(62)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(4665); goto B4665 end else begin D.Step(4652); goto B4652 end;
  B4652:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4665); goto B4665 end else begin D.Step(4660); goto B4660 end;
  B4660:
    v1 := -(50);
    D.Words[D.Global(78)] := v1;
    begin D.Step(4665); goto B4665 end;
  B4665:
    v1 := D.Words[D.Global(52)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(4684); goto B4684 end else begin D.Step(4671); goto B4671 end;
  B4671:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(4684); goto B4684 end else begin D.Step(4678); goto B4678 end;
  B4678:
    v1 := D.Words[D.Global(78)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Global(78)] := v2;
    begin D.Step(4684); goto B4684 end;
  B4684:
    v1 := D.Words[D.Global(52)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin PC := 4703; Exit end else begin D.Step(4690); goto B4690 end;
  B4690:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 28);
    if v2=0 then begin PC := 4703; Exit end else begin D.Step(4697); goto B4697 end;
  B4697:
    v1 := D.Words[D.Global(78)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Global(78)] := v2;
    begin PC := 4703; Exit end;
  end;
  procedure Routine19_1;
  label B4703, B4709, B4712, B4751, B4760, B4768, B4775, B4783, B4789, B4796, B4804, B4810, B4816, B4822, B4838, B4844, B4870, B4876, B4879, B4889, B4905, B4919, B4933, B4942, B4946, B5027, B5055;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      4703: goto B4703;
      4709: goto B4709;
      4712: goto B4712;
      4751: goto B4751;
      4760: goto B4760;
      4768: goto B4768;
      4775: goto B4775;
      4783: goto B4783;
      4789: goto B4789;
      4796: goto B4796;
      4804: goto B4804;
      4810: goto B4810;
      4816: goto B4816;
      4822: goto B4822;
      4838: goto B4838;
      4844: goto B4844;
      4870: goto B4870;
      4876: goto B4876;
      4879: goto B4879;
      4889: goto B4889;
      4905: goto B4905;
      4919: goto B4919;
      4933: goto B4933;
      4942: goto B4942;
      4946: goto B4946;
      5027: goto B5027;
      5055: goto B5055;
    else D.Trap('invalid continuation') end;
  B4703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 9);
    if v3=0 then begin D.Step(4844); goto B4844 end else begin D.Step(4709); goto B4709 end;
  B4709:
    D.Words[D.Global(79)] := 0;
    begin D.Step(4712); goto B4712 end;
  B4712:
    v1 := D.Reserve(7);
    v2 := D.Global(79);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(70);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(72);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(73);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(71);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(76);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(77);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(57);
    v10 := D.Global(58);
    v11 := D.Global(59);
    v12 := D.Global(75);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 4751;
    D.Enter(4,D.Frame^);
    Exit;
  B4751:
    D.Release(7);
    v1 := D.Words[D.Global(75)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4768); goto B4768 end else begin D.Step(4760); goto B4760 end;
  B4760:
    v1 := D.Words[D.Global(78)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(78)] := v2;
    begin D.Step(4712); goto B4712 end;
  B4768:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(4789); goto B4789 end else begin D.Step(4775); goto B4775 end;
  B4775:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4789); goto B4789 end else begin D.Step(4783); goto B4783 end;
  B4783:
    v1 := D.Words[D.Global(78)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Global(78)] := v2;
    begin D.Step(4789); goto B4789 end;
  B4789:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1 = 47);
    if v2=0 then begin D.Step(4810); goto B4810 end else begin D.Step(4796); goto B4796 end;
  B4796:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4810); goto B4810 end else begin D.Step(4804); goto B4804 end;
  B4804:
    v1 := D.Words[D.Global(78)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Global(78)] := v2;
    begin D.Step(4810); goto B4810 end;
  B4810:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4844); goto B4844 end else begin D.Step(4816); goto B4816 end;
  B4816:
    v1 := D.Words[D.Global(52)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(4844); goto B4844 end else begin D.Step(4822); goto B4822 end;
  B4822:
    v1 := D.Words[D.Global(78)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Global(78)] := v2;
    v3 := D.Words[D.Global(62)];
    v4 := D.Words[D.Global(61)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := Ord(v5 = 20);
    if v6=0 then begin D.Step(4844); goto B4844 end else begin D.Step(4838); goto B4838 end;
  B4838:
    v1 := D.Words[D.Global(78)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Global(78)] := v2;
    begin D.Step(4844); goto B4844 end;
  B4844:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(26)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Global(25)];
    v5 := D.Words[D.Global(26)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := D.Words[D.Global(78)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(Int64(v1)+(v3))] := v9;
    begin PC := 4175; Exit end;
  B4870:
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4879); goto B4879 end else begin D.Step(4876); goto B4876 end;
  B4876:
    D.Trap('TRAP 72');
    Exit;
  B4879:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(5055); goto B5055 end else begin D.Step(4889); goto B4889 end;
  B4889:
    v1 := -(10000);
    D.Words[D.Global(60)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(4942); goto B4942 end else begin D.Step(4905); goto B4905 end;
  B4905:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(60)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(4933); goto B4933 end else begin D.Step(4919); goto B4919 end;
  B4919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(69)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Words[D.Global(60)] := v5;
    begin D.Step(4933); goto B4933 end;
  B4933:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4905); goto B4905 end else begin D.Step(4942); goto B4942 end;
  B4942:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 4;
    begin D.Step(4946); goto B4946 end;
  B4946:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>3) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Global(27)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>99) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(Int64(v14) - (1));
    if (v15<0) or (v15>3) then D.Trap('range');
    v16 := D.Words[D.Global(27)];
    v17 := D.Words[D.Global(69)];
    v18 := LongInt(Int64(v17) - (1));
    if (v18<0) or (v18>99) then D.Trap('range');
    v19 := LongInt(Cardinal(v18) shl (2 and 31));
    v20 := LongInt(Int64(v16) + (v19));
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := LongInt(Int64(v21) - (1));
    if (v22<0) or (v22>3) then D.Trap('range');
    v23 := D.Words[D.Check(Int64(v20)+(v22))];
    D.Words[D.Check(Int64(v13)+(v15))] := v23;
    v24 := D.Words[D.Global(27)];
    v25 := D.Words[D.Global(69)];
    v26 := LongInt(Int64(v25) - (1));
    if (v26<0) or (v26>99) then D.Trap('range');
    v27 := LongInt(Cardinal(v26) shl (2 and 31));
    v28 := LongInt(Int64(v24) + (v27));
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := LongInt(Int64(v29) - (1));
    if (v30<0) or (v30>3) then D.Trap('range');
    v31 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v28)+(v30))] := v31;
    v32 := D.Words[D.Check(D.Frame^+8)];
    v33 := LongInt(Int64(v32) + (1));
    D.Words[D.Check(D.Frame^+8)] := v33;
    v34 := D.Words[D.Check(D.Frame^+11)];
    v35 := Ord(v33 > v34);
    if v35=0 then begin D.Step(4946); goto B4946 end else begin D.Step(5027); goto B5027 end;
  B5027:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(69)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Global(25)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v1)+(v3))] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(4889); goto B4889 end else begin D.Step(5055); goto B5055 end;
  B5055:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B5056, B5095, B5103, B5104, B5111, B5115, B5122;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5056: goto B5056;
      5095: goto B5095;
      5103: goto B5103;
      5104: goto B5104;
      5111: goto B5111;
      5115: goto B5115;
      5122: goto B5122;
    else D.Trap('invalid continuation') end;
  B5056:
    v1 := D.Reserve(7);
    v2 := D.Global(152);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(153);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(154);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(155);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(156);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(157);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(158);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(159);
    v10 := D.Global(160);
    v11 := D.Global(161);
    v12 := D.Global(162);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 5095;
    D.Enter(4,D.Frame^);
    Exit;
  B5095:
    D.Release(7);
    v1 := D.Words[D.Global(162)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(5104); goto B5104 end else begin D.Step(5103); goto B5103 end;
  B5103:
    D.ReturnFrame();
    Exit;
  B5104:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(151)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5115); goto B5115 end else begin D.Step(5111); goto B5111 end;
  B5111:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(151)] := v1;
    begin D.Step(5115); goto B5115 end;
  B5115:
    v1 := D.Words[D.Global(151)];
    v2 := D.Words[D.Global(139)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(5056); goto B5056 end else begin D.Step(5122); goto B5122 end;
  B5122:
    D.Words[D.Global(162)] := 0;
    begin D.Step(5056); goto B5056 end;
  end;
  procedure Routine22;
  label B5127, B5166, B5174, B5175, B5182, B5190, B5204, B5208, B5215, B5218, B5224, B5228, B5235;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5127: goto B5127;
      5166: goto B5166;
      5174: goto B5174;
      5175: goto B5175;
      5182: goto B5182;
      5190: goto B5190;
      5204: goto B5204;
      5208: goto B5208;
      5215: goto B5215;
      5218: goto B5218;
      5224: goto B5224;
      5228: goto B5228;
      5235: goto B5235;
    else D.Trap('invalid continuation') end;
  B5127:
    v1 := D.Reserve(7);
    v2 := D.Global(140);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(141);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(142);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(143);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(144);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(145);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(146);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(147);
    v10 := D.Global(148);
    v11 := D.Global(149);
    v12 := D.Global(150);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 5166;
    D.Enter(10,D.Frame^);
    Exit;
  B5166:
    D.Release(7);
    v1 := D.Words[D.Global(150)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(5175); goto B5175 end else begin D.Step(5174); goto B5174 end;
  B5174:
    D.ReturnFrame();
    Exit;
  B5175:
    v1 := D.Words[D.Global(144)];
    v2 := D.Words[D.Global(80)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5190); goto B5190 end else begin D.Step(5182); goto B5182 end;
  B5182:
    v1 := -(10000);
    D.Words[D.Global(139)] := v1;
    begin D.Step(5228); goto B5228 end;
  B5190:
    v1 := D.Words[D.Global(127)];
    D.Words[D.Global(151)] := v1;
    D.Words[D.Global(152)] := 0;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(151)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5204); goto B5204 end;
  B5204:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(151)] := v1;
    begin D.Step(5208); goto B5208 end;
  B5208:
    v1 := D.Words[D.Global(151)];
    v2 := D.Words[D.Global(139)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5228); goto B5228 end else begin D.Step(5215); goto B5215 end;
  B5215:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5218;
    D.Enter(21,v1);
    Exit;
  B5218:
    v1 := D.Words[D.Global(162)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5228); goto B5228 end else begin D.Step(5224); goto B5224 end;
  B5224:
    v1 := D.Words[D.Global(151)];
    D.Words[D.Global(139)] := v1;
    begin D.Step(5228); goto B5228 end;
  B5228:
    v1 := D.Words[D.Global(139)];
    v2 := D.Words[D.Global(127)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5127); goto B5127 end else begin D.Step(5235); goto B5235 end;
  B5235:
    D.Words[D.Global(150)] := 0;
    begin D.Step(5127); goto B5127 end;
  end;
  procedure Routine23;
  label B5240, B5279, B5287, B5288, B5294, B5303, B5309, B5316, B5323, B5337, B5341, B5348, B5351, B5357, B5361, B5368;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5240: goto B5240;
      5279: goto B5279;
      5287: goto B5287;
      5288: goto B5288;
      5294: goto B5294;
      5303: goto B5303;
      5309: goto B5309;
      5316: goto B5316;
      5323: goto B5323;
      5337: goto B5337;
      5341: goto B5341;
      5348: goto B5348;
      5351: goto B5351;
      5357: goto B5357;
      5361: goto B5361;
      5368: goto B5368;
    else D.Trap('invalid continuation') end;
  B5240:
    v1 := D.Reserve(7);
    v2 := D.Global(128);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(129);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(130);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(131);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(132);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(133);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(134);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(135);
    v10 := D.Global(136);
    v11 := D.Global(137);
    v12 := D.Global(138);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 5279;
    D.Enter(4,D.Frame^);
    Exit;
  B5279:
    D.Release(7);
    v1 := D.Words[D.Global(138)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(5288); goto B5288 end else begin D.Step(5287); goto B5287 end;
  B5287:
    D.ReturnFrame();
    Exit;
  B5288:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(5309); goto B5309 end else begin D.Step(5294); goto B5294 end;
  B5294:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(127)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(5361); goto B5361 end else begin D.Step(5303); goto B5303 end;
  B5303:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(127)] := v1;
    begin D.Step(5361); goto B5361 end;
  B5309:
    v1 := D.Words[D.Global(132)];
    v2 := D.Words[D.Global(81)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5323); goto B5323 end else begin D.Step(5316); goto B5316 end;
  B5316:
    D.Words[D.Global(127)] := 10000;
    begin D.Step(5361); goto B5361 end;
  B5323:
    v1 := D.Words[D.Global(115)];
    D.Words[D.Global(139)] := v1;
    D.Words[D.Global(140)] := 0;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(139)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5341); goto B5341 end else begin D.Step(5337); goto B5337 end;
  B5337:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(139)] := v1;
    begin D.Step(5341); goto B5341 end;
  B5341:
    v1 := D.Words[D.Global(139)];
    v2 := D.Words[D.Global(127)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5361); goto B5361 end else begin D.Step(5348); goto B5348 end;
  B5348:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5351;
    D.Enter(22,v1);
    Exit;
  B5351:
    v1 := D.Words[D.Global(150)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5361); goto B5361 end else begin D.Step(5357); goto B5357 end;
  B5357:
    v1 := D.Words[D.Global(139)];
    D.Words[D.Global(127)] := v1;
    begin D.Step(5361); goto B5361 end;
  B5361:
    v1 := D.Words[D.Global(127)];
    v2 := D.Words[D.Global(115)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(5240); goto B5240 end else begin D.Step(5368); goto B5368 end;
  B5368:
    D.Words[D.Global(138)] := 0;
    begin D.Step(5240); goto B5240 end;
  end;
  procedure Routine24;
  label B5373, B5412, B5420, B5421, B5428, B5436, B5450, B5454, B5461, B5464, B5470, B5474, B5481;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5373: goto B5373;
      5412: goto B5412;
      5420: goto B5420;
      5421: goto B5421;
      5428: goto B5428;
      5436: goto B5436;
      5450: goto B5450;
      5454: goto B5454;
      5461: goto B5461;
      5464: goto B5464;
      5470: goto B5470;
      5474: goto B5474;
      5481: goto B5481;
    else D.Trap('invalid continuation') end;
  B5373:
    v1 := D.Reserve(7);
    v2 := D.Global(116);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(117);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(118);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(119);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(120);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(121);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(122);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(123);
    v10 := D.Global(124);
    v11 := D.Global(125);
    v12 := D.Global(126);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 5412;
    D.Enter(10,D.Frame^);
    Exit;
  B5412:
    D.Release(7);
    v1 := D.Words[D.Global(126)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(5421); goto B5421 end else begin D.Step(5420); goto B5420 end;
  B5420:
    D.ReturnFrame();
    Exit;
  B5421:
    v1 := D.Words[D.Global(120)];
    v2 := D.Words[D.Global(80)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5436); goto B5436 end else begin D.Step(5428); goto B5428 end;
  B5428:
    v1 := -(10000);
    D.Words[D.Global(115)] := v1;
    begin D.Step(5474); goto B5474 end;
  B5436:
    v1 := D.Words[D.Global(103)];
    D.Words[D.Global(127)] := v1;
    D.Words[D.Global(128)] := 0;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(127)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5454); goto B5454 end else begin D.Step(5450); goto B5450 end;
  B5450:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(127)] := v1;
    begin D.Step(5454); goto B5454 end;
  B5454:
    v1 := D.Words[D.Global(127)];
    v2 := D.Words[D.Global(115)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5474); goto B5474 end else begin D.Step(5461); goto B5461 end;
  B5461:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5464;
    D.Enter(23,v1);
    Exit;
  B5464:
    v1 := D.Words[D.Global(138)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5474); goto B5474 end else begin D.Step(5470); goto B5470 end;
  B5470:
    v1 := D.Words[D.Global(127)];
    D.Words[D.Global(115)] := v1;
    begin D.Step(5474); goto B5474 end;
  B5474:
    v1 := D.Words[D.Global(115)];
    v2 := D.Words[D.Global(103)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5373); goto B5373 end else begin D.Step(5481); goto B5481 end;
  B5481:
    D.Words[D.Global(126)] := 0;
    begin D.Step(5373); goto B5373 end;
  end;
  procedure Routine25;
  label B5486, B5525, B5533, B5534, B5541, B5550, B5564, B5568, B5575, B5578, B5584, B5592, B5599;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5486: goto B5486;
      5525: goto B5525;
      5533: goto B5533;
      5534: goto B5534;
      5541: goto B5541;
      5550: goto B5550;
      5564: goto B5564;
      5568: goto B5568;
      5575: goto B5575;
      5578: goto B5578;
      5584: goto B5584;
      5592: goto B5592;
      5599: goto B5599;
    else D.Trap('invalid continuation') end;
  B5486:
    v1 := D.Reserve(7);
    v2 := D.Global(104);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(105);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(106);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(107);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(108);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(109);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(110);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(111);
    v10 := D.Global(112);
    v11 := D.Global(113);
    v12 := D.Global(114);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 5525;
    D.Enter(4,D.Frame^);
    Exit;
  B5525:
    D.Release(7);
    v1 := D.Words[D.Global(114)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(5534); goto B5534 end else begin D.Step(5533); goto B5533 end;
  B5533:
    D.ReturnFrame();
    Exit;
  B5534:
    v1 := D.Words[D.Global(108)];
    v2 := D.Words[D.Global(81)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5550); goto B5550 end else begin D.Step(5541); goto B5541 end;
  B5541:
    D.Words[D.Global(114)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(104)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(5486); goto B5486 end;
  B5550:
    v1 := D.Words[D.Global(91)];
    D.Words[D.Global(115)] := v1;
    D.Words[D.Global(116)] := 0;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(115)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5568); goto B5568 end else begin D.Step(5564); goto B5564 end;
  B5564:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(115)] := v1;
    begin D.Step(5568); goto B5568 end;
  B5568:
    v1 := D.Words[D.Global(115)];
    v2 := D.Words[D.Global(103)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5592); goto B5592 end else begin D.Step(5575); goto B5575 end;
  B5575:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5578;
    D.Enter(24,v1);
    Exit;
  B5578:
    v1 := D.Words[D.Global(126)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5592); goto B5592 end else begin D.Step(5584); goto B5584 end;
  B5584:
    v1 := D.Words[D.Global(115)];
    D.Words[D.Global(103)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Global(104)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    begin D.Step(5592); goto B5592 end;
  B5592:
    v1 := D.Words[D.Global(103)];
    v2 := D.Words[D.Global(91)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(5486); goto B5486 end else begin D.Step(5599); goto B5599 end;
  B5599:
    D.Words[D.Global(114)] := 0;
    begin D.Step(5486); goto B5486 end;
  end;
  procedure Routine26;
  label B5604, B5606, B5645, B5653, B5654, B5661, B5670, B5680, B5686, B5694, B5712, B5718, B5762, B5775;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      5604: goto B5604;
      5606: goto B5606;
      5645: goto B5645;
      5653: goto B5653;
      5654: goto B5654;
      5661: goto B5661;
      5670: goto B5670;
      5680: goto B5680;
      5686: goto B5686;
      5694: goto B5694;
      5712: goto B5712;
      5718: goto B5718;
      5762: goto B5762;
      5775: goto B5775;
    else D.Trap('invalid continuation') end;
  B5604:
    D.Reserve(2);
    begin D.Step(5606); goto B5606 end;
  B5606:
    v1 := D.Reserve(7);
    v2 := D.Global(92);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(93);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(94);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(95);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(96);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(97);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(98);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(99);
    v10 := D.Global(100);
    v11 := D.Global(101);
    v12 := D.Global(102);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 5645;
    D.Enter(10,D.Frame^);
    Exit;
  B5645:
    D.Release(7);
    v1 := D.Words[D.Global(102)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(5654); goto B5654 end else begin D.Step(5653); goto B5653 end;
  B5653:
    D.ReturnFrame();
    Exit;
  B5654:
    v1 := D.Words[D.Global(96)];
    v2 := D.Words[D.Global(80)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5670); goto B5670 end else begin D.Step(5661); goto B5661 end;
  B5661:
    D.Words[D.Global(102)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(92)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(5606); goto B5606 end;
  B5670:
    v1 := D.Words[D.Global(82)];
    D.Words[D.Global(103)] := v1;
    D.Words[D.Global(104)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 5680;
    D.Enter(25,v2);
    Exit;
  B5680:
    v1 := D.Words[D.Global(114)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5694); goto B5694 end else begin D.Step(5686); goto B5686 end;
  B5686:
    v1 := D.Words[D.Global(103)];
    D.Words[D.Global(91)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Global(92)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    begin D.Step(5694); goto B5694 end;
  B5694:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v6)+(v9))];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(5712); goto B5712 end;
  B5712:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(5762); goto B5762 end else begin D.Step(5718); goto B5718 end;
  B5718:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v5)+(v9))];
    D.Words[D.Check(Int64(v1)+(v4))] := v10;
    v11 := D.Words[D.Global(5)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := LongInt(Int64(v13) - (1));
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := D.Words[D.Global(5)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := LongInt(Int64(v17) - (1));
    v19 := LongInt(Int64(v18) - (1));
    if (v19<0) or (v19>15) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v15)+(v19))];
    D.Words[D.Check(Int64(v11)+(v14))] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := D.Words[D.Check(Int64(v22)+7)];
    v24 := LongInt(Int64(v23) - (1));
    D.Words[D.Check(Int64(v21)+7)] := v24;
    begin D.Step(5712); goto B5712 end;
  B5762:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(91)];
    v6 := D.Words[D.Global(82)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(5606); goto B5606 end else begin D.Step(5775); goto B5775 end;
  B5775:
    D.Words[D.Global(102)] := 0;
    begin D.Step(5606); goto B5606 end;
  end;
  procedure Routine20;
  label B5780, B5811, B5836, B5844, B5853, B5856, B5864, B5868, B5869, B5879, B5885, B5893, B5909, B5914, B5952;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      5780: goto B5780;
      5811: goto B5811;
      5836: goto B5836;
      5844: goto B5844;
      5853: goto B5853;
      5856: goto B5856;
      5864: goto B5864;
      5868: goto B5868;
      5869: goto B5869;
      5879: goto B5879;
      5885: goto B5885;
      5893: goto B5893;
      5909: goto B5909;
      5914: goto B5914;
      5952: goto B5952;
    else D.Trap('invalid continuation') end;
  B5780:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Global(90)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.Words[D.Global(87)] := 0;
    v4 := -(30000);
    D.Words[D.Global(82)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Global(80)] := v6;
    v7 := D.Words[D.Global(12)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Global(81)] := v8;
    begin D.Step(5811); goto B5811 end;
  B5811:
    v1 := D.Reserve(3);
    v2 := D.Global(83);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(84);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(85);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(86);
    v6 := D.Global(87);
    v7 := D.Global(88);
    v8 := D.Global(89);
    v9 := D.Global(90);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5836;
    D.Enter(16,D.Frame^);
    Exit;
  B5836:
    D.Release(3);
    v1 := D.Words[D.Global(90)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(5869); goto B5869 end else begin D.Step(5844); goto B5844 end;
  B5844:
    v1 := D.Words[D.Global(82)];
    v2 := -(30000);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5856); goto B5856 end else begin D.Step(5853); goto B5853 end;
  B5853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5856); goto B5856 end;
  B5856:
    v1 := D.Words[D.Global(82)];
    v2 := Ord(v1 = 30000);
    if v2=0 then begin D.Step(5868); goto B5868 end else begin D.Step(5864); goto B5864 end;
  B5864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5868); goto B5868 end;
  B5868:
    D.ReturnFrame();
    Exit;
  B5869:
    D.Words[D.Global(91)] := 30000;
    D.Words[D.Global(92)] := 0;
    PC := 5879;
    D.Enter(26,D.Frame^);
    Exit;
  B5879:
    v1 := D.Words[D.Global(102)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5893); goto B5893 end else begin D.Step(5885); goto B5885 end;
  B5885:
    v1 := D.Words[D.Global(91)];
    D.Words[D.Global(82)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(87)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(5893); goto B5893 end;
  B5893:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(5909); goto B5909 end;
  B5909:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(5952); goto B5952 end else begin D.Step(5914); goto B5914 end;
  B5914:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v4)+(v7))];
    D.Words[D.Check(Int64(v1)+(v3))] := v8;
    v9 := D.Words[D.Global(11)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>15) then D.Trap('range');
    v12 := D.Words[D.Global(11)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) - (1));
    v15 := LongInt(Int64(v14) - (1));
    if (v15<0) or (v15>15) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v12)+(v15))];
    D.Words[D.Check(Int64(v9)+(v11))] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := LongInt(Int64(v17) - (1));
    D.Words[D.Check(D.Frame^+6)] := v18;
    begin D.Step(5909); goto B5909 end;
  B5952:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(5811); goto B5811 end;
  end;
  procedure Routine27;
  label B5960, B5987, B5998, B6037, B6046, B6053, B6058, B6062, B6067, B6075, B6077, B6085, B6087, B6095, B6099, B6105, B6106, B6114, B6116, B6124, B6126, B6137, B6140, B6149, B6168, B6176, B6206, B6215;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      5960: goto B5960;
      5987: goto B5987;
      5998: goto B5998;
      6037: goto B6037;
      6046: goto B6046;
      6053: goto B6053;
      6058: goto B6058;
      6062: goto B6062;
      6067: goto B6067;
      6075: goto B6075;
      6077: goto B6077;
      6085: goto B6085;
      6087: goto B6087;
      6095: goto B6095;
      6099: goto B6099;
      6105: goto B6105;
      6106: goto B6106;
      6114: goto B6114;
      6116: goto B6116;
      6124: goto B6124;
      6126: goto B6126;
      6137: goto B6137;
      6140: goto B6140;
      6149: goto B6149;
      6168: goto B6168;
      6176: goto B6176;
      6206: goto B6206;
      6215: goto B6215;
    else D.Trap('invalid continuation') end;
  B5960:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Reserve(3);
    v2 := D.Global(171);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(167);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(D.Frame^+10);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5987;
    D.Enter(16,D.Frame^);
    Exit;
  B5987:
    D.Release(3);
    D.Words[D.Global(164)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    begin D.Step(5998); goto B5998 end;
  B5998:
    v1 := D.Reserve(7);
    v2 := D.Global(164);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(171);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(165);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(166);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(168);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(170);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(169);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(172);
    v10 := D.Global(173);
    v11 := D.Global(174);
    v12 := D.Global(175);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 6037;
    D.Enter(4,D.Frame^);
    Exit;
  B6037:
    D.Release(7);
    v1 := D.Words[D.Global(175)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6058); goto B6058 end else begin D.Step(6046); goto B6046 end;
  B6046:
    v1 := D.Words[D.Global(168)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(5998); goto B5998 end else begin D.Step(6053); goto B6053 end;
  B6053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5998); goto B5998 end;
  B6058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(6067); goto B6067 end else begin D.Step(6062); goto B6062 end;
  B6062:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    D.ReturnFrame();
    Exit;
  B6067:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 22);
    if v3=0 then begin D.Step(6077); goto B6077 end else begin D.Step(6075); goto B6075 end;
  B6075:
    D.Words[D.Global(8)] := 0;
    begin D.Step(6077); goto B6077 end;
  B6077:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 29);
    if v3=0 then begin D.Step(6087); goto B6087 end else begin D.Step(6085); goto B6085 end;
  B6085:
    D.Words[D.Global(9)] := 0;
    begin D.Step(6087); goto B6087 end;
  B6087:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 26);
    if v3=0 then begin D.Step(6099); goto B6099 end else begin D.Step(6095); goto B6095 end;
  B6095:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    begin D.Step(6099); goto B6099 end;
  B6099:
    v1 := D.Words[D.Global(167)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6106); goto B6106 end else begin D.Step(6105); goto B6105 end;
  B6105:
    D.ReturnFrame();
    Exit;
  B6106:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 92);
    if v3=0 then begin D.Step(6116); goto B6116 end else begin D.Step(6114); goto B6114 end;
  B6114:
    D.Words[D.Global(14)] := 0;
    begin D.Step(6116); goto B6116 end;
  B6116:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 99);
    if v3=0 then begin D.Step(6126); goto B6126 end else begin D.Step(6124); goto B6124 end;
  B6124:
    D.Words[D.Global(15)] := 0;
    begin D.Step(6126); goto B6126 end;
  B6126:
    D.Words[D.Global(163)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(6140); goto B6140 end else begin D.Step(6137); goto B6137 end;
  B6137:
    D.Trap('TRAP 72');
    Exit;
  B6140:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(6215); goto B6215 end else begin D.Step(6149); goto B6149 end;
  B6149:
    v1 := D.Words[D.Global(163)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(163)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(6176); goto B6176 end else begin D.Step(6168); goto B6168 end;
  B6168:
    v1 := D.Words[D.Global(163)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(163)] := v2;
    begin D.Step(6206); goto B6206 end;
  B6176:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(163)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v1)+(v3))] := v7;
    v8 := D.Words[D.Global(11)];
    v9 := D.Words[D.Global(163)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    D.Words[D.Check(Int64(v8)+(v10))] := v14;
    begin D.Step(6206); goto B6206 end;
  B6206:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6149); goto B6149 end else begin D.Step(6215); goto B6215 end;
  B6215:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(13)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B6220, B6237, B6241, B6247, B6248, B6254, B6257, B6295, B6302, B6306, B6312, B6316, B6324, B6332, B6335, B6374, B6383, B6389, B6396, B6401, B6407, B6410, B6449, B6457, B6464, B6467, B6473, B6477, B6478, B6486, B6488, B6496, B6498, B6506, B6510, B6516, B6517, B6525, B6527, B6535, B6537, B6545, B6548, B6557, B6576, B6584, B6614, B6623;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      6220: goto B6220;
      6237: goto B6237;
      6241: goto B6241;
      6247: goto B6247;
      6248: goto B6248;
      6254: goto B6254;
      6257: goto B6257;
      6295: goto B6295;
      6302: goto B6302;
      6306: goto B6306;
      6312: goto B6312;
      6316: goto B6316;
      6324: goto B6324;
      6332: goto B6332;
      6335: goto B6335;
      6374: goto B6374;
      6383: goto B6383;
      6389: goto B6389;
      6396: goto B6396;
      6401: goto B6401;
      6407: goto B6407;
      6410: goto B6410;
      6449: goto B6449;
      6457: goto B6457;
      6464: goto B6464;
      6467: goto B6467;
      6473: goto B6473;
      6477: goto B6477;
      6478: goto B6478;
      6486: goto B6486;
      6488: goto B6488;
      6496: goto B6496;
      6498: goto B6498;
      6506: goto B6506;
      6510: goto B6510;
      6516: goto B6516;
      6517: goto B6517;
      6525: goto B6525;
      6527: goto B6527;
      6535: goto B6535;
      6537: goto B6537;
      6545: goto B6545;
      6548: goto B6548;
      6557: goto B6557;
      6576: goto B6576;
      6584: goto B6584;
      6614: goto B6614;
      6623: goto B6623;
    else D.Trap('invalid continuation') end;
  B6220:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(6254); goto B6254 end else begin D.Step(6237); goto B6237 end;
  B6237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6241;
    D.Enter(18,D.Frame^);
    Exit;
  B6241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(6248); goto B6248 end else begin D.Step(6247); goto B6247 end;
  B6247:
    D.ReturnFrame();
    Exit;
  B6248:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(15)] := 0;
    begin D.Step(6407); goto B6407 end;
  B6254:
    D.Words[D.Global(183)] := 0;
    begin D.Step(6257); goto B6257 end;
  B6257:
    v1 := D.Reserve(7);
    v2 := D.Global(183);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(184);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(177);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(178);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(181);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(190);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(189);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(193);
    v10 := D.Global(187);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Global(192);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 6295;
    D.Enter(10,D.Frame^);
    Exit;
  B6295:
    D.Release(7);
    v1 := D.Words[D.Global(192)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6306); goto B6306 end else begin D.Step(6302); goto B6302 end;
  B6302:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B6306:
    v1 := D.Words[D.Global(192)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6316); goto B6316 end else begin D.Step(6312); goto B6312 end;
  B6312:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B6316:
    v1 := D.Words[D.Global(177)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(6257); goto B6257 end else begin D.Step(6324); goto B6324 end;
  B6324:
    v1 := D.Words[D.Global(178)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(6257); goto B6257 end else begin D.Step(6332); goto B6332 end;
  B6332:
    D.Words[D.Global(186)] := 0;
    begin D.Step(6335); goto B6335 end;
  B6335:
    v1 := D.Reserve(7);
    v2 := D.Global(186);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(185);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(179);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(180);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(182);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(190);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(189);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(193);
    v10 := D.Global(188);
    v11 := D.Global(191);
    v12 := D.Global(192);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 6374;
    D.Enter(4,D.Frame^);
    Exit;
  B6374:
    D.Release(7);
    v1 := D.Words[D.Global(192)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6401); goto B6401 end else begin D.Step(6383); goto B6383 end;
  B6383:
    v1 := D.Words[D.Global(192)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6335); goto B6335 end else begin D.Step(6389); goto B6389 end;
  B6389:
    v1 := D.Words[D.Global(182)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(6335); goto B6335 end else begin D.Step(6396); goto B6396 end;
  B6396:
    D.Words[D.Global(192)] := 0;
    begin D.Step(6335); goto B6335 end;
  B6401:
    v1 := D.Words[D.Global(192)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6257); goto B6257 end else begin D.Step(6407); goto B6407 end;
  B6407:
    D.Words[D.Global(186)] := 0;
    begin D.Step(6410); goto B6410 end;
  B6410:
    v1 := D.Reserve(7);
    v2 := D.Global(186);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(185);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(179);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(180);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(182);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(190);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(189);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(193);
    v10 := D.Global(188);
    v11 := D.Global(191);
    v12 := D.Global(192);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 6449;
    D.Enter(10,D.Frame^);
    Exit;
  B6449:
    D.Release(7);
    v1 := D.Words[D.Global(192)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6467); goto B6467 end else begin D.Step(6457); goto B6457 end;
  B6457:
    v1 := D.Words[D.Global(182)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(6467); goto B6467 end else begin D.Step(6464); goto B6464 end;
  B6464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(6467); goto B6467 end;
  B6467:
    v1 := D.Words[D.Global(192)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(6410); goto B6410 end else begin D.Step(6473); goto B6473 end;
  B6473:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(6478); goto B6478 end else begin D.Step(6477); goto B6477 end;
  B6477:
    D.ReturnFrame();
    Exit;
  B6478:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 92);
    if v3=0 then begin D.Step(6488); goto B6488 end else begin D.Step(6486); goto B6486 end;
  B6486:
    D.Words[D.Global(14)] := 0;
    begin D.Step(6488); goto B6488 end;
  B6488:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 99);
    if v3=0 then begin D.Step(6498); goto B6498 end else begin D.Step(6496); goto B6496 end;
  B6496:
    D.Words[D.Global(15)] := 0;
    begin D.Step(6498); goto B6498 end;
  B6498:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 96);
    if v3=0 then begin D.Step(6510); goto B6510 end else begin D.Step(6506); goto B6506 end;
  B6506:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(15)] := 0;
    begin D.Step(6510); goto B6510 end;
  B6510:
    v1 := D.Words[D.Global(181)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(6517); goto B6517 end else begin D.Step(6516); goto B6516 end;
  B6516:
    D.ReturnFrame();
    Exit;
  B6517:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 22);
    if v3=0 then begin D.Step(6527); goto B6527 end else begin D.Step(6525); goto B6525 end;
  B6525:
    D.Words[D.Global(8)] := 0;
    begin D.Step(6527); goto B6527 end;
  B6527:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 29);
    if v3=0 then begin D.Step(6537); goto B6537 end else begin D.Step(6535); goto B6535 end;
  B6535:
    D.Words[D.Global(9)] := 0;
    begin D.Step(6537); goto B6537 end;
  B6537:
    D.Words[D.Global(176)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 0);
    if v2=0 then begin D.Step(6548); goto B6548 end else begin D.Step(6545); goto B6545 end;
  B6545:
    D.Trap('TRAP 72');
    Exit;
  B6548:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(6623); goto B6623 end else begin D.Step(6557); goto B6557 end;
  B6557:
    v1 := D.Words[D.Global(176)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(176)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(6584); goto B6584 end else begin D.Step(6576); goto B6576 end;
  B6576:
    v1 := D.Words[D.Global(176)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(176)] := v2;
    begin D.Step(6614); goto B6614 end;
  B6584:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(176)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v1)+(v3))] := v7;
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Global(176)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Words[D.Global(5)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    D.Words[D.Check(Int64(v8)+(v10))] := v14;
    begin D.Step(6614); goto B6614 end;
  B6614:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6557); goto B6557 end else begin D.Step(6623); goto B6623 end;
  B6623:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B6628, B6635, B6637, B6639, B6644, B6655, B6660, B6665, B6667, B6670, B6676, B6688, B6693, B6699, B6701;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6628: goto B6628;
      6635: goto B6635;
      6637: goto B6637;
      6639: goto B6639;
      6644: goto B6644;
      6655: goto B6655;
      6660: goto B6660;
      6665: goto B6665;
      6667: goto B6667;
      6670: goto B6670;
      6676: goto B6676;
      6688: goto B6688;
      6693: goto B6693;
      6699: goto B6699;
      6701: goto B6701;
    else D.Trap('invalid continuation') end;
  B6628:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6637); goto B6637 end else begin D.Step(6635); goto B6635 end;
  B6635:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6637:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(6639); goto B6639 end;
  B6639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 6);
    if v2=0 then begin D.Step(6660); goto B6660 end else begin D.Step(6644); goto B6644 end;
  B6644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>5) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v1 <> v5);
    if v6=0 then begin D.Step(6660); goto B6660 end else begin D.Step(6655); goto B6655 end;
  B6655:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6639); goto B6639 end;
  B6660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 6);
    if v2=0 then begin D.Step(6667); goto B6667 end else begin D.Step(6665); goto B6665 end;
  B6665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6667:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(6670); goto B6670 end;
  B6670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(6);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(6693); goto B6693 end else begin D.Step(6676); goto B6676 end;
  B6676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(v3);
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v5))];
    v7 := Ord(v1 <> v6);
    if v7=0 then begin D.Step(6693); goto B6693 end else begin D.Step(6688); goto B6688 end;
  B6688:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(6670); goto B6670 end;
  B6693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(6);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(6701); goto B6701 end else begin D.Step(6699); goto B6699 end;
  B6699:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B6703, B6709, B6717;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6703: goto B6703;
      6709: goto B6709;
      6717: goto B6717;
    else D.Trap('invalid continuation') end;
  B6703:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 5000;
    begin D.Step(6709); goto B6709 end;
  B6709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6709); goto B6709 end else begin D.Step(6717); goto B6717 end;
  B6717:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B6718, B6725, B6728, B6736, B6740, B6752, B6761, B6770, B6782, B6788, B6792, B6800, B6804, B6827, B6839, B6848, B6857, B6869, B6875, B6883, B6887, B6910, B6922, B6935, B6940, B6943, B6947, B6955, B6957, B6965, B6967, B6976, B6984, B6993, B7005, B7013, B7017, B7040, B7052, B7065, B7069, B7072, B7076, B7084, B7086, B7094, B7096, B7105, B7113, B7121, B7130, B7142;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6718: goto B6718;
      6725: goto B6725;
      6728: goto B6728;
      6736: goto B6736;
      6740: goto B6740;
      6752: goto B6752;
      6761: goto B6761;
      6770: goto B6770;
      6782: goto B6782;
      6788: goto B6788;
      6792: goto B6792;
      6800: goto B6800;
      6804: goto B6804;
      6827: goto B6827;
      6839: goto B6839;
      6848: goto B6848;
      6857: goto B6857;
      6869: goto B6869;
      6875: goto B6875;
      6883: goto B6883;
      6887: goto B6887;
      6910: goto B6910;
      6922: goto B6922;
      6935: goto B6935;
      6940: goto B6940;
      6943: goto B6943;
      6947: goto B6947;
      6955: goto B6955;
      6957: goto B6957;
      6965: goto B6965;
      6967: goto B6967;
      6976: goto B6976;
      6984: goto B6984;
      6993: goto B6993;
      7005: goto B7005;
      7013: goto B7013;
      7017: goto B7017;
      7040: goto B7040;
      7052: goto B7052;
      7065: goto B7065;
      7069: goto B7069;
      7072: goto B7072;
      7076: goto B7076;
      7084: goto B7084;
      7086: goto B7086;
      7094: goto B7094;
      7096: goto B7096;
      7105: goto B7105;
      7113: goto B7113;
      7121: goto B7121;
      7130: goto B7130;
      7142: goto B7142;
    else D.Trap('invalid continuation') end;
  B6718:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then begin D.Step(6788); goto B6788 end else begin D.Step(6725); goto B6725 end;
  B6725:
    PC := 6728;
    D.Invoke(D.Target(1),1);
    Exit;
  B6728:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 21;
    D.Words[D.Check(D.Frame^+12)] := 100;
    begin D.Step(6736); goto B6736 end;
  B6736:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 8;
    begin D.Step(6740); goto B6740 end;
  B6740:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>119) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    D.ResultWord(v6);
    PC := 6752;
    D.Enter(29,D.Frame^);
    Exit;
  B6752:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6761;
    D.Invoke(D.Target(1),2);
    Exit;
  B6761:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6740); goto B6740 end else begin D.Step(6770); goto B6770 end;
  B6770:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(6736); goto B6736 end else begin D.Step(6782); goto B6782 end;
  B6782:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ForwardWords(v1,v2,120);
    D.ReturnFrame();
    Exit;
  B6788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6875); goto B6875 end else begin D.Step(6792); goto B6792 end;
  B6792:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 21;
    D.Words[D.Check(D.Frame^+12)] := 100;
    begin D.Step(6800); goto B6800 end;
  B6800:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 8;
    begin D.Step(6804); goto B6804 end;
  B6804:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>119) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>119) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v7)+(v11))];
    v13 := Ord(v6 <> v12);
    if v13=0 then begin D.Step(6848); goto B6848 end else begin D.Step(6827); goto B6827 end;
  B6827:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>119) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    D.ResultWord(v6);
    PC := 6839;
    D.Enter(29,D.Frame^);
    Exit;
  B6839:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6848;
    D.Invoke(D.Target(1),2);
    Exit;
  B6848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6804); goto B6804 end else begin D.Step(6857); goto B6857 end;
  B6857:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(6800); goto B6800 end else begin D.Step(6869); goto B6869 end;
  B6869:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ForwardWords(v1,v2,120);
    D.ReturnFrame();
    Exit;
  B6875:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 21;
    D.Words[D.Check(D.Frame^+12)] := 100;
    begin D.Step(6883); goto B6883 end;
  B6883:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 8;
    begin D.Step(6887); goto B6887 end;
  B6887:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>119) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>119) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v7)+(v11))];
    v13 := Ord(v6 <> v12);
    if v13=0 then begin D.Step(6984); goto B6984 end else begin D.Step(6910); goto B6910 end;
  B6910:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>119) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    D.ResultWord(v6);
    PC := 6922;
    D.Enter(29,D.Frame^);
    Exit;
  B6922:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>119) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v6))];
    D.ResultWord(v7);
    PC := 6935;
    D.Enter(29,D.Frame^);
    Exit;
  B6935:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6984); goto B6984 end else begin D.Step(6940); goto B6940 end;
  B6940:
    PC := 6943;
    D.Invoke(D.Target(1),7);
    Exit;
  B6943:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 2;
    begin D.Step(6947); goto B6947 end;
  B6947:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6955;
    D.Invoke(D.Target(1),2);
    Exit;
  B6955:
    PC := 6957;
    D.Enter(31,D.Frame^);
    Exit;
  B6957:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6965;
    D.Invoke(D.Target(1),2);
    Exit;
  B6965:
    PC := 6967;
    D.Enter(31,D.Frame^);
    Exit;
  B6967:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6947); goto B6947 end else begin D.Step(6976); goto B6976 end;
  B6976:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6984;
    D.Invoke(D.Target(1),2);
    Exit;
  B6984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6887); goto B6887 end else begin D.Step(6993); goto B6993 end;
  B6993:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(6883); goto B6883 end else begin D.Step(7005); goto B7005 end;
  B7005:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 21;
    D.Words[D.Check(D.Frame^+12)] := 100;
    begin D.Step(7013); goto B7013 end;
  B7013:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 8;
    begin D.Step(7017); goto B7017 end;
  B7017:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>119) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>119) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v7)+(v11))];
    v13 := Ord(v6 <> v12);
    if v13=0 then begin D.Step(7121); goto B7121 end else begin D.Step(7040); goto B7040 end;
  B7040:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>119) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    D.ResultWord(v6);
    PC := 7052;
    D.Enter(29,D.Frame^);
    Exit;
  B7052:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>119) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v6))];
    D.ResultWord(v7);
    PC := 7065;
    D.Enter(29,D.Frame^);
    Exit;
  B7065:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    if v2=0 then begin D.Step(7121); goto B7121 end else begin D.Step(7069); goto B7069 end;
  B7069:
    PC := 7072;
    D.Invoke(D.Target(1),7);
    Exit;
  B7072:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 2;
    begin D.Step(7076); goto B7076 end;
  B7076:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7084;
    D.Invoke(D.Target(1),2);
    Exit;
  B7084:
    PC := 7086;
    D.Enter(31,D.Frame^);
    Exit;
  B7086:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7094;
    D.Invoke(D.Target(1),2);
    Exit;
  B7094:
    PC := 7096;
    D.Enter(31,D.Frame^);
    Exit;
  B7096:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7076); goto B7076 end else begin D.Step(7105); goto B7105 end;
  B7105:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7113;
    D.Invoke(D.Target(1),2);
    Exit;
  B7113:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(206)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(207)] := v3;
    begin D.Step(7121); goto B7121 end;
  B7121:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7017); goto B7017 end else begin D.Step(7130); goto B7130 end;
  B7130:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(7013); goto B7013 end else begin D.Step(7142); goto B7142 end;
  B7142:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ForwardWords(v1,v2,120);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B7148, B7156, B7159, B7170, B7173, B7176, B7185, B7188, B7199, B7200, B7203, B7214;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7148: goto B7148;
      7156: goto B7156;
      7159: goto B7159;
      7170: goto B7170;
      7173: goto B7173;
      7176: goto B7176;
      7185: goto B7185;
      7188: goto B7188;
      7199: goto B7199;
      7200: goto B7200;
      7203: goto B7203;
      7214: goto B7214;
    else D.Trap('invalid continuation') end;
  B7148:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(7176); goto B7176 end else begin D.Step(7156); goto B7156 end;
  B7156:
    PC := 7159;
    D.Invoke(D.Target(1),7);
    Exit;
  B7159:
    v1 := D.Pool()+342;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7170;
    D.Invoke(D.Target(1),4);
    Exit;
  B7170:
    PC := 7173;
    D.Invoke(D.Target(1),6);
    Exit;
  B7173:
    D.Finished^ := True;
    Exit;
  B7176:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) - (70));
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(7200); goto B7200 end else begin D.Step(7185); goto B7185 end;
  B7185:
    PC := 7188;
    D.Invoke(D.Target(1),7);
    Exit;
  B7188:
    v1 := D.Pool()+352;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7199;
    D.Invoke(D.Target(1),4);
    Exit;
  B7199:
    D.ReturnFrame();
    Exit;
  B7200:
    PC := 7203;
    D.Invoke(D.Target(1),7);
    Exit;
  B7203:
    v1 := D.Pool()+359;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7214;
    D.Invoke(D.Target(1),4);
    Exit;
  B7214:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B7215, B7221, B7227, B7233, B7239, B7242, B7252, B7255, B7258, B7260, B7266, B7269, B7280, B7283, B7286, B7307, B7315, B7324, B7330, B7339, B7386, B7393, B7397, B7405, B7409, B7414, B7420, B7431, B7437, B7443, B7446, B7456, B7459, B7462, B7463, B7469, B7472, B7483, B7486, B7489, B7490, B7493, B7503;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      7215: goto B7215;
      7221: goto B7221;
      7227: goto B7227;
      7233: goto B7233;
      7239: goto B7239;
      7242: goto B7242;
      7252: goto B7252;
      7255: goto B7255;
      7258: goto B7258;
      7260: goto B7260;
      7266: goto B7266;
      7269: goto B7269;
      7280: goto B7280;
      7283: goto B7283;
      7286: goto B7286;
      7307: goto B7307;
      7315: goto B7315;
      7324: goto B7324;
      7330: goto B7330;
      7339: goto B7339;
      7386: goto B7386;
      7393: goto B7393;
      7397: goto B7397;
      7405: goto B7405;
      7409: goto B7409;
      7414: goto B7414;
      7420: goto B7420;
      7431: goto B7431;
      7437: goto B7437;
      7443: goto B7443;
      7446: goto B7446;
      7456: goto B7456;
      7459: goto B7459;
      7462: goto B7462;
      7463: goto B7463;
      7469: goto B7469;
      7472: goto B7472;
      7483: goto B7483;
      7486: goto B7486;
      7489: goto B7489;
      7490: goto B7490;
      7493: goto B7493;
      7503: goto B7503;
    else D.Trap('invalid continuation') end;
  B7215:
    D.Reserve(6);
    v1 := D.Global(195);
    D.ResultWord(v1);
    PC := 7221;
    D.Enter(19,D.Frame^);
    Exit;
  B7221:
    v1 := D.Global(197);
    v2 := D.Global(198);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7227;
    D.Enter(20,D.Frame^);
    Exit;
  B7227:
    v1 := D.Words[D.Global(194)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(7260); goto B7260 end else begin D.Step(7233); goto B7233 end;
  B7233:
    v1 := D.Words[D.Global(198)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7286); goto B7286 end else begin D.Step(7239); goto B7239 end;
  B7239:
    PC := 7242;
    D.Invoke(D.Target(1),7);
    Exit;
  B7242:
    v1 := D.Pool()+365;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7252;
    D.Invoke(D.Target(1),4);
    Exit;
  B7252:
    PC := 7255;
    D.Invoke(D.Target(1),6);
    Exit;
  B7255:
    D.Finished^ := True;
    Exit;
  B7258:
    begin D.Step(7286); goto B7286 end;
  B7260:
    v1 := D.Words[D.Global(198)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7286); goto B7286 end else begin D.Step(7266); goto B7266 end;
  B7266:
    PC := 7269;
    D.Invoke(D.Target(1),7);
    Exit;
  B7269:
    v1 := D.Pool()+366;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7280;
    D.Invoke(D.Target(1),4);
    Exit;
  B7280:
    PC := 7283;
    D.Invoke(D.Target(1),6);
    Exit;
  B7283:
    D.Finished^ := True;
    Exit;
  B7286:
    v1 := D.Reserve(2);
    v2 := D.Global(199);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(200);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(201);
    v5 := D.Global(197);
    v6 := D.Global(202);
    v7 := D.Global(203);
    v8 := D.Global(194);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 7307;
    D.Enter(27,D.Frame^);
    Exit;
  B7307:
    D.Release(2);
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7324); goto B7324 end else begin D.Step(7315); goto B7315 end;
  B7315:
    D.Words[D.Check(D.Frame^+4)] := 9;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(7397); goto B7397 end;
  B7324:
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7339); goto B7339 end else begin D.Step(7330); goto B7330 end;
  B7330:
    D.Words[D.Check(D.Frame^+4)] := 9;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7397); goto B7397 end;
  B7339:
    v1 := D.Words[D.Global(199)];
    v2 := LongInt(Int64(v1) - (21));
    v3 := KronosDivide(v2,10,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(199)];
    v5 := LongInt(Int64(v4) - (21));
    v6 := KronosDivide(v5,10,kdMod);
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Global(200)];
    v9 := LongInt(Int64(v8) - (21));
    v10 := KronosDivide(v9,10,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Global(200)];
    v12 := LongInt(Int64(v11) - (21));
    v13 := KronosDivide(v12,10,kdMod);
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := D.Words[D.Global(3)];
    v16 := D.Words[D.Global(199)];
    v17 := LongInt(Int64(v16) - (1));
    if (v17<0) or (v17>119) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    D.ResultWord(v18);
    PC := 7386;
    D.Enter(29,D.Frame^);
    Exit;
  B7386:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(201)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(7397); goto B7397 end else begin D.Step(7393); goto B7393 end;
  B7393:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (8));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(7397); goto B7397 end;
  B7397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7405;
    D.Invoke(D.Target(1),5);
    Exit;
  B7405:
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7409;
    D.Enter(30,D.Frame^);
    Exit;
  B7409:
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7431); goto B7431 end else begin D.Step(7414); goto B7414 end;
  B7414:
    v1 := D.Words[D.Global(203)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7431); goto B7431 end else begin D.Step(7420); goto B7420 end;
  B7420:
    v1 := D.Pool()+371;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7431;
    D.Invoke(D.Target(1),4);
    Exit;
  B7431:
    v1 := D.Words[D.Global(194)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(7463); goto B7463 end else begin D.Step(7437); goto B7437 end;
  B7437:
    v1 := D.Words[D.Global(198)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7503); goto B7503 end else begin D.Step(7443); goto B7443 end;
  B7443:
    PC := 7446;
    D.Invoke(D.Target(1),7);
    Exit;
  B7446:
    v1 := D.Pool()+378;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7456;
    D.Invoke(D.Target(1),4);
    Exit;
  B7456:
    PC := 7459;
    D.Invoke(D.Target(1),6);
    Exit;
  B7459:
    D.Finished^ := True;
    Exit;
  B7462:
    D.ReturnFrame();
    Exit;
  B7463:
    v1 := D.Words[D.Global(198)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7490); goto B7490 end else begin D.Step(7469); goto B7469 end;
  B7469:
    PC := 7472;
    D.Invoke(D.Target(1),7);
    Exit;
  B7472:
    v1 := D.Pool()+379;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7483;
    D.Invoke(D.Target(1),4);
    Exit;
  B7483:
    PC := 7486;
    D.Invoke(D.Target(1),6);
    Exit;
  B7486:
    D.Finished^ := True;
    Exit;
  B7489:
    D.ReturnFrame();
    Exit;
  B7490:
    PC := 7493;
    D.Invoke(D.Target(1),7);
    Exit;
  B7493:
    v1 := D.Pool()+388;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7503;
    D.Invoke(D.Target(1),4);
    Exit;
  B7503:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B7504, B7513, B7523, B7532, B7535, B7545, B7555, B7565, B7575, B7593, B7611, B7629, B7647, B7651, B7656, B7658, B7660, B7686, B7694, B7695;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7504: goto B7504;
      7513: goto B7513;
      7523: goto B7523;
      7532: goto B7532;
      7535: goto B7535;
      7545: goto B7545;
      7555: goto B7555;
      7565: goto B7565;
      7575: goto B7575;
      7593: goto B7593;
      7611: goto B7611;
      7629: goto B7629;
      7647: goto B7647;
      7651: goto B7651;
      7656: goto B7656;
      7658: goto B7658;
      7660: goto B7660;
      7686: goto B7686;
      7694: goto B7694;
      7695: goto B7695;
    else D.Trap('invalid continuation') end;
  B7504:
    D.Reserve(2);
    v1 := D.Pool()+389;
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Global(202)] := 0;
    begin D.Step(7513); goto B7513 end;
  B7513:
    v1 := D.Words[D.Global(206)];
    v2 := D.Words[D.Global(207)];
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7523;
    D.Invoke(D.Target(1),3);
    Exit;
  B7523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=98));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7695); goto B7695 end else begin D.Step(7532); goto B7532 end;
  B7532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7535:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := v2 and (7);
    D.Words[D.Global(206)] := v3;
    begin D.Step(7513); goto B7513 end;
  B7545:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := v2 and (7);
    D.Words[D.Global(206)] := v3;
    begin D.Step(7513); goto B7513 end;
  B7555:
    v1 := D.Words[D.Global(207)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := v2 and (7);
    D.Words[D.Global(207)] := v3;
    begin D.Step(7513); goto B7513 end;
  B7565:
    v1 := D.Words[D.Global(207)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := v2 and (7);
    D.Words[D.Global(207)] := v3;
    begin D.Step(7513); goto B7513 end;
  B7575:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := v2 and (7);
    D.Words[D.Global(206)] := v3;
    v4 := D.Words[D.Global(207)];
    v5 := LongInt(Int64(v4) + (9));
    v6 := v5 and (7);
    D.Words[D.Global(207)] := v6;
    begin D.Step(7513); goto B7513 end;
  B7593:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := v2 and (7);
    D.Words[D.Global(206)] := v3;
    v4 := D.Words[D.Global(207)];
    v5 := LongInt(Int64(v4) + (9));
    v6 := v5 and (7);
    D.Words[D.Global(207)] := v6;
    begin D.Step(7513); goto B7513 end;
  B7611:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := v2 and (7);
    D.Words[D.Global(206)] := v3;
    v4 := D.Words[D.Global(207)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := v5 and (7);
    D.Words[D.Global(207)] := v6;
    begin D.Step(7513); goto B7513 end;
  B7629:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := v2 and (7);
    D.Words[D.Global(206)] := v3;
    v4 := D.Words[D.Global(207)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := v5 and (7);
    D.Words[D.Global(207)] := v6;
    begin D.Step(7513); goto B7513 end;
  B7647:
    D.Words[D.Global(202)] := 1;
    D.ReturnFrame();
    Exit;
  B7651:
    v1 := -(1);
    D.Words[D.Global(202)] := v1;
    D.ReturnFrame();
    Exit;
  B7656:
    PC := 7658;
    D.Enter(32,D.Frame^);
    Exit;
  B7658:
    begin D.Step(7513); goto B7513 end;
  B7660:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(207)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(Int64(v5)+21);
    D.Words[D.Global(199)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Global(199)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>119) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    D.ResultWord(v11);
    PC := 7686;
    D.Enter(29,D.Frame^);
    Exit;
  B7686:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(7513); goto B7513 end else begin D.Step(7694); goto B7694 end;
  B7694:
    D.ReturnFrame();
    Exit;
  B7695:
    v1 := D.Argument();
    begin D.Step(7513); goto B7513 end;
  end;
  procedure Routine37;
  label B7698, B7722, B7731;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7698: goto B7698;
      7722: goto B7722;
      7731: goto B7731;
    else D.Trap('invalid continuation') end;
  B7698:
    D.Reserve(2);
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(207)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(Int64(v5)+21);
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>119) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    D.ResultWord(v10);
    PC := 7722;
    D.Enter(29,D.Frame^);
    Exit;
  B7722:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(206)];
    v3 := D.Words[D.Global(207)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7731;
    D.Invoke(D.Target(1),2);
    Exit;
  B7731:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B7732, B7738, B7749, B7764, B7767, B7776, B7785, B7794, B7803, B7819, B7835, B7851, B7867, B7869, B7871, B7895, B7901, B7903, B7913, B7914, B7915, B7921, B7925, B7927, B7929;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7732: goto B7732;
      7738: goto B7738;
      7749: goto B7749;
      7764: goto B7764;
      7767: goto B7767;
      7776: goto B7776;
      7785: goto B7785;
      7794: goto B7794;
      7803: goto B7803;
      7819: goto B7819;
      7835: goto B7835;
      7851: goto B7851;
      7867: goto B7867;
      7869: goto B7869;
      7871: goto B7871;
      7895: goto B7895;
      7901: goto B7901;
      7903: goto B7903;
      7913: goto B7913;
      7914: goto B7914;
      7915: goto B7915;
      7921: goto B7921;
      7925: goto B7925;
      7927: goto B7927;
      7929: goto B7929;
    else D.Trap('invalid continuation') end;
  B7732:
    D.Reserve(5);
    v1 := D.Pool()+489;
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(7738); goto B7738 end;
  B7738:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(206)];
    v4 := D.Words[D.Global(207)];
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7749;
    D.Invoke(D.Target(1),3);
    Exit;
  B7749:
    v1 := D.Words[D.Global(206)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(207)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (13));
    v5 := Ord((v4>=0) and (v4<=44));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(7914); goto B7914 end else begin D.Step(7764); goto B7764 end;
  B7764:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7767:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(7915); goto B7915 end;
  B7776:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(7915); goto B7915 end;
  B7785:
    v1 := D.Words[D.Global(207)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(7915); goto B7915 end;
  B7794:
    v1 := D.Words[D.Global(207)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(7915); goto B7915 end;
  B7803:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(207)];
    v5 := LongInt(Int64(v4) + (9));
    v6 := v5 and (7);
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7915); goto B7915 end;
  B7819:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(207)];
    v5 := LongInt(Int64(v4) + (9));
    v6 := v5 and (7);
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7915); goto B7915 end;
  B7835:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(207)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := v5 and (7);
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7915); goto B7915 end;
  B7851:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(207)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := v5 and (7);
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7915); goto B7915 end;
  B7867:
    PC := 7869;
    D.Enter(32,D.Frame^);
    Exit;
  B7869:
    begin D.Step(7915); goto B7915 end;
  B7871:
    v1 := D.Words[D.Global(206)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(207)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(Int64(v5)+21);
    D.Words[D.Global(200)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Global(200)];
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>119) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    D.ResultWord(v10);
    PC := 7895;
    D.Enter(29,D.Frame^);
    Exit;
  B7895:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(7915); goto B7915 end else begin D.Step(7901); goto B7901 end;
  B7901:
    PC := 7903;
    D.Enter(37,D.Frame^);
    Exit;
  B7903:
    v1 := D.Pool()+488;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7913;
    D.Invoke(D.Target(1),4);
    Exit;
  B7913:
    D.ReturnFrame();
    Exit;
  B7914:
    v1 := D.Argument();
    begin D.Step(7915); goto B7915 end;
  B7915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(206)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7925); goto B7925 end end else begin D.Step(7921); goto B7921 end;
  B7921:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(207)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(7925); goto B7925 end;
  B7925:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7929); goto B7929 end else begin D.Step(7927); goto B7927 end;
  B7927:
    PC := 7929;
    D.Enter(37,D.Frame^);
    Exit;
  B7929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(206)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(207)] := v2;
    begin D.Step(7738); goto B7738 end;
  end;
  procedure Routine34;
  label B7937, B7941, B7946, B7948, B7969, B7977, B7980, B7991, B7993, B7995, B8000, B8003, B8013, B8015, B8017, B8023, B8026, B8037, B8039, B8041, B8047, B8053, B8056, B8067, B8073, B8076, B8086, B8092, B8102, B8108, B8118, B8165, B8166, B8179, B8183, B8191, B8195;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      7937: goto B7937;
      7941: goto B7941;
      7946: goto B7946;
      7948: goto B7948;
      7969: goto B7969;
      7977: goto B7977;
      7980: goto B7980;
      7991: goto B7991;
      7993: goto B7993;
      7995: goto B7995;
      8000: goto B8000;
      8003: goto B8003;
      8013: goto B8013;
      8015: goto B8015;
      8017: goto B8017;
      8023: goto B8023;
      8026: goto B8026;
      8037: goto B8037;
      8039: goto B8039;
      8041: goto B8041;
      8047: goto B8047;
      8053: goto B8053;
      8056: goto B8056;
      8067: goto B8067;
      8073: goto B8073;
      8076: goto B8076;
      8086: goto B8086;
      8092: goto B8092;
      8102: goto B8102;
      8108: goto B8108;
      8118: goto B8118;
      8165: goto B8165;
      8166: goto B8166;
      8179: goto B8179;
      8183: goto B8183;
      8191: goto B8191;
      8195: goto B8195;
    else D.Trap('invalid continuation') end;
  B7937:
    D.Reserve(6);
    PC := 7941;
    D.Enter(35,D.Frame^);
    Exit;
  B7941:
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7948); goto B7948 end else begin D.Step(7946); goto B7946 end;
  B7946:
    PC := 7948;
    D.Enter(36,D.Frame^);
    Exit;
  B7948:
    v1 := D.Reserve(2);
    v2 := D.Global(199);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(200);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(204);
    v5 := D.Global(202);
    v6 := D.Global(205);
    v7 := D.Global(203);
    v8 := D.Global(194);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 7969;
    D.Enter(28,D.Frame^);
    Exit;
  B7969:
    D.Release(2);
    v1 := D.Words[D.Global(205)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7995); goto B7995 end else begin D.Step(7977); goto B7977 end;
  B7977:
    PC := 7980;
    D.Invoke(D.Target(1),7);
    Exit;
  B7980:
    v1 := D.Pool()+534;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7991;
    D.Invoke(D.Target(1),4);
    Exit;
  B7991:
    PC := 7993;
    D.Enter(35,D.Frame^);
    Exit;
  B7993:
    begin D.Step(7941); goto B7941 end;
  B7995:
    v1 := D.Words[D.Global(204)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8017); goto B8017 end else begin D.Step(8000); goto B8000 end;
  B8000:
    PC := 8003;
    D.Invoke(D.Target(1),7);
    Exit;
  B8003:
    v1 := D.Pool()+540;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8013;
    D.Invoke(D.Target(1),4);
    Exit;
  B8013:
    PC := 8015;
    D.Enter(35,D.Frame^);
    Exit;
  B8015:
    begin D.Step(7941); goto B7941 end;
  B8017:
    v1 := D.Words[D.Global(204)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8041); goto B8041 end else begin D.Step(8023); goto B8023 end;
  B8023:
    PC := 8026;
    D.Invoke(D.Target(1),7);
    Exit;
  B8026:
    v1 := D.Pool()+544;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8037;
    D.Invoke(D.Target(1),4);
    Exit;
  B8037:
    PC := 8039;
    D.Enter(35,D.Frame^);
    Exit;
  B8039:
    begin D.Step(7941); goto B7941 end;
  B8041:
    v1 := D.Words[D.Global(204)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7941); goto B7941 end else begin D.Step(8047); goto B8047 end;
  B8047:
    v1 := D.Words[D.Global(203)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8067); goto B8067 end else begin D.Step(8053); goto B8053 end;
  B8053:
    PC := 8056;
    D.Invoke(D.Target(1),7);
    Exit;
  B8056:
    v1 := D.Pool()+549;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8067;
    D.Invoke(D.Target(1),4);
    Exit;
  B8067:
    v1 := D.Words[D.Global(194)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8086); goto B8086 end else begin D.Step(8073); goto B8073 end;
  B8073:
    PC := 8076;
    D.Invoke(D.Target(1),7);
    Exit;
  B8076:
    v1 := D.Pool()+556;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8086;
    D.Invoke(D.Target(1),4);
    Exit;
  B8086:
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8102); goto B8102 end else begin D.Step(8092); goto B8092 end;
  B8092:
    v1 := -(9);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(8166); goto B8166 end;
  B8102:
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8118); goto B8118 end else begin D.Step(8108); goto B8108 end;
  B8108:
    v1 := -(9);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(8166); goto B8166 end;
  B8118:
    v1 := D.Words[D.Global(199)];
    v2 := LongInt(Int64(v1) - (21));
    v3 := KronosDivide(v2,10,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(199)];
    v5 := LongInt(Int64(v4) - (21));
    v6 := KronosDivide(v5,10,kdMod);
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Global(200)];
    v9 := LongInt(Int64(v8) - (21));
    v10 := KronosDivide(v9,10,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Global(200)];
    v12 := LongInt(Int64(v11) - (21));
    v13 := KronosDivide(v12,10,kdMod);
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Global(3)];
    v16 := D.Words[D.Global(199)];
    v17 := LongInt(Int64(v16) - (1));
    if (v17<0) or (v17>119) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    D.ResultWord(v18);
    PC := 8165;
    D.Enter(29,D.Frame^);
    Exit;
  B8165:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(8166); goto B8166 end;
  B8166:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(200)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>119) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(8183); goto B8183 end else begin D.Step(8179); goto B8179 end;
  B8179:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (8));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(8183); goto B8183 end;
  B8183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8191;
    D.Invoke(D.Target(1),5);
    Exit;
  B8191:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8195;
    D.Enter(30,D.Frame^);
    Exit;
  B8195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B8196, B8244, B8294, B8436, B8834, B8893, B8975, B8979, B9019, B9024, B9026, B9029, B9031, B9033, B9047, B9052, B9054;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82: LongInt;
  begin
    case PC of
      8196: goto B8196;
      8244: goto B8244;
      8294: goto B8294;
      8436: goto B8436;
      8834: goto B8834;
      8893: goto B8893;
      8975: goto B8975;
      8979: goto B8979;
      9019: goto B9019;
      9024: goto B9024;
      9026: goto B9026;
      9029: goto B9029;
      9031: goto B9031;
      9033: goto B9033;
      9047: goto B9047;
      9052: goto B9052;
      9054: goto B9054;
    else D.Trap('invalid continuation') end;
  B8196:
    v1 := D.Reserve(11);
    v2 := D.Global(28);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(29);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(30);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(31);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(32);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(33);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(34);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(35);
    D.Words[D.Check(Int64(v1)+7)] := v9;
    v10 := D.Global(36);
    D.Words[D.Check(Int64(v1)+8)] := v10;
    v11 := D.Global(37);
    D.Words[D.Check(Int64(v1)+9)] := v11;
    v12 := D.Global(38);
    D.Words[D.Check(Int64(v1)+10)] := v12;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8244;
    D.Enter(3,D.Frame^);
    Exit;
  B8244:
    D.Release(11);
    v1 := D.Reserve(11);
    v2 := D.Global(39);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(40);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(41);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(42);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(43);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(44);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(45);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(46);
    D.Words[D.Check(Int64(v1)+7)] := v9;
    v10 := D.Global(47);
    D.Words[D.Check(Int64(v1)+8)] := v10;
    v11 := D.Global(48);
    D.Words[D.Check(Int64(v1)+9)] := v11;
    v12 := D.Global(49);
    D.Words[D.Check(Int64(v1)+10)] := v12;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8294;
    D.Enter(3,D.Frame^);
    Exit;
  B8294:
    D.Release(11);
    v1 := D.Reserve(30);
    v2 := D.Global(50);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(51);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(65);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(66);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(53);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(54);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(55);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(56);
    D.Words[D.Check(Int64(v1)+7)] := v9;
    v10 := D.Global(61);
    D.Words[D.Check(Int64(v1)+8)] := v10;
    v11 := D.Global(62);
    D.Words[D.Check(Int64(v1)+9)] := v11;
    v12 := D.Global(63);
    D.Words[D.Check(Int64(v1)+10)] := v12;
    v13 := D.Global(64);
    D.Words[D.Check(Int64(v1)+11)] := v13;
    v14 := D.Global(67);
    D.Words[D.Check(Int64(v1)+12)] := v14;
    v15 := D.Global(68);
    D.Words[D.Check(Int64(v1)+13)] := v15;
    v16 := D.Global(69);
    D.Words[D.Check(Int64(v1)+14)] := v16;
    v17 := D.Global(74);
    D.Words[D.Check(Int64(v1)+15)] := v17;
    v18 := D.Global(75);
    D.Words[D.Check(Int64(v1)+16)] := v18;
    v19 := D.Global(70);
    D.Words[D.Check(Int64(v1)+17)] := v19;
    v20 := D.Global(71);
    D.Words[D.Check(Int64(v1)+18)] := v20;
    v21 := D.Global(72);
    D.Words[D.Check(Int64(v1)+19)] := v21;
    v22 := D.Global(73);
    D.Words[D.Check(Int64(v1)+20)] := v22;
    v23 := D.Global(76);
    D.Words[D.Check(Int64(v1)+21)] := v23;
    v24 := D.Global(77);
    D.Words[D.Check(Int64(v1)+22)] := v24;
    v25 := D.Global(57);
    D.Words[D.Check(Int64(v1)+23)] := v25;
    v26 := D.Global(58);
    D.Words[D.Check(Int64(v1)+24)] := v26;
    v27 := D.Global(59);
    D.Words[D.Check(Int64(v1)+25)] := v27;
    v28 := D.Global(78);
    D.Words[D.Check(Int64(v1)+26)] := v28;
    v29 := D.Global(52);
    D.Words[D.Check(Int64(v1)+27)] := v29;
    v30 := D.Global(79);
    D.Words[D.Check(Int64(v1)+28)] := v30;
    v31 := D.Global(60);
    D.Words[D.Check(Int64(v1)+29)] := v31;
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 8436;
    D.Enter(3,D.Frame^);
    Exit;
  B8436:
    D.Release(30);
    v1 := D.Reserve(81);
    v2 := D.Global(82);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(83);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(84);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(85);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(86);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(87);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(88);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(89);
    D.Words[D.Check(Int64(v1)+7)] := v9;
    v10 := D.Global(90);
    D.Words[D.Check(Int64(v1)+8)] := v10;
    v11 := D.Global(91);
    D.Words[D.Check(Int64(v1)+9)] := v11;
    v12 := D.Global(92);
    D.Words[D.Check(Int64(v1)+10)] := v12;
    v13 := D.Global(93);
    D.Words[D.Check(Int64(v1)+11)] := v13;
    v14 := D.Global(94);
    D.Words[D.Check(Int64(v1)+12)] := v14;
    v15 := D.Global(95);
    D.Words[D.Check(Int64(v1)+13)] := v15;
    v16 := D.Global(96);
    D.Words[D.Check(Int64(v1)+14)] := v16;
    v17 := D.Global(97);
    D.Words[D.Check(Int64(v1)+15)] := v17;
    v18 := D.Global(98);
    D.Words[D.Check(Int64(v1)+16)] := v18;
    v19 := D.Global(99);
    D.Words[D.Check(Int64(v1)+17)] := v19;
    v20 := D.Global(100);
    D.Words[D.Check(Int64(v1)+18)] := v20;
    v21 := D.Global(101);
    D.Words[D.Check(Int64(v1)+19)] := v21;
    v22 := D.Global(102);
    D.Words[D.Check(Int64(v1)+20)] := v22;
    v23 := D.Global(103);
    D.Words[D.Check(Int64(v1)+21)] := v23;
    v24 := D.Global(104);
    D.Words[D.Check(Int64(v1)+22)] := v24;
    v25 := D.Global(105);
    D.Words[D.Check(Int64(v1)+23)] := v25;
    v26 := D.Global(106);
    D.Words[D.Check(Int64(v1)+24)] := v26;
    v27 := D.Global(107);
    D.Words[D.Check(Int64(v1)+25)] := v27;
    v28 := D.Global(108);
    D.Words[D.Check(Int64(v1)+26)] := v28;
    v29 := D.Global(109);
    D.Words[D.Check(Int64(v1)+27)] := v29;
    v30 := D.Global(110);
    D.Words[D.Check(Int64(v1)+28)] := v30;
    v31 := D.Global(111);
    D.Words[D.Check(Int64(v1)+29)] := v31;
    v32 := D.Global(112);
    D.Words[D.Check(Int64(v1)+30)] := v32;
    v33 := D.Global(113);
    D.Words[D.Check(Int64(v1)+31)] := v33;
    v34 := D.Global(114);
    D.Words[D.Check(Int64(v1)+32)] := v34;
    v35 := D.Global(115);
    D.Words[D.Check(Int64(v1)+33)] := v35;
    v36 := D.Global(116);
    D.Words[D.Check(Int64(v1)+34)] := v36;
    v37 := D.Global(117);
    D.Words[D.Check(Int64(v1)+35)] := v37;
    v38 := D.Global(118);
    D.Words[D.Check(Int64(v1)+36)] := v38;
    v39 := D.Global(119);
    D.Words[D.Check(Int64(v1)+37)] := v39;
    v40 := D.Global(120);
    D.Words[D.Check(Int64(v1)+38)] := v40;
    v41 := D.Global(121);
    D.Words[D.Check(Int64(v1)+39)] := v41;
    v42 := D.Global(122);
    D.Words[D.Check(Int64(v1)+40)] := v42;
    v43 := D.Global(123);
    D.Words[D.Check(Int64(v1)+41)] := v43;
    v44 := D.Global(124);
    D.Words[D.Check(Int64(v1)+42)] := v44;
    v45 := D.Global(125);
    D.Words[D.Check(Int64(v1)+43)] := v45;
    v46 := D.Global(126);
    D.Words[D.Check(Int64(v1)+44)] := v46;
    v47 := D.Global(127);
    D.Words[D.Check(Int64(v1)+45)] := v47;
    v48 := D.Global(128);
    D.Words[D.Check(Int64(v1)+46)] := v48;
    v49 := D.Global(129);
    D.Words[D.Check(Int64(v1)+47)] := v49;
    v50 := D.Global(130);
    D.Words[D.Check(Int64(v1)+48)] := v50;
    v51 := D.Global(131);
    D.Words[D.Check(Int64(v1)+49)] := v51;
    v52 := D.Global(132);
    D.Words[D.Check(Int64(v1)+50)] := v52;
    v53 := D.Global(133);
    D.Words[D.Check(Int64(v1)+51)] := v53;
    v54 := D.Global(134);
    D.Words[D.Check(Int64(v1)+52)] := v54;
    v55 := D.Global(135);
    D.Words[D.Check(Int64(v1)+53)] := v55;
    v56 := D.Global(136);
    D.Words[D.Check(Int64(v1)+54)] := v56;
    v57 := D.Global(137);
    D.Words[D.Check(Int64(v1)+55)] := v57;
    v58 := D.Global(138);
    D.Words[D.Check(Int64(v1)+56)] := v58;
    v59 := D.Global(139);
    D.Words[D.Check(Int64(v1)+57)] := v59;
    v60 := D.Global(140);
    D.Words[D.Check(Int64(v1)+58)] := v60;
    v61 := D.Global(141);
    D.Words[D.Check(Int64(v1)+59)] := v61;
    v62 := D.Global(142);
    D.Words[D.Check(Int64(v1)+60)] := v62;
    v63 := D.Global(143);
    D.Words[D.Check(Int64(v1)+61)] := v63;
    v64 := D.Global(144);
    D.Words[D.Check(Int64(v1)+62)] := v64;
    v65 := D.Global(145);
    D.Words[D.Check(Int64(v1)+63)] := v65;
    v66 := D.Global(146);
    D.Words[D.Check(Int64(v1)+64)] := v66;
    v67 := D.Global(147);
    D.Words[D.Check(Int64(v1)+65)] := v67;
    v68 := D.Global(148);
    D.Words[D.Check(Int64(v1)+66)] := v68;
    v69 := D.Global(149);
    D.Words[D.Check(Int64(v1)+67)] := v69;
    v70 := D.Global(150);
    D.Words[D.Check(Int64(v1)+68)] := v70;
    v71 := D.Global(151);
    D.Words[D.Check(Int64(v1)+69)] := v71;
    v72 := D.Global(152);
    D.Words[D.Check(Int64(v1)+70)] := v72;
    v73 := D.Global(153);
    D.Words[D.Check(Int64(v1)+71)] := v73;
    v74 := D.Global(154);
    D.Words[D.Check(Int64(v1)+72)] := v74;
    v75 := D.Global(155);
    D.Words[D.Check(Int64(v1)+73)] := v75;
    v76 := D.Global(156);
    D.Words[D.Check(Int64(v1)+74)] := v76;
    v77 := D.Global(157);
    D.Words[D.Check(Int64(v1)+75)] := v77;
    v78 := D.Global(158);
    D.Words[D.Check(Int64(v1)+76)] := v78;
    v79 := D.Global(159);
    D.Words[D.Check(Int64(v1)+77)] := v79;
    v80 := D.Global(160);
    D.Words[D.Check(Int64(v1)+78)] := v80;
    v81 := D.Global(161);
    D.Words[D.Check(Int64(v1)+79)] := v81;
    v82 := D.Global(162);
    D.Words[D.Check(Int64(v1)+80)] := v82;
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 8834;
    D.Enter(3,D.Frame^);
    Exit;
  B8834:
    D.Release(81);
    v1 := D.Reserve(13);
    v2 := D.Global(163);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(164);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(165);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(166);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(167);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(168);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(169);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(170);
    D.Words[D.Check(Int64(v1)+7)] := v9;
    v10 := D.Global(171);
    D.Words[D.Check(Int64(v1)+8)] := v10;
    v11 := D.Global(172);
    D.Words[D.Check(Int64(v1)+9)] := v11;
    v12 := D.Global(173);
    D.Words[D.Check(Int64(v1)+10)] := v12;
    v13 := D.Global(174);
    D.Words[D.Check(Int64(v1)+11)] := v13;
    v14 := D.Global(175);
    D.Words[D.Check(Int64(v1)+12)] := v14;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 8893;
    D.Enter(3,D.Frame^);
    Exit;
  B8893:
    D.Release(13);
    v1 := D.Reserve(18);
    v2 := D.Global(176);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(177);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(178);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Global(179);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Global(180);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Global(181);
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Global(182);
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Global(183);
    D.Words[D.Check(Int64(v1)+7)] := v9;
    v10 := D.Global(184);
    D.Words[D.Check(Int64(v1)+8)] := v10;
    v11 := D.Global(185);
    D.Words[D.Check(Int64(v1)+9)] := v11;
    v12 := D.Global(186);
    D.Words[D.Check(Int64(v1)+10)] := v12;
    v13 := D.Global(187);
    D.Words[D.Check(Int64(v1)+11)] := v13;
    v14 := D.Global(188);
    D.Words[D.Check(Int64(v1)+12)] := v14;
    v15 := D.Global(189);
    D.Words[D.Check(Int64(v1)+13)] := v15;
    v16 := D.Global(190);
    D.Words[D.Check(Int64(v1)+14)] := v16;
    v17 := D.Global(191);
    D.Words[D.Check(Int64(v1)+15)] := v17;
    v18 := D.Global(192);
    D.Words[D.Check(Int64(v1)+16)] := v18;
    v19 := D.Global(193);
    D.Words[D.Check(Int64(v1)+17)] := v19;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 8975;
    D.Enter(3,D.Frame^);
    Exit;
  B8975:
    D.Release(18);
    PC := 8979;
    D.Enter(1,D.Frame^);
    Exit;
  B8979:
    D.Words[D.Global(197)] := 0;
    D.Words[D.Global(194)] := 0;
    D.Words[D.Global(203)] := 0;
    D.Words[D.Global(202)] := 0;
    D.Words[D.Global(198)] := 0;
    D.Words[D.Global(204)] := 0;
    D.Words[D.Global(205)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(195)] := 0;
    D.Words[D.Global(196)] := 0;
    D.Words[D.Global(206)] := 1;
    D.Words[D.Global(207)] := 3;
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 9019;
    D.Enter(30,D.Frame^);
    Exit;
  B9019:
    v1 := D.Words[D.Global(196)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9026); goto B9026 end else begin D.Step(9024); goto B9024 end;
  B9024:
    PC := 9026;
    D.Enter(33,D.Frame^);
    Exit;
  B9026:
    D.Words[D.Global(208)] := 0;
    begin D.Step(9029); goto B9029 end;
  B9029:
    PC := 9031;
    D.Enter(34,D.Frame^);
    Exit;
  B9031:
    PC := 9033;
    D.Enter(33,D.Frame^);
    Exit;
  B9033:
    v1 := D.Words[D.Global(208)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(208)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(13)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v5 < 16);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(9052); goto B9052 end end else begin D.Step(9047); goto B9047 end;
  B9047:
    v1 := D.Words[D.Global(208)];
    v2 := Ord(v1 > 20);
    D.ResultWord(v2);
    begin D.Step(9052); goto B9052 end;
  B9052:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9029); goto B9029 end else begin D.Step(9054); goto B9054 end;
  B9054:
    D.Words[D.Global(17)] := 1;
    begin D.Step(9029); goto B9029 end;
  end;
begin
  case PC of
    152..191: Routine2;
    192..331: Routine1;
    337..366: Routine3;
    367..367: Routine5;
    424..460: Routine6;
    461..571: Routine7;
    573..677: Routine8;
    679..918: Routine9;
    920..1296: Routine4;
    1297..1297: Routine11;
    1354..1390: Routine12;
    1391..1523: Routine13;
    1525..1651: Routine14;
    1653..1904: Routine15;
    1906..2291: Routine10;
    2292..2960: Routine16;
    3002..3259: Routine17;
    3260..3684: Routine18;
    3685..4697: Routine19;
    4703..5055: Routine19_1;
    5056..5122: Routine21;
    5127..5235: Routine22;
    5240..5368: Routine23;
    5373..5481: Routine24;
    5486..5599: Routine25;
    5604..5775: Routine26;
    5780..5952: Routine20;
    5960..6215: Routine27;
    6220..6623: Routine28;
    6628..6701: Routine29;
    6703..6717: Routine31;
    6718..7142: Routine30;
    7148..7214: Routine32;
    7215..7503: Routine33;
    7504..7695: Routine35;
    7698..7731: Routine37;
    7732..7929: Routine36;
    7937..8195: Routine34;
    8196..9054: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

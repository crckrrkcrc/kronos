unit ExAot123_TTwsBM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/TTwsBM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init123(var Image: TCodeModule);
procedure Run123(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init123(var Image: TCodeModule);
  const DataBytes: array[0..2287] of Byte = (
    84,84,119,115,66,77,0,0,170,146,143,0,147,149,132,0,144,145,169,0,33,2,0,0,48,2,0,0,51,2,0,0,
    174,3,0,0,174,3,0,0,174,3,0,0,174,3,0,0,174,3,0,0,64,2,0,0,148,3,0,0,170,3,0,0,
    167,3,0,0,174,3,0,0,174,3,0,0,174,3,0,0,174,3,0,0,174,3,0,0,83,2,0,0,97,2,0,0,
    125,2,0,0,111,2,0,0,139,2,0,0,147,2,0,0,162,2,0,0,169,2,0,0,176,2,0,0,159,2,0,0,
    182,2,0,0,189,2,0,0,204,2,0,0,215,2,0,0,221,2,0,0,227,2,0,0,233,2,0,0,239,2,0,0,
    245,2,0,0,251,2,0,0,17,3,0,0,45,3,0,0,164,3,0,0,17,3,0,0,174,3,0,0,61,3,0,0,
    103,3,0,0,145,3,0,0,53,4,0,0,49,4,0,0,49,4,0,0,49,4,0,0,254,3,0,0,49,4,0,0,
    49,4,0,0,234,3,0,0,221,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,1,0,
    7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,4,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,5,0,0,0,0,0,0,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,255,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,49,0,52,55,0,0,0,48,46,50,53,54,56,0,0,0,0,51,0,0,57,0,0,
    0,152,0,148,146,144,145,0,0,153,151,149,147,9,96,0,0,0,0,0,0,113,49,0,0,0,122,115,97,119,50,0,
    0,99,120,100,101,52,51,0,0,32,118,102,116,114,53,0,0,110,98,104,103,121,54,0,0,0,109,106,117,55,56,0,
    0,44,107,105,111,48,57,0,0,46,47,108,59,112,45,0,0,0,39,0,91,61,0,0,0,0,13,93,0,92,0,0,
    0,0,0,0,0,0,8,0,0,135,0,131,134,0,0,0,137,136,129,53,130,128,27,0,0,139,133,45,42,132,0,0,
    0,0,0,150,10,0,0,0,0,152,0,158,156,154,155,0,0,153,151,149,157,138,126,0,0,0,0,0,0,81,33,0,
    0,0,90,83,65,87,64,0,0,67,88,68,69,36,35,0,0,32,86,70,84,82,37,0,0,78,66,72,71,89,94,0,
    0,0,77,74,85,38,42,0,0,60,75,73,79,41,40,0,0,62,63,76,58,80,95,0,0,0,34,0,123,43,0,0,
    0,0,13,125,0,124,0,0,0,0,0,0,0,0,8,0,0,135,0,131,134,0,0,0,137,136,129,53,130,128,27,0,
    0,139,133,45,42,132,0,0,0,0,0,150,10,0,0,0,0,152,0,148,146,144,145,0,0,153,151,149,147,9,128,0,
    0,0,0,0,0,145,49,0,0,0,154,147,129,151,50,0,0,131,152,132,133,52,51,0,0,32,150,134,148,146,53,0,
    0,142,130,136,135,153,54,0,0,0,141,138,149,55,56,0,0,44,139,137,143,48,57,0,0,46,47,140,59,144,45,0,
    0,0,39,0,91,61,0,0,0,0,13,93,0,92,0,0,0,0,0,0,0,0,8,0,0,135,0,131,134,0,0,0,
    137,136,129,53,130,128,27,0,0,139,133,45,42,132,0,0,0,0,0,150,10,0,0,0,0,152,0,158,156,154,155,0,
    0,153,151,149,157,138,160,0,0,0,0,0,0,177,33,0,0,0,186,179,161,183,64,0,0,163,184,164,165,36,35,0,
    0,32,182,166,180,178,37,0,0,174,162,168,167,185,94,0,0,0,173,170,181,38,42,0,0,60,171,169,175,41,40,0,
    0,62,63,172,58,176,95,0,0,0,34,0,123,43,0,0,0,0,13,125,0,124,0,0,0,0,0,0,0,0,8,0,
    0,135,0,131,134,0,0,0,137,136,129,53,130,128,27,0,0,139,133,45,42,132,0,0,0,0,0,150,10,0,0,0,
    0,152,0,148,146,144,145,0,0,153,151,149,147,9,96,0,0,0,0,0,0,202,49,0,0,0,209,217,198,195,50,0,
    0,211,222,215,213,52,51,0,0,32,205,193,197,203,53,0,0,212,201,210,208,206,54,0,0,0,216,207,199,55,56,0,
    0,194,204,219,221,48,57,0,0,192,47,196,214,218,45,0,0,0,220,0,200,61,0,0,0,0,13,93,0,223,0,0,
    0,0,0,0,0,0,8,0,0,135,0,131,134,0,0,0,137,136,129,53,130,128,27,0,0,139,133,45,42,132,0,0,
    0,0,0,150,10,0,0,0,0,152,0,158,156,154,155,0,0,153,151,149,157,138,126,0,0,0,0,0,0,234,33,0,
    0,0,241,249,230,227,64,0,0,243,254,247,245,36,35,0,0,32,237,225,229,235,37,0,0,244,233,242,240,238,94,0,
    0,0,248,239,231,38,42,0,0,226,236,251,253,41,40,0,0,224,63,228,246,250,95,0,0,0,252,0,232,43,0,0,
    0,0,13,125,0,255,0,0,0,0,0,0,0,0,8,0,0,135,0,131,134,0,0,0,137,136,129,53,130,128,27,0,
    0,139,133,45,42,132,0,0,0,0,0,150,10,0,0,0,0,152,0,148,146,144,145,0,0,153,151,149,147,9,128,0,
    0,0,0,0,0,113,49,0,0,0,122,115,97,119,50,0,0,99,120,100,101,52,51,0,0,32,118,102,116,114,53,0,
    0,110,98,104,103,121,54,0,0,0,109,106,117,55,56,0,0,44,107,105,111,48,57,0,0,46,47,108,59,112,45,0,
    0,0,39,0,91,61,0,0,0,0,13,93,0,92,0,0,0,0,0,0,0,0,8,0,0,135,0,131,134,0,0,0,
    137,136,129,53,130,128,27,0,0,139,133,45,42,132,0,0,0,0,0,150,10,0,0,0,0,152,0,148,146,144,145,0,
    0,153,151,149,147,9,128,0,0,0,0,0,0,81,49,0,0,0,90,83,65,87,50,0,0,67,88,68,69,52,51,0,
    0,32,86,70,84,82,53,0,0,78,66,72,71,89,54,0,0,0,77,74,85,55,56,0,0,60,75,73,79,48,57,0,
    0,62,63,76,58,80,45,0,0,0,34,0,123,61,0,0,0,0,13,125,0,124,0,0,0,0,0,0,0,0,8,0,
    0,135,0,131,134,0,0,0,137,136,129,53,130,128,27,0,0,139,133,45,42,132,0,0,0,0,0,150,10,0,0,0,
    14,5,0,0,0,5,0,0,29,5,0,0,248,4,0,0,243,4,0,0,239,4,0,0,78,6,0,0,99,6,0,0,
    99,6,0,0,99,6,0,0,99,6,0,0,99,6,0,0,99,6,0,0,99,6,0,0,99,6,0,0,99,6,0,0,
    99,6,0,0,99,6,0,0,99,6,0,0,99,6,0,0,82,6,0,0,99,6,0,0,87,6,0,0,99,6,0,0,
    94,6,0,0,138,7,0,0,134,7,0,0,153,7,0,0,195,7,0,0,182,7,0,0,205,7,0,0,254,7,0,0,
    254,7,0,0,167,7,0,0,251,7,0,0,220,7,0,0,235,7,0,0,67,8,0,0,63,8,0,0,63,8,0,0,
    63,8,0,0,63,8,0,0,63,8,0,0,63,8,0,0,28,8,0,0,49,8,0,0,255,15,0,0,254,15,0,0,
    239,15,0,0,238,15,0,0,255,14,0,0,254,14,0,0,239,14,0,0,238,14,0,0,221,13,0,0,252,15,0,0,
    207,15,0,0,204,15,0,0,255,12,0,0,252,12,0,0,207,12,0,0,204,12,0,0,192,11,0,0,136,11,0,0,
    140,11,0,0,188,11,0,0,188,11,0,0,188,11,0,0,188,11,0,0,144,11,0,0,192,11,0,0,192,11,0,0,
    158,11,0,0,173,11,0,0,177,11,0,0,169,11,0,0,165,11,0,0,116,116,121,48,0,0,0,0,0,0,0,0,
    83,89,83,76,79,71,48,0,116,116,121,48,0,0,0,0,107,101,121,48,0,0,0,0,0,0,0,0,115,99,114,48,
    0,0,0,0,116,116,121,48,0,0,0,0,116,116,121,48,32,107,101,121,48,32,115,99,114,48,32,83,89,83,76,79,
    71,48,0,0,143,12,0,0,164,0,0,0,132,0,0,0,233,1,0,0,35,1,0,0,81,1,0,0,49,1,0,0,
    179,3,0,0,54,4,0,0,56,4,0,0,67,4,0,0,76,4,0,0,198,4,0,0,38,5,0,0,48,5,0,0,
    64,5,0,0,126,5,0,0,157,6,0,0,176,6,0,0,80,7,0,0,202,6,0,0,249,6,0,0,217,6,0,0,
    0,8,0,0,68,8,0,0,169,8,0,0,242,8,0,0,214,9,0,0,134,10,0,0,9,11,0,0,59,11,0,0,
    107,11,0,0,193,11,0,0,22,0,0,0,48,0,0,0,21,0,0,0,15,0,0,0,20,0,0,0,14,0,0,0,
    13,0,0,0,16,0,0,0,12,0,0,0,16,0,0,0,11,0,0,0,16,0,0,0,6,0,0,0,4,0,0,0,
    3,0,0,0,15,0,0,0,2,0,0,0,25,0,0,0);

  begin with Image do begin
    Name := 'TTwsBM'; Path := Name+'.pas';
    Pool := 521; Procs := 33; Code := Procs;
    Multi := 9; Extra := 169;
    Globals := 36; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 66;
    Imports[1].Target := 68;
    Imports[2].Target := 122;
    Imports[3].Target := 117;
    Imports[4].Target := 46;
    Imports[5].Target := 58;
    Imports[6].Target := 50;
    Imports[7].Target := 60;
    Imports[8].Target := 0;
    Imports[9].Target := 57;
    Imports[10].Target := 35;
    Imports[11].Target := 56;
  end end;

procedure Run123(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B132, B134;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      132: goto B132;
      134: goto B134;
    else D.Trap('invalid continuation') end;
  B132:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v1) then D.Trap('range');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,0)];
    v5 := D.Argument();
    D.Bytes[D.ByteIndex(v5,0)] := Byte(v4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (1<0) or (1>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v8,1)];
    D.Bytes[D.ByteIndex(v6,1)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (2<0) or (2>v12) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v14) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v13,2)];
    D.Bytes[D.ByteIndex(v11,2)] := Byte(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B164, B171, B189, B209, B225, B250, B255;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      164: goto B164;
      171: goto B171;
      189: goto B189;
      209: goto B209;
      225: goto B225;
      250: goto B250;
      255: goto B255;
    else D.Trap('invalid continuation') end;
  B164:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 171;
    D.Invoke(D.Target(9),1);
    Exit;
  B171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 480;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 148;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 189;
    D.Enter(2,D.Frame^);
    Exit;
  B189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),17);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := 131;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Pool()+3;
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 209;
    D.Enter(2,D.Frame^);
    Exit;
  B209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),18);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Pool()+4;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 225;
    D.Enter(2,D.Frame^);
    Exit;
  B225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),16);
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(9),16);
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(9),15);
    D.Words[D.Check(Int64(v5)+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+11)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 250;
    D.Invoke(D.Target(9),5);
    Exit;
  B250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+14)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+15)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+16)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+17)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+24)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+19)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+22)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+12)] := 1;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+18)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+13)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+21)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B291, B302;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      291: goto B291;
      302: goto B302;
    else D.Trap('invalid continuation') end;
  B291:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 302;
    D.Enter(3,D.Frame^);
    Exit;
  B302:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B305, B315, B326, B333, B335;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      305: goto B305;
      315: goto B315;
      326: goto B326;
      333: goto B333;
      335: goto B335;
    else D.Trap('invalid continuation') end;
  B305:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(335); goto B335 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 326;
    D.Enter(4,v5);
    Exit;
  B326:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(335); goto B335 end else begin D.Step(333); goto B333 end;
  B333:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B335:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B337, B351, B353, B356, B363, B365, B368, B375, B377, B380, B387, B389, B392, B401, B403, B406, B415, B417, B420, B428, B430, B433, B441, B443, B446, B454, B456, B459, B468, B470, B473, B482, B484, B487;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      337: goto B337;
      351: goto B351;
      353: goto B353;
      356: goto B356;
      363: goto B363;
      365: goto B365;
      368: goto B368;
      375: goto B375;
      377: goto B377;
      380: goto B380;
      387: goto B387;
      389: goto B389;
      392: goto B392;
      401: goto B401;
      403: goto B403;
      406: goto B406;
      415: goto B415;
      417: goto B417;
      420: goto B420;
      428: goto B428;
      430: goto B430;
      433: goto B433;
      441: goto B441;
      443: goto B443;
      446: goto B446;
      454: goto B454;
      456: goto B456;
      459: goto B459;
      468: goto B468;
      470: goto B470;
      473: goto B473;
      482: goto B482;
      484: goto B484;
      487: goto B487;
    else D.Trap('invalid continuation') end;
  B337:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+22)];
    D.ResultWord(37);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 351;
    D.Enter(6,D.Frame^);
    Exit;
  B351:
    v1 := D.Argument();
    if v1=0 then begin D.Step(356); goto B356 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 363;
    D.Enter(6,D.Frame^);
    Exit;
  B363:
    v1 := D.Argument();
    if v1=0 then begin D.Step(368); goto B368 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.ResultWord(43);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 375;
    D.Enter(6,D.Frame^);
    Exit;
  B375:
    v1 := D.Argument();
    if v1=0 then begin D.Step(380); goto B380 end else begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(44);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 387;
    D.Enter(6,D.Frame^);
    Exit;
  B387:
    v1 := D.Argument();
    if v1=0 then begin D.Step(392); goto B392 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 401;
    D.Enter(6,D.Frame^);
    Exit;
  B401:
    v1 := D.Argument();
    if v1=0 then begin D.Step(406); goto B406 end else begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 415;
    D.Enter(6,D.Frame^);
    Exit;
  B415:
    v1 := D.Argument();
    if v1=0 then begin D.Step(420); goto B420 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 428;
    D.Enter(6,D.Frame^);
    Exit;
  B428:
    v1 := D.Argument();
    if v1=0 then begin D.Step(433); goto B433 end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 441;
    D.Enter(6,D.Frame^);
    Exit;
  B441:
    v1 := D.Argument();
    if v1=0 then begin D.Step(446); goto B446 end else begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 454;
    D.Enter(6,D.Frame^);
    Exit;
  B454:
    v1 := D.Argument();
    if v1=0 then begin D.Step(459); goto B459 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 468;
    D.Enter(6,D.Frame^);
    Exit;
  B468:
    v1 := D.Argument();
    if v1=0 then begin D.Step(473); goto B473 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B473:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    D.ResultWord(41);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 482;
    D.Enter(6,D.Frame^);
    Exit;
  B482:
    v1 := D.Argument();
    if v1=0 then begin D.Step(487); goto B487 end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B487:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B489, B513, B516, B519, B526, B532, B542, B545, B550, B553, B560, B561, B563, B568, B571, B575, B576, B581, B588, B595, B606, B609, B620, B623, B634, B637, B648, B651, B656, B659, B668, B671, B674, B678, B681, B685, B688, B692, B694, B699, B701, B710, B714, B716, B721, B725, B727, B731, B733, B737, B739, B743, B745, B749, B751, B755, B757, B761, B763, B774, B776, B779, B785, B796, B798, B807, B813, B829, B835, B837, B843, B850, B857, B864, B871, B877, B879, B885, B892, B899, B906, B913, B916, B932, B935, B938, B941, B942, B945;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      489: goto B489;
      513: goto B513;
      516: goto B516;
      519: goto B519;
      526: goto B526;
      532: goto B532;
      542: goto B542;
      545: goto B545;
      550: goto B550;
      553: goto B553;
      560: goto B560;
      561: goto B561;
      563: goto B563;
      568: goto B568;
      571: goto B571;
      575: goto B575;
      576: goto B576;
      581: goto B581;
      588: goto B588;
      595: goto B595;
      606: goto B606;
      609: goto B609;
      620: goto B620;
      623: goto B623;
      634: goto B634;
      637: goto B637;
      648: goto B648;
      651: goto B651;
      656: goto B656;
      659: goto B659;
      668: goto B668;
      671: goto B671;
      674: goto B674;
      678: goto B678;
      681: goto B681;
      685: goto B685;
      688: goto B688;
      692: goto B692;
      694: goto B694;
      699: goto B699;
      701: goto B701;
      710: goto B710;
      714: goto B714;
      716: goto B716;
      721: goto B721;
      725: goto B725;
      727: goto B727;
      731: goto B731;
      733: goto B733;
      737: goto B737;
      739: goto B739;
      743: goto B743;
      745: goto B745;
      749: goto B749;
      751: goto B751;
      755: goto B755;
      757: goto B757;
      761: goto B761;
      763: goto B763;
      774: goto B774;
      776: goto B776;
      779: goto B779;
      785: goto B785;
      796: goto B796;
      798: goto B798;
      807: goto B807;
      813: goto B813;
      829: goto B829;
      835: goto B835;
      837: goto B837;
      843: goto B843;
      850: goto B850;
      857: goto B857;
      864: goto B864;
      871: goto B871;
      877: goto B877;
      879: goto B879;
      885: goto B885;
      892: goto B892;
      899: goto B899;
      906: goto B906;
      913: goto B913;
      916: goto B916;
      932: goto B932;
      935: goto B935;
      938: goto B938;
      941: goto B941;
      942: goto B942;
      945: goto B945;
    else D.Trap('invalid continuation') end;
  B489:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(519); goto B519 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Argument();
    v2 := D.Argument();
    if (v2<0) or (v2>v1) then D.Trap('range');
    v3 := D.Argument();
    v4 := D.Words[D.Check(Int64(v3)+(v2))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(532); goto B532 end else begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=44));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(941); goto B941 end else begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B545:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(553); goto B553 end else begin D.Step(550); goto B550 end;
  B550:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B560:
    PC := 561;
    D.Enter(1,D.Frame^);
    Exit;
  B561:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(571); goto B571 end else begin D.Step(568); goto B568 end;
  B568:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B571:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.ResultWord(v1);
    PC := 575;
    D.Enter(5,D.Frame^);
    Exit;
  B575:
    D.ReturnFrame();
    Exit;
  B576:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(588); goto B588 end else begin D.Step(581); goto B581 end;
  B581:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+19)] := 0;
    begin D.Step(945); goto B945 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+19)] := 1;
    begin D.Step(945); goto B945 end;
  B595:
    v1 := D.ExternalWord(D.Target(9),11);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(9),12);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 606;
    D.Invoke(D.Target(9),4);
    Exit;
  B606:
    begin D.Step(945); goto B945 end;
  B609:
    v1 := D.ExternalWord(D.Target(9),11);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(9),12);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 620;
    D.Invoke(D.Target(9),4);
    Exit;
  B620:
    begin D.Step(945); goto B945 end;
  B623:
    v1 := D.ExternalWord(D.Target(9),11);
    v2 := D.ExternalWord(D.Target(9),12);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 634;
    D.Invoke(D.Target(9),4);
    Exit;
  B634:
    begin D.Step(945); goto B945 end;
  B637:
    v1 := D.ExternalWord(D.Target(9),11);
    v2 := D.ExternalWord(D.Target(9),12);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 648;
    D.Invoke(D.Target(9),4);
    Exit;
  B648:
    begin D.Step(945); goto B945 end;
  B651:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 656;
    D.Invoke(D.Target(9),4);
    Exit;
  B656:
    begin D.Step(945); goto B945 end;
  B659:
    v1 := D.ExternalWord(D.Target(9),17);
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 668;
    D.Invoke(D.Target(9),4);
    Exit;
  B668:
    begin D.Step(945); goto B945 end;
  B671:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B674:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 678;
    D.Invoke(D.Target(9),11);
    Exit;
  B678:
    begin D.Step(945); goto B945 end;
  B681:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 685;
    D.Invoke(D.Target(9),9);
    Exit;
  B685:
    begin D.Step(945); goto B945 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 692;
    D.Invoke(D.Target(9),10);
    Exit;
  B692:
    begin D.Step(945); goto B945 end;
  B694:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 699;
    D.Invoke(D.Target(9),4);
    Exit;
  B699:
    begin D.Step(945); goto B945 end;
  B701:
    v1 := D.ExternalWord(D.Target(9),17);
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 710;
    D.Invoke(D.Target(9),4);
    Exit;
  B710:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 714;
    D.Invoke(D.Target(9),7);
    Exit;
  B714:
    begin D.Step(945); goto B945 end;
  B716:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 721;
    D.Invoke(D.Target(9),4);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 725;
    D.Invoke(D.Target(9),8);
    Exit;
  B725:
    begin D.Step(945); goto B945 end;
  B727:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 731;
    D.Invoke(D.Target(9),7);
    Exit;
  B731:
    begin D.Step(945); goto B945 end;
  B733:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 737;
    D.Invoke(D.Target(9),8);
    Exit;
  B737:
    begin D.Step(945); goto B945 end;
  B739:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 743;
    D.Invoke(D.Target(9),15);
    Exit;
  B743:
    begin D.Step(945); goto B945 end;
  B745:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 749;
    D.Invoke(D.Target(9),14);
    Exit;
  B749:
    begin D.Step(945); goto B945 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 755;
    D.Invoke(D.Target(9),13);
    Exit;
  B755:
    begin D.Step(945); goto B945 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 761;
    D.Invoke(D.Target(9),12);
    Exit;
  B761:
    begin D.Step(945); goto B945 end;
  B763:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(776); goto B776 end else begin D.Step(774); goto B774 end;
  B774:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B776:
    PC := 779;
    D.Invoke(D.Target(9),2);
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+16)] := v2;
    begin D.Step(945); goto B945 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(798); goto B798 end else begin D.Step(796); goto B796 end;
  B796:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B798:
    v1 := D.ExternalWord(D.Target(9),14);
    v2 := D.ExternalWord(D.Target(9),13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 807;
    D.Invoke(D.Target(9),5);
    Exit;
  B807:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+22)] := v2;
    begin D.Step(945); goto B945 end;
  B813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 <> 0);
    D.Words[D.ExternalAddress(D.Target(9),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+24)] := v5;
    begin D.Step(945); goto B945 end;
  B829:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(837); goto B837 end else begin D.Step(835); goto B835 end;
  B835:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(857); goto B857 end else begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(9),14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 850;
    D.Invoke(D.Target(9),5);
    Exit;
  B850:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.ExternalWord(D.Target(9),13);
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(945); goto B945 end;
  B857:
    v1 := D.ExternalWord(D.Target(9),13);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 864;
    D.Invoke(D.Target(9),5);
    Exit;
  B864:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.ExternalWord(D.Target(9),14);
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(945); goto B945 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(879); goto B879 end else begin D.Step(877); goto B877 end;
  B877:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B879:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(899); goto B899 end else begin D.Step(885); goto B885 end;
  B885:
    v1 := D.ExternalWord(D.Target(9),13);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 892;
    D.Invoke(D.Target(9),5);
    Exit;
  B892:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.ExternalWord(D.Target(9),14);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(945); goto B945 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(9),14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 906;
    D.Invoke(D.Target(9),5);
    Exit;
  B906:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.ExternalWord(D.Target(9),13);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(945); goto B945 end;
  B913:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B916:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 > 0);
    D.Words[D.ExternalAddress(D.Target(9),2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+17)] := v5;
    begin D.Step(945); goto B945 end;
  B932:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B935:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B938:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B941:
    v1 := D.Argument();
    begin D.Step(942); goto B942 end;
  B942:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B945:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B947, B967, B972, B985, B988, B989, B1002, B1019, B1022, B1025, B1033, B1035, B1040, B1060, B1067, B1072, B1073, B1077;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      947: goto B947;
      967: goto B967;
      972: goto B972;
      985: goto B985;
      988: goto B988;
      989: goto B989;
      1002: goto B1002;
      1019: goto B1019;
      1022: goto B1022;
      1025: goto B1025;
      1033: goto B1033;
      1035: goto B1035;
      1040: goto B1040;
      1060: goto B1060;
      1067: goto B1067;
      1072: goto B1072;
      1073: goto B1073;
      1077: goto B1077;
    else D.Trap('invalid continuation') end;
  B947:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+50;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(4)];
    if v5=0 then begin D.Step(972); goto B972 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 130;
    D.ReturnFrame();
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (255);
    v5 := Ord((v4>=0) and (v4<=8));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1072); goto B1072 end else begin D.Step(985); goto B985 end;
  B985:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B988:
    D.ReturnFrame();
    Exit;
  B989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1019;
    D.Enter(3,D.Frame^);
    Exit;
  B1019:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1022:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := -(1);
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1033;
    D.Invoke(D.Target(4),16);
    Exit;
  B1033:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1067); goto B1067 end else begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 1060;
    D.Invoke(D.Target(9),6);
    Exit;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    Inc(D.Words[D.Check(v2)],v4);
    D.ReturnFrame();
    Exit;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B1072:
    v1 := D.Argument();
    begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(1077); goto B1077 end;
  B1077:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1078;
  var v1: LongInt;
  begin
    case PC of
      1078: goto B1078;
    else D.Trap('invalid continuation') end;
  B1078:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1080, B1085, B1090;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1080: goto B1080;
      1085: goto B1085;
      1090: goto B1090;
    else D.Trap('invalid continuation') end;
  B1080:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(1090); goto B1090 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1090;
    D.IndirectCall();
    Exit;
  B1090:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1091;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1091: goto B1091;
    else D.Trap('invalid continuation') end;
  B1091:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v4;
    D.Words[D.Global(8)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1100, B1104, B1111, B1117, B1118, B1125, B1131, B1132, B1137, B1143, B1144, B1149, B1155, B1156, B1162, B1163, B1170, B1176, B1177, B1184, B1190, B1191, B1196, B1202, B1203, B1208, B1214, B1215, B1221;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1100: goto B1100;
      1104: goto B1104;
      1111: goto B1111;
      1117: goto B1117;
      1118: goto B1118;
      1125: goto B1125;
      1131: goto B1131;
      1132: goto B1132;
      1137: goto B1137;
      1143: goto B1143;
      1144: goto B1144;
      1149: goto B1149;
      1155: goto B1155;
      1156: goto B1156;
      1162: goto B1162;
      1163: goto B1163;
      1170: goto B1170;
      1176: goto B1176;
      1177: goto B1177;
      1184: goto B1184;
      1190: goto B1190;
      1191: goto B1191;
      1196: goto B1196;
      1202: goto B1202;
      1203: goto B1203;
      1208: goto B1208;
      1214: goto B1214;
      1215: goto B1215;
      1221: goto B1221;
    else D.Trap('invalid continuation') end;
  B1100:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (14);
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1111); goto B1111 end;
  B1111:
    v1 := D.Pool()+390;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1117;
    D.Enter(10,D.Frame^);
    Exit;
  B1117:
    D.ReturnFrame();
    Exit;
  B1118:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (14);
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Pool()+390;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1131;
    D.Enter(10,D.Frame^);
    Exit;
  B1131:
    D.ReturnFrame();
    Exit;
  B1132:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1137); goto B1137 end;
  B1137:
    v1 := D.Pool()+356;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1143;
    D.Enter(10,D.Frame^);
    Exit;
  B1143:
    D.ReturnFrame();
    Exit;
  B1144:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (6);
    if v2=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1149); goto B1149 end;
  B1149:
    v1 := D.Pool()+322;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1155;
    D.Enter(10,D.Frame^);
    Exit;
  B1155:
    D.ReturnFrame();
    Exit;
  B1156:
    v1 := D.Pool()+288;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1162;
    D.Enter(10,D.Frame^);
    Exit;
  B1162:
    D.ReturnFrame();
    Exit;
  B1163:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (14);
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Pool()+254;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1176;
    D.Enter(10,D.Frame^);
    Exit;
  B1176:
    D.ReturnFrame();
    Exit;
  B1177:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (14);
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Pool()+254;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1190;
    D.Enter(10,D.Frame^);
    Exit;
  B1190:
    D.ReturnFrame();
    Exit;
  B1191:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Pool()+220;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1202;
    D.Enter(10,D.Frame^);
    Exit;
  B1202:
    D.ReturnFrame();
    Exit;
  B1203:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (6);
    if v2=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1208); goto B1208 end;
  B1208:
    v1 := D.Pool()+186;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1214;
    D.Enter(10,D.Frame^);
    Exit;
  B1214:
    D.ReturnFrame();
    Exit;
  B1215:
    v1 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1221;
    D.Enter(10,D.Frame^);
    Exit;
  B1221:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1222, B1244, B1247, B1249, B1250, B1260, B1263, B1267, B1272, B1280, B1285, B1292, B1294, B1299, B1306, B1308, B1309, B1317;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1222: goto B1222;
      1244: goto B1244;
      1247: goto B1247;
      1249: goto B1249;
      1250: goto B1250;
      1260: goto B1260;
      1263: goto B1263;
      1267: goto B1267;
      1272: goto B1272;
      1280: goto B1280;
      1285: goto B1285;
      1292: goto B1292;
      1294: goto B1294;
      1299: goto B1299;
      1306: goto B1306;
      1308: goto B1308;
      1309: goto B1309;
      1317: goto B1317;
    else D.Trap('invalid continuation') end;
  B1222:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+424;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Pool()+59;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>240) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 >= 32);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1247); goto B1247 end end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    D.ResultWord(v3);
    begin D.Step(1247); goto B1247 end;
  B1247:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1250); goto B1250 end else begin D.Step(1249); goto B1249 end;
  B1249:
    D.ReturnFrame();
    Exit;
  B1250:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1308); goto B1308 end else begin D.Step(1260); goto B1260 end;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1263:
    D.Words[D.Global(5)] := 1;
    begin D.Step(1309); goto B1309 end;
  B1267:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1=0);
    D.Words[D.Global(10)] := v2;
    begin D.Step(1309); goto B1309 end;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(1) - (v3));
    D.Words[D.Check(Int64(v1)+9)] := v4;
    begin D.Step(1309); goto B1309 end;
  B1280:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1285); goto B1285 end;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    D.ResultWord(14);
    PC := 1292;
    D.Invoke(D.Target(10),9);
    Exit;
  B1292:
    begin D.Step(1309); goto B1309 end;
  B1294:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    D.ResultWord(15);
    PC := 1306;
    D.Invoke(D.Target(10),9);
    Exit;
  B1306:
    begin D.Step(1309); goto B1309 end;
  B1308:
    v1 := D.Argument();
    begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Global(7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    PC := 1317;
    D.Enter(11,D.Frame^);
    Exit;
  B1317:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1318, B1321, B1325, B1327;
  var v1: LongInt;
  begin
    case PC of
      1318: goto B1318;
      1321: goto B1321;
      1325: goto B1325;
      1327: goto B1327;
    else D.Trap('invalid continuation') end;
  B1318:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(1327); goto B1327 end else begin D.Step(1321); goto B1321 end;
  B1321:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1325;
    D.Invoke(D.Target(4),12);
    Exit;
  B1325:
    D.Words[D.Global(5)] := 0;
    begin D.Step(1327); goto B1327 end;
  B1327:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1328, B1342, B1343;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1328: goto B1328;
      1342: goto B1342;
      1343: goto B1343;
    else D.Trap('invalid continuation') end;
  B1328:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Pool()+152;
    D.ResultWord(v3);
    D.ResultWord(132);
    PC := 1342;
    D.Enter(10,D.Frame^);
    Exit;
  B1342:
    PC := 1343;
    D.Enter(13,D.Frame^);
    Exit;
  B1343:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1344, B1353, B1354, B1355, B1363, B1364, B1377, B1383, B1387, B1389, B1390, B1403, B1404, B1405;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1344: goto B1344;
      1353: goto B1353;
      1354: goto B1354;
      1355: goto B1355;
      1363: goto B1363;
      1364: goto B1364;
      1377: goto B1377;
      1383: goto B1383;
      1387: goto B1387;
      1389: goto B1389;
      1390: goto B1390;
      1403: goto B1403;
      1404: goto B1404;
      1405: goto B1405;
    else D.Trap('invalid continuation') end;
  B1344:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and not (255);
    if v3=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1353); goto B1353 end;
  B1353:
    PC := 1354;
    D.Enter(14,D.Frame^);
    Exit;
  B1354:
    D.ReturnFrame();
    Exit;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 > 240);
    if v2=0 then begin D.Step(1364); goto B1364 end else begin D.Step(1363); goto B1363 end;
  B1363:
    D.ReturnFrame();
    Exit;
  B1364:
    v1 := D.Pool()+59;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>240) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1387); goto B1387 end end else begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1387); goto B1387 end end else begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1389); goto B1389 end;
  B1389:
    D.ReturnFrame();
    Exit;
  B1390:
    v1 := D.Global(7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 126);
    if v5=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1403); goto B1403 end;
  B1403:
    PC := 1404;
    D.Enter(13,D.Frame^);
    Exit;
  B1404:
    PC := 1405;
    D.Enter(11,D.Frame^);
    Exit;
  B1405:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1406, B1415, B1420, B1424, B1425, B1432, B1439, B1440, B1443, B1451, B1461, B1467, B1470, B1471, B1472, B1474, B1475, B1480, B1481, B1494, B1500, B1502, B1507, B1508, B1513, B1515, B1520, B1521, B1524, B1530, B1540, B1551, B1552, B1558, B1564, B1577, B1590, B1611, B1614, B1616, B1618, B1621, B1622, B1623, B1627, B1630, B1632, B1634, B1635, B1639, B1640, B1644, B1650, B1656, B1665, B1666, B1672, B1678, B1687, B1688, B1692;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1406: goto B1406;
      1415: goto B1415;
      1420: goto B1420;
      1424: goto B1424;
      1425: goto B1425;
      1432: goto B1432;
      1439: goto B1439;
      1440: goto B1440;
      1443: goto B1443;
      1451: goto B1451;
      1461: goto B1461;
      1467: goto B1467;
      1470: goto B1470;
      1471: goto B1471;
      1472: goto B1472;
      1474: goto B1474;
      1475: goto B1475;
      1480: goto B1480;
      1481: goto B1481;
      1494: goto B1494;
      1500: goto B1500;
      1502: goto B1502;
      1507: goto B1507;
      1508: goto B1508;
      1513: goto B1513;
      1515: goto B1515;
      1520: goto B1520;
      1521: goto B1521;
      1524: goto B1524;
      1530: goto B1530;
      1540: goto B1540;
      1551: goto B1551;
      1552: goto B1552;
      1558: goto B1558;
      1564: goto B1564;
      1577: goto B1577;
      1590: goto B1590;
      1611: goto B1611;
      1614: goto B1614;
      1616: goto B1616;
      1618: goto B1618;
      1621: goto B1621;
      1622: goto B1622;
      1623: goto B1623;
      1627: goto B1627;
      1630: goto B1630;
      1632: goto B1632;
      1634: goto B1634;
      1635: goto B1635;
      1639: goto B1639;
      1640: goto B1640;
      1644: goto B1644;
      1650: goto B1650;
      1656: goto B1656;
      1665: goto B1665;
      1666: goto B1666;
      1672: goto B1672;
      1678: goto B1678;
      1687: goto B1687;
      1688: goto B1688;
      1692: goto B1692;
    else D.Trap('invalid continuation') end;
  B1406:
    D.Reserve(4);
    v1 := D.Pool()+430;
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 1415;
    D.Invoke(D.Target(10),8);
    Exit;
  B1415:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1424;
    D.Invoke(D.Target(10),9);
    Exit;
  B1424:
    D.ReturnFrame();
    Exit;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (255);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1439); goto B1439 end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (255);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1443); goto B1443 end;
  B1439:
    PC := 1440;
    D.Enter(14,D.Frame^);
    Exit;
  B1440:
    D.Words[D.Check(D.Frame^+5)] := 240;
    begin D.Step(1443); goto B1443 end;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 <= 240);
    if v2=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Pool()+59;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>240) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 240);
    if v2=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1467); goto B1467 end;
  B1467:
    PC := 1470;
    D.Invoke(D.Target(10),8);
    Exit;
  B1470:
    PC := 1471;
    D.Enter(15,D.Frame^);
    Exit;
  B1471:
    D.ReturnFrame();
    Exit;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1474;
    D.Enter(12,D.Frame^);
    Exit;
  B1474:
    D.ReturnFrame();
    Exit;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1480); goto B1480 end;
  B1480:
    D.ReturnFrame();
    Exit;
  B1481:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 136);
    if v4=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1494); goto B1494 end;
  B1494:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(1508); goto B1508 end else begin D.Step(1500); goto B1500 end;
  B1500:
    D.ResultWord(1);
    PC := 1502;
    D.Enter(9,D.Frame^);
    Exit;
  B1502:
    D.ResultWord(21);
    PC := 1507;
    D.Invoke(D.Target(10),9);
    Exit;
  B1507:
    D.ReturnFrame();
    Exit;
  B1508:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1513); goto B1513 end;
  B1513:
    D.ResultWord(2);
    PC := 1515;
    D.Enter(9,D.Frame^);
    Exit;
  B1515:
    D.ResultWord(24);
    PC := 1520;
    D.Invoke(D.Target(10),9);
    Exit;
  B1520:
    D.ReturnFrame();
    Exit;
  B1521:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(1552); goto B1552 end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 125);
    if v2=0 then begin D.Step(1552); goto B1552 end else begin D.Step(1530); goto B1530 end;
  B1530:
    v1 := D.Pool()+120;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>125) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1552); goto B1552 end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Pool()+120;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>125) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 1551;
    D.Invoke(D.Target(10),9);
    Exit;
  B1551:
    D.ReturnFrame();
    Exit;
  B1552:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1558); goto B1558 end;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 132);
    if v2=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1564); goto B1564 end;
  B1564:
    v1 := D.Pool()+152;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>132) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(64 <= v3);
    if v4=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1577); goto B1577 end;
  B1577:
    v1 := D.Pool()+152;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>132) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 127);
    if v4=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Pool()+152;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>132) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := v3 and (31);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := LongInt(Int64(v4) - (3));
    v6 := Ord((v5>=0) and (v5<=18));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1634); goto B1634 end else begin D.Step(1611); goto B1611 end;
  B1611:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1614:
    D.ResultWord(0);
    PC := 1616;
    D.Enter(9,D.Frame^);
    Exit;
  B1616:
    begin D.Step(1635); goto B1635 end;
  B1618:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(1635); goto B1635 end else begin D.Step(1621); goto B1621 end;
  B1621:
    PC := 1622;
    D.Enter(13,D.Frame^);
    Exit;
  B1622:
    D.ReturnFrame();
    Exit;
  B1623:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1635); goto B1635 end else begin D.Step(1627); goto B1627 end;
  B1627:
    D.Words[D.Global(5)] := 1;
    D.ReturnFrame();
    Exit;
  B1630:
    D.ResultWord(1);
    PC := 1632;
    D.Enter(9,D.Frame^);
    Exit;
  B1632:
    begin D.Step(1635); goto B1635 end;
  B1634:
    v1 := D.Argument();
    begin D.Step(1635); goto B1635 end;
  B1635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1639;
    D.Invoke(D.Target(10),9);
    Exit;
  B1639:
    D.ReturnFrame();
    Exit;
  B1640:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(97 <= v1);
    if v2=0 then begin D.Step(1666); goto B1666 end else begin D.Step(1650); goto B1650 end;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 122);
    if v2=0 then begin D.Step(1666); goto B1666 end else begin D.Step(1656); goto B1656 end;
  B1656:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],32);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1665;
    D.Invoke(D.Target(10),9);
    Exit;
  B1665:
    D.ReturnFrame();
    Exit;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(192 <= v1);
    if v2=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],32);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1687;
    D.Invoke(D.Target(10),9);
    Exit;
  B1687:
    D.ReturnFrame();
    Exit;
  B1688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1692;
    D.Invoke(D.Target(10),9);
    Exit;
  B1692:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1693, B1701, B1709;
  var v1: LongInt;
  begin
    case PC of
      1693: goto B1693;
      1701: goto B1701;
      1709: goto B1709;
    else D.Trap('invalid continuation') end;
  B1693:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 1701;
    D.Invoke(D.Target(4),11);
    Exit;
  B1701:
    D.Words[D.Global(7)] := 0;
    v1 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1709;
    D.Enter(10,D.Frame^);
    Exit;
  B1709:
    D.Words[D.Global(10)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1712;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1712: goto B1712;
    else D.Trap('invalid continuation') end;
  B1712:
    D.Reserve(1);
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 10;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+7)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+8)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+9)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+10)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1738, B1750;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1738: goto B1738;
      1750: goto B1750;
    else D.Trap('invalid continuation') end;
  B1738:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1750;
    D.Enter(19,D.Frame^);
    Exit;
  B1750:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1753, B1763, B1774, B1781, B1783;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1753: goto B1753;
      1763: goto B1763;
      1774: goto B1774;
      1781: goto B1781;
      1783: goto B1783;
    else D.Trap('invalid continuation') end;
  B1753:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1783); goto B1783 end else begin D.Step(1763); goto B1763 end;
  B1763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1774;
    D.Enter(20,v5);
    Exit;
  B1774:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(1783); goto B1783 end else begin D.Step(1781); goto B1781 end;
  B1781:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1783:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1785, B1797, B1808, B1810, B1817, B1819, B1822, B1829, B1831, B1834, B1841, B1843, B1846, B1853, B1855, B1858, B1865, B1867, B1870;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1785: goto B1785;
      1797: goto B1797;
      1808: goto B1808;
      1810: goto B1810;
      1817: goto B1817;
      1819: goto B1819;
      1822: goto B1822;
      1829: goto B1829;
      1831: goto B1831;
      1834: goto B1834;
      1841: goto B1841;
      1843: goto B1843;
      1846: goto B1846;
      1853: goto B1853;
      1855: goto B1855;
      1858: goto B1858;
      1865: goto B1865;
      1867: goto B1867;
      1870: goto B1870;
    else D.Trap('invalid continuation') end;
  B1785:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(1810); goto B1810 end else begin D.Step(1797); goto B1797 end;
  B1797:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1808;
    D.Enter(20,v4);
    Exit;
  B1808:
    D.Release(1);
    begin D.Step(1810); goto B1810 end;
  B1810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1817;
    D.Enter(22,D.Frame^);
    Exit;
  B1817:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1822); goto B1822 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1829;
    D.Enter(22,D.Frame^);
    Exit;
  B1829:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1834); goto B1834 end else begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1841;
    D.Enter(22,D.Frame^);
    Exit;
  B1841:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1846); goto B1846 end else begin D.Step(1843); goto B1843 end;
  B1843:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1846:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1853;
    D.Enter(22,D.Frame^);
    Exit;
  B1853:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1858); goto B1858 end else begin D.Step(1855); goto B1855 end;
  B1855:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1865;
    D.Enter(22,D.Frame^);
    Exit;
  B1865:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1867); goto B1867 end;
  B1867:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1870:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1872, B1896, B1902, B1909, B1915, B1923, B1926, B1928, B1930, B1935, B1938, B1945, B1950, B1953, B1958, B1959, B1964, B1969, B1974, B1977, B1982, B1987, B1992, B1997, B2002, B2007, B2012, B2017, B2022, B2027, B2032, B2037, B2042, B2043, B2046;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1872: goto B1872;
      1896: goto B1896;
      1902: goto B1902;
      1909: goto B1909;
      1915: goto B1915;
      1923: goto B1923;
      1926: goto B1926;
      1928: goto B1928;
      1930: goto B1930;
      1935: goto B1935;
      1938: goto B1938;
      1945: goto B1945;
      1950: goto B1950;
      1953: goto B1953;
      1958: goto B1958;
      1959: goto B1959;
      1964: goto B1964;
      1969: goto B1969;
      1974: goto B1974;
      1977: goto B1977;
      1982: goto B1982;
      1987: goto B1987;
      1992: goto B1992;
      1997: goto B1997;
      2002: goto B2002;
      2007: goto B2007;
      2012: goto B2012;
      2017: goto B2017;
      2022: goto B2022;
      2027: goto B2027;
      2032: goto B2032;
      2037: goto B2037;
      2042: goto B2042;
      2043: goto B2043;
      2046: goto B2046;
    else D.Trap('invalid continuation') end;
  B1872:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+449;
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(1902); goto B1902 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1902); goto B1902 end;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1915); goto B1915 end else begin D.Step(1909); goto B1909 end;
  B1909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2042); goto B2042 end else begin D.Step(1923); goto B1923 end;
  B1923:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1926:
    PC := 1928;
    D.Enter(18,D.Frame^);
    Exit;
  B1928:
    begin D.Step(2046); goto B2046 end;
  B1930:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1938); goto B1938 end else begin D.Step(1935); goto B1935 end;
  B1935:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(2046); goto B2046 end;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1950); goto B1950 end;
  B1950:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1953:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    PC := 1958;
    D.Enter(21,D.Frame^);
    Exit;
  B1958:
    D.ReturnFrame();
    Exit;
  B1959:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1969); goto B1969 end else begin D.Step(1964); goto B1964 end;
  B1964:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+11)] := 0;
    begin D.Step(2046); goto B2046 end;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    begin D.Step(2046); goto B2046 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1982); goto B1982 end else begin D.Step(1977); goto B1977 end;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    begin D.Step(2046); goto B2046 end;
  B1982:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(2046); goto B2046 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2046); goto B2046 end else begin D.Step(1992); goto B1992 end;
  B1992:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2046); goto B2046 end;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2007); goto B2007 end else begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(2046); goto B2046 end;
  B2007:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(2046); goto B2046 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2022); goto B2022 end else begin D.Step(2017); goto B2017 end;
  B2017:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(2046); goto B2046 end;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(2046); goto B2046 end;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2032); goto B2032 end;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(2046); goto B2046 end;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    begin D.Step(2046); goto B2046 end;
  B2042:
    v1 := D.Argument();
    begin D.Step(2043); goto B2043 end;
  B2043:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B2046:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2048, B2073, B2076, B2094, B2097, B2110, B2111, B2115;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2048: goto B2048;
      2073: goto B2073;
      2076: goto B2076;
      2094: goto B2094;
      2097: goto B2097;
      2110: goto B2110;
      2111: goto B2111;
      2115: goto B2115;
    else D.Trap('invalid continuation') end;
  B2048:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+461;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := Ord((v7>=0) and (v7<=8));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(2110); goto B2110 end else begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2094;
    D.Enter(19,D.Frame^);
    Exit;
  B2094:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B2097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B2110:
    v1 := D.Argument();
    begin D.Step(2111); goto B2111 end;
  B2111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2115;
    D.Invoke(D.Target(10),1);
    Exit;
  B2115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2116, B2120, B2125, B2141, B2146, B2149, B2151, B2156, B2198, B2209, B2216;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2116: goto B2116;
      2120: goto B2120;
      2125: goto B2125;
      2141: goto B2141;
      2146: goto B2146;
      2149: goto B2149;
      2151: goto B2151;
      2156: goto B2156;
      2198: goto B2198;
      2209: goto B2209;
      2216: goto B2216;
    else D.Trap('invalid continuation') end;
  B2116:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    if v2=0 then begin D.Step(2125); goto B2125 end else begin D.Step(2120); goto B2120 end;
  B2120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 130;
    D.ReturnFrame();
    Exit;
  B2125:
    D.Words[D.Global(4)] := 1;
    v1 := D.ExternalWord(D.Target(9),11);
    D.Words[D.Global(17)] := v1;
    v2 := D.ExternalWord(D.Target(9),12);
    D.Words[D.Global(19)] := v2;
    v3 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Global(14)] := v3;
    begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.ExternalWord(D.Target(9),10);
    if v1=0 then begin D.Step(2151); goto B2151 end else begin D.Step(2146); goto B2146 end;
  B2146:
    PC := 2149;
    D.Invoke(D.Target(9),2);
    Exit;
  B2149:
    begin D.Step(2141); goto B2141 end;
  B2151:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2156;
    D.Invoke(D.Target(9),4);
    Exit;
  B2156:
    v1 := D.Words[D.Global(11)];
    v2 := D.ExternalWord(D.Target(9),9);
    D.ForwardWords(v1,v2,16);
    v3 := D.ExternalWord(D.Target(9),6);
    D.Words[D.Global(16)] := v3;
    v4 := D.ExternalWord(D.Target(9),7);
    D.Words[D.Global(18)] := v4;
    v5 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Global(15)] := v5;
    D.Words[D.ExternalAddress(D.Target(9),6)] := 0;
    D.Words[D.ExternalAddress(D.Target(9),7)] := 663;
    D.Words[D.ExternalAddress(D.Target(9),5)] := 1;
    v6 := D.Words[D.Global(12)];
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 2198;
    D.Invoke(D.Target(9),3);
    Exit;
  B2198:
    D.ResultWord(2064384);
    D.ResultWord(32768);
    PC := 2209;
    D.Invoke(D.Target(2),3);
    Exit;
  B2209:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 2216;
    D.Invoke(D.Target(9),3);
    Exit;
  B2216:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2217, B2225, B2236, B2243, B2264, B2271, B2278, B2281, B2283;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2217: goto B2217;
      2225: goto B2225;
      2236: goto B2236;
      2243: goto B2243;
      2264: goto B2264;
      2271: goto B2271;
      2278: goto B2278;
      2281: goto B2281;
      2283: goto B2283;
    else D.Trap('invalid continuation') end;
  B2217:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 2225;
    D.Invoke(D.Target(9),3);
    Exit;
  B2225:
    D.ResultWord(2064384);
    D.ResultWord(32768);
    PC := 2236;
    D.Invoke(D.Target(2),3);
    Exit;
  B2236:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 2243;
    D.Invoke(D.Target(9),3);
    Exit;
  B2243:
    v1 := D.Words[D.Global(16)];
    D.Words[D.ExternalAddress(D.Target(9),6)] := v1;
    v2 := D.Words[D.Global(18)];
    D.Words[D.ExternalAddress(D.Target(9),7)] := v2;
    v3 := D.Words[D.Global(15)];
    D.Words[D.ExternalAddress(D.Target(9),8)] := v3;
    v4 := D.Words[D.Global(11)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 2264;
    D.Invoke(D.Target(9),3);
    Exit;
  B2264:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2271;
    D.Invoke(D.Target(9),4);
    Exit;
  B2271:
    v1 := D.ExternalWord(D.Target(9),10);
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2278); goto B2278 end;
  B2278:
    PC := 2281;
    D.Invoke(D.Target(9),2);
    Exit;
  B2281:
    begin D.Step(2271); goto B2271 end;
  B2283:
    D.Words[D.ExternalAddress(D.Target(9),5)] := 0;
    D.Words[D.Global(4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2290, B2362, B2440, B2479, B2491, B2517;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      2290: goto B2290;
      2362: goto B2362;
      2440: goto B2440;
      2479: goto B2479;
      2491: goto B2491;
      2517: goto B2517;
    else D.Trap('invalid continuation') end;
  B2290:
    D.Reserve(5);
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 73;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+7)] := 16;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+9)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+8)] := 1;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+10)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+11)] := 4;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+4)] := 4;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := 480;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+3)] := 360;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+1)] := 1145913892;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v13)+14)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v15)+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v17)+13)] := 15;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+13)];
    D.Words[D.Check(D.Frame^+7)] := v19;
    v20 := Ord(v19 >= 0);
    if v20=0 then begin D.Step(2440); goto B2440 end else begin D.Step(2362); goto B2362 end;
  B2362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.ExternalWord(D.Target(9),9);
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.ExternalWord(D.Target(9),1);
    v12 := LongInt(Int64(v11) + (2));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := v13 and (15);
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v12)+(v14))];
    v16 := SarLongInt(v15,2 and 31);
    D.Words[D.Check(Int64(v10)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := SarLongInt(v17,4 and 31);
    D.Words[D.Check(D.Frame^+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.ExternalWord(D.Target(9),1);
    v21 := LongInt(Int64(v20) + (2));
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := v22 and (15);
    if (v23<0) or (v23>15) then D.Trap('range');
    v24 := D.Words[D.Check(Int64(v21)+(v23))];
    v25 := SarLongInt(v24,2 and 31);
    D.Words[D.Check(Int64(v19)+1)] := v25;
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := SarLongInt(v26,4 and 31);
    D.Words[D.Check(D.Frame^+5)] := v27;
    v28 := D.Words[D.Check(D.Frame^+8)];
    v29 := D.ExternalWord(D.Target(9),1);
    v30 := LongInt(Int64(v29) + (2));
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := v31 and (15);
    if (v32<0) or (v32>15) then D.Trap('range');
    v33 := D.Words[D.Check(Int64(v30)+(v32))];
    v34 := SarLongInt(v33,2 and 31);
    D.Words[D.Check(Int64(v28)+2)] := v34;
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := LongInt(Int64(v35) + (1));
    D.Words[D.Check(D.Frame^+4)] := v36;
    v37 := D.Words[D.Check(D.Frame^+7)];
    v38 := Ord(v36 > v37);
    if v38=0 then begin D.Step(2362); goto B2362 end else begin D.Step(2440); goto B2440 end;
  B2440:
    v1 := D.Words[D.Global(20)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 512;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 512;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := 16;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+3)] := 2064384;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+5)] := 15;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (6));
    D.ResultWord(v9);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    PC := 2479;
    D.Invoke(D.Target(2),6);
    Exit;
  B2479:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2517); goto B2517 end else begin D.Step(2491); goto B2491 end;
  B2491:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := LongInt(Int64(v6) * (v11));
    v13 := LongInt(Int64(v5) + (v12));
    D.Words[D.Check(Int64(v2)+(v3))] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(2491); goto B2491 end else begin D.Step(2517); goto B2517 end;
  B2517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2518, B2534, B2544, B2548, B2550, B2555, B2573, B2646, B2671, B2680, B2683, B2693;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2518: goto B2518;
      2534: goto B2534;
      2544: goto B2544;
      2548: goto B2548;
      2550: goto B2550;
      2555: goto B2555;
      2573: goto B2573;
      2646: goto B2646;
      2671: goto B2671;
      2680: goto B2680;
      2683: goto B2683;
      2693: goto B2693;
    else D.Trap('invalid continuation') end;
  B2518:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2548); goto B2548 end end else begin D.Step(2534); goto B2534 end;
  B2534:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 > 16);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2548); goto B2548 end end else begin D.Step(2544); goto B2544 end;
  B2544:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(2548); goto B2548 end;
  B2548:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2555); goto B2555 end else begin D.Step(2550); goto B2550 end;
  B2550:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2555:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := Ord(v2 <= v8);
    if v9=0 then begin D.Step(2680); goto B2680 end else begin D.Step(2573); goto B2573 end;
  B2573:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (3);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := v8 and (3);
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := v12 and (3);
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.ExternalWord(D.Target(9),1);
    v16 := LongInt(Int64(v15) + (2));
    v17 := D.Words[D.Check(D.Frame^+8)];
    if (v17<0) or (v17>15) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v16)+(v17))];
    v19 := D.ExternalWord(D.Target(9),1);
    v20 := LongInt(Int64(v19) + (2));
    v21 := D.Words[D.Check(D.Frame^+9)];
    if (v21<0) or (v21>15) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v20)+(v21))];
    v23 := LongInt(RolDWord(Cardinal(v22),4 and 31));
    v24 := LongInt(Int64(v18) + (v23));
    v25 := D.ExternalWord(D.Target(9),1);
    v26 := LongInt(Int64(v25) + (2));
    v27 := D.Words[D.Check(D.Frame^+10)];
    if (v27<0) or (v27>15) then D.Trap('range');
    v28 := D.Words[D.Check(Int64(v26)+(v27))];
    v29 := LongInt(RolDWord(Cardinal(v28),8 and 31));
    v30 := LongInt(Int64(v24) + (v29));
    D.Words[D.Check(D.Frame^+6)] := v30;
    v31 := D.ExternalWord(D.Target(9),9);
    v32 := D.Words[D.Check(D.Frame^+5)];
    if (v32<0) or (v32>15) then D.Trap('range');
    v33 := D.Words[D.Check(Int64(v31)+(v32))];
    v34 := D.Words[D.Check(D.Frame^+6)];
    v35 := Ord(v33 <> v34);
    if v35=0 then begin D.Step(2671); goto B2671 end else begin D.Step(2646); goto B2646 end;
  B2646:
    v1 := D.ExternalWord(D.Target(9),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v4 := D.Words[D.Global(22)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    D.ForwardWords(v6,v9,3);
    begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2573); goto B2573 end else begin D.Step(2680); goto B2680 end;
  B2680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2693); goto B2693 end else begin D.Step(2683); goto B2683 end;
  B2683:
    v1 := D.ExternalWord(D.Target(9),9);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2693;
    D.Invoke(D.Target(9),3);
    Exit;
  B2693:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2694, B2710, B2720, B2724, B2726, B2731, B2747, B2824;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2694: goto B2694;
      2710: goto B2710;
      2720: goto B2720;
      2724: goto B2724;
      2726: goto B2726;
      2731: goto B2731;
      2747: goto B2747;
      2824: goto B2824;
    else D.Trap('invalid continuation') end;
  B2694:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2724); goto B2724 end end else begin D.Step(2710); goto B2710 end;
  B2710:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 > 16);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2724); goto B2724 end end else begin D.Step(2720); goto B2720 end;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(2724); goto B2724 end;
  B2724:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2731); goto B2731 end else begin D.Step(2726); goto B2726 end;
  B2726:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2731:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := Ord(v2 <= v8);
    if v9=0 then begin D.Step(2824); goto B2824 end else begin D.Step(2747); goto B2747 end;
  B2747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.ExternalWord(D.Target(9),9);
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.ExternalWord(D.Target(9),1);
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := v10 and (15);
    if (v11<0) or (v11>15) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    v13 := SarLongInt(v12,2 and 31);
    D.Words[D.Check(Int64(v7)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := SarLongInt(v14,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.ExternalWord(D.Target(9),1);
    v18 := LongInt(Int64(v17) + (2));
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := v19 and (15);
    if (v20<0) or (v20>15) then D.Trap('range');
    v21 := D.Words[D.Check(Int64(v18)+(v20))];
    v22 := SarLongInt(v21,2 and 31);
    D.Words[D.Check(Int64(v16)+1)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := SarLongInt(v23,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v24;
    v25 := D.Words[D.Check(D.Frame^+10)];
    v26 := D.ExternalWord(D.Target(9),1);
    v27 := LongInt(Int64(v26) + (2));
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := v28 and (15);
    if (v29<0) or (v29>15) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v27)+(v29))];
    v31 := SarLongInt(v30,2 and 31);
    D.Words[D.Check(Int64(v25)+2)] := v31;
    v32 := D.Words[D.Check(D.Frame^+6)];
    v33 := LongInt(Int64(v32) + (1));
    D.Words[D.Check(D.Frame^+6)] := v33;
    v34 := D.Words[D.Check(D.Frame^+9)];
    v35 := Ord(v33 > v34);
    if v35=0 then begin D.Step(2747); goto B2747 end else begin D.Step(2824); goto B2824 end;
  B2824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2825, B2832, B2838, B2840, B2845, B2874;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2825: goto B2825;
      2832: goto B2832;
      2838: goto B2838;
      2840: goto B2840;
      2845: goto B2845;
      2874: goto B2874;
    else D.Trap('invalid continuation') end;
  B2825:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2838); goto B2838 end end else begin D.Step(2832); goto B2832 end;
  B2832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 511);
    D.ResultWord(v3);
    begin D.Step(2838); goto B2838 end;
  B2838:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2845); goto B2845 end else begin D.Step(2840); goto B2840 end;
  B2840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2845:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := SarLongInt(v4,4 and 31);
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    D.Words[D.Check(Int64(v1)+5)] := v6;
    v7 := D.Words[D.Global(21)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := v8 and (511);
    D.Words[D.ExternalAddress(D.Target(9),6)] := v9;
    v10 := D.ExternalWord(D.Target(9),9);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2874;
    D.Invoke(D.Target(9),3);
    Exit;
  B2874:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2875, B2882, B2888, B2890, B2895, B2922;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2875: goto B2875;
      2882: goto B2882;
      2888: goto B2888;
      2890: goto B2890;
      2895: goto B2895;
      2922: goto B2922;
    else D.Trap('invalid continuation') end;
  B2875:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2888); goto B2888 end end else begin D.Step(2882); goto B2882 end;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 511);
    D.ResultWord(v3);
    begin D.Step(2888); goto B2888 end;
  B2888:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2895); goto B2895 end else begin D.Step(2890); goto B2890 end;
  B2890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2895:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(663) - (v3));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Global(21)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := v6 and (511);
    D.Words[D.ExternalAddress(D.Target(9),7)] := v7;
    v8 := D.ExternalWord(D.Target(9),9);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2922;
    D.Invoke(D.Target(9),3);
    Exit;
  B2922:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2923, B2949, B2952, B2955, B2956, B2959, B2960, B2971, B2974, B2980, B2981, B2984, B2985, B2988, B2989, B2992, B2993, B2996, B2997, B3003, B3004, B3008;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2923: goto B2923;
      2949: goto B2949;
      2952: goto B2952;
      2955: goto B2955;
      2956: goto B2956;
      2959: goto B2959;
      2960: goto B2960;
      2971: goto B2971;
      2974: goto B2974;
      2980: goto B2980;
      2981: goto B2981;
      2984: goto B2984;
      2985: goto B2985;
      2988: goto B2988;
      2989: goto B2989;
      2992: goto B2992;
      2993: goto B2993;
      2996: goto B2996;
      2997: goto B2997;
      3003: goto B3003;
      3004: goto B3004;
      3008: goto B3008;
    else D.Trap('invalid continuation') end;
  B2923:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+486;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+496;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := Ord((v7>=0) and (v7<=9));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(3003); goto B3003 end else begin D.Step(2949); goto B2949 end;
  B2949:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2955;
    D.Enter(24,D.Frame^);
    Exit;
  B2955:
    D.ReturnFrame();
    Exit;
  B2956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2959;
    D.Enter(25,D.Frame^);
    Exit;
  B2959:
    D.ReturnFrame();
    Exit;
  B2960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,8 and 31);
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(2997); goto B2997 end else begin D.Step(2971); goto B2971 end;
  B2971:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 2980;
    D.Enter(26,D.Frame^);
    Exit;
  B2980:
    D.ReturnFrame();
    Exit;
  B2981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2984;
    D.Enter(28,D.Frame^);
    Exit;
  B2984:
    D.ReturnFrame();
    Exit;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2988;
    D.Enter(27,D.Frame^);
    Exit;
  B2988:
    D.ReturnFrame();
    Exit;
  B2989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2992;
    D.Enter(29,D.Frame^);
    Exit;
  B2992:
    D.ReturnFrame();
    Exit;
  B2993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2996;
    D.Enter(30,D.Frame^);
    Exit;
  B2996:
    D.ReturnFrame();
    Exit;
  B2997:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B3003:
    v1 := D.Argument();
    begin D.Step(3004); goto B3004 end;
  B3004:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(3008); goto B3008 end;
  B3008:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3009, B3013, B3019, B3023, B3027, B3034, B3035, B3045, B3049, B3070, B3092, B3098, B3102, B3124, B3130, B3134, B3156, B3162, B3166, B3189, B3195, B3199, B3214;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3009: goto B3009;
      3013: goto B3013;
      3019: goto B3019;
      3023: goto B3023;
      3027: goto B3027;
      3034: goto B3034;
      3035: goto B3035;
      3045: goto B3045;
      3049: goto B3049;
      3070: goto B3070;
      3092: goto B3092;
      3098: goto B3098;
      3102: goto B3102;
      3124: goto B3124;
      3130: goto B3130;
      3134: goto B3134;
      3156: goto B3156;
      3162: goto B3162;
      3166: goto B3166;
      3189: goto B3189;
      3195: goto B3195;
      3199: goto B3199;
      3214: goto B3214;
    else D.Trap('invalid continuation') end;
  B3009:
    D.Reserve(3);
    PC := 3013;
    D.Enter(17,D.Frame^);
    Exit;
  B3013:
    D.ResultWord(3);
    D.ResultWord(93);
    PC := 3019;
    D.Invoke(D.Target(10),2);
    Exit;
  B3019:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(3027); goto B3027 end else begin D.Step(3023); goto B3023 end;
  B3023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3027:
    v1 := D.Words[D.Global(3)];
    v2 := D.Token(0,8);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 3034;
    D.Enter(18,D.Frame^);
    Exit;
  B3034:
    PC := 3035;
    D.Enter(1,D.Frame^);
    Exit;
  B3035:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(4095);
    PC := 3045;
    D.Invoke(D.Target(2),6);
    Exit;
  B3045:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(3049); goto B3049 end;
  B3049:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Pool()+470;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(3049); goto B3049 end else begin D.Step(3070); goto B3070 end;
  B3070:
    v1 := D.Reserve(2);
    v2 := D.Pool()+501;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Pool()+503;
    v4 := D.Token(0,7);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v4);
    PC := 3092;
    D.Invoke(D.Target(6),33);
    Exit;
  B3092:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(3102); goto B3102 end else begin D.Step(3098); goto B3098 end;
  B3098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3102:
    v1 := D.Reserve(2);
    v2 := D.Pool()+504;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v3 := D.Pool()+506;
    v4 := D.Token(0,7);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v4);
    PC := 3124;
    D.Invoke(D.Target(6),33);
    Exit;
  B3124:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3130); goto B3130 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3134:
    v1 := D.Reserve(2);
    v2 := D.Pool()+508;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Pool()+510;
    v4 := D.Token(0,23);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v4);
    PC := 3156;
    D.Invoke(D.Target(6),33);
    Exit;
  B3156:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(3166); goto B3166 end else begin D.Step(3162); goto B3162 end;
  B3162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3166:
    v1 := D.Reserve(2);
    v2 := D.Pool()+511;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Pool()+513;
    v4 := D.Token(0,31);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v4);
    PC := 3189;
    D.Invoke(D.Target(6),33);
    Exit;
  B3189:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(3199); goto B3199 end else begin D.Step(3195); goto B3195 end;
  B3195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3199:
    v1 := D.ExternalWord(D.Target(8),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Pool()+515;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(22);
    D.ResultWord(1);
    PC := 3214;
    D.Invoke(D.Target(8),4);
    Exit;
  B3214:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3215, B3219, B3222, B3228;
  var v1: LongInt;
  begin
    case PC of
      3215: goto B3215;
      3219: goto B3219;
      3222: goto B3222;
      3228: goto B3228;
    else D.Trap('invalid continuation') end;
  B3215:
    D.Words[D.Global(8)] := 2147483520;
    PC := 3219;
    D.Enter(32,D.Frame^);
    Exit;
  B3219:
    PC := 3222;
    D.Invoke(D.Target(8),8);
    Exit;
  B3222:
    v1 := D.Token(0,16);
    D.ResultWord(v1);
    PC := 3228;
    D.Invoke(D.Target(10),6);
    Exit;
  B3228:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    132..134: Routine2;
    164..255: Routine1;
    291..302: Routine4;
    305..335: Routine6;
    337..487: Routine5;
    489..945: Routine3;
    947..1077: Routine7;
    1078..1078: Routine8;
    1080..1090: Routine9;
    1091..1091: Routine10;
    1100..1221: Routine11;
    1222..1317: Routine12;
    1318..1327: Routine13;
    1328..1343: Routine14;
    1344..1405: Routine15;
    1406..1692: Routine16;
    1693..1709: Routine17;
    1712..1712: Routine18;
    1738..1750: Routine20;
    1753..1783: Routine22;
    1785..1870: Routine21;
    1872..2046: Routine19;
    2048..2115: Routine23;
    2116..2216: Routine24;
    2217..2283: Routine25;
    2290..2517: Routine26;
    2518..2693: Routine27;
    2694..2824: Routine28;
    2825..2874: Routine29;
    2875..2922: Routine30;
    2923..3008: Routine31;
    3009..3214: Routine32;
    3215..3228: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

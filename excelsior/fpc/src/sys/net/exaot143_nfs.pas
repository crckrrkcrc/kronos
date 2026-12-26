unit ExAot143_nfs;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/nfs.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init143(var Image: TCodeModule);
procedure Run143(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init143(var Image: TCodeModule);
  const DataBytes: array[0..3127] of Byte = (
    110,102,115,0,16,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    20,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,35,2,0,0,
    35,2,0,0,24,2,0,0,35,2,0,0,29,2,0,0,249,6,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,253,6,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,
    12,7,0,0,12,7,0,0,12,7,0,0,12,7,0,0,6,7,0,0,12,7,0,0,1,7,0,0,71,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,75,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,85,11,0,0,
    85,11,0,0,79,11,0,0,99,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,103,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,
    123,13,0,0,123,13,0,0,123,13,0,0,123,13,0,0,107,13,0,0,123,13,0,0,123,13,0,0,112,13,0,0,
    123,13,0,0,117,13,0,0,181,25,0,0,187,25,0,0,8,26,0,0,193,25,0,0,8,26,0,0,199,25,0,0,
    8,26,0,0,205,25,0,0,211,25,0,0,218,25,0,0,225,25,0,0,231,25,0,0,8,26,0,0,237,25,0,0,
    244,25,0,0,251,25,0,0,1,26,0,0,132,28,0,0,215,28,0,0,210,4,0,0,152,6,0,0,41,8,0,0,
    117,8,0,0,237,8,0,0,63,10,0,0,215,10,0,0,101,12,0,0,241,12,0,0,186,14,0,0,224,15,0,0,
    195,16,0,0,101,18,0,0,90,19,0,0,98,19,0,0,110,19,0,0,233,20,0,0,110,24,0,0,34,26,0,0,
    35,26,0,0,79,28,0,0,87,28,0,0,96,28,0,0,101,28,0,0,168,1,0,0,178,1,0,0,182,1,0,0,
    197,1,0,0,241,1,0,0,255,1,0,0,39,2,0,0,134,2,0,0,173,2,0,0,198,2,0,0,226,2,0,0,
    254,2,0,0,37,3,0,0,76,3,0,0,109,3,0,0,148,3,0,0,239,3,0,0,81,4,0,0,129,4,0,0,
    202,4,0,0,214,4,0,0,136,5,0,0,167,5,0,0,15,6,0,0,55,6,0,0,96,6,0,0,231,6,0,0,
    16,7,0,0,188,7,0,0,255,7,0,0,121,8,0,0,157,8,0,0,58,9,0,0,120,9,0,0,233,9,0,0,
    71,10,0,0,123,10,0,0,53,11,0,0,89,11,0,0,135,11,0,0,105,12,0,0,81,13,0,0,127,13,0,0,
    181,13,0,0,45,14,0,0,98,14,0,0,198,14,0,0,248,14,0,0,92,15,0,0,136,15,0,0,236,15,0,0,
    254,15,0,0,60,16,0,0,139,16,0,0,16,17,0,0,191,17,0,0,56,18,0,0,178,18,0,0,254,18,0,0,
    122,19,0,0,87,20,0,0,166,19,0,0,224,19,0,0,18,20,0,0,64,21,0,0,178,21,0,0,244,21,0,0,
    228,23,0,0,205,22,0,0,18,23,0,0,48,24,0,0,182,24,0,0,11,25,0,0,157,25,0,0,9,26,0,0,
    119,27,0,0,211,26,0,0,201,26,0,0,185,27,0,0,109,28,0,0,140,28,0,0);

  begin with Image do begin
    Name := 'nfs'; Path := Name+'.pas';
    Pool := 676; Procs := 106; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 146;
    Imports[1].Target := 34;
    Imports[2].Target := 55;
    Imports[3].Target := 56;
    Imports[4].Target := 141;
    Imports[5].Target := 0;
    Imports[6].Target := 58;
    Imports[7].Target := 50;
  end end;

procedure Run143(var PC: Integer; const D: TDirectContext);
  procedure Routine25;
  label B424, B433;
  var v1: LongInt;
  begin
    case PC of
      424: goto B424;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B424:
    v1 := D.Reserve(200);
    D.Release(200);
    PC := 433;
    D.Invoke(D.Target(3),6);
    Exit;
  B433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B434, B437;
  begin
    case PC of
      434: goto B434;
      437: goto B437;
    else D.Trap('invalid continuation') end;
  B434:
    PC := 437;
    D.Invoke(D.Target(3),7);
    Exit;
  B437:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B438, B452;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      438: goto B438;
      452: goto B452;
    else D.Trap('invalid continuation') end;
  B438:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 452;
    D.Invoke(D.Target(1),30);
    Exit;
  B452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B453, B463, B469, B472, B476, B478, B484, B486, B492, B495;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      453: goto B453;
      463: goto B463;
      469: goto B469;
      472: goto B472;
      476: goto B476;
      478: goto B478;
      484: goto B484;
      486: goto B486;
      492: goto B492;
      495: goto B495;
    else D.Trap('invalid continuation') end;
  B453:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 463;
    D.Enter(25,D.Frame^);
    Exit;
  B463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 469;
    D.Invoke(D.Target(1),31);
    Exit;
  B469:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 472;
    D.Enter(26,D.Frame^);
    Exit;
  B472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(478); goto B478 end else begin D.Step(476); goto B476 end;
  B476:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B478:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 128);
    if v2=0 then begin D.Step(486); goto B486 end else begin D.Step(484); goto B484 end;
  B484:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 143);
    if v2=0 then begin D.Step(495); goto B495 end else begin D.Step(492); goto B492 end;
  B492:
    D.ResultWord(70);
    D.ReturnFrame();
    Exit;
  B495:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B497, B502, B507, B510;
  var v1, v2: LongInt;
  begin
    case PC of
      497: goto B497;
      502: goto B502;
      507: goto B507;
      510: goto B510;
    else D.Trap('invalid continuation') end;
  B497:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 502;
    D.Enter(25,D.Frame^);
    Exit;
  B502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 507;
    D.Invoke(D.Target(1),14);
    Exit;
  B507:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 510;
    D.Enter(26,D.Frame^);
    Exit;
  B510:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B511, B525, B528, B532, B536, B541, B546, B547, B549;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      511: goto B511;
      525: goto B525;
      528: goto B528;
      532: goto B532;
      536: goto B536;
      541: goto B541;
      546: goto B546;
      547: goto B547;
      549: goto B549;
    else D.Trap('invalid continuation') end;
  B511:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=162));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(546); goto B546 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B528:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(549); goto B549 end;
  B532:
    D.Words[D.Check(D.Frame^+5)] := 2;
    begin D.Step(549); goto B549 end;
  B536:
    D.Words[D.Check(D.Frame^+5)] := 21;
    begin D.Step(549); goto B549 end;
  B541:
    D.Words[D.Check(D.Frame^+5)] := 20;
    begin D.Step(549); goto B549 end;
  B546:
    v1 := D.Argument();
    begin D.Step(547); goto B547 end;
  B547:
    D.Words[D.Check(D.Frame^+5)] := 5;
    begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B551, B562, B566, B568, B576, B579, B581, B584, B589, B592, B599, B600, B603, B605, B609, B612, B613, B622, B626, B631, B634, B638, B641, B642, B644;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      551: goto B551;
      562: goto B562;
      566: goto B566;
      568: goto B568;
      576: goto B576;
      579: goto B579;
      581: goto B581;
      584: goto B584;
      589: goto B589;
      592: goto B592;
      599: goto B599;
      600: goto B600;
      603: goto B603;
      605: goto B605;
      609: goto B609;
      612: goto B612;
      613: goto B613;
      622: goto B622;
      626: goto B626;
      631: goto B631;
      634: goto B634;
      638: goto B638;
      641: goto B641;
      642: goto B642;
      644: goto B644;
    else D.Trap('invalid continuation') end;
  B551:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 562;
    D.Enter(28,D.Frame^);
    Exit;
  B562:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(568); goto B568 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B568:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(579); goto B579 end else begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(579); goto B579 end;
  B579:
    PC := 581;
    D.Enter(25,D.Frame^);
    Exit;
  B581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(592); goto B592 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 589;
    D.Invoke(D.Target(1),17);
    Exit;
  B589:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(600); goto B600 end;
  B592:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 599;
    D.Invoke(D.Target(1),12);
    Exit;
  B599:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(613); goto B613 end else begin D.Step(603); goto B603 end;
  B603:
    PC := 605;
    D.Enter(26,D.Frame^);
    Exit;
  B605:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 609;
    D.Enter(29,D.Frame^);
    Exit;
  B609:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 612;
    D.Enter(30,D.Frame^);
    Exit;
  B612:
    D.ReturnFrame();
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 622;
    D.Invoke(D.Target(1),23);
    Exit;
  B622:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(642); goto B642 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 631;
    D.Invoke(D.Target(1),14);
    Exit;
  B631:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 634;
    D.Enter(26,D.Frame^);
    Exit;
  B634:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 638;
    D.Enter(29,D.Frame^);
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 641;
    D.Enter(30,D.Frame^);
    Exit;
  B641:
    D.ReturnFrame();
    Exit;
  B642:
    PC := 644;
    D.Enter(26,D.Frame^);
    Exit;
  B644:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B646, B655, B660, B664, B666, B668, B674, B676, B681, B683;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      646: goto B646;
      655: goto B655;
      660: goto B660;
      664: goto B664;
      666: goto B666;
      668: goto B668;
      674: goto B674;
      676: goto B676;
      681: goto B681;
      683: goto B683;
    else D.Trap('invalid continuation') end;
  B646:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 655;
    D.Enter(25,D.Frame^);
    Exit;
  B655:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 660;
    D.Enter(28,D.Frame^);
    Exit;
  B660:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(668); goto B668 end else begin D.Step(664); goto B664 end;
  B664:
    PC := 666;
    D.Enter(26,D.Frame^);
    Exit;
  B666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 674;
    D.Invoke(D.Target(1),24);
    Exit;
  B674:
    PC := 676;
    D.Enter(30,D.Frame^);
    Exit;
  B676:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 681;
    D.Enter(29,D.Frame^);
    Exit;
  B681:
    PC := 683;
    D.Enter(26,D.Frame^);
    Exit;
  B683:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B685;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      685: goto B685;
    else D.Trap('invalid continuation') end;
  B685:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := 2049;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+2)] := 10;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+3)] := 2;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+8)] := 10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B710, B719, B722, B734;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      710: goto B710;
      719: goto B719;
      722: goto B722;
      734: goto B734;
    else D.Trap('invalid continuation') end;
  B710:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(722); goto B722 end else begin D.Step(719); goto B719 end;
  B719:
    D.Trap('TRAP 72');
    Exit;
  B722:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(32);
    PC := 734;
    D.Invoke(D.Target(4),1);
    Exit;
  B734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B738, B747, B749, B761;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      738: goto B738;
      747: goto B747;
      749: goto B749;
      761: goto B761;
    else D.Trap('invalid continuation') end;
  B738:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(749); goto B749 end else begin D.Step(747); goto B747 end;
  B747:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 761;
    D.Invoke(D.Target(4),1);
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],8);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B766, B785, B788, B801;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      766: goto B766;
      785: goto B785;
      788: goto B788;
      801: goto B801;
    else D.Trap('invalid continuation') end;
  B766:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(788); goto B788 end else begin D.Step(785); goto B785 end;
  B785:
    D.Trap('TRAP 72');
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 801;
    D.Invoke(D.Target(4),1);
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B805, B824, B826, B839;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      805: goto B805;
      824: goto B824;
      826: goto B826;
      839: goto B839;
    else D.Trap('invalid continuation') end;
  B805:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(826); goto B826 end else begin D.Step(824); goto B824 end;
  B824:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B826:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 839;
    D.Invoke(D.Target(4),1);
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B844, B856, B867, B876;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      844: goto B844;
      856: goto B856;
      867: goto B867;
      876: goto B876;
    else D.Trap('invalid continuation') end;
  B844:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(876); goto B876 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 867;
    D.Invoke(D.Target(8),2);
    Exit;
  B867:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(856); goto B856 end else begin D.Step(876); goto B876 end;
  B876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B877, B889, B900, B903, B905, B914;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      877: goto B877;
      889: goto B889;
      900: goto B900;
      903: goto B903;
      905: goto B905;
      914: goto B914;
    else D.Trap('invalid continuation') end;
  B877:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(914); goto B914 end else begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 900;
    D.Invoke(D.Target(8),1);
    Exit;
  B900:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(905); goto B905 end else begin D.Step(903); goto B903 end;
  B903:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B905:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(889); goto B889 end else begin D.Step(914); goto B914 end;
  B914:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B916, B927, B930, B932, B937, B939, B955, B957, B961, B969, B976, B980, B991, B996, B1002;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      916: goto B916;
      927: goto B927;
      930: goto B930;
      932: goto B932;
      937: goto B937;
      939: goto B939;
      955: goto B955;
      957: goto B957;
      961: goto B961;
      969: goto B969;
      976: goto B976;
      980: goto B980;
      991: goto B991;
      996: goto B996;
      1002: goto B1002;
    else D.Trap('invalid continuation') end;
  B916:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 927;
    D.Invoke(D.Target(8),1);
    Exit;
  B927:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(932); goto B932 end else begin D.Step(930); goto B930 end;
  B930:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B932:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(939); goto B939 end else begin D.Step(937); goto B937 end;
  B937:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B939:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(957); goto B957 end else begin D.Step(955); goto B955 end;
  B955:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B957:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(969); goto B969 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B969:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(980); goto B980 end else begin D.Step(976); goto B976 end;
  B976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 991;
    D.Invoke(D.Target(4),1);
    Exit;
  B991:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1002); goto B1002 end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B1007, B1020, B1023, B1025, B1033, B1035, B1052, B1054, B1058, B1066, B1073, B1077, B1089, B1094, B1100;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1007: goto B1007;
      1020: goto B1020;
      1023: goto B1023;
      1025: goto B1025;
      1033: goto B1033;
      1035: goto B1035;
      1052: goto B1052;
      1054: goto B1054;
      1058: goto B1058;
      1066: goto B1066;
      1073: goto B1073;
      1077: goto B1077;
      1089: goto B1089;
      1094: goto B1094;
      1100: goto B1100;
    else D.Trap('invalid continuation') end;
  B1007:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1020;
    D.Invoke(D.Target(8),1);
    Exit;
  B1020:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1025); goto B1025 end else begin D.Step(1023); goto B1023 end;
  B1023:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1033); goto B1033 end;
  B1033:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1054); goto B1054 end else begin D.Step(1052); goto B1052 end;
  B1052:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1089;
    D.Invoke(D.Target(4),1);
    Exit;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1100); goto B1100 end else begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B1105, B1123, B1133, B1136, B1149;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1105: goto B1105;
      1123: goto B1123;
      1133: goto B1133;
      1136: goto B1136;
      1149: goto B1149;
    else D.Trap('invalid continuation') end;
  B1105:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1123;
    D.Invoke(D.Target(8),2);
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1133); goto B1133 end;
  B1133:
    D.Trap('TRAP 72');
    Exit;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 1149;
    D.Invoke(D.Target(4),1);
    Exit;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B1153, B1161, B1164, B1174, B1177, B1180, B1182, B1184, B1194, B1196, B1207, B1209, B1221;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1153: goto B1153;
      1161: goto B1161;
      1164: goto B1164;
      1174: goto B1174;
      1177: goto B1177;
      1180: goto B1180;
      1182: goto B1182;
      1184: goto B1184;
      1194: goto B1194;
      1196: goto B1196;
      1207: goto B1207;
      1209: goto B1209;
      1221: goto B1221;
    else D.Trap('invalid continuation') end;
  B1153:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1161); goto B1161 end;
  B1161:
    D.Trap('TRAP 72');
    Exit;
  B1164:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1174;
    D.Invoke(D.Target(8),1);
    Exit;
  B1174:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1180); goto B1180 end end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1180); goto B1180 end;
  B1180:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1182); goto B1182 end;
  B1182:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1194); goto B1194 end;
  B1194:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1207); goto B1207 end;
  B1207:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1221;
    D.Invoke(D.Target(4),1);
    Exit;
  B1221:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B1226, B1233;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1226: goto B1226;
      1233: goto B1233;
    else D.Trap('invalid continuation') end;
  B1226:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1233;
    D.Invoke(D.Target(4),5);
    Exit;
  B1233:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1234, B1237;
  begin
    case PC of
      1234: goto B1234;
      1237: goto B1237;
    else D.Trap('invalid continuation') end;
  B1234:
    D.Trap('TRAP 70');
    Exit;
  B1237:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B1238, B1252, B1260, B1279, B1291, B1298, B1306, B1332, B1342, B1347, B1357, B1365, B1372;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1238: goto B1238;
      1252: goto B1252;
      1260: goto B1260;
      1279: goto B1279;
      1291: goto B1291;
      1298: goto B1298;
      1306: goto B1306;
      1332: goto B1332;
      1342: goto B1342;
      1347: goto B1347;
      1357: goto B1357;
      1365: goto B1365;
      1372: goto B1372;
    else D.Trap('invalid continuation') end;
  B1238:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (5));
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 1252;
    D.Invoke(D.Target(1),1);
    Exit;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 1260;
    D.Invoke(D.Target(1),1);
    Exit;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (11));
    D.ForwardWords(v3,v5,2);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (15));
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(v8);
    PC := 1279;
    D.Invoke(D.Target(1),1);
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+16)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 1291;
    D.Invoke(D.Target(1),1);
    Exit;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1298;
    D.Invoke(D.Target(1),1);
    Exit;
  B1298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (10));
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v3);
    PC := 1306;
    D.Invoke(D.Target(1),1);
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) + (4095));
    v6 := SarLongInt(v5,12 and 31);
    D.Words[D.Check(Int64(v3)+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+6)] := 4096;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := v8 and (2);
    if v9=0 then begin D.Step(1342); goto B1342 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 16384;
    begin D.Step(1365); goto B1365 end;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 4096;
    begin D.Step(1365); goto B1365 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 32768;
    begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 1372;
    D.Invoke(D.Target(1),1);
    Exit;
  B1372:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(RorDWord(Cardinal(v2),24 and 31));
    v4 := v3 and (127);
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(RorDWord(Cardinal(v6),16 and 31));
    v8 := v7 and (255);
    D.Words[D.Check(Int64(v5)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := v11 and (7);
    v13 := LongInt(RolDWord(Cardinal(v12),6 and 31));
    v14 := v10 or (v13);
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := v15 and (112);
    v17 := LongInt(RorDWord(Cardinal(v16),1 and 31));
    v18 := v14 or (v17);
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := v19 and (1792);
    v21 := LongInt(RorDWord(Cardinal(v20),8 and 31));
    v22 := v18 or (v21);
    D.Words[D.Check(Int64(v9)+1)] := v22;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B1416, B1429, B1435, B1436, B1442, B1446;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1416: goto B1416;
      1429: goto B1429;
      1435: goto B1435;
      1436: goto B1436;
      1442: goto B1442;
      1446: goto B1446;
    else D.Trap('invalid continuation') end;
  B1416:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Check(D.Frame^+6);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1429;
    D.Enter(28,D.Frame^);
    Exit;
  B1429:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1435); goto B1435 end;
  B1435:
    D.ReturnFrame();
    Exit;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1442;
    D.Enter(45,D.Frame^);
    Exit;
  B1442:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1446;
    D.Enter(29,D.Frame^);
    Exit;
  B1446:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B1447, B1463, B1477, B1479, B1492, B1497, B1498, B1509, B1514, B1528, B1539, B1542, B1550;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1447: goto B1447;
      1463: goto B1463;
      1477: goto B1477;
      1479: goto B1479;
      1492: goto B1492;
      1497: goto B1497;
      1498: goto B1498;
      1509: goto B1509;
      1514: goto B1514;
      1528: goto B1528;
      1539: goto B1539;
      1542: goto B1542;
      1550: goto B1550;
    else D.Trap('invalid continuation') end;
  B1447:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1463); goto B1463 end;
  B1463:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(4);
    PC := 1477;
    D.Invoke(D.Target(4),6);
    Exit;
  B1477:
    begin D.Step(1492); goto B1492 end;
  B1479:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 1492;
    D.Invoke(D.Target(4),6);
    Exit;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1498); goto B1498 end else begin D.Step(1497); goto B1497 end;
  B1497:
    D.ReturnFrame();
    Exit;
  B1498:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1509;
    D.Invoke(D.Target(8),2);
    Exit;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1514); goto B1514 end;
  B1514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(16);
    PC := 1528;
    D.Enter(38,D.Frame^);
    Exit;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1542); goto B1542 end else begin D.Step(1539); goto B1539 end;
  B1539:
    D.Trap('TRAP 72');
    Exit;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1550;
    D.Invoke(D.Target(8),6);
    Exit;
  B1550:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B1551, B1572, B1575, B1581, B1582, B1586, B1590;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1551: goto B1551;
      1572: goto B1572;
      1575: goto B1575;
      1581: goto B1581;
      1582: goto B1582;
      1586: goto B1586;
      1590: goto B1590;
    else D.Trap('invalid continuation') end;
  B1551:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(18);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(D.Frame^+8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1572;
    D.Enter(35,D.Frame^);
    Exit;
  B1572:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1575); goto B1575 end;
  B1575:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1581;
    D.Invoke(D.Target(8),5);
    Exit;
  B1581:
    D.ReturnFrame();
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1586;
    D.Enter(46,D.Frame^);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1590;
    D.Enter(47,D.Frame^);
    Exit;
  B1590:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B1591, B1603, B1616, B1619, B1621, B1630;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1591: goto B1591;
      1603: goto B1603;
      1616: goto B1616;
      1619: goto B1619;
      1621: goto B1621;
      1630: goto B1630;
    else D.Trap('invalid continuation') end;
  B1591:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 16;
    begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>16) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1616;
    D.Invoke(D.Target(8),1);
    Exit;
  B1616:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1619); goto B1619 end;
  B1619:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1630); goto B1630 end;
  B1630:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B1632, B1659, B1662, B1665, B1669, B1671, B1680, B1683, B1686;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1632: goto B1632;
      1659: goto B1659;
      1662: goto B1662;
      1665: goto B1665;
      1669: goto B1669;
      1671: goto B1671;
      1680: goto B1680;
      1683: goto B1683;
      1686: goto B1686;
    else D.Trap('invalid continuation') end;
  B1632:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(D.Frame^+8);
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1659;
    D.Invoke(D.Target(8),1);
    Exit;
  B1659:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1665); goto B1665 end else begin D.Step(1662); goto B1662 end;
  B1662:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B1665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1669); goto B1669 end;
  B1669:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1680;
    D.Enter(49,D.Frame^);
    Exit;
  B1680:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1686); goto B1686 end else begin D.Step(1683); goto B1683 end;
  B1683:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B1686:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1688, B1704, B1707, B1715, B1738, B1742, B1744, B1748, B1750, B1752, B1755, B1760, B1765;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1688: goto B1688;
      1704: goto B1704;
      1707: goto B1707;
      1715: goto B1715;
      1738: goto B1738;
      1742: goto B1742;
      1744: goto B1744;
      1748: goto B1748;
      1750: goto B1750;
      1752: goto B1752;
      1755: goto B1755;
      1760: goto B1760;
      1765: goto B1765;
    else D.Trap('invalid continuation') end;
  B1688:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1707); goto B1707 end else begin D.Step(1704); goto B1704 end;
  B1704:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 1715;
    D.Enter(33,D.Frame^);
    Exit;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+2)] := 32;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+3)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Check(D.Frame^+9);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1738;
    D.Invoke(D.Target(8),4);
    Exit;
  B1738:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1750); goto B1750 end end else begin D.Step(1748); goto B1748 end;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(1750); goto B1750 end;
  B1750:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1755); goto B1755 end else begin D.Step(1752); goto B1752 end;
  B1752:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1760;
    D.Enter(50,D.Frame^);
    Exit;
  B1760:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    PC := 1765;
    D.Enter(44,D.Frame^);
    Exit;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B1767, B1782, B1785, B1789, B1793, B1798, B1803, B1804;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1767: goto B1767;
      1782: goto B1782;
      1785: goto B1785;
      1789: goto B1789;
      1793: goto B1793;
      1798: goto B1798;
      1803: goto B1803;
      1804: goto B1804;
    else D.Trap('invalid continuation') end;
  B1767:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+164;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((v4>=0) and (v4<=162));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1803); goto B1803 end else begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 20;
    D.ReturnFrame();
    Exit;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 21;
    D.ReturnFrame();
    Exit;
  B1803:
    v1 := D.Argument();
    begin D.Step(1804); goto B1804 end;
  B1804:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B1808, B1822, B1828, B1829, B1835, B1839, B1841, B1846, B1852, B1859, B1864, B1871, B1878, B1881, B1888, B1897, B1908, B1915, B1926, B1933, B1958, B1963, B1969, B1975, B1979;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1808: goto B1808;
      1822: goto B1822;
      1828: goto B1828;
      1829: goto B1829;
      1835: goto B1835;
      1839: goto B1839;
      1841: goto B1841;
      1846: goto B1846;
      1852: goto B1852;
      1859: goto B1859;
      1864: goto B1864;
      1871: goto B1871;
      1878: goto B1878;
      1881: goto B1881;
      1888: goto B1888;
      1897: goto B1897;
      1908: goto B1908;
      1915: goto B1915;
      1926: goto B1926;
      1933: goto B1933;
      1958: goto B1958;
      1963: goto B1963;
      1969: goto B1969;
      1975: goto B1975;
      1979: goto B1979;
    else D.Trap('invalid continuation') end;
  B1808:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1822;
    D.Enter(28,D.Frame^);
    Exit;
  B1822:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1828); goto B1828 end;
  B1828:
    D.ReturnFrame();
    Exit;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1881); goto B1881 end else begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1839;
    D.Invoke(D.Target(1),3);
    Exit;
  B1839:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1846); goto B1846 end else begin D.Step(1841); goto B1841 end;
  B1841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 21;
    D.ReturnFrame();
    Exit;
  B1846:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1859;
    D.Invoke(D.Target(1),2);
    Exit;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1881); goto B1881 end else begin D.Step(1864); goto B1864 end;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1871;
    D.Invoke(D.Target(1),1);
    Exit;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1878;
    D.Invoke(D.Target(1),26);
    Exit;
  B1878:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1881;
    D.Enter(51,D.Frame^);
    Exit;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 1888;
    D.Invoke(D.Target(1),1);
    Exit;
  B1888:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := -(1);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1908); goto B1908 end else begin D.Step(1897); goto B1897 end;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and (255);
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := v4 or (v5);
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := -(1);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (127);
    v4 := LongInt(RolDWord(Cardinal(v3),24 and 31));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := v4 or (v5);
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(1);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1958); goto B1958 end else begin D.Step(1933); goto B1933 end;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (7);
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := SarLongInt(v6,3 and 31);
    v8 := v7 and (7);
    v9 := LongInt(RolDWord(Cardinal(v8),4 and 31));
    v10 := v4 or (v9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := SarLongInt(v12,6 and 31);
    v14 := v13 and (7);
    v15 := v10 or (v14);
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := v15 or (v16);
    D.Words[D.Check(D.Frame^+9)] := v17;
    begin D.Step(1958); goto B1958 end;
  B1958:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1969); goto B1969 end else begin D.Step(1963); goto B1963 end;
  B1963:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 1969;
    D.Invoke(D.Target(1),2);
    Exit;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1975;
    D.Enter(45,D.Frame^);
    Exit;
  B1975:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1979;
    D.Enter(29,D.Frame^);
    Exit;
  B1979:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B1980, B2008, B2011, B2020, B2023, B2028, B2030, B2036, B2037, B2042, B2046;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1980: goto B1980;
      2008: goto B2008;
      2011: goto B2011;
      2020: goto B2020;
      2023: goto B2023;
      2028: goto B2028;
      2030: goto B2030;
      2036: goto B2036;
      2037: goto B2037;
      2042: goto B2042;
      2046: goto B2046;
    else D.Trap('invalid continuation') end;
  B1980:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v6 := D.Reserve(18);
    D.Words[D.Check(D.Frame^+11)] := v6;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Check(D.Frame^+8);
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2008;
    D.Enter(35,D.Frame^);
    Exit;
  B2008:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2028); goto B2028 end end else begin D.Step(2011); goto B2011 end;
  B2011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 2020;
    D.Enter(39,D.Frame^);
    Exit;
  B2020:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2028); goto B2028 end end else begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2030); goto B2030 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2036;
    D.Invoke(D.Target(8),5);
    Exit;
  B2036:
    D.ReturnFrame();
    Exit;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2042;
    D.Enter(52,D.Frame^);
    Exit;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2046;
    D.Enter(47,D.Frame^);
    Exit;
  B2046:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B2047, B2061, B2074;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2047: goto B2047;
      2061: goto B2061;
      2074: goto B2074;
    else D.Trap('invalid continuation') end;
  B2047:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2061;
    D.Enter(34,D.Frame^);
    Exit;
  B2061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(7);
    PC := 2074;
    D.Enter(38,D.Frame^);
    Exit;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2089, B2109, B2112, B2120, B2126, B2136, B2140, B2142, B2146, B2148, B2150, B2153, B2158, B2163;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2089: goto B2089;
      2109: goto B2109;
      2112: goto B2112;
      2120: goto B2120;
      2126: goto B2126;
      2136: goto B2136;
      2140: goto B2140;
      2142: goto B2142;
      2146: goto B2146;
      2148: goto B2148;
      2150: goto B2150;
      2153: goto B2153;
      2158: goto B2158;
      2163: goto B2163;
    else D.Trap('invalid continuation') end;
  B2089:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2109); goto B2109 end;
  B2109:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v5);
    PC := 2120;
    D.Enter(33,D.Frame^);
    Exit;
  B2120:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2126;
    D.Enter(54,D.Frame^);
    Exit;
  B2126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2136;
    D.Invoke(D.Target(8),4);
    Exit;
  B2136:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(2142); goto B2142 end else begin D.Step(2140); goto B2140 end;
  B2140:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2142:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2148); goto B2148 end end else begin D.Step(2146); goto B2146 end;
  B2146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2153); goto B2153 end else begin D.Step(2150); goto B2150 end;
  B2150:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2158;
    D.Enter(50,D.Frame^);
    Exit;
  B2158:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    PC := 2163;
    D.Enter(44,D.Frame^);
    Exit;
  B2163:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2165, B2168;
  begin
    case PC of
      2165: goto B2165;
      2168: goto B2168;
    else D.Trap('invalid continuation') end;
  B2165:
    D.Trap('TRAP 72');
    Exit;
  B2168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B2169, B2179, B2190;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2169: goto B2169;
      2179: goto B2179;
      2190: goto B2190;
    else D.Trap('invalid continuation') end;
  B2169:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2179;
    D.Enter(34,D.Frame^);
    Exit;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 2190;
    D.Enter(42,D.Frame^);
    Exit;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B2205, B2232, B2235, B2238, B2242, B2244, B2253, B2256, B2259, B2268, B2271, B2274, B2280, B2283;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2205: goto B2205;
      2232: goto B2232;
      2235: goto B2235;
      2238: goto B2238;
      2242: goto B2242;
      2244: goto B2244;
      2253: goto B2253;
      2256: goto B2256;
      2259: goto B2259;
      2268: goto B2268;
      2271: goto B2271;
      2274: goto B2274;
      2280: goto B2280;
      2283: goto B2283;
    else D.Trap('invalid continuation') end;
  B2205:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(D.Frame^+8);
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2232;
    D.Invoke(D.Target(8),1);
    Exit;
  B2232:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2238); goto B2238 end else begin D.Step(2235); goto B2235 end;
  B2235:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2244); goto B2244 end else begin D.Step(2242); goto B2242 end;
  B2242:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2253;
    D.Enter(35,D.Frame^);
    Exit;
  B2253:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2259); goto B2259 end else begin D.Step(2256); goto B2256 end;
  B2256:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (9));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2268;
    D.Enter(49,D.Frame^);
    Exit;
  B2268:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2274); goto B2274 end else begin D.Step(2271); goto B2271 end;
  B2271:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2280); goto B2280 end;
  B2280:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B2283:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2285, B2305, B2308, B2316, B2323, B2333, B2337, B2339, B2343, B2345, B2347, B2350, B2355, B2360;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2285: goto B2285;
      2305: goto B2305;
      2308: goto B2308;
      2316: goto B2316;
      2323: goto B2323;
      2333: goto B2333;
      2337: goto B2337;
      2339: goto B2339;
      2343: goto B2343;
      2345: goto B2345;
      2347: goto B2347;
      2350: goto B2350;
      2355: goto B2355;
      2360: goto B2360;
    else D.Trap('invalid continuation') end;
  B2285:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(17);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(2308); goto B2308 end else begin D.Step(2305); goto B2305 end;
  B2305:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v5);
    PC := 2316;
    D.Enter(33,D.Frame^);
    Exit;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2323;
    D.Enter(55,D.Frame^);
    Exit;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2333;
    D.Invoke(D.Target(8),4);
    Exit;
  B2333:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(2339); goto B2339 end else begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2345); goto B2345 end end else begin D.Step(2343); goto B2343 end;
  B2343:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(2345); goto B2345 end;
  B2345:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2350); goto B2350 end else begin D.Step(2347); goto B2347 end;
  B2347:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2355;
    D.Enter(56,D.Frame^);
    Exit;
  B2355:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    PC := 2360;
    D.Enter(44,D.Frame^);
    Exit;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B2362, B2376, B2382, B2383, B2395, B2398, B2402, B2406, B2407, B2413, B2419, B2423;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2362: goto B2362;
      2376: goto B2376;
      2382: goto B2382;
      2383: goto B2383;
      2395: goto B2395;
      2398: goto B2398;
      2402: goto B2402;
      2406: goto B2406;
      2407: goto B2407;
      2413: goto B2413;
      2419: goto B2419;
      2423: goto B2423;
    else D.Trap('invalid continuation') end;
  B2362:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2376;
    D.Enter(28,D.Frame^);
    Exit;
  B2376:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(2383); goto B2383 end else begin D.Step(2382); goto B2382 end;
  B2382:
    D.ReturnFrame();
    Exit;
  B2383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 2395;
    D.Invoke(D.Target(1),11);
    Exit;
  B2395:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2398;
    D.Enter(51,D.Frame^);
    Exit;
  B2398:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2402;
    D.Enter(29,D.Frame^);
    Exit;
  B2402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2407); goto B2407 end else begin D.Step(2406); goto B2406 end;
  B2406:
    D.ReturnFrame();
    Exit;
  B2407:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2413;
    D.Enter(27,D.Frame^);
    Exit;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2419;
    D.Enter(45,D.Frame^);
    Exit;
  B2419:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 2423;
    D.Enter(29,D.Frame^);
    Exit;
  B2423:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B2424, B2440, B2454, B2456, B2469, B2474, B2475, B2486, B2491, B2500, B2514, B2525, B2528, B2536;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2424: goto B2424;
      2440: goto B2440;
      2454: goto B2454;
      2456: goto B2456;
      2469: goto B2469;
      2474: goto B2474;
      2475: goto B2475;
      2486: goto B2486;
      2491: goto B2491;
      2500: goto B2500;
      2514: goto B2514;
      2525: goto B2525;
      2528: goto B2528;
      2536: goto B2536;
    else D.Trap('invalid continuation') end;
  B2424:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2440); goto B2440 end;
  B2440:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(26);
    D.ResultWord(4);
    PC := 2454;
    D.Invoke(D.Target(4),6);
    Exit;
  B2454:
    begin D.Step(2469); goto B2469 end;
  B2456:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 2469;
    D.Invoke(D.Target(4),6);
    Exit;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2475); goto B2475 end else begin D.Step(2474); goto B2474 end;
  B2474:
    D.ReturnFrame();
    Exit;
  B2475:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2486;
    D.Invoke(D.Target(8),2);
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2514); goto B2514 end else begin D.Step(2491); goto B2491 end;
  B2491:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2500;
    D.Enter(34,D.Frame^);
    Exit;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (9));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Words[D.Check(D.Frame^+11)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(16);
    PC := 2514;
    D.Enter(38,D.Frame^);
    Exit;
  B2514:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2528); goto B2528 end else begin D.Step(2525); goto B2525 end;
  B2525:
    D.Trap('TRAP 72');
    Exit;
  B2528:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2536;
    D.Invoke(D.Target(8),6);
    Exit;
  B2536:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B2537, B2561, B2564, B2570, B2571, B2587, B2592, B2598, B2599, B2605, B2611, B2618, B2622;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2537: goto B2537;
      2561: goto B2561;
      2564: goto B2564;
      2570: goto B2570;
      2571: goto B2571;
      2587: goto B2587;
      2592: goto B2592;
      2598: goto B2598;
      2599: goto B2599;
      2605: goto B2605;
      2611: goto B2611;
      2618: goto B2618;
      2622: goto B2622;
    else D.Trap('invalid continuation') end;
  B2537:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(26);
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Check(D.Frame^+7);
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2561;
    D.Enter(35,D.Frame^);
    Exit;
  B2561:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2571); goto B2571 end else begin D.Step(2564); goto B2564 end;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2570;
    D.Invoke(D.Target(8),5);
    Exit;
  B2570:
    D.ReturnFrame();
    Exit;
  B2571:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(D.Frame^+11);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v6);
    PC := 2587;
    D.Enter(41,D.Frame^);
    Exit;
  B2587:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2599); goto B2599 end else begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2598;
    D.Invoke(D.Target(8),5);
    Exit;
  B2598:
    D.ReturnFrame();
    Exit;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(2611); goto B2611 end else begin D.Step(2605); goto B2605 end;
  B2605:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := 63;
    begin D.Step(2618); goto B2618 end;
  B2611:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 2618;
    D.Enter(57,D.Frame^);
    Exit;
  B2618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2622;
    D.Enter(58,D.Frame^);
    Exit;
  B2622:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2623;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2623: goto B2623;
    else D.Trap('invalid continuation') end;
  B2623:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B2631, B2641, B2650, B2659, B2668;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2631: goto B2631;
      2641: goto B2641;
      2650: goto B2650;
      2659: goto B2659;
      2668: goto B2668;
    else D.Trap('invalid continuation') end;
  B2631:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2641;
    D.Enter(34,D.Frame^);
    Exit;
  B2641:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2650;
    D.Invoke(D.Target(8),2);
    Exit;
  B2650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2659;
    D.Invoke(D.Target(8),2);
    Exit;
  B2659:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2668;
    D.Invoke(D.Target(8),2);
    Exit;
  B2668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B2683, B2711, B2714, B2717, B2721, B2723, B2732, B2735, B2738, B2756, B2761, B2764, B2770, B2773;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2683: goto B2683;
      2711: goto B2711;
      2714: goto B2714;
      2717: goto B2717;
      2721: goto B2721;
      2723: goto B2723;
      2732: goto B2732;
      2735: goto B2735;
      2738: goto B2738;
      2756: goto B2756;
      2761: goto B2761;
      2764: goto B2764;
      2770: goto B2770;
      2773: goto B2773;
    else D.Trap('invalid continuation') end;
  B2683:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+8)] := v9;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Check(D.Frame^+9);
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2711;
    D.Invoke(D.Target(8),1);
    Exit;
  B2711:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2717); goto B2717 end else begin D.Step(2714); goto B2714 end;
  B2714:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B2717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2723); goto B2723 end else begin D.Step(2721); goto B2721 end;
  B2721:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2723:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2732;
    D.Enter(49,D.Frame^);
    Exit;
  B2732:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2738); goto B2738 end else begin D.Step(2735); goto B2735 end;
  B2735:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B2738:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+19)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2756;
    D.Enter(43,D.Frame^);
    Exit;
  B2756:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2764); goto B2764 end else begin D.Step(2761); goto B2761 end;
  B2761:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(2773); goto B2773 end else begin D.Step(2770); goto B2770 end;
  B2770:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B2773:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2775, B2795, B2801, B2803, B2806, B2811, B2814, B2822, B2828, B2838, B2842, B2844, B2848, B2850, B2852, B2855, B2862, B2867;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2775: goto B2775;
      2795: goto B2795;
      2801: goto B2801;
      2803: goto B2803;
      2806: goto B2806;
      2811: goto B2811;
      2814: goto B2814;
      2822: goto B2822;
      2828: goto B2828;
      2838: goto B2838;
      2842: goto B2842;
      2844: goto B2844;
      2848: goto B2848;
      2850: goto B2850;
      2852: goto B2852;
      2855: goto B2855;
      2862: goto B2862;
      2867: goto B2867;
    else D.Trap('invalid continuation') end;
  B2775:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := Ord(v8 < 0);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(2801); goto B2801 end end else begin D.Step(2795); goto B2795 end;
  B2795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 > 8192);
    D.ResultWord(v3);
    begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2806); goto B2806 end else begin D.Step(2803); goto B2803 end;
  B2803:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2806:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2814); goto B2814 end else begin D.Step(2811); goto B2811 end;
  B2811:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B2814:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v5);
    PC := 2822;
    D.Enter(33,D.Frame^);
    Exit;
  B2822:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2828;
    D.Enter(60,D.Frame^);
    Exit;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2838;
    D.Invoke(D.Target(8),4);
    Exit;
  B2838:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(2844); goto B2844 end else begin D.Step(2842); goto B2842 end;
  B2842:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2844:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2850); goto B2850 end end else begin D.Step(2848); goto B2848 end;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(2850); goto B2850 end;
  B2850:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2855); goto B2855 end else begin D.Step(2852); goto B2852 end;
  B2852:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2862;
    D.Enter(61,D.Frame^);
    Exit;
  B2862:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    PC := 2867;
    D.Enter(44,D.Frame^);
    Exit;
  B2867:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B2869, B2884, B2887, B2891, B2895, B2900, B2901;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2869: goto B2869;
      2884: goto B2884;
      2887: goto B2887;
      2891: goto B2891;
      2895: goto B2895;
      2900: goto B2900;
      2901: goto B2901;
    else D.Trap('invalid continuation') end;
  B2869:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+327;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((v4>=0) and (v4<=162));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(2900); goto B2900 end else begin D.Step(2884); goto B2884 end;
  B2884:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B2895:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 20;
    D.ReturnFrame();
    Exit;
  B2900:
    v1 := D.Argument();
    begin D.Step(2901); goto B2901 end;
  B2901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B2905, B2917, B2923, B2924, B2930, B2941, B2946, B2950;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2905: goto B2905;
      2917: goto B2917;
      2923: goto B2923;
      2924: goto B2924;
      2930: goto B2930;
      2941: goto B2941;
      2946: goto B2946;
      2950: goto B2950;
    else D.Trap('invalid continuation') end;
  B2905:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2917;
    D.Enter(28,D.Frame^);
    Exit;
  B2917:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(2924); goto B2924 end else begin D.Step(2923); goto B2923 end;
  B2923:
    D.ReturnFrame();
    Exit;
  B2924:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2930;
    D.Enter(45,D.Frame^);
    Exit;
  B2930:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 2941;
    D.Invoke(D.Target(1),20);
    Exit;
  B2941:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 2946;
    D.Enter(29,D.Frame^);
    Exit;
  B2946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2950;
    D.Enter(62,D.Frame^);
    Exit;
  B2950:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B2951, B2979, B2982, B2991, B2994, B3003, B3006, B3013, B3018, B3027, B3030, B3035, B3037, B3043, B3044, B3064, B3069, B3070, B3086, B3090, B3099, B3112, B3117, B3118, B3129, B3134, B3148, B3156, B3172;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2951: goto B2951;
      2979: goto B2979;
      2982: goto B2982;
      2991: goto B2991;
      2994: goto B2994;
      3003: goto B3003;
      3006: goto B3006;
      3013: goto B3013;
      3018: goto B3018;
      3027: goto B3027;
      3030: goto B3030;
      3035: goto B3035;
      3037: goto B3037;
      3043: goto B3043;
      3044: goto B3044;
      3064: goto B3064;
      3069: goto B3069;
      3070: goto B3070;
      3086: goto B3086;
      3090: goto B3090;
      3099: goto B3099;
      3112: goto B3112;
      3117: goto B3117;
      3118: goto B3118;
      3129: goto B3129;
      3134: goto B3134;
      3148: goto B3148;
      3156: goto B3156;
      3172: goto B3172;
    else D.Trap('invalid continuation') end;
  B2951:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+15)] := v6;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Check(D.Frame^+7);
    v10 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2979;
    D.Enter(35,D.Frame^);
    Exit;
  B2979:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3035); goto B3035 end end else begin D.Step(2982); goto B2982 end;
  B2982:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2991;
    D.Invoke(D.Target(8),1);
    Exit;
  B2991:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3035); goto B3035 end end else begin D.Step(2994); goto B2994 end;
  B2994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3003;
    D.Invoke(D.Target(8),1);
    Exit;
  B3003:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3035); goto B3035 end end else begin D.Step(3006); goto B3006 end;
  B3006:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 8192);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3035); goto B3035 end end else begin D.Step(3013); goto B3013 end;
  B3013:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3035); goto B3035 end end else begin D.Step(3018); goto B3018 end;
  B3018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3027;
    D.Invoke(D.Target(8),1);
    Exit;
  B3027:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3035); goto B3035 end end else begin D.Step(3030); goto B3030 end;
  B3030:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(3035); goto B3035 end;
  B3035:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3044); goto B3044 end else begin D.Step(3037); goto B3037 end;
  B3037:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3043;
    D.Invoke(D.Target(8),5);
    Exit;
  B3043:
    D.ReturnFrame();
    Exit;
  B3044:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(19) + (v6));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 3064;
    D.Invoke(D.Target(4),6);
    Exit;
  B3064:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3070); goto B3070 end else begin D.Step(3069); goto B3069 end;
  B3069:
    D.ReturnFrame();
    Exit;
  B3070:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+17);
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v1)+18)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3086;
    D.Enter(63,D.Frame^);
    Exit;
  B3086:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(3118); goto B3118 end else begin D.Step(3090); goto B3090 end;
  B3090:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3099;
    D.Invoke(D.Target(4),6);
    Exit;
  B3099:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 3112;
    D.Invoke(D.Target(4),6);
    Exit;
  B3112:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3118); goto B3118 end else begin D.Step(3117); goto B3117 end;
  B3117:
    D.ReturnFrame();
    Exit;
  B3118:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3129;
    D.Invoke(D.Target(8),2);
    Exit;
  B3129:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3134); goto B3134 end;
  B3134:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Check(D.Frame^+10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(16);
    PC := 3148;
    D.Enter(38,D.Frame^);
    Exit;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3156;
    D.Invoke(D.Target(8),2);
    Exit;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(D.Frame^+16);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3172;
    D.Invoke(D.Target(8),6);
    Exit;
  B3172:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B3173, B3176;
  begin
    case PC of
      3173: goto B3173;
      3176: goto B3176;
    else D.Trap('invalid continuation') end;
  B3173:
    D.Trap('TRAP 72');
    Exit;
  B3176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B3177, B3187, B3196, B3205, B3214, B3223;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48: LongInt;
  begin
    case PC of
      3177: goto B3177;
      3187: goto B3187;
      3196: goto B3196;
      3205: goto B3205;
      3214: goto B3214;
      3223: goto B3223;
    else D.Trap('invalid continuation') end;
  B3177:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3187;
    D.Enter(34,D.Frame^);
    Exit;
  B3187:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3196;
    D.Invoke(D.Target(8),2);
    Exit;
  B3196:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3205;
    D.Invoke(D.Target(8),2);
    Exit;
  B3205:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3214;
    D.Invoke(D.Target(8),2);
    Exit;
  B3214:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3223;
    D.Invoke(D.Target(8),2);
    Exit;
  B3223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Cardinal(0) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(0) shl (2 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v9)+1)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v11) then D.Trap('range');
    v12 := LongInt(Cardinal(0) shl (2 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := LongInt(Cardinal(v14) shl (2 and 31));
    D.Words[D.Check(Int64(v13)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v17) then D.Trap('range');
    v18 := LongInt(Cardinal(0) shl (2 and 31));
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v21) then D.Trap('range');
    v22 := LongInt(Cardinal(1) shl (2 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    D.Words[D.Check(Int64(v19)+3)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v25) then D.Trap('range');
    v26 := LongInt(Cardinal(1) shl (2 and 31));
    v27 := LongInt(Int64(v24) + (v26));
    v28 := D.Words[D.Check(D.Frame^+6)];
    v29 := D.Words[D.Check(Int64(v28)+11)];
    D.Words[D.Check(Int64(v27)+0)] := v29;
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v31) then D.Trap('range');
    v32 := LongInt(Cardinal(1) shl (2 and 31));
    v33 := LongInt(Int64(v30) + (v32));
    v34 := D.Words[D.Check(D.Frame^+6)];
    v35 := D.Words[D.Check(Int64(v34)+12)];
    D.Words[D.Check(Int64(v33)+1)] := v35;
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v37) then D.Trap('range');
    v38 := LongInt(Cardinal(1) shl (2 and 31));
    v39 := LongInt(Int64(v36) + (v38));
    v40 := D.Words[D.Check(D.Frame^+6)];
    v41 := D.Words[D.Check(Int64(v40)+13)];
    v42 := LongInt(Int64(v41) + (3));
    v43 := SarLongInt(v42,2 and 31);
    v44 := LongInt(Cardinal(v43) shl (2 and 31));
    D.Words[D.Check(Int64(v39)+2)] := v44;
    v45 := D.Words[D.Check(D.Frame^+5)];
    v46 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v46) then D.Trap('range');
    v47 := LongInt(Cardinal(1) shl (2 and 31));
    v48 := LongInt(Int64(v45) + (v47));
    D.Words[D.Check(Int64(v48)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B3313, B3333, B3339, B3341, B3344, B3349, B3352, B3360, B3367, B3380, B3384, B3386, B3390, B3392, B3394, B3397, B3402, B3407;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3313: goto B3313;
      3333: goto B3333;
      3339: goto B3339;
      3341: goto B3341;
      3344: goto B3344;
      3349: goto B3349;
      3352: goto B3352;
      3360: goto B3360;
      3367: goto B3367;
      3380: goto B3380;
      3384: goto B3384;
      3386: goto B3386;
      3390: goto B3390;
      3392: goto B3392;
      3394: goto B3394;
      3397: goto B3397;
      3402: goto B3402;
      3407: goto B3407;
    else D.Trap('invalid continuation') end;
  B3313:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := Ord(v8 < 0);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(3339); goto B3339 end end else begin D.Step(3333); goto B3333 end;
  B3333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 > 8192);
    D.ResultWord(v3);
    begin D.Step(3339); goto B3339 end;
  B3339:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3344); goto B3344 end else begin D.Step(3341); goto B3341 end;
  B3341:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B3344:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3352); goto B3352 end else begin D.Step(3349); goto B3349 end;
  B3349:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B3352:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(v5);
    PC := 3360;
    D.Enter(33,D.Frame^);
    Exit;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3367;
    D.Enter(65,D.Frame^);
    Exit;
  B3367:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3380;
    D.Invoke(D.Target(8),4);
    Exit;
  B3380:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(3386); goto B3386 end else begin D.Step(3384); goto B3384 end;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3392); goto B3392 end end else begin D.Step(3390); goto B3390 end;
  B3390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(3392); goto B3392 end;
  B3392:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3397); goto B3397 end else begin D.Step(3394); goto B3394 end;
  B3394:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B3397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3402;
    D.Enter(50,D.Frame^);
    Exit;
  B3402:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    PC := 3407;
    D.Enter(44,D.Frame^);
    Exit;
  B3407:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B3409, B3424, B3427, B3431, B3435, B3440, B3445, B3450, B3451;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3409: goto B3409;
      3424: goto B3424;
      3427: goto B3427;
      3431: goto B3431;
      3435: goto B3435;
      3440: goto B3440;
      3445: goto B3445;
      3450: goto B3450;
      3451: goto B3451;
    else D.Trap('invalid continuation') end;
  B3409:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+490;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((v4>=0) and (v4<=167));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(3450); goto B3450 end else begin D.Step(3424); goto B3424 end;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B3435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 20;
    D.ReturnFrame();
    Exit;
  B3440:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 27;
    D.ReturnFrame();
    Exit;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 69;
    D.ReturnFrame();
    Exit;
  B3450:
    v1 := D.Argument();
    begin D.Step(3451); goto B3451 end;
  B3451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B3455, B3467, B3473, B3474, B3480, B3482, B3491, B3494, B3500, B3504, B3508;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3455: goto B3455;
      3467: goto B3467;
      3473: goto B3473;
      3474: goto B3474;
      3480: goto B3480;
      3482: goto B3482;
      3491: goto B3491;
      3494: goto B3494;
      3500: goto B3500;
      3504: goto B3504;
      3508: goto B3508;
    else D.Trap('invalid continuation') end;
  B3455:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3467;
    D.Enter(28,D.Frame^);
    Exit;
  B3467:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(3474); goto B3474 end else begin D.Step(3473); goto B3473 end;
  B3473:
    D.ReturnFrame();
    Exit;
  B3474:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3480;
    D.Enter(45,D.Frame^);
    Exit;
  B3480:
    PC := 3482;
    D.Enter(25,D.Frame^);
    Exit;
  B3482:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 3491;
    D.Invoke(D.Target(1),21);
    Exit;
  B3491:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 3494;
    D.Enter(26,D.Frame^);
    Exit;
  B3494:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3500;
    D.Enter(45,D.Frame^);
    Exit;
  B3500:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3504;
    D.Enter(29,D.Frame^);
    Exit;
  B3504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3508;
    D.Enter(66,D.Frame^);
    Exit;
  B3508:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B3509, B3530, B3533, B3542, B3545, B3554, B3557, B3566, B3569, B3578, B3581, B3588, B3593, B3604, B3606, B3612, B3613, B3624, B3628;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3509: goto B3509;
      3530: goto B3530;
      3533: goto B3533;
      3542: goto B3542;
      3545: goto B3545;
      3554: goto B3554;
      3557: goto B3557;
      3566: goto B3566;
      3569: goto B3569;
      3578: goto B3578;
      3581: goto B3581;
      3588: goto B3588;
      3593: goto B3593;
      3604: goto B3604;
      3606: goto B3606;
      3612: goto B3612;
      3613: goto B3613;
      3624: goto B3624;
      3628: goto B3628;
    else D.Trap('invalid continuation') end;
  B3509:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Reserve(18);
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(D.Frame^+7);
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3530;
    D.Enter(35,D.Frame^);
    Exit;
  B3530:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3604); goto B3604 end end else begin D.Step(3533); goto B3533 end;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3542;
    D.Invoke(D.Target(8),1);
    Exit;
  B3542:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3604); goto B3604 end end else begin D.Step(3545); goto B3545 end;
  B3545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3554;
    D.Invoke(D.Target(8),1);
    Exit;
  B3554:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3604); goto B3604 end end else begin D.Step(3557); goto B3557 end;
  B3557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3566;
    D.Invoke(D.Target(8),1);
    Exit;
  B3566:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3604); goto B3604 end end else begin D.Step(3569); goto B3569 end;
  B3569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3578;
    D.Invoke(D.Target(8),1);
    Exit;
  B3578:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3604); goto B3604 end end else begin D.Step(3581); goto B3581 end;
  B3581:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 8192);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3604); goto B3604 end end else begin D.Step(3588); goto B3588 end;
  B3588:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3604); goto B3604 end end else begin D.Step(3593); goto B3593 end;
  B3593:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v5 <> v7);
    D.ResultWord(v8);
    begin D.Step(3604); goto B3604 end;
  B3604:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3613); goto B3613 end else begin D.Step(3606); goto B3606 end;
  B3606:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3612;
    D.Invoke(D.Target(8),5);
    Exit;
  B3612:
    D.ReturnFrame();
    Exit;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3624;
    D.Enter(67,D.Frame^);
    Exit;
  B3624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3628;
    D.Enter(47,D.Frame^);
    Exit;
  B3628:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B3629, B3643, B3654, B3667;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3629: goto B3629;
      3643: goto B3643;
      3654: goto B3654;
      3667: goto B3667;
    else D.Trap('invalid continuation') end;
  B3629:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3643;
    D.Enter(34,D.Frame^);
    Exit;
  B3643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 3654;
    D.Enter(42,D.Frame^);
    Exit;
  B3654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(7);
    PC := 3667;
    D.Enter(38,D.Frame^);
    Exit;
  B3667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B3682, B3700, B3703, B3706, B3714, B3716, B3724, B3731, B3741, B3745, B3747, B3751, B3753, B3755, B3758, B3763, B3768;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3682: goto B3682;
      3700: goto B3700;
      3703: goto B3703;
      3706: goto B3706;
      3714: goto B3714;
      3716: goto B3716;
      3724: goto B3724;
      3731: goto B3731;
      3741: goto B3741;
      3745: goto B3745;
      3747: goto B3747;
      3751: goto B3751;
      3753: goto B3753;
      3755: goto B3755;
      3758: goto B3758;
      3763: goto B3763;
      3768: goto B3768;
    else D.Trap('invalid continuation') end;
  B3682:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(25);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3700); goto B3700 end;
  B3700:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B3703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3716); goto B3716 end else begin D.Step(3706); goto B3706 end;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(v5);
    PC := 3714;
    D.Enter(33,D.Frame^);
    Exit;
  B3714:
    begin D.Step(3724); goto B3724 end;
  B3716:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v5);
    PC := 3724;
    D.Enter(33,D.Frame^);
    Exit;
  B3724:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3731;
    D.Enter(69,D.Frame^);
    Exit;
  B3731:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3741;
    D.Invoke(D.Target(8),4);
    Exit;
  B3741:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=0 then begin D.Step(3747); goto B3747 end else begin D.Step(3745); goto B3745 end;
  B3745:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3747:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3753); goto B3753 end end else begin D.Step(3751); goto B3751 end;
  B3751:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(3753); goto B3753 end;
  B3753:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3758); goto B3758 end else begin D.Step(3755); goto B3755 end;
  B3755:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3763;
    D.Enter(56,D.Frame^);
    Exit;
  B3763:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    PC := 3768;
    D.Enter(44,D.Frame^);
    Exit;
  B3768:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B3770, B3781;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3770: goto B3770;
      3781: goto B3781;
    else D.Trap('invalid continuation') end;
  B3770:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 3781;
    D.Enter(70,D.Frame^);
    Exit;
  B3781:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B3782, B3806, B3814, B3815, B3821, B3827, B3831;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3782: goto B3782;
      3806: goto B3806;
      3814: goto B3814;
      3815: goto B3815;
      3821: goto B3821;
      3827: goto B3827;
      3831: goto B3831;
    else D.Trap('invalid continuation') end;
  B3782:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Check(D.Frame^+7);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Check(Int64(v9)+16);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3806;
    D.Enter(31,D.Frame^);
    Exit;
  B3806:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(3815); goto B3815 end else begin D.Step(3814); goto B3814 end;
  B3814:
    D.ReturnFrame();
    Exit;
  B3815:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3821;
    D.Enter(27,D.Frame^);
    Exit;
  B3821:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3827;
    D.Enter(45,D.Frame^);
    Exit;
  B3827:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3831;
    D.Enter(29,D.Frame^);
    Exit;
  B3831:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B3832, B3858, B3861, B3879, B3884, B3893, B3896, B3901, B3903, B3909, B3910, B3916, B3922, B3927, B3931;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3832: goto B3832;
      3858: goto B3858;
      3861: goto B3861;
      3879: goto B3879;
      3884: goto B3884;
      3893: goto B3893;
      3896: goto B3896;
      3901: goto B3901;
      3903: goto B3903;
      3909: goto B3909;
      3910: goto B3910;
      3916: goto B3916;
      3922: goto B3922;
      3927: goto B3927;
      3931: goto B3931;
    else D.Trap('invalid continuation') end;
  B3832:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(26);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(24);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(Int64(v3)+16);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+8);
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3858;
    D.Enter(35,D.Frame^);
    Exit;
  B3858:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3901); goto B3901 end end else begin D.Step(3861); goto B3861 end;
  B3861:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Check(D.Frame^+11);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    PC := 3879;
    D.Enter(41,D.Frame^);
    Exit;
  B3879:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3901); goto B3901 end end else begin D.Step(3884); goto B3884 end;
  B3884:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+12)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 3893;
    D.Enter(39,D.Frame^);
    Exit;
  B3893:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3901); goto B3901 end end else begin D.Step(3896); goto B3896 end;
  B3896:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(3901); goto B3901 end;
  B3901:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3910); goto B3910 end else begin D.Step(3903); goto B3903 end;
  B3903:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3909;
    D.Invoke(D.Target(8),5);
    Exit;
  B3909:
    D.ReturnFrame();
    Exit;
  B3910:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(3922); goto B3922 end else begin D.Step(3916); goto B3916 end;
  B3916:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 63;
    begin D.Step(3927); goto B3927 end;
  B3922:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3927;
    D.Enter(71,D.Frame^);
    Exit;
  B3927:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3931;
    D.Enter(58,D.Frame^);
    Exit;
  B3931:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B3932, B3959, B3962, B3965, B3971, B3974;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3932: goto B3932;
      3959: goto B3959;
      3962: goto B3962;
      3965: goto B3965;
      3971: goto B3971;
      3974: goto B3974;
    else D.Trap('invalid continuation') end;
  B3932:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(D.Frame^+8);
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 3959;
    D.Invoke(D.Target(8),1);
    Exit;
  B3959:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3965); goto B3965 end else begin D.Step(3962); goto B3962 end;
  B3962:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B3965:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3974); goto B3974 end else begin D.Step(3971); goto B3971 end;
  B3971:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B3974:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B3976, B3994, B3997, B4000, B4008, B4010, B4018, B4025, B4035, B4039, B4041, B4045, B4047, B4049, B4052, B4057, B4062;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3976: goto B3976;
      3994: goto B3994;
      3997: goto B3997;
      4000: goto B4000;
      4008: goto B4008;
      4010: goto B4010;
      4018: goto B4018;
      4025: goto B4025;
      4035: goto B4035;
      4039: goto B4039;
      4041: goto B4041;
      4045: goto B4045;
      4047: goto B4047;
      4049: goto B4049;
      4052: goto B4052;
      4057: goto B4057;
      4062: goto B4062;
    else D.Trap('invalid continuation') end;
  B3976:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(17);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(3997); goto B3997 end else begin D.Step(3994); goto B3994 end;
  B3994:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B3997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4010); goto B4010 end else begin D.Step(4000); goto B4000 end;
  B4000:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(v5);
    PC := 4008;
    D.Enter(33,D.Frame^);
    Exit;
  B4008:
    begin D.Step(4018); goto B4018 end;
  B4010:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(v5);
    PC := 4018;
    D.Enter(33,D.Frame^);
    Exit;
  B4018:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4025;
    D.Enter(55,D.Frame^);
    Exit;
  B4025:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4035;
    D.Invoke(D.Target(8),4);
    Exit;
  B4035:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=0 then begin D.Step(4041); goto B4041 end else begin D.Step(4039); goto B4039 end;
  B4039:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4041:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4047); goto B4047 end end else begin D.Step(4045); goto B4045 end;
  B4045:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(4047); goto B4047 end;
  B4047:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4052); goto B4052 end else begin D.Step(4049); goto B4049 end;
  B4049:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B4052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4057;
    D.Enter(73,D.Frame^);
    Exit;
  B4057:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    PC := 4062;
    D.Enter(44,D.Frame^);
    Exit;
  B4062:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B4064, B4075;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4064: goto B4064;
      4075: goto B4075;
    else D.Trap('invalid continuation') end;
  B4064:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 4075;
    D.Enter(74,D.Frame^);
    Exit;
  B4075:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B4076, B4091;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4076: goto B4076;
      4091: goto B4091;
    else D.Trap('invalid continuation') end;
  B4076:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (8));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 4091;
    D.Enter(32,D.Frame^);
    Exit;
  B4091:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B4094, B4116, B4121, B4122, B4133, B4144, B4147, B4155;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4094: goto B4094;
      4116: goto B4116;
      4121: goto B4121;
      4122: goto B4122;
      4133: goto B4133;
      4144: goto B4144;
      4147: goto B4147;
      4155: goto B4155;
    else D.Trap('invalid continuation') end;
  B4094:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+10);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 4116;
    D.Invoke(D.Target(4),6);
    Exit;
  B4116:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4122); goto B4122 end else begin D.Step(4121); goto B4121 end;
  B4121:
    D.ReturnFrame();
    Exit;
  B4122:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4133;
    D.Invoke(D.Target(8),2);
    Exit;
  B4133:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(4147); goto B4147 end else begin D.Step(4144); goto B4144 end;
  B4144:
    D.Trap('TRAP 72');
    Exit;
  B4147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4155;
    D.Invoke(D.Target(8),6);
    Exit;
  B4155:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B4156, B4172, B4175, B4193, B4198, B4203, B4205, B4211, B4212, B4218, B4223, B4229, B4234;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4156: goto B4156;
      4172: goto B4172;
      4175: goto B4175;
      4193: goto B4193;
      4198: goto B4198;
      4203: goto B4203;
      4205: goto B4205;
      4211: goto B4211;
      4212: goto B4212;
      4218: goto B4218;
      4223: goto B4223;
      4229: goto B4229;
      4234: goto B4234;
    else D.Trap('invalid continuation') end;
  B4156:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4172;
    D.Enter(35,D.Frame^);
    Exit;
  B4172:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4203); goto B4203 end end else begin D.Step(4175); goto B4175 end;
  B4175:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Check(D.Frame^+11);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    PC := 4193;
    D.Enter(41,D.Frame^);
    Exit;
  B4193:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4203); goto B4203 end end else begin D.Step(4198); goto B4198 end;
  B4198:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(4203); goto B4203 end;
  B4203:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4212); goto B4212 end else begin D.Step(4205); goto B4205 end;
  B4205:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4211;
    D.Invoke(D.Target(8),5);
    Exit;
  B4211:
    D.ReturnFrame();
    Exit;
  B4212:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(4223); goto B4223 end else begin D.Step(4218); goto B4218 end;
  B4218:
    D.Words[D.Check(D.Frame^+9)] := 63;
    begin D.Step(4229); goto B4229 end;
  B4223:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4229;
    D.Enter(75,D.Frame^);
    Exit;
  B4229:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4234;
    D.Enter(76,D.Frame^);
    Exit;
  B4234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B4235, B4245, B4256, B4265, B4276;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4235: goto B4235;
      4245: goto B4245;
      4256: goto B4256;
      4265: goto B4265;
      4276: goto B4276;
    else D.Trap('invalid continuation') end;
  B4235:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4245;
    D.Enter(34,D.Frame^);
    Exit;
  B4245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 4256;
    D.Enter(42,D.Frame^);
    Exit;
  B4256:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4265;
    D.Enter(34,D.Frame^);
    Exit;
  B4265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 4276;
    D.Enter(42,D.Frame^);
    Exit;
  B4276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B4291, B4311, B4314, B4322, B4329, B4339, B4343, B4345, B4349, B4351, B4353, B4356, B4361, B4366;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4291: goto B4291;
      4311: goto B4311;
      4314: goto B4314;
      4322: goto B4322;
      4329: goto B4329;
      4339: goto B4339;
      4343: goto B4343;
      4345: goto B4345;
      4349: goto B4349;
      4351: goto B4351;
      4353: goto B4353;
      4356: goto B4356;
      4361: goto B4361;
      4366: goto B4366;
    else D.Trap('invalid continuation') end;
  B4291:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(34);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(4314); goto B4314 end else begin D.Step(4311); goto B4311 end;
  B4311:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B4314:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(11);
    D.ResultWord(v5);
    PC := 4322;
    D.Enter(33,D.Frame^);
    Exit;
  B4322:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4329;
    D.Enter(78,D.Frame^);
    Exit;
  B4329:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4339;
    D.Invoke(D.Target(8),4);
    Exit;
  B4339:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(4345); goto B4345 end else begin D.Step(4343); goto B4343 end;
  B4343:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4345:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4351); goto B4351 end end else begin D.Step(4349); goto B4349 end;
  B4349:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(4351); goto B4351 end;
  B4351:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4356); goto B4356 end else begin D.Step(4353); goto B4353 end;
  B4353:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B4356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4361;
    D.Enter(73,D.Frame^);
    Exit;
  B4361:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    PC := 4366;
    D.Enter(44,D.Frame^);
    Exit;
  B4366:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B4368, B4380, B4387, B4393, B4395, B4396, B4410, B4412, B4418, B4422, B4424, B4425, B4434, B4440, B4444, B4448, B4450, B4451, B4455, B4459, B4484, B4488, B4492, B4505, B4507, B4509, B4513, B4517, B4521, B4526, B4535, B4536, B4540, B4542;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4368: goto B4368;
      4380: goto B4380;
      4387: goto B4387;
      4393: goto B4393;
      4395: goto B4395;
      4396: goto B4396;
      4410: goto B4410;
      4412: goto B4412;
      4418: goto B4418;
      4422: goto B4422;
      4424: goto B4424;
      4425: goto B4425;
      4434: goto B4434;
      4440: goto B4440;
      4444: goto B4444;
      4448: goto B4448;
      4450: goto B4450;
      4451: goto B4451;
      4455: goto B4455;
      4459: goto B4459;
      4484: goto B4484;
      4488: goto B4488;
      4492: goto B4492;
      4505: goto B4505;
      4507: goto B4507;
      4509: goto B4509;
      4513: goto B4513;
      4517: goto B4517;
      4521: goto B4521;
      4526: goto B4526;
      4535: goto B4535;
      4536: goto B4536;
      4540: goto B4540;
      4542: goto B4542;
    else D.Trap('invalid continuation') end;
  B4368:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 4380;
    D.Enter(25,D.Frame^);
    Exit;
  B4380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4387;
    D.Enter(28,D.Frame^);
    Exit;
  B4387:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(4396); goto B4396 end else begin D.Step(4393); goto B4393 end;
  B4393:
    PC := 4395;
    D.Enter(26,D.Frame^);
    Exit;
  B4395:
    D.ReturnFrame();
    Exit;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 4410;
    D.Invoke(D.Target(1),11);
    Exit;
  B4410:
    PC := 4412;
    D.Enter(30,D.Frame^);
    Exit;
  B4412:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(4425); goto B4425 end else begin D.Step(4418); goto B4418 end;
  B4418:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4422;
    D.Enter(29,D.Frame^);
    Exit;
  B4422:
    PC := 4424;
    D.Enter(26,D.Frame^);
    Exit;
  B4424:
    D.ReturnFrame();
    Exit;
  B4425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+16);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4434;
    D.Enter(28,D.Frame^);
    Exit;
  B4434:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(4451); goto B4451 end else begin D.Step(4440); goto B4440 end;
  B4440:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4444;
    D.Enter(29,D.Frame^);
    Exit;
  B4444:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4448;
    D.Enter(29,D.Frame^);
    Exit;
  B4448:
    PC := 4450;
    D.Enter(26,D.Frame^);
    Exit;
  B4450:
    D.ReturnFrame();
    Exit;
  B4451:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4455;
    D.Invoke(D.Target(1),3);
    Exit;
  B4455:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(4492); goto B4492 end else begin D.Step(4459); goto B4459 end;
  B4459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    D.Words[D.Check(Int64(v2)+2)] := v5;
    D.Words[D.Check(Int64(v2)+1)] := 31;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(Int64(v7)+24);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 4484;
    D.Invoke(D.Target(1),18);
    Exit;
  B4484:
    D.Release(3);
    PC := 4488;
    D.Enter(30,D.Frame^);
    Exit;
  B4488:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(4509); goto B4509 end;
  B4492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+24);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 4505;
    D.Invoke(D.Target(1),23);
    Exit;
  B4505:
    PC := 4507;
    D.Enter(30,D.Frame^);
    Exit;
  B4507:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(4509); goto B4509 end;
  B4509:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4513;
    D.Enter(29,D.Frame^);
    Exit;
  B4513:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 4517;
    D.Enter(29,D.Frame^);
    Exit;
  B4517:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4536); goto B4536 end else begin D.Step(4521); goto B4521 end;
  B4521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4536); goto B4536 end else begin D.Step(4526); goto B4526 end;
  B4526:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (8));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4535;
    D.Invoke(D.Target(1),24);
    Exit;
  B4535:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(4536); goto B4536 end;
  B4536:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4540;
    D.Enter(29,D.Frame^);
    Exit;
  B4540:
    PC := 4542;
    D.Enter(26,D.Frame^);
    Exit;
  B4542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B4543, B4561, B4564, B4582, B4587, B4596, B4599, B4617, B4622, B4627, B4629, B4635, B4636, B4642, B4646, B4648, B4653, B4658, B4663;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4543: goto B4543;
      4561: goto B4561;
      4564: goto B4564;
      4582: goto B4582;
      4587: goto B4587;
      4596: goto B4596;
      4599: goto B4599;
      4617: goto B4617;
      4622: goto B4622;
      4627: goto B4627;
      4629: goto B4629;
      4635: goto B4635;
      4636: goto B4636;
      4642: goto B4642;
      4646: goto B4646;
      4648: goto B4648;
      4653: goto B4653;
      4658: goto B4658;
      4663: goto B4663;
    else D.Trap('invalid continuation') end;
  B4543:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(D.Frame^+7);
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4561;
    D.Enter(35,D.Frame^);
    Exit;
  B4561:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4627); goto B4627 end end else begin D.Step(4564); goto B4564 end;
  B4564:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Check(D.Frame^+10);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    PC := 4582;
    D.Enter(41,D.Frame^);
    Exit;
  B4582:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4627); goto B4627 end end else begin D.Step(4587); goto B4587 end;
  B4587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4596;
    D.Enter(35,D.Frame^);
    Exit;
  B4596:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4627); goto B4627 end end else begin D.Step(4599); goto B4599 end;
  B4599:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(Int64(v5)+24);
    v7 := D.Check(D.Frame^+11);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    PC := 4617;
    D.Enter(41,D.Frame^);
    Exit;
  B4617:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4627); goto B4627 end end else begin D.Step(4622); goto B4622 end;
  B4622:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(4627); goto B4627 end;
  B4627:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4636); goto B4636 end else begin D.Step(4629); goto B4629 end;
  B4629:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4635;
    D.Invoke(D.Target(8),5);
    Exit;
  B4635:
    D.ReturnFrame();
    Exit;
  B4636:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4646); goto B4646 end end else begin D.Step(4642); goto B4642 end;
  B4642:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 32);
    D.ResultWord(v2);
    begin D.Step(4646); goto B4646 end;
  B4646:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4653); goto B4653 end else begin D.Step(4648); goto B4648 end;
  B4648:
    D.Words[D.Check(D.Frame^+8)] := 63;
    begin D.Step(4658); goto B4658 end;
  B4653:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4658;
    D.Enter(79,D.Frame^);
    Exit;
  B4658:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4663;
    D.Enter(76,D.Frame^);
    Exit;
  B4663:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B4664, B4674, B4683, B4694;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4664: goto B4664;
      4674: goto B4674;
      4683: goto B4683;
      4694: goto B4694;
    else D.Trap('invalid continuation') end;
  B4664:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4674;
    D.Enter(34,D.Frame^);
    Exit;
  B4674:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4683;
    D.Enter(34,D.Frame^);
    Exit;
  B4683:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 4694;
    D.Enter(42,D.Frame^);
    Exit;
  B4694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B4709, B4729, B4732, B4740, B4747, B4757, B4761, B4763, B4767, B4769, B4771, B4774, B4779, B4784;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4709: goto B4709;
      4729: goto B4729;
      4732: goto B4732;
      4740: goto B4740;
      4747: goto B4747;
      4757: goto B4757;
      4761: goto B4761;
      4763: goto B4763;
      4767: goto B4767;
      4769: goto B4769;
      4771: goto B4771;
      4774: goto B4774;
      4779: goto B4779;
      4784: goto B4784;
    else D.Trap('invalid continuation') end;
  B4709:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(26);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(4732); goto B4732 end else begin D.Step(4729); goto B4729 end;
  B4729:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B4732:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(v5);
    PC := 4740;
    D.Enter(33,D.Frame^);
    Exit;
  B4740:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4747;
    D.Enter(81,D.Frame^);
    Exit;
  B4747:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4757;
    D.Invoke(D.Target(8),4);
    Exit;
  B4757:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(4763); goto B4763 end else begin D.Step(4761); goto B4761 end;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4763:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4769); goto B4769 end end else begin D.Step(4767); goto B4767 end;
  B4767:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(4769); goto B4769 end;
  B4769:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4774); goto B4774 end else begin D.Step(4771); goto B4771 end;
  B4771:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B4774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4779;
    D.Enter(73,D.Frame^);
    Exit;
  B4779:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    PC := 4784;
    D.Enter(44,D.Frame^);
    Exit;
  B4784:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B4786, B4796, B4803, B4809, B4811, B4812, B4821, B4827, B4831, B4833, B4834, B4847, B4849, B4855, B4859, B4861;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4786: goto B4786;
      4796: goto B4796;
      4803: goto B4803;
      4809: goto B4809;
      4811: goto B4811;
      4812: goto B4812;
      4821: goto B4821;
      4827: goto B4827;
      4831: goto B4831;
      4833: goto B4833;
      4834: goto B4834;
      4847: goto B4847;
      4849: goto B4849;
      4855: goto B4855;
      4859: goto B4859;
      4861: goto B4861;
    else D.Trap('invalid continuation') end;
  B4786:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    PC := 4796;
    D.Enter(25,D.Frame^);
    Exit;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4803;
    D.Enter(28,D.Frame^);
    Exit;
  B4803:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(4812); goto B4812 end else begin D.Step(4809); goto B4809 end;
  B4809:
    PC := 4811;
    D.Enter(26,D.Frame^);
    Exit;
  B4811:
    D.ReturnFrame();
    Exit;
  B4812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4821;
    D.Enter(28,D.Frame^);
    Exit;
  B4821:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(4834); goto B4834 end else begin D.Step(4827); goto B4827 end;
  B4827:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 4831;
    D.Enter(29,D.Frame^);
    Exit;
  B4831:
    PC := 4833;
    D.Enter(26,D.Frame^);
    Exit;
  B4833:
    D.ReturnFrame();
    Exit;
  B4834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 4847;
    D.Invoke(D.Target(1),23);
    Exit;
  B4847:
    PC := 4849;
    D.Enter(30,D.Frame^);
    Exit;
  B4849:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    PC := 4855;
    D.Enter(29,D.Frame^);
    Exit;
  B4855:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 4859;
    D.Enter(29,D.Frame^);
    Exit;
  B4859:
    PC := 4861;
    D.Enter(26,D.Frame^);
    Exit;
  B4861:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B4862, B4880, B4883, B4892, B4895, B4913, B4918, B4923, B4925, B4931, B4932, B4938, B4943, B4948, B4953;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4862: goto B4862;
      4880: goto B4880;
      4883: goto B4883;
      4892: goto B4892;
      4895: goto B4895;
      4913: goto B4913;
      4918: goto B4918;
      4923: goto B4923;
      4925: goto B4925;
      4931: goto B4931;
      4932: goto B4932;
      4938: goto B4938;
      4943: goto B4943;
      4948: goto B4948;
      4953: goto B4953;
    else D.Trap('invalid continuation') end;
  B4862:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(24);
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(D.Frame^+7);
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4880;
    D.Enter(35,D.Frame^);
    Exit;
  B4880:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4923); goto B4923 end end else begin D.Step(4883); goto B4883 end;
  B4883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4892;
    D.Enter(35,D.Frame^);
    Exit;
  B4892:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4923); goto B4923 end end else begin D.Step(4895); goto B4895 end;
  B4895:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(Int64(v5)+16);
    v7 := D.Check(D.Frame^+10);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    PC := 4913;
    D.Enter(41,D.Frame^);
    Exit;
  B4913:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4923); goto B4923 end end else begin D.Step(4918); goto B4918 end;
  B4918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(4923); goto B4923 end;
  B4923:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4932); goto B4932 end else begin D.Step(4925); goto B4925 end;
  B4925:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4931;
    D.Invoke(D.Target(8),5);
    Exit;
  B4931:
    D.ReturnFrame();
    Exit;
  B4932:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(4943); goto B4943 end else begin D.Step(4938); goto B4938 end;
  B4938:
    D.Words[D.Check(D.Frame^+8)] := 63;
    begin D.Step(4948); goto B4948 end;
  B4943:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4948;
    D.Enter(82,D.Frame^);
    Exit;
  B4948:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4953;
    D.Enter(76,D.Frame^);
    Exit;
  B4953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B4954;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4954: goto B4954;
    else D.Trap('invalid continuation') end;
  B4954:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B4962, B4973;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4962: goto B4962;
      4973: goto B4973;
    else D.Trap('invalid continuation') end;
  B4962:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 4973;
    D.Enter(70,D.Frame^);
    Exit;
  B4973:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B4974, B4985;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4974: goto B4974;
      4985: goto B4985;
    else D.Trap('invalid continuation') end;
  B4974:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 4985;
    D.Enter(74,D.Frame^);
    Exit;
  B4985:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B4986, B4996, B5006, B5015;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4986: goto B4986;
      4996: goto B4996;
      5006: goto B5006;
      5015: goto B5015;
    else D.Trap('invalid continuation') end;
  B4986:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4996;
    D.Enter(34,D.Frame^);
    Exit;
  B4996:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 5006;
    D.Enter(36,D.Frame^);
    Exit;
  B5006:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5015;
    D.Invoke(D.Target(8),2);
    Exit;
  B5015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B5030, B5038, B5041, B5043, B5052, B5055, B5057, B5067, B5070, B5072, B5081, B5084, B5086;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5030: goto B5030;
      5038: goto B5038;
      5041: goto B5041;
      5043: goto B5043;
      5052: goto B5052;
      5055: goto B5055;
      5057: goto B5057;
      5067: goto B5067;
      5070: goto B5070;
      5072: goto B5072;
      5081: goto B5081;
      5084: goto B5084;
      5086: goto B5086;
    else D.Trap('invalid continuation') end;
  B5030:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5038;
    D.Invoke(D.Target(8),1);
    Exit;
  B5038:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5043); goto B5043 end else begin D.Step(5041); goto B5041 end;
  B5041:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5043:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5052;
    D.Invoke(D.Target(8),1);
    Exit;
  B5052:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5057); goto B5057 end else begin D.Step(5055); goto B5055 end;
  B5055:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5057:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 5067;
    D.Enter(40,D.Frame^);
    Exit;
  B5067:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5072); goto B5072 end else begin D.Step(5070); goto B5070 end;
  B5070:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5072:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (10));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 5081;
    D.Enter(37,D.Frame^);
    Exit;
  B5081:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5086); goto B5086 end else begin D.Step(5084); goto B5084 end;
  B5084:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5086:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B5088, B5098, B5107, B5110, B5113, B5117, B5119, B5127, B5130, B5133;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5088: goto B5088;
      5098: goto B5098;
      5107: goto B5107;
      5110: goto B5110;
      5113: goto B5113;
      5117: goto B5117;
      5119: goto B5119;
      5127: goto B5127;
      5130: goto B5130;
      5133: goto B5133;
    else D.Trap('invalid continuation') end;
  B5088:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(5098); goto B5098 end;
  B5098:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+4);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5107;
    D.Invoke(D.Target(8),1);
    Exit;
  B5107:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5113); goto B5113 end else begin D.Step(5110); goto B5110 end;
  B5110:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5113:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5119); goto B5119 end else begin D.Step(5117); goto B5117 end;
  B5117:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5119:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5127;
    D.Enter(86,v5);
    Exit;
  B5127:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5133); goto B5133 end else begin D.Step(5130); goto B5130 end;
  B5130:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5133:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5098); goto B5098 end;
  end;
  procedure Routine88;
  label B5138, B5151, B5163, B5166, B5168, B5173, B5175, B5191, B5194, B5196, B5205;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5138: goto B5138;
      5151: goto B5151;
      5163: goto B5163;
      5166: goto B5166;
      5168: goto B5168;
      5173: goto B5173;
      5175: goto B5175;
      5191: goto B5191;
      5194: goto B5194;
      5196: goto B5196;
      5205: goto B5205;
    else D.Trap('invalid continuation') end;
  B5138:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5205); goto B5205 end else begin D.Step(5151); goto B5151 end;
  B5151:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    v7 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5163;
    D.Invoke(D.Target(8),1);
    Exit;
  B5163:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5168); goto B5168 end else begin D.Step(5166); goto B5166 end;
  B5166:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5168:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(5175); goto B5175 end else begin D.Step(5173); goto B5173 end;
  B5173:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5175:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v7)+Int64(v8)*11);
    v11 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 5191;
    D.Enter(86,v11);
    Exit;
  B5191:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5196); goto B5196 end else begin D.Step(5194); goto B5194 end;
  B5194:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5196:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5151); goto B5151 end else begin D.Step(5205); goto B5205 end;
  B5205:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B5207, B5234, B5237, B5240, B5244, B5246, B5251, B5257, B5260, B5276, B5282, B5285, B5292, B5295, B5304, B5307, B5316, B5319, B5322, B5325, B5327, B5331, B5333, B5345, B5348;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5207: goto B5207;
      5234: goto B5234;
      5237: goto B5237;
      5240: goto B5240;
      5244: goto B5244;
      5246: goto B5246;
      5251: goto B5251;
      5257: goto B5257;
      5260: goto B5260;
      5276: goto B5276;
      5282: goto B5282;
      5285: goto B5285;
      5292: goto B5292;
      5295: goto B5295;
      5304: goto B5304;
      5307: goto B5307;
      5316: goto B5316;
      5319: goto B5319;
      5322: goto B5322;
      5325: goto B5325;
      5327: goto B5327;
      5331: goto B5331;
      5333: goto B5333;
      5345: goto B5345;
      5348: goto B5348;
    else D.Trap('invalid continuation') end;
  B5207:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Check(D.Frame^+6);
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 5234;
    D.Invoke(D.Target(8),1);
    Exit;
  B5234:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5240); goto B5240 end else begin D.Step(5237); goto B5237 end;
  B5237:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B5240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(5246); goto B5246 end else begin D.Step(5244); goto B5244 end;
  B5244:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5251;
    D.Enter(87,D.Frame^);
    Exit;
  B5251:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5260); goto B5260 end else begin D.Step(5257); goto B5257 end;
  B5257:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B5260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(44);
    PC := 5276;
    D.Invoke(D.Target(4),6);
    Exit;
  B5276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5285); goto B5285 end else begin D.Step(5282); goto B5282 end;
  B5282:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B5285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5292;
    D.Enter(88,D.Frame^);
    Exit;
  B5292:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5331); goto B5331 end end else begin D.Step(5295); goto B5295 end;
  B5295:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5304;
    D.Invoke(D.Target(8),1);
    Exit;
  B5304:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5331); goto B5331 end end else begin D.Step(5307); goto B5307 end;
  B5307:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5316;
    D.Invoke(D.Target(8),1);
    Exit;
  B5316:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5331); goto B5331 end end else begin D.Step(5319); goto B5319 end;
  B5319:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(5325); goto B5325 end end else begin D.Step(5322); goto B5322 end;
  B5322:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 1);
    D.ResultWord(v2);
    begin D.Step(5325); goto B5325 end;
  B5325:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5331); goto B5331 end end else begin D.Step(5327); goto B5327 end;
  B5327:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(5331); goto B5331 end;
  B5331:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5348); goto B5348 end else begin D.Step(5333); goto B5333 end;
  B5333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(44);
    PC := 5345;
    D.Invoke(D.Target(4),6);
    Exit;
  B5345:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B5348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B5353, B5375, B5378, B5383, B5386, B5395, B5401, B5411, B5415, B5417, B5421, B5423, B5425, B5428, B5433, B5438;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5353: goto B5353;
      5375: goto B5375;
      5378: goto B5378;
      5383: goto B5383;
      5386: goto B5386;
      5395: goto B5395;
      5401: goto B5401;
      5411: goto B5411;
      5415: goto B5415;
      5417: goto B5417;
      5421: goto B5421;
      5423: goto B5423;
      5425: goto B5425;
      5428: goto B5428;
      5433: goto B5433;
      5438: goto B5438;
    else D.Trap('invalid continuation') end;
  B5353:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := Ord(v8 > 8192);
    if v9=0 then begin D.Step(5378); goto B5378 end else begin D.Step(5375); goto B5375 end;
  B5375:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B5378:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5386); goto B5386 end else begin D.Step(5383); goto B5383 end;
  B5383:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B5386:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(16);
    D.ResultWord(v5);
    PC := 5395;
    D.Enter(33,D.Frame^);
    Exit;
  B5395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5401;
    D.Enter(84,D.Frame^);
    Exit;
  B5401:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5411;
    D.Invoke(D.Target(8),4);
    Exit;
  B5411:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(5417); goto B5417 end else begin D.Step(5415); goto B5415 end;
  B5415:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5417:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5423); goto B5423 end end else begin D.Step(5421); goto B5421 end;
  B5421:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(5423); goto B5423 end;
  B5423:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5428); goto B5428 end else begin D.Step(5425); goto B5425 end;
  B5425:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B5428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5433;
    D.Enter(85,D.Frame^);
    Exit;
  B5433:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    PC := 5438;
    D.Enter(44,D.Frame^);
    Exit;
  B5438:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B5440, B5462, B5466, B5468, B5472, B5475, B5479, B5482, B5489, B5505, B5511, B5515, B5518, B5520, B5530, B5533, B5537, B5540, B5550, B5552;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5440: goto B5440;
      5462: goto B5462;
      5466: goto B5466;
      5468: goto B5468;
      5472: goto B5472;
      5475: goto B5475;
      5479: goto B5479;
      5482: goto B5482;
      5489: goto B5489;
      5505: goto B5505;
      5511: goto B5511;
      5515: goto B5515;
      5518: goto B5518;
      5520: goto B5520;
      5530: goto B5530;
      5533: goto B5533;
      5537: goto B5537;
      5540: goto B5540;
      5550: goto B5550;
      5552: goto B5552;
    else D.Trap('invalid continuation') end;
  B5440:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.Check(D.Frame^+6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5462;
    D.Enter(28,D.Frame^);
    Exit;
  B5462:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(5468); goto B5468 end else begin D.Step(5466); goto B5466 end;
  B5466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5472;
    D.Invoke(D.Target(1),3);
    Exit;
  B5472:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5482); goto B5482 end else begin D.Step(5475); goto B5475 end;
  B5475:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5479;
    D.Enter(29,D.Frame^);
    Exit;
  B5479:
    D.ResultWord(20);
    D.ReturnFrame();
    Exit;
  B5482:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 5489;
    D.Invoke(D.Target(1),1);
    Exit;
  B5489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := SarLongInt(v4,6 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(64);
    PC := 5505;
    D.Invoke(D.Target(4),6);
    Exit;
  B5505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5518); goto B5518 end else begin D.Step(5511); goto B5511 end;
  B5511:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5515;
    D.Enter(29,D.Frame^);
    Exit;
  B5515:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5518:
    PC := 5520;
    D.Enter(25,D.Frame^);
    Exit;
  B5520:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 5530;
    D.Invoke(D.Target(1),20);
    Exit;
  B5530:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 5533;
    D.Enter(26,D.Frame^);
    Exit;
  B5533:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5537;
    D.Enter(29,D.Frame^);
    Exit;
  B5537:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(5552); goto B5552 end else begin D.Step(5540); goto B5540 end;
  B5540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(64);
    PC := 5550;
    D.Invoke(D.Target(4),6);
    Exit;
  B5550:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B5552:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B5554, B5563, B5566, B5573, B5593, B5600, B5616, B5618;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5554: goto B5554;
      5563: goto B5563;
      5566: goto B5566;
      5573: goto B5573;
      5593: goto B5593;
      5600: goto B5600;
      5616: goto B5616;
      5618: goto B5618;
    else D.Trap('invalid continuation') end;
  B5554:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5566); goto B5566 end else begin D.Step(5563); goto B5563 end;
  B5563:
    D.Trap('TRAP 72');
    Exit;
  B5566:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5618); goto B5618 end else begin D.Step(5573); goto B5573 end;
  B5573:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := v9 and (22);
    if v10=0 then begin D.Step(5566); goto B5566 end else begin D.Step(5593); goto B5593 end;
  B5593:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5566); goto B5566 end else begin D.Step(5600); goto B5600 end;
  B5600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(31);
    PC := 5616;
    D.Invoke(D.Target(7),3);
    Exit;
  B5616:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5618:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B5620, B5639, B5643, B5645, B5655, B5673, B5678, B5683, B5694, B5708, B5722, B5728, B5738, B5741, B5756, B5791, B5796, B5799, B5825, B5835;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      5620: goto B5620;
      5639: goto B5639;
      5643: goto B5643;
      5645: goto B5645;
      5655: goto B5655;
      5673: goto B5673;
      5678: goto B5678;
      5683: goto B5683;
      5694: goto B5694;
      5708: goto B5708;
      5722: goto B5722;
      5728: goto B5728;
      5738: goto B5738;
      5741: goto B5741;
      5756: goto B5756;
      5791: goto B5791;
      5796: goto B5796;
      5799: goto B5799;
      5825: goto B5825;
      5835: goto B5835;
    else D.Trap('invalid continuation') end;
  B5620:
    D.SaveValues();
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+14)] := v2;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5639;
    D.Enter(89,D.Frame^);
    Exit;
  B5639:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(5645); goto B5645 end else begin D.Step(5643); goto B5643 end;
  B5643:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5645:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    begin D.Step(5655); goto B5655 end;
  B5655:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Check(D.Frame^+15);
    v7 := D.Check(D.Frame^+17);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5673;
    D.Enter(90,D.Frame^);
    Exit;
  B5673:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5683); goto B5683 end else begin D.Step(5678); goto B5678 end;
  B5678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5708); goto B5708 end;
  B5683:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+44);
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(5708); goto B5708 end else begin D.Step(5694); goto B5694 end;
  B5694:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+44);
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+13)] := v5;
    begin D.Step(5655); goto B5655 end;
  B5708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(44);
    PC := 5722;
    D.Invoke(D.Target(4),6);
    Exit;
  B5722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5741); goto B5741 end else begin D.Step(5728); goto B5728 end;
  B5728:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(64);
    PC := 5738;
    D.Invoke(D.Target(4),6);
    Exit;
  B5738:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5741:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5825); goto B5825 end else begin D.Step(5756); goto B5756 end;
  B5756:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Check(Int64(v8)+Int64(v6)*11);
    v10 := LongInt(Int64(v9) + (2));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+16)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Check(Int64(v14)+Int64(v12)*11);
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+16)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Check(Int64(v19)+Int64(v17)*11);
    v21 := LongInt(Int64(v20) + (1));
    D.ResultWord(v4);
    D.ResultWord(v10);
    D.ResultWord(31);
    D.ResultWord(v15);
    D.ResultWord(v21);
    PC := 5791;
    D.Enter(90,D.Frame^);
    Exit;
  B5791:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5799); goto B5799 end else begin D.Step(5796); goto B5796 end;
  B5796:
    D.Trap('TRAP 72');
    Exit;
  B5799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*11);
    v6 := LongInt(Int64(v5) + (10));
    D.Words[D.Check(D.Frame^+18)] := v6;
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+16)] := v9;
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(5756); goto B5756 end else begin D.Step(5825); goto B5825 end;
  B5825:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(64);
    PC := 5835;
    D.Invoke(D.Target(4),6);
    Exit;
  B5835:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B5837, B5853, B5856, B5858, B5868, B5871, B5873, B5883, B5886, B5888, B5894, B5900, B5902, B5904;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5837: goto B5837;
      5853: goto B5853;
      5856: goto B5856;
      5858: goto B5858;
      5868: goto B5868;
      5871: goto B5871;
      5873: goto B5873;
      5883: goto B5883;
      5886: goto B5886;
      5888: goto B5888;
      5894: goto B5894;
      5900: goto B5900;
      5902: goto B5902;
      5904: goto B5904;
    else D.Trap('invalid continuation') end;
  B5837:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Check(D.Frame^+7);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5853;
    D.Enter(35,D.Frame^);
    Exit;
  B5853:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5858); goto B5858 end else begin D.Step(5856); goto B5856 end;
  B5856:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5858:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 5868;
    D.Enter(37,D.Frame^);
    Exit;
  B5868:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5873); goto B5873 end else begin D.Step(5871); goto B5871 end;
  B5871:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5873:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5883;
    D.Invoke(D.Target(8),1);
    Exit;
  B5883:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5888); goto B5888 end else begin D.Step(5886); goto B5886 end;
  B5886:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5900); goto B5900 end end else begin D.Step(5894); goto B5894 end;
  B5894:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord(v1 <> v4);
    D.ResultWord(v5);
    begin D.Step(5900); goto B5900 end;
  B5900:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5904); goto B5904 end else begin D.Step(5902); goto B5902 end;
  B5902:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5904:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B5906, B5919, B5920, B5924, B5943, B5945, B5958, B5963, B5964, B5974, B5978, B5987, B5995, B6009, B6023, B6039, B6054, B6063, B6071, B6074, B6082, B6084, B6092, B6103, B6106, B6115;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5906: goto B5906;
      5919: goto B5919;
      5920: goto B5920;
      5924: goto B5924;
      5943: goto B5943;
      5945: goto B5945;
      5958: goto B5958;
      5963: goto B5963;
      5964: goto B5964;
      5974: goto B5974;
      5978: goto B5978;
      5987: goto B5987;
      5995: goto B5995;
      6009: goto B6009;
      6023: goto B6023;
      6039: goto B6039;
      6054: goto B6054;
      6063: goto B6063;
      6071: goto B6071;
      6074: goto B6074;
      6082: goto B6082;
      6084: goto B6084;
      6092: goto B6092;
      6103: goto B6103;
      6106: goto B6106;
      6115: goto B6115;
    else D.Trap('invalid continuation') end;
  B5906:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5920); goto B5920 end else begin D.Step(5919); goto B5919 end;
  B5919:
    D.ReturnFrame();
    Exit;
  B5920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5945); goto B5945 end else begin D.Step(5924); goto B5924 end;
  B5924:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) * (13));
    v7 := LongInt(Int64(v6) + (3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 5943;
    D.Invoke(D.Target(4),6);
    Exit;
  B5943:
    begin D.Step(5958); goto B5958 end;
  B5945:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 5958;
    D.Invoke(D.Target(4),6);
    Exit;
  B5958:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5964); goto B5964 end else begin D.Step(5963); goto B5963 end;
  B5963:
    D.ReturnFrame();
    Exit;
  B5964:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5974;
    D.Invoke(D.Target(8),2);
    Exit;
  B5974:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6092); goto B6092 end else begin D.Step(5978); goto B5978 end;
  B5978:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6063); goto B6063 end else begin D.Step(5987); goto B5987 end;
  B5987:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5995;
    D.Invoke(D.Target(8),2);
    Exit;
  B5995:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v5)*11);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 6009;
    D.Invoke(D.Target(8),2);
    Exit;
  B6009:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v5)*11);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 6023;
    D.Invoke(D.Target(8),2);
    Exit;
  B6023:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v5)*11);
    v8 := LongInt(Int64(v7) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(31);
    PC := 6039;
    D.Enter(42,D.Frame^);
    Exit;
  B6039:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v5)*11);
    v8 := LongInt(Int64(v7) + (10));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(3);
    PC := 6054;
    D.Enter(36,D.Frame^);
    Exit;
  B6054:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5987); goto B5987 end else begin D.Step(6063); goto B6063 end;
  B6063:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 6071;
    D.Invoke(D.Target(8),2);
    Exit;
  B6071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6084); goto B6084 end else begin D.Step(6074); goto B6074 end;
  B6074:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6082;
    D.Invoke(D.Target(8),2);
    Exit;
  B6082:
    begin D.Step(6092); goto B6092 end;
  B6084:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 6092;
    D.Invoke(D.Target(8),2);
    Exit;
  B6092:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(6106); goto B6106 end else begin D.Step(6103); goto B6103 end;
  B6103:
    D.Trap('TRAP 72');
    Exit;
  B6106:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6115;
    D.Invoke(D.Target(8),6);
    Exit;
  B6115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B6116, B6140, B6143, B6149, B6150, B6174, B6181, B6191;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6116: goto B6116;
      6140: goto B6140;
      6143: goto B6143;
      6149: goto B6149;
      6150: goto B6150;
      6174: goto B6174;
      6181: goto B6181;
      6191: goto B6191;
    else D.Trap('invalid continuation') end;
  B6116:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Check(D.Frame^+9);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 6140;
    D.Enter(93,D.Frame^);
    Exit;
  B6140:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6150); goto B6150 end else begin D.Step(6143); goto B6143 end;
  B6143:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6149;
    D.Invoke(D.Target(8),5);
    Exit;
  B6149:
    D.ReturnFrame();
    Exit;
  B6150:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Check(D.Frame^+11);
    v3 := D.Check(D.Frame^+12);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Check(D.Frame^+11);
    v10 := D.Check(D.Frame^+14);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 6174;
    D.Enter(91,D.Frame^);
    Exit;
  B6174:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6181;
    D.Enter(94,D.Frame^);
    Exit;
  B6181:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(44);
    PC := 6191;
    D.Invoke(D.Target(4),6);
    Exit;
  B6191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B6192, B6221, B6224, B6227, B6231, B6233, B6246, B6249, B6252;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      6192: goto B6192;
      6221: goto B6221;
      6224: goto B6224;
      6227: goto B6227;
      6231: goto B6231;
      6233: goto B6233;
      6246: goto B6246;
      6249: goto B6249;
      6252: goto B6252;
    else D.Trap('invalid continuation') end;
  B6192:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(D.Frame^+8);
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 6221;
    D.Invoke(D.Target(8),1);
    Exit;
  B6221:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6227); goto B6227 end else begin D.Step(6224); goto B6224 end;
  B6224:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B6227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(6233); goto B6233 end else begin D.Step(6231); goto B6231 end;
  B6231:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 6246;
    D.Enter(39,D.Frame^);
    Exit;
  B6246:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6252); goto B6252 end else begin D.Step(6249); goto B6249 end;
  B6249:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B6252:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B6254, B6287, B6297, B6301, B6303, B6307, B6309, B6311, B6314, B6319, B6324;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6254: goto B6254;
      6287: goto B6287;
      6297: goto B6297;
      6301: goto B6301;
      6303: goto B6303;
      6307: goto B6307;
      6309: goto B6309;
      6311: goto B6311;
      6314: goto B6314;
      6319: goto B6319;
      6324: goto B6324;
    else D.Trap('invalid continuation') end;
  B6254:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+2)] := 32;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+3)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(17);
    D.ResultWord(v15);
    PC := 6287;
    D.Enter(33,D.Frame^);
    Exit;
  B6287:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6297;
    D.Invoke(D.Target(8),4);
    Exit;
  B6297:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(6303); goto B6303 end else begin D.Step(6301); goto B6301 end;
  B6301:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6303:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6309); goto B6309 end end else begin D.Step(6307); goto B6307 end;
  B6307:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(6309); goto B6309 end;
  B6309:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6314); goto B6314 end else begin D.Step(6311); goto B6311 end;
  B6311:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B6314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6319;
    D.Enter(95,D.Frame^);
    Exit;
  B6319:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 6324;
    D.Enter(44,D.Frame^);
    Exit;
  B6324:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B6326, B6339, B6345, B6346, B6354, B6358, B6364, B6370, B6373, B6377, B6378, B6382;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      6326: goto B6326;
      6339: goto B6339;
      6345: goto B6345;
      6346: goto B6346;
      6354: goto B6354;
      6358: goto B6358;
      6364: goto B6364;
      6370: goto B6370;
      6373: goto B6373;
      6377: goto B6377;
      6378: goto B6378;
      6382: goto B6382;
    else D.Trap('invalid continuation') end;
  B6326:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Check(D.Frame^+6);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6339;
    D.Enter(28,D.Frame^);
    Exit;
  B6339:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(6346); goto B6346 end else begin D.Step(6345); goto B6345 end;
  B6345:
    D.ReturnFrame();
    Exit;
  B6346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6354;
    D.Invoke(D.Target(1),25);
    Exit;
  B6354:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(6378); goto B6378 end else begin D.Step(6358); goto B6358 end;
  B6358:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 162);
    if v2=0 then begin D.Step(6370); goto B6370 end else begin D.Step(6364); goto B6364 end;
  B6364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 20;
    begin D.Step(6373); goto B6373 end;
  B6370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(6373); goto B6373 end;
  B6373:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 6377;
    D.Enter(29,D.Frame^);
    Exit;
  B6377:
    D.ReturnFrame();
    Exit;
  B6378:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 6382;
    D.Enter(29,D.Frame^);
    Exit;
  B6382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 8192;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 4096;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v6,v8,kdDiv);
    D.Words[D.Check(Int64(v3)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v11,v13,kdDiv);
    D.Words[D.Check(Int64(v10)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    D.Words[D.Check(Int64(v15)+5)] := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B6411, B6438, B6441, B6447, B6448, B6455, B6461, B6462, B6466, B6471, B6484, B6486, B6499, B6504, B6505, B6516, B6521, B6534, B6545, B6548, B6556;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6411: goto B6411;
      6438: goto B6438;
      6441: goto B6441;
      6447: goto B6447;
      6448: goto B6448;
      6455: goto B6455;
      6461: goto B6461;
      6462: goto B6462;
      6466: goto B6466;
      6471: goto B6471;
      6484: goto B6484;
      6486: goto B6486;
      6499: goto B6499;
      6504: goto B6504;
      6505: goto B6505;
      6516: goto B6516;
      6521: goto B6521;
      6534: goto B6534;
      6545: goto B6545;
      6548: goto B6548;
      6556: goto B6556;
    else D.Trap('invalid continuation') end;
  B6411:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Check(D.Frame^+7);
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 6438;
    D.Enter(35,D.Frame^);
    Exit;
  B6438:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6448); goto B6448 end else begin D.Step(6441); goto B6441 end;
  B6441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6447;
    D.Invoke(D.Target(8),5);
    Exit;
  B6447:
    D.ReturnFrame();
    Exit;
  B6448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6462); goto B6462 end else begin D.Step(6455); goto B6455 end;
  B6455:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6461;
    D.Invoke(D.Target(8),5);
    Exit;
  B6461:
    D.ReturnFrame();
    Exit;
  B6462:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6466;
    D.Enter(96,D.Frame^);
    Exit;
  B6466:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6486); goto B6486 end else begin D.Step(6471); goto B6471 end;
  B6471:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(4);
    PC := 6484;
    D.Invoke(D.Target(4),6);
    Exit;
  B6484:
    begin D.Step(6499); goto B6499 end;
  B6486:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 6499;
    D.Invoke(D.Target(4),6);
    Exit;
  B6499:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6505); goto B6505 end else begin D.Step(6504); goto B6504 end;
  B6504:
    D.ReturnFrame();
    Exit;
  B6505:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6516;
    D.Invoke(D.Target(8),2);
    Exit;
  B6516:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6534); goto B6534 end else begin D.Step(6521); goto B6521 end;
  B6521:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Check(D.Frame^+14)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 6534;
    D.Enter(38,D.Frame^);
    Exit;
  B6534:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(6548); goto B6548 end else begin D.Step(6545); goto B6545 end;
  B6545:
    D.Trap('TRAP 72');
    Exit;
  B6548:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6556;
    D.Invoke(D.Target(8),6);
    Exit;
  B6556:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B6557, B6568, B6569, B6578, B6581, B6586, B6587, B6592, B6593, B6598, B6599, B6604, B6605, B6610, B6611, B6617, B6618, B6624, B6625, B6630, B6631, B6636, B6637, B6643, B6644, B6650, B6651, B6656, B6657, B6662, B6663, B6664;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6557: goto B6557;
      6568: goto B6568;
      6569: goto B6569;
      6578: goto B6578;
      6581: goto B6581;
      6586: goto B6586;
      6587: goto B6587;
      6592: goto B6592;
      6593: goto B6593;
      6598: goto B6598;
      6599: goto B6599;
      6604: goto B6604;
      6605: goto B6605;
      6610: goto B6610;
      6611: goto B6611;
      6617: goto B6617;
      6618: goto B6618;
      6624: goto B6624;
      6625: goto B6625;
      6630: goto B6630;
      6631: goto B6631;
      6636: goto B6636;
      6637: goto B6637;
      6643: goto B6643;
      6644: goto B6644;
      6650: goto B6650;
      6651: goto B6651;
      6656: goto B6656;
      6657: goto B6657;
      6662: goto B6662;
      6663: goto B6663;
      6664: goto B6664;
    else D.Trap('invalid continuation') end;
  B6557:
    D.SaveValues();
    v1 := D.Pool()+658;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Global(2);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6569); goto B6569 end else begin D.Step(6568); goto B6568 end;
  B6568:
    D.ReturnFrame();
    Exit;
  B6569:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=16));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(6663); goto B6663 end else begin D.Step(6578); goto B6578 end;
  B6578:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6581:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6586;
    D.Enter(48,D.Frame^);
    Exit;
  B6586:
    D.ReturnFrame();
    Exit;
  B6587:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6592;
    D.Enter(53,D.Frame^);
    Exit;
  B6592:
    D.ReturnFrame();
    Exit;
  B6593:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6598;
    D.Enter(59,D.Frame^);
    Exit;
  B6598:
    D.ReturnFrame();
    Exit;
  B6599:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6604;
    D.Enter(64,D.Frame^);
    Exit;
  B6604:
    D.ReturnFrame();
    Exit;
  B6605:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6610;
    D.Enter(68,D.Frame^);
    Exit;
  B6610:
    D.ReturnFrame();
    Exit;
  B6611:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 6617;
    D.Enter(72,D.Frame^);
    Exit;
  B6617:
    D.ReturnFrame();
    Exit;
  B6618:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 6624;
    D.Enter(77,D.Frame^);
    Exit;
  B6624:
    D.ReturnFrame();
    Exit;
  B6625:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6630;
    D.Enter(80,D.Frame^);
    Exit;
  B6630:
    D.ReturnFrame();
    Exit;
  B6631:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6636;
    D.Enter(83,D.Frame^);
    Exit;
  B6636:
    D.ReturnFrame();
    Exit;
  B6637:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6643;
    D.Enter(72,D.Frame^);
    Exit;
  B6643:
    D.ReturnFrame();
    Exit;
  B6644:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6650;
    D.Enter(77,D.Frame^);
    Exit;
  B6650:
    D.ReturnFrame();
    Exit;
  B6651:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6656;
    D.Enter(92,D.Frame^);
    Exit;
  B6656:
    D.ReturnFrame();
    Exit;
  B6657:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6662;
    D.Enter(97,D.Frame^);
    Exit;
  B6662:
    D.ReturnFrame();
    Exit;
  B6663:
    v1 := D.Argument();
    begin D.Step(6664); goto B6664 end;
  B6664:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B6665;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6665: goto B6665;
    else D.Trap('invalid continuation') end;
  B6665:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := 2048;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+2)] := 11;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+3)] := 1;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+8)] := 10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B6690;
  begin
    case PC of
      6690: goto B6690;
    else D.Trap('invalid continuation') end;
  B6690:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B6691, B6710, B6713, B6725, B6737, B6784, B6788, B6790, B6795, B6798, B6811, B6814, B6818, B6822, B6826, B6828, B6833, B6837, B6840, B6851, B6855;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      6691: goto B6691;
      6710: goto B6710;
      6713: goto B6713;
      6725: goto B6725;
      6737: goto B6737;
      6784: goto B6784;
      6788: goto B6788;
      6790: goto B6790;
      6795: goto B6795;
      6798: goto B6798;
      6811: goto B6811;
      6814: goto B6814;
      6818: goto B6818;
      6822: goto B6822;
      6826: goto B6826;
      6828: goto B6828;
      6833: goto B6833;
      6837: goto B6837;
      6840: goto B6840;
      6851: goto B6851;
      6855: goto B6855;
    else D.Trap('invalid continuation') end;
  B6691:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v4 := D.Words[D.Global(3)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(6713); goto B6713 end else begin D.Step(6710); goto B6710 end;
  B6710:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B6713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(v7);
    PC := 6725;
    D.Enter(99,D.Frame^);
    Exit;
  B6725:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6737;
    D.Invoke(D.Target(8),2);
    Exit;
  B6737:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+2)] := 4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) + (4));
    D.Words[D.Check(Int64(v5)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) + (1));
    v14 := LongInt(Int64(v13) + (3));
    v15 := SarLongInt(v14,2 and 31);
    v16 := LongInt(Cardinal(v15) shl (2 and 31));
    D.Words[D.Check(Int64(v11)+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v17)+7)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Global(3)];
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := D.Words[D.Check(Int64(v23)+6)];
    v25 := LongInt(Int64(v22) + (v24));
    v26 := D.Check(D.Frame^+12);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v25);
    D.ResultWord(v26);
    PC := 6784;
    D.Invoke(D.Target(8),4);
    Exit;
  B6784:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    if v1=0 then begin D.Step(6790); goto B6790 end else begin D.Step(6788); goto B6788 end;
  B6788:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6790:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(6798); goto B6798 end else begin D.Step(6795); goto B6795 end;
  B6795:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B6798:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6811;
    D.Invoke(D.Target(8),1);
    Exit;
  B6811:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6818); goto B6818 end else begin D.Step(6814); goto B6814 end;
  B6814:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B6818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(6828); goto B6828 end else begin D.Step(6822); goto B6822 end;
  B6822:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 6826;
    D.Enter(44,D.Frame^);
    Exit;
  B6826:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6828:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 9);
    if v2=0 then begin D.Step(6840); goto B6840 end else begin D.Step(6833); goto B6833 end;
  B6833:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 6837;
    D.Enter(44,D.Frame^);
    Exit;
  B6837:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B6840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(32);
    PC := 6851;
    D.Invoke(D.Target(4),1);
    Exit;
  B6851:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 6855;
    D.Enter(44,D.Frame^);
    Exit;
  B6855:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B6857, B6865;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6857: goto B6857;
      6865: goto B6865;
    else D.Trap('invalid continuation') end;
  B6857:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 6865;
    D.Invoke(D.Target(1),14);
    Exit;
  B6865:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B6867, B6888, B6892, B6894, B6896, B6898, B6904, B6908, B6910, B6912, B6915, B6925, B6929, B6941, B6947, B6949, B6952, B6960, B6981, B6987, B6994, B7003, B7007, B7009, B7011, B7015, B7019, B7021, B7023, B7029;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6867: goto B6867;
      6888: goto B6888;
      6892: goto B6892;
      6894: goto B6894;
      6896: goto B6896;
      6898: goto B6898;
      6904: goto B6904;
      6908: goto B6908;
      6910: goto B6910;
      6912: goto B6912;
      6915: goto B6915;
      6925: goto B6925;
      6929: goto B6929;
      6941: goto B6941;
      6947: goto B6947;
      6949: goto B6949;
      6952: goto B6952;
      6960: goto B6960;
      6981: goto B6981;
      6987: goto B6987;
      6994: goto B6994;
      7003: goto B7003;
      7007: goto B7007;
      7009: goto B7009;
      7011: goto B7011;
      7015: goto B7015;
      7019: goto B7019;
      7021: goto B7021;
      7023: goto B7023;
      7029: goto B7029;
    else D.Trap('invalid continuation') end;
  B6867:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v6)];
    v10 := Ord(v9=0);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(6892); goto B6892 end end else begin D.Step(6888); goto B6888 end;
  B6888:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(6892); goto B6892 end;
  B6892:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6896); goto B6896 end else begin D.Step(6894); goto B6894 end;
  B6894:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6896:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(6898); goto B6898 end;
  B6898:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6908); goto B6908 end end else begin D.Step(6904); goto B6904 end;
  B6904:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 31);
    D.ResultWord(v2);
    begin D.Step(6908); goto B6908 end;
  B6908:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6915); goto B6915 end else begin D.Step(6910); goto B6910 end;
  B6910:
    PC := 6912;
    D.Enter(102,D.Frame^);
    Exit;
  B6912:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B6915:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(6929); goto B6929 end else begin D.Step(6925); goto B6925 end;
  B6925:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(6981); goto B6981 end;
  B6929:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := Ord(v6 = 47);
    if v7=0 then begin D.Step(6960); goto B6960 end else begin D.Step(6941); goto B6941 end;
  B6941:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(6952); goto B6952 end else begin D.Step(6947); goto B6947 end;
  B6947:
    PC := 6949;
    D.Enter(102,D.Frame^);
    Exit;
  B6949:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B6952:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(6981); goto B6981 end;
  B6960:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v8);
    v9 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(6898); goto B6898 end;
  B6981:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(6994); goto B6994 end else begin D.Step(6987); goto B6987 end;
  B6987:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(6994); goto B6994 end;
  B6994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 7003;
    D.Invoke(D.Target(1),11);
    Exit;
  B7003:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(7011); goto B7011 end else begin D.Step(7007); goto B7007 end;
  B7007:
    PC := 7009;
    D.Enter(102,D.Frame^);
    Exit;
  B7009:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7015;
    D.Invoke(D.Target(1),14);
    Exit;
  B7015:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(7023); goto B7023 end else begin D.Step(7019); goto B7019 end;
  B7019:
    PC := 7021;
    D.Enter(102,D.Frame^);
    Exit;
  B7021:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=0 then begin D.Step(6896); goto B6896 end else begin D.Step(7029); goto B7029 end;
  B7029:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B7031, B7050, B7053, B7056, B7059, B7063, B7065, B7071, B7076, B7080, B7082, B7090, B7094;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7031: goto B7031;
      7050: goto B7050;
      7053: goto B7053;
      7056: goto B7056;
      7059: goto B7059;
      7063: goto B7063;
      7065: goto B7065;
      7071: goto B7071;
      7076: goto B7076;
      7080: goto B7080;
      7082: goto B7082;
      7090: goto B7090;
      7094: goto B7094;
    else D.Trap('invalid continuation') end;
  B7031:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,0)];
    v7 := Ord(v6 <> 47);
    if v7=0 then begin D.Step(7053); goto B7053 end else begin D.Step(7050); goto B7050 end;
  B7050:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B7053:
    PC := 7056;
    D.Invoke(D.Target(1),7);
    Exit;
  B7056:
    PC := 7059;
    D.Invoke(D.Target(1),15);
    Exit;
  B7059:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(7065); goto B7065 end else begin D.Step(7063); goto B7063 end;
  B7063:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7065:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 7071;
    D.Invoke(D.Target(1),7);
    Exit;
  B7071:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    PC := 7076;
    D.Enter(101,D.Frame^);
    Exit;
  B7076:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(7082); goto B7082 end else begin D.Step(7080); goto B7080 end;
  B7080:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7090;
    D.Invoke(D.Target(1),30);
    Exit;
  B7090:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 7094;
    D.Invoke(D.Target(1),14);
    Exit;
  B7094:
    v1 := D.Argument();
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B7097, B7119, B7125, B7126, B7137, B7140, B7144, B7149, B7155, B7156, B7177, B7183, B7184, B7189, B7194, B7198, B7200, B7206, B7211, B7212, B7225, B7229, B7238, B7246;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7097: goto B7097;
      7119: goto B7119;
      7125: goto B7125;
      7126: goto B7126;
      7137: goto B7137;
      7140: goto B7140;
      7144: goto B7144;
      7149: goto B7149;
      7155: goto B7155;
      7156: goto B7156;
      7177: goto B7177;
      7183: goto B7183;
      7184: goto B7184;
      7189: goto B7189;
      7194: goto B7194;
      7198: goto B7198;
      7200: goto B7200;
      7206: goto B7206;
      7211: goto B7211;
      7212: goto B7212;
      7225: goto B7225;
      7229: goto B7229;
      7238: goto B7238;
      7246: goto B7246;
    else D.Trap('invalid continuation') end;
  B7097:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v7 < 1);
    if v8=0 then begin D.Step(7126); goto B7126 end else begin D.Step(7119); goto B7119 end;
  B7119:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 7125;
    D.Invoke(D.Target(8),5);
    Exit;
  B7125:
    D.ReturnFrame();
    Exit;
  B7126:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7137;
    D.Invoke(D.Target(8),1);
    Exit;
  B7137:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7144); goto B7144 end else begin D.Step(7140); goto B7140 end;
  B7140:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B7144:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7156); goto B7156 end else begin D.Step(7149); goto B7149 end;
  B7149:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 7155;
    D.Invoke(D.Target(8),5);
    Exit;
  B7155:
    D.ReturnFrame();
    Exit;
  B7156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := Ord(v8 <> v10);
    if v11=0 then begin D.Step(7184); goto B7184 end else begin D.Step(7177); goto B7177 end;
  B7177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 7183;
    D.Invoke(D.Target(8),5);
    Exit;
  B7183:
    D.ReturnFrame();
    Exit;
  B7184:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7189;
    D.Enter(100,D.Frame^);
    Exit;
  B7189:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7198); goto B7198 end else begin D.Step(7194); goto B7194 end;
  B7194:
    D.Words[D.Check(D.Frame^+8)] := 9;
    begin D.Step(7200); goto B7200 end;
  B7198:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(7200); goto B7200 end;
  B7200:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7206;
    D.Invoke(D.Target(4),4);
    Exit;
  B7206:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7212); goto B7212 end else begin D.Step(7211); goto B7211 end;
  B7211:
    D.ReturnFrame();
    Exit;
  B7212:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7225;
    D.Invoke(D.Target(8),2);
    Exit;
  B7225:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7238); goto B7238 end else begin D.Step(7229); goto B7229 end;
  B7229:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(32);
    PC := 7238;
    D.Invoke(D.Target(4),1);
    Exit;
  B7238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7246;
    D.Invoke(D.Target(8),6);
    Exit;
  B7246:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B7247, B7254;
  var v1, v2: LongInt;
  begin
    case PC of
      7247: goto B7247;
      7254: goto B7254;
    else D.Trap('invalid continuation') end;
  B7247:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Trap('TRAP 70');
    Exit;
  B7254:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B7255, B7263;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7255: goto B7255;
      7263: goto B7263;
    else D.Trap('invalid continuation') end;
  B7255:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Trap('TRAP 70');
    Exit;
  B7263:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B7264, B7268;
  var v1: LongInt;
  begin
    case PC of
      7264: goto B7264;
      7268: goto B7268;
    else D.Trap('invalid continuation') end;
  B7264:
    v1 := D.Argument();
    D.Store(v1);
    D.Trap('TRAP 70');
    Exit;
  B7268:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B7269, B7276;
  var v1, v2: LongInt;
  begin
    case PC of
      7269: goto B7269;
      7276: goto B7276;
    else D.Trap('invalid continuation') end;
  B7269:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Trap('TRAP 70');
    Exit;
  B7276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B7277, B7288, B7289, B7297, B7300, B7305, B7306;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7277: goto B7277;
      7288: goto B7288;
      7289: goto B7289;
      7297: goto B7297;
      7300: goto B7300;
      7305: goto B7305;
      7306: goto B7306;
    else D.Trap('invalid continuation') end;
  B7277:
    D.SaveValues();
    v1 := D.Pool()+675;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Global(3);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(7289); goto B7289 end else begin D.Step(7288); goto B7288 end;
  B7288:
    D.ReturnFrame();
    Exit;
  B7289:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=0));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7306); goto B7306 end else begin D.Step(7297); goto B7297 end;
  B7297:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7300:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7305;
    D.Enter(103,D.Frame^);
    Exit;
  B7305:
    D.ReturnFrame();
    Exit;
  B7306:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B7308, B7345, B7347, B7348, B7381;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7308: goto B7308;
      7345: goto B7345;
      7347: goto B7347;
      7348: goto B7348;
      7381: goto B7381;
    else D.Trap('invalid continuation') end;
  B7308:
    D.Reserve(1);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 2048;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 11;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 6;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+4)] := 1;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Token(0,104);
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Global(3);
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Global(3);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 7345;
    D.Invoke(D.Target(8),7);
    Exit;
  B7345:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7348); goto B7348 end else begin D.Step(7347); goto B7347 end;
  B7347:
    D.ReturnFrame();
    Exit;
  B7348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2049;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 10;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 18;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+4)] := 2;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Token(0,98);
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Global(2);
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Global(2);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 7381;
    D.Invoke(D.Target(8),7);
    Exit;
  B7381:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7383, B7385;
  begin
    case PC of
      7383: goto B7383;
      7385: goto B7385;
    else D.Trap('invalid continuation') end;
  B7383:
    PC := 7385;
    D.Enter(105,D.Frame^);
    Exit;
  B7385:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    424..433: Routine25;
    434..437: Routine26;
    438..452: Routine27;
    453..495: Routine28;
    497..510: Routine29;
    511..549: Routine30;
    551..644: Routine31;
    646..683: Routine32;
    685..685: Routine33;
    710..734: Routine34;
    738..761: Routine35;
    766..801: Routine36;
    805..839: Routine37;
    844..876: Routine38;
    877..914: Routine39;
    916..1002: Routine40;
    1007..1100: Routine41;
    1105..1149: Routine42;
    1153..1221: Routine43;
    1226..1233: Routine44;
    1234..1237: Routine1;
    1238..1372: Routine45;
    1416..1446: Routine46;
    1447..1550: Routine47;
    1551..1590: Routine48;
    1591..1630: Routine49;
    1632..1686: Routine50;
    1688..1765: Routine2;
    1767..1804: Routine51;
    1808..1979: Routine52;
    1980..2046: Routine53;
    2047..2074: Routine54;
    2089..2163: Routine3;
    2165..2168: Routine4;
    2169..2190: Routine55;
    2205..2283: Routine56;
    2285..2360: Routine5;
    2362..2423: Routine57;
    2424..2536: Routine58;
    2537..2622: Routine59;
    2623..2623: Routine6;
    2631..2668: Routine60;
    2683..2773: Routine61;
    2775..2867: Routine7;
    2869..2901: Routine62;
    2905..2950: Routine63;
    2951..3172: Routine64;
    3173..3176: Routine8;
    3177..3223: Routine65;
    3313..3407: Routine9;
    3409..3451: Routine66;
    3455..3508: Routine67;
    3509..3628: Routine68;
    3629..3667: Routine69;
    3682..3768: Routine70;
    3770..3781: Routine10;
    3782..3831: Routine71;
    3832..3931: Routine72;
    3932..3974: Routine73;
    3976..4062: Routine74;
    4064..4075: Routine11;
    4076..4091: Routine75;
    4094..4155: Routine76;
    4156..4234: Routine77;
    4235..4276: Routine78;
    4291..4366: Routine12;
    4368..4542: Routine79;
    4543..4663: Routine80;
    4664..4694: Routine81;
    4709..4784: Routine13;
    4786..4861: Routine82;
    4862..4953: Routine83;
    4954..4954: Routine14;
    4962..4973: Routine15;
    4974..4985: Routine16;
    4986..5015: Routine84;
    5030..5086: Routine86;
    5088..5133: Routine87;
    5138..5205: Routine88;
    5207..5348: Routine85;
    5353..5438: Routine17;
    5440..5552: Routine89;
    5554..5618: Routine90;
    5620..5835: Routine91;
    5837..5904: Routine93;
    5906..6115: Routine94;
    6116..6191: Routine92;
    6192..6252: Routine95;
    6254..6324: Routine18;
    6326..6382: Routine96;
    6411..6556: Routine97;
    6557..6664: Routine98;
    6665..6665: Routine99;
    6690..6690: Routine19;
    6691..6855: Routine20;
    6857..6865: Routine102;
    6867..7029: Routine101;
    7031..7094: Routine100;
    7097..7246: Routine103;
    7247..7254: Routine21;
    7255..7263: Routine22;
    7264..7268: Routine23;
    7269..7276: Routine24;
    7277..7306: Routine104;
    7308..7381: Routine105;
    7383..7385: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

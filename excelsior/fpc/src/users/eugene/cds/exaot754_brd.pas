unit ExAot754_brd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/brd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init754(var Image: TCodeModule);
procedure Run754(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init754(var Image: TCodeModule);
  const DataBytes: array[0..111] of Byte = (
    98,114,100,0,37,115,92,110,0,0,0,0,98,114,100,32,60,110,97,109,101,62,32,45,114,92,110,0,32,32,222,212,
    197,206,201,197,32,98,114,100,32,198,193,202,204,193,92,110,0,0,0,0,98,114,100,32,60,110,97,109,101,62,32,45,
    119,92,110,0,32,32,218,193,208,201,211,216,32,98,114,100,32,198,193,202,204,193,92,110,0,0,0,0,4,0,0,0,
    3,0,0,0,4,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'brd'; Path := Name+'.pas';
    Pool := 23; Procs := 1; Code := Procs;
    Multi := 2; Extra := 15;
    Globals := 14; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 548;
    Imports[1].Target := 851;
    Imports[2].Target := 850;
    Imports[3].Target := 558;
    Imports[4].Target := 55;
    Imports[5].Target := 556;
    Imports[6].Target := 845;
    Imports[7].Target := 847;
  end end;

procedure Run754(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4, B9, B14, B18, B20, B34, B39, B44, B46, B50, B60, B62, B67, B69, B74, B79, B81, B91, B102, B112, B123;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4: goto B4;
      9: goto B9;
      14: goto B14;
      18: goto B18;
      20: goto B20;
      34: goto B34;
      39: goto B39;
      44: goto B44;
      46: goto B46;
      50: goto B50;
      60: goto B60;
      62: goto B62;
      67: goto B67;
      69: goto B69;
      74: goto B74;
      79: goto B79;
      81: goto B81;
      91: goto B91;
      102: goto B102;
      112: goto B112;
      123: goto B123;
    else D.Trap('invalid continuation') end;
  B4:
    D.Words[D.Global(4)] := 2147483520;
    PC := 9;
    D.Invoke(D.Target(2),3);
    Exit;
  B9:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 14;
    D.Invoke(D.Target(2),1);
    Exit;
  B14:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 18;
    D.Invoke(D.Target(6),1);
    Exit;
  B18:
    v1 := D.Argument();
    if v1=0 then begin D.Step(39); goto B39 end else begin D.Step(20); goto B20 end;
  B20:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(6),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 34;
    D.Invoke(D.Target(1),1);
    Exit;
  B34:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B39:
    D.ResultWord(114);
    PC := 44;
    D.Invoke(D.Target(2),4);
    Exit;
  B44:
    v1 := D.Argument();
    if v1=0 then begin D.Step(62); goto B62 end else begin D.Step(46); goto B46 end;
  B46:
    D.ResultWord(4);
    PC := 50;
    D.Invoke(D.Target(3),14);
    Exit;
  B50:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(3)];
    D.ForwardWords(v2,v3,4);
    D.Finished^ := True;
    Exit;
  B60:
    begin D.Step(123); goto B123 end;
  B62:
    D.ResultWord(119);
    PC := 67;
    D.Invoke(D.Target(2),4);
    Exit;
  B67:
    v1 := D.Argument();
    if v1=0 then begin D.Step(81); goto B81 end else begin D.Step(69); goto B69 end;
  B69:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 74;
    D.Invoke(D.Target(5),1);
    Exit;
  B74:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ResultWord(v1);
    PC := 79;
    D.Invoke(D.Target(8),1);
    Exit;
  B79:
    begin D.Step(123); goto B123 end;
  B81:
    v1 := D.Pool()+3;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 91;
    D.Invoke(D.Target(1),1);
    Exit;
  B91:
    v1 := D.Pool()+7;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 102;
    D.Invoke(D.Target(1),1);
    Exit;
  B102:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 112;
    D.Invoke(D.Target(1),1);
    Exit;
  B112:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 123;
    D.Invoke(D.Target(1),1);
    Exit;
  B123:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    4..123: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

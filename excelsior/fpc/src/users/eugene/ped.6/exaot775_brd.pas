unit ExAot775_brd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/brd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init775(var Image: TCodeModule);
procedure Run775(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init775(var Image: TCodeModule);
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
    Imports[0].Target := 651;
    Imports[1].Target := 652;
    Imports[2].Target := 0;
    Imports[3].Target := 427;
    Imports[4].Target := 425;
    Imports[5].Target := 423;
    Imports[6].Target := 845;
    Imports[7].Target := 847;
  end end;

procedure Run775(var PC: Integer; const D: TDirectContext);
  procedure Routine0;
  label B4, B9, B14, B18, B20, B34, B39, B44, B46, B50, B61, B65, B67, B72, B74, B79, B84, B86, B96, B107, B117, B128;
  var v1, v2, v3, v4: LongInt;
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
      61: goto B61;
      65: goto B65;
      67: goto B67;
      72: goto B72;
      74: goto B74;
      79: goto B79;
      84: goto B84;
      86: goto B86;
      96: goto B96;
      107: goto B107;
      117: goto B117;
      128: goto B128;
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
    D.Invoke(D.Target(5),1);
    Exit;
  B18:
    v1 := D.Argument();
    if v1=0 then begin D.Step(39); goto B39 end else begin D.Step(20); goto B20 end;
  B20:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(5),2);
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
    if v1=0 then begin D.Step(67); goto B67 end else begin D.Step(46); goto B46 end;
  B46:
    D.ResultWord(4);
    PC := 50;
    D.Invoke(D.Target(3),10);
    Exit;
  B50:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(3)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v4);
    PC := 61;
    D.Invoke(D.Target(8),1);
    Exit;
  B61:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 65;
    D.Invoke(D.Target(4),3);
    Exit;
  B65:
    begin D.Step(128); goto B128 end;
  B67:
    D.ResultWord(119);
    PC := 72;
    D.Invoke(D.Target(2),4);
    Exit;
  B72:
    v1 := D.Argument();
    if v1=0 then begin D.Step(86); goto B86 end else begin D.Step(74); goto B74 end;
  B74:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 79;
    D.Invoke(D.Target(4),1);
    Exit;
  B79:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ResultWord(v1);
    PC := 84;
    D.Invoke(D.Target(7),1);
    Exit;
  B84:
    begin D.Step(128); goto B128 end;
  B86:
    v1 := D.Pool()+3;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 96;
    D.Invoke(D.Target(1),1);
    Exit;
  B96:
    v1 := D.Pool()+7;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 107;
    D.Invoke(D.Target(1),1);
    Exit;
  B107:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 117;
    D.Invoke(D.Target(1),1);
    Exit;
  B117:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 128;
    D.Invoke(D.Target(1),1);
    Exit;
  B128:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    4..128: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

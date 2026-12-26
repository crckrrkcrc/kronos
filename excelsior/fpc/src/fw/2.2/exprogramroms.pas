unit ExProgramroms;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { roms }
  var
    v2: ICell; { rom }
    v3: ICell; { f }
    v4: ICell; { N }
    v5: ICell; { i }
    v6: ICell; { j }
    v7: ICell; { name }
    v8: ICell; { rt11 }
    v9: ICell; { dest }
    v10: ICell; { buf }
    tmp17: Integer;
    tmp18: Integer;
    tmp19: Integer;
    tmp20: Integer;
    tmp21: Integer;
    tmp22: Integer;
    function proc1(const A: array of ICell): ICell; { Help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#114#111#109#115#32#60#102#105#108#101#110#97#109#101#62#92#110)]);
    end;
    function proc11(const A: array of ICell): ICell; { PutRom }
    var
      v12: ICell; { i }
      v13: ICell; { j }
      v14: ICell; { n }
      tmp15: Integer;
      tmp16: Integer;
    begin
      Result := nil;
      CheckCount(A,2);
      v12 := A[0].V.Clone;
      v13 := A[1].V.Clone;
      v14 := Scalar('INTEGER');
      v14.V.Put(Num(0));
      tmp15 := Num(2047).V.N;
      tmp16 := Num(1).V.N;
      while InLoop(v14,tmp15,tmp16) do begin
        ExCheckpoint;
        v10.V.Item(Binary('+',Num(8192),Binary('*',v14,Num(2))).V.N).V.Put(v2.V.Item(Binary('+',v14,Binary('*',v12,Num(2048))).V.N).V.Item(v13.V.N));
        v10.V.Item(Binary('+',Binary('+',Num(8192),Binary('*',v14,Num(2))),Num(1)).V.N).V.Put(Character(0));
        Advance(v14,tmp16);
      end;
    end;
  begin
    Result := nil;
    v2 := Vector(Num(4095).V.N+1-(Num(0).V.N),Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N),Num(0).V.N);
    v3 := Scalar('INTEGER');
    v4 := Scalar('INTEGER');
    v5 := Scalar('INTEGER');
    v6 := Scalar('INTEGER');
    v7 := Vector(Num(127).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v8 := Vector(Num(127).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v9 := Vector(Num(31).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v10 := Vector(Binary('+',Num(8192),Num(4095)).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    H.Call('Args.TakeWord',[v7]);
    v8.V.Put(TextValue(#114#116#49#49));
    if Binary('=',v7,TextValue('')).V.Truth then begin
      proc1([]);
      Builtin('HALT',[]);
    end;
    H.Call('BIO.checkHALT',[H.Call('BIO.LookUpFile',[v3,v7,H.Lookup('BIO.dummyErr')]),v7]);
    if Binary('>',H.Call('BIO.GetEof',[v3]),Binary('*',Builtin('SIZE',[v2]),Num(4))).V.Truth then begin
      H.Call('StdIO.print',[TextValue(#84#111#111#32#108#111#110#103#32#102#105#108#101#46#46#46#92#110)]);
      Builtin('HALT',[]);
    end;
    H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v3,Num(0),Builtin('ADR',[v2]),H.Call('BIO.GetEof',[v3])]),v7]);
    v4.V.Put(Binary('DIV',H.Call('BIO.GetEof',[v3]),Num(8)));
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v3]),v7]);
    H.Call('BIO.checkHALT',[H.Call('BIO.LookUpFile',[v3,v8,H.Lookup('StdIO.Show')]),v8]);
    H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v3,Num(0),Builtin('ADR',[v10]),Num(512)]),v8]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v3]),v8]);
    v5.V.Put(Num(512));
    tmp17 := Binary('-',Num(8192),Num(1)).V.N;
    tmp18 := Num(1).V.N;
    while InLoop(v5,tmp17,tmp18) do begin
      ExCheckpoint;
      v10.V.Item(v5.V.N).V.Put(Character(0));
      Advance(v5,tmp18);
    end;
    v5.V.Put(Num(0));
    tmp19 := Num(1).V.N;
    tmp20 := Num(1).V.N;
    while InLoop(v5,tmp19,tmp20) do begin
      ExCheckpoint;
      v6.V.Put(Num(0));
      tmp21 := Num(7).V.N;
      tmp22 := Num(1).V.N;
      while InLoop(v6,tmp21,tmp22) do begin
        ExCheckpoint;
        H.Call('Image.image0',[v9,TextValue(#37#100#37#100#46#70#73#76),v5,v6]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Create',[v3]),v9]);
        proc11([v5,v6]);
        H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v3,Num(0),Builtin('ADR',[v10]),Binary('+',Num(8192),Num(4096))]),v9]);
        H.Call('BIO.SetEof',[v3,Binary('+',Num(8192),Num(4096))]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Link',[H.Call('BIO.CD',[]),v9,v3]),v9]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v3]),v9]);
        Advance(v6,tmp22);
      end;
      Advance(v5,tmp20);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.TakeWord','BIO.CD','BIO.Close','BIO.Create','BIO.GetEof','BIO.Link','BIO.LookUpFile','BIO.SetEof','BIO.bRead','BIO.bWrite','BIO.checkHALT','BIO.dummyErr','Image.image0','StdIO.Show','StdIO.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

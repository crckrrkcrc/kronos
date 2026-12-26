unit ExProgramtt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { tt }
  var
    v1: ICell; { ch }
    v2: ICell; { i }
    v3: ICell; { j }
    tmp4: Integer;
    tmp5: Integer;
    tmp6: Integer;
    tmp7: Integer;
  begin
    Result := nil;
    v1 := Scalar('CHAR');
    v2 := Scalar('INTEGER');
    v3 := Scalar('INTEGER');
    v2.V.Put(Num(0));
    H.Call('Terminal.SetTermNo',[Num(3)]);
    H.Call('Terminal.TransparentIn',[Bool(True)]);
    H.Call('Terminal.TransparentOut',[Bool(True)]);
    while True do begin
      ExCheckpoint;
      H.Call('Terminal.Write',[Builtin('CHAR',[Binary('+',Binary('*',v2,Num(30)),Num(1))])]);
      v3.V.Put(Num(0));
      tmp4 := Num(2000).V.N;
      tmp5 := Num(1).V.N;
      while InLoop(v3,tmp4,tmp5) do begin
        ExCheckpoint;
        Advance(v3,tmp5);
      end;
      v1.V.Put(H.Call('Terminal.BusyRead',[]));
      while Binary('#',v1,Character(0)).V.Truth do begin
        ExCheckpoint;
        H.Call('Terminal.SetTermNo',[Num(0)]);
        H.Call('Terminal.print',[TextValue(#37#50#36#104#32#32),v1]);
        if Binary('=',v1,Builtin('CHAR',[Num(36)])).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#92#110)]);
        end;
        H.Call('Terminal.SetTermNo',[Num(3)]);
        v1.V.Put(H.Call('Terminal.BusyRead',[]));
      end;
      H.Call('Terminal.Write',[Builtin('CHAR',[Binary('+',Num(224),Builtin('INTEGER',[AddRange(Scalar('BITSET'),v2,nil)]))])]);
      v3.V.Put(Num(0));
      tmp6 := Num(2000).V.N;
      tmp7 := Num(1).V.N;
      while InLoop(v3,tmp6,tmp7) do begin
        ExCheckpoint;
        Advance(v3,tmp7);
      end;
      v2.V.Put(Binary('MOD',Binary('+',v2,Num(1)),Num(5)));
      v1.V.Put(H.Call('Terminal.BusyRead',[]));
      if Binary('#',v1,Character(0)).V.Truth then begin
        H.Call('Terminal.SetTermNo',[Num(0)]);
        H.Call('Terminal.print',[TextValue(#37#50#36#104#32#32),v1]);
        if Binary('=',v1,Builtin('CHAR',[Num(36)])).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#92#110)]);
        end;
        H.Call('Terminal.SetTermNo',[Num(3)]);
      end;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Terminal.BusyRead','Terminal.SetTermNo','Terminal.TransparentIn','Terminal.TransparentOut','Terminal.Write','Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

unit ExProgramascii;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { ascii }
  var
    v10: ICell; { i }
    v11: ICell; { ch }
    v12: ICell; { raw }
    function proc1(const A: array of ICell): ICell; { pusage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#117#115#97#103#101#58#92#110#32#32#97#115#99#105#105#32#91#45#116#114#101#93#92#110)]);
    end;
    function proc2(const A: array of ICell): ICell; { table }
    var
      v3: ICell; { i }
      tmp4: Integer;
      tmp5: Integer;
      tmp6: Integer;
      tmp7: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v3 := Scalar('INTEGER');
      H.Call('StdIO.print',[TextValue(#92#110#32#32#32#32#32#32#32)]);
      v3.V.Put(Num(0));
      tmp4 := Num(15).V.N;
      tmp5 := Num(1).V.N;
      while InLoop(v3,tmp4,tmp5) do begin
        ExCheckpoint;
        H.Call('StdIO.print',[TextValue(#32#37#36#50#98),v3]);
        Advance(v3,tmp5);
      end;
      v3.V.Put(Num(0));
      tmp6 := Num(255).V.N;
      tmp7 := Num(1).V.N;
      while InLoop(v3,tmp6,tmp7) do begin
        ExCheckpoint;
        if Binary('=',Binary('MOD',v3,Num(16)),Num(0)).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#92#110#37#36#51#98#99#58#32#32),v3]);
        end;
        if Binary('<',Binary('MOD',v3,Num(128)),Num(32)).V.Truth then begin
          H.Call('StdIO.print',[TextValue(#32#94#37#99),Binary('+',Binary('+',Builtin('ORD',[TextValue(#64)]),Binary('MOD',v3,Num(32))),Builtin('INTEGER',[Binary('*',Builtin('BITSET',[v3]),AddRange(Scalar('BITSET'),Num(7),nil))]))]);
        end
        else begin
          H.Call('StdIO.print',[TextValue(#32#32#37#99),v3]);
        end;
        Advance(v3,tmp7);
      end;
      H.Call('StdIO.print',[TextValue(#92#110)]);
    end;
    function proc8(const A: array of ICell): ICell; { vis }
    var
      v9: ICell; { ch }
    begin
      Result := nil;
      CheckCount(A,1);
      v9 := A[0].V.Clone;
      if Binary('<',Binary('MOD',Builtin('ORD',[v9]),Num(128)),Num(32)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#34#94#37#99#34#32#61#32),Binary('+',Binary('MOD',Builtin('ORD',[v9]),Num(32)),Builtin('ORD',[TextValue(#64)]))]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#32#34#37#99#34#32#61#32),v9]);
      end;
      H.Call('Terminal.print',[TextValue(#37#36#51#98#99#32#91#37#36#51#35#104#44#37#36#51#100#93#92#110),v9,v9,v9]);
    end;
  begin
    Result := nil;
    v10 := Scalar('INTEGER');
    v11 := Scalar('CHAR');
    v12 := Scalar('BOOLEAN');
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth then begin
      proc1([]);
      Builtin('HALT',[]);
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#116)]).V.Truth then begin
      proc2([]);
      Builtin('HALT',[]);
    end;
    v12.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#114)]));
    v10.V.Put(Num(0));
    while True do begin
      ExCheckpoint;
      if v12.V.Truth then begin
        H.Call('Keyboard.set_raw',[Num(1)]);
      end;
      H.Call('Keyboard.read',[v11]);
      if v12.V.Truth then begin
        H.Call('Keyboard.set_raw',[Num(0)]);
      end;
      proc8([v11]);
      if Binary('=',v11,Character(3)).V.Truth then begin
        Break;
      end;
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Keyboard.read','Keyboard.set_raw','StdIO.print','Terminal.print','tskArgs.flag']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

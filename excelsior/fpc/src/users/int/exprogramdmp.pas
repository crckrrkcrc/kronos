unit ExProgramdmp;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { dmp }
  var
    v1: ICell; { mem }
    v2: ICell; { fl }
    v3: ICell; { nm }
    function proc4(const A: array of ICell): ICell; { pult }
    var
      v5: ICell; { v }
      v6: ICell; { i }
      v7: ICell; { a }
      v8: ICell; { ch }
    begin
      Result := nil;
      CheckCount(A,0);
      v5 := Scalar('INTEGER');
      v6 := Scalar('INTEGER');
      v7 := Scalar('INTEGER');
      v8 := Scalar('CHAR');
      v7.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v7.V.Put(Builtin('INTEGER',[Binary('*',Builtin('BITSET',[v7]),AddRange(Scalar('BITSET'),Num(0),Num(23)))]));
        if Binary('<',v7,Num(0)).V.Truth then begin
          v7.V.Put(Num(0));
        end;
        if Binary('>',v7,Builtin('HIGH',[v1])).V.Truth then begin
          v7.V.Put(Builtin('HIGH',[v1]));
        end;
        H.Call('Terminal.print',[TextValue(#37#36#56#104#61#37#36#56#104#32),v7,v1.V.Item(v7.V.N)]);
        v6.V.Put(Num(0));
        v5.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          v8.V.Put(H.Call('Terminal.Read',[]));
          if Binary('=',v8,TextValue(#113)).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#92#110)]);
            Exit;
          end;
          if Binary('=',v8,Character(10)).V.Truth then begin
            if Binary('>',v6,Num(0)).V.Truth then begin
              v1.V.Item(v7.V.N).V.Put(v5);
            end;
            Builtin('INC',[v7]);
            Break;
          end;
          if Binary('=',v8,Character(13)).V.Truth then begin
            if Binary('>',v6,Num(0)).V.Truth then begin
              v1.V.Item(v7.V.N).V.Put(v5);
            end;
            Builtin('DEC',[v7]);
            Break;
          end;
          if Binary('=',v8,TextValue(#47)).V.Truth then begin
            if Binary('>',v6,Num(0)).V.Truth then begin
              v7.V.Put(v5);
            end
            else begin
              v7.V.Put(v1.V.Item(v7.V.N));
            end;
            H.Call('Terminal.Write',[v8]);
            Break;
          end;
          if Bool(Binary('>=',v8,TextValue(#48)).V.Truth and Binary('<=',v8,TextValue(#57)).V.Truth).V.Truth then begin
            v5.V.Put(Builtin('INTEGER',[Binary('+',Binary('*',Builtin('BITSET',[v8]),AddRange(Scalar('BITSET'),Num(0),Num(3))),Binary('-',Builtin('BITSET',[Binary('<<',v5,Num(4))]),AddRange(Scalar('BITSET'),Num(0),Num(3))))]));
            Builtin('INC',[v6]);
            H.Call('Terminal.Write',[v8]);
          end;
          if Bool(Binary('>=',v8,TextValue(#97)).V.Truth and Binary('<=',v8,TextValue(#102)).V.Truth).V.Truth then begin
            v5.V.Put(Builtin('INTEGER',[Binary('+',Binary('*',Builtin('BITSET',[Binary('+',Builtin('ORD',[v8]),Num(9))]),AddRange(Scalar('BITSET'),Num(0),Num(3))),Binary('-',Builtin('BITSET',[Binary('<<',v5,Num(4))]),AddRange(Scalar('BITSET'),Num(0),Num(3))))]));
            Builtin('INC',[v6]);
            H.Call('Terminal.Write',[v8]);
          end;
        end;
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
    end;
  begin
    Result := nil;
    v1 := Vector(Num(65535).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
    v2 := H.NewValue('FsPublic.File');
    v3 := H.NewValue('FsPublic.FileName');
    v3.V.Put(TextValue(#68#85#77#80));
    H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v2,v3]),v3]);
    H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v2,Num(0),Builtin('ADR',[v1]),Binary('*',Builtin('SIZE',[v1]),Num(4))]),v3]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v2]),v3]);
    proc4([]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.CD','BIO.Close','BIO.OpenOnDir','BIO.bRead','BIO.checkHALT','FsPublic.File','FsPublic.FileName','Terminal.Read','Terminal.Write','Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

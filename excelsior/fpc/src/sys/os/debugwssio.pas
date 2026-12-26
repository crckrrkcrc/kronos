unit debugwssio;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { deBug }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    v9: ICell;
    v10: ICell;
    v11: ICell;
    v12: ICell;
    v13: ICell;
    v14: ICell;
    v15: ICell;
    v16: ICell;
    v17: ICell;
    v18: ICell;
    v19: ICell;
    v20: ICell;
    v21: ICell;
    v22: ICell;
    v23: ICell;
    v24: ICell;
    v25: ICell;
    v26: ICell;
    v27: ICell;
    v28: ICell;
    v29: ICell;
    v30: ICell;
    v31: ICell;
    v32: ICell;
    v33: ICell;
    v34: ICell;
    v39: ICell;
    function p35(const A: array of ICell): ICell; { r }
      function p36(const A: array of ICell): ICell; { d }
      begin
        Result:=nil;
        CheckCount(A,0);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v34.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(8519920),ArcBinary('*',v1,Num(2)))));
      p36([]);
      v33.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v34),Num(1)));
      p36([]);
      StoreValue(v33.V.Deref,Scalar('BITSET'));
      p36([]);
      StoreValue(v33.V.Deref,Scalar('BITSET'));
      p36([]);
      StoreValue(v33.V.Deref,Scalar('BITSET'));
      p36([]);
      StoreValue(v33.V.Deref,Scalar('BITSET'));
      p36([]);
      StoreValue(v33.V.Deref,AddRange(Scalar('BITSET'),v21,nil));
      p36([]);
      p36([]);
      p36([]);
      p36([]);
      StoreValue(v33.V.Deref,v14);
      p36([]);
      p36([]);
      p36([]);
      p36([]);
      StoreValue(v33.V.Deref,AddRange(AddRange(Scalar('BITSET'),v15,nil),v17,nil));
      p36([]);
      p36([]);
      p36([]);
      p36([]);
    end;
    function p37(const A: array of ICell): ICell; { write }
    var
      v38: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v38:=A[0].V.Clone;
      repeat
        ExCheckpoint;
      until ArcBinary('IN',v32,v33.V.Deref).V.Truth;
      StoreValue(v34.V.Deref,v38);
    end;
    function p40(const A: array of ICell): ICell; { write_str }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v41:=A[0].V.Clone;
      v42:=A[1].V.Clone;
      v43:=A[2].V.Clone;
      v44:=A[3].V.Clone;
      v45:=Scalar('CHAR');
      if v39.V.Truth then begin
        p35([]);
        v39.V.Put(Bool(False));
      end;
      while Bool(ArcBinary('<=',v43,Builtin('HIGH',[v42])).V.Truth and ArcBinary('>',v44,Num(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v45.V.Put(v42.V.Item(v43.V.N));
        p37([v45]);
        Builtin('INC',[v43]);
        Builtin('DEC',[v44]);
      end;
    end;
    function p46(const A: array of ICell): ICell; { print }
    var
      v47: ICell;
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v47:=A[0].V.Clone;
      v48:=A[1];
      H.Call('Formats.format',[Num(0),Callback(@p40),v47,v48]);
    end;
  begin
    Result:=nil;
    v1:=Num(1);
    v2:=AddRange(Scalar('BITSET'),Num(0),nil);
    v3:=Scalar('BITSET');
    v4:=AddRange(Scalar('BITSET'),Num(4),nil);
    v5:=AddRange(Scalar('BITSET'),Num(1),nil);
    v6:=AddRange(Scalar('BITSET'),Num(2),nil);
    v7:=AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil);
    v8:=AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil);
    v9:=AddRange(Scalar('BITSET'),Num(3),nil);
    v10:=AddRange(Scalar('BITSET'),Num(6),nil);
    v11:=AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil);
    v12:=AddRange(Scalar('BITSET'),Num(7),nil);
    v13:=AddRange(AddRange(Scalar('BITSET'),Num(6),nil),Num(7),nil);
    v14:=ArcBinary('+',ArcBinary('+',v5,v13),v11);
    v15:=Num(0);
    v16:=Num(1);
    v17:=Num(2);
    v18:=Num(3);
    v19:=Num(4);
    v20:=Num(5);
    v21:=Num(6);
    v22:=Num(7);
    v23:=v16;
    v24:=v20;
    v25:=Num(7);
    v26:=Num(6);
    v27:=Num(5);
    v28:=Num(4);
    v29:=Num(3);
    v30:=Num(2);
    v31:=Num(1);
    v32:=Num(0);
    v33:=Scalar('ADDRESS');
    v34:=Scalar('ADDRESS');
    v39:=Scalar('BOOLEAN');
    v39.V.Put(Bool(True));
    if Entry='r' then Exit(p35(Args));
    if Entry='write' then Exit(p37(Args));
    if Entry='write_str' then Exit(p40(Args));
    if Entry='print' then Exit(p46(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Formats.format']);
  Result:=Main([]);
end;
end.

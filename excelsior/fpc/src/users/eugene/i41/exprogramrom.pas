unit ExProgramrom;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { rom }
  var
    v1: ICell; { nm }
    v2: ICell; { w }
    v3: ICell; { buf }
    v4: ICell; { cod }
    v5: ICell; { buf_pos }
    v6: ICell; { f }
    v7: ICell; { i }
    v8: ICell; { j }
    v9: ICell; { str }
    v10: ICell; { str_sz }
    v11: ICell; { code }
    v12: ICell; { code_sz }
    v13: ICell; { pc0 }
    function proc14(const A: array of ICell): ICell; { put }
    var
      v15: ICell; { n }
    begin
      Result := nil;
      CheckCount(A,1);
      v15 := A[0].V.Clone;
      v3.V.Item(v5.V.N).V.Put(Unary('-',Num(1)));
      Builtin('DEC',[v5]);
      v3.V.Item(v5.V.N).V.Put(Builtin('INTEGER',[Binary('/',Builtin('BITSET',[v15]),AddRange(Scalar('BITSET'),Num(0),Num(31)))]));
      Builtin('DEC',[v5]);
    end;
  begin
    Result := nil;
    v1 := H.NewValue('FsPublic.FileName');
    v2 := H.NewValue('FsPublic.FileName');
    v3 := Vector(Num(4095).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
    v4 := Vector(Num(2047).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
    v5 := Scalar('INTEGER');
    v6 := H.NewValue('FsPublic.File');
    v7 := Scalar('INTEGER');
    v8 := Scalar('INTEGER');
    v9 := Scalar('INTEGER');
    v10 := Scalar('INTEGER');
    v11 := Scalar('INTEGER');
    v12 := Scalar('INTEGER');
    v13 := Scalar('INTEGER');
    H.Call('Args.TakeWord',[v2]);
    H.Call('Image.image0',[v1,TextValue(#37#115#46#99#111#100),v2]);
    H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v6,v1]),TextValue('')]);
    Builtin('ASSERT',[Binary('<=',H.Call('BIO.GetEof',[v6]),Binary('*',Builtin('SIZE',[v4]),Num(4)))]);
    H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v6,Num(0),Builtin('ADR',[v4]),H.Call('BIO.GetEof',[v6])]),TextValue('')]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v6]),TextValue('')]);
    v9.V.Put(Num(16));
    v10.V.Put(v4.V.Item(Num(3).V.N));
    v11.V.Put(Binary('+',Num(16),v10));
    v12.V.Put(v4.V.Item(Num(4).V.N));
    v13.V.Put(v4.V.Item(v11.V.N));
    v5.V.Put(Builtin('HIGH',[v3]));
    proc14([Binary('+',H.Lookup('mCodeMnem.jfl'),Binary('<<',Binary('-',Binary('*',Binary('+',v12,v10),Num(4)),Num(3)),Num(8)))]);
    v7.V.Put(Binary('+',v11,Num(1)));
    v8.V.Put(Binary('-',v12,Num(1)));
    while Binary('>',v8,Num(0)).V.Truth do begin
      ExCheckpoint;
      proc14([v4.V.Item(v7.V.N)]);
      Builtin('INC',[v7]);
      Builtin('DEC',[v8]);
    end;
    v7.V.Put(v9);
    v8.V.Put(v10);
    while Binary('>',v8,Num(0)).V.Truth do begin
      ExCheckpoint;
      proc14([v4.V.Item(v7.V.N)]);
      Builtin('INC',[v7]);
      Builtin('DEC',[v8]);
    end;
    proc14([Binary('+',Binary('+',H.Lookup('mCodeMnem.lgw'),Binary('<<',H.Lookup('mCodeMnem.nop'),Num(16))),Binary('<<',H.Lookup('mCodeMnem.liw'),Num(24)))]);
    proc14([v12]);
    proc14([Binary('+',Binary('+',Binary('+',H.Lookup('mCodeMnem.add'),Binary('<<',H.Lookup('mCodeMnem.sgw'),Num(8))),Binary('<<',Num(1),Num(16))),Binary('<<',H.Lookup('mCodeMnem.jbl'),Num(24)))]);
    proc14([Binary('-',Binary('+',Binary('*',Binary('+',Binary('+',v12,v10),Num(3)),Num(4)),Num(2)),v13)]);
    while Binary('>',v5,Num(0)).V.Truth do begin
      ExCheckpoint;
      proc14([Num(0)]);
    end;
    H.Call('Image.image0',[v1,TextValue(#37#115#46#114#111#109),v2]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Create',[v6]),TextValue('')]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Link',[H.Call('BIO.CD',[]),v1,v6]),TextValue('')]);
    H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v6,Num(0),Builtin('ADR',[v3]),Binary('*',Builtin('SIZE',[v3]),Num(4))]),TextValue('')]);
    H.Call('BIO.SetEof',[v6,Binary('*',Builtin('SIZE',[v3]),Num(4))]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v6]),TextValue('')]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.TakeWord','BIO.CD','BIO.Close','BIO.Create','BIO.GetEof','BIO.Link','BIO.OpenOnDir','BIO.SetEof','BIO.bRead','BIO.bWrite','BIO.checkHALT','FsPublic.File','FsPublic.FileName','Image.image0','mCodeMnem.add','mCodeMnem.jbl','mCodeMnem.jfl','mCodeMnem.lgw','mCodeMnem.liw','mCodeMnem.nop','mCodeMnem.sgw']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

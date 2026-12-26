unit ExProgramrus;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { rus }
  var
    v1: ICell; { inp }
    v2: ICell; { out }
    v3: ICell; { Name }
    v4: ICell; { iblk }
    v5: ICell; { oblk }
    v6: ICell; { iptr }
    v7: ICell; { optr }
    v8: ICell; { ibuf }
    v9: ICell; { obuf }
    v10: ICell; { ieof }
    v11: ICell; { pos }
    v12: ICell; { ch }
    function proc13(const A: array of ICell): ICell; { get }
    begin
      Result := nil;
      CheckCount(A,0);
      if Binary('>=',v6,Num(4096)).V.Truth then begin
        Builtin('INC',[v4]);
        v6.V.Put(Num(0));
        H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v1,v4,Builtin('ADR',[v8]),Num(4096)]),v3]);
      end;
      v12.V.Put(v8.V.Item(v6.V.N));
      Builtin('INC',[v6]);
    end;
    function proc14(const A: array of ICell): ICell; { put }
    begin
      Result := nil;
      CheckCount(A,0);
      if Binary('>=',v7,Num(4096)).V.Truth then begin
        H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v2,v5,Builtin('ADR',[v9]),Num(4096)]),v3]);
        Builtin('INC',[v5]);
        v7.V.Put(Num(0));
      end;
      v9.V.Item(v7.V.N).V.Put(v12);
      Builtin('INC',[v7]);
    end;
  begin
    Result := nil;
    v1 := H.NewValue('FsPublic.File');
    v2 := H.NewValue('FsPublic.File');
    v3 := H.NewValue('FsPublic.FileName');
    v4 := Scalar('INTEGER');
    v5 := Scalar('INTEGER');
    v6 := Scalar('INTEGER');
    v7 := Scalar('INTEGER');
    v8 := Vector(Num(4095).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v9 := Vector(Num(4095).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v10 := Scalar('INTEGER');
    v11 := Scalar('INTEGER');
    v12 := Scalar('CHAR');
    H.Call('Args.ScanFlags',[]);
    H.Call('Args.TakeWord',[v3]);
    H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v1,v3]),v3]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Create',[v2]),v3]);
    v4.V.Put(Num(0));
    v6.V.Put(Num(0));
    v10.V.Put(H.Call('BIO.GetEof',[v1]));
    v5.V.Put(Num(0));
    v7.V.Put(Num(0));
    v11.V.Put(Num(0));
    if Binary('>',v10,Num(0)).V.Truth then begin
      H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v1,Num(0),Builtin('ADR',[v8]),Num(4096)]),v3]);
    end;
    if H.Call('Args.Flag?',[TextValue(#119)]).V.Truth then begin
      while Binary('>',v10,Num(0)).V.Truth do begin
        ExCheckpoint;
        proc13([]);
        if Binary('=',v12,H.Lookup('ASCII.NL')).V.Truth then begin
          v12.V.Put(Character(13));
          proc14([]);
          v12.V.Put(Character(10));
          proc14([]);
        end
        else begin
          proc14([]);
        end;
        Builtin('DEC',[v10]);
      end;
    end
    else begin
      while Binary('>',v10,Num(0)).V.Truth do begin
        ExCheckpoint;
        proc13([]);
        if Binary('=',v12,Character(9)).V.Truth then begin
          v12.V.Put(TextValue(#32));
          repeat
            ExCheckpoint;
            proc14([]);
            Builtin('INC',[v11]);
          until Binary('=',Binary('MOD',v11,Num(8)),Num(0)).V.Truth;
        end
        else
        if Binary('=',v12,Character(13)).V.Truth then begin
        end
        else begin
          proc14([]);
          if Binary('=',v12,Character(10)).V.Truth then begin
            v11.V.Put(Num(0));
          end
          else begin
            Builtin('INC',[v11]);
          end;
        end;
        Builtin('DEC',[v10]);
      end;
    end;
    if Binary('>',v7,Num(0)).V.Truth then begin
      H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v2,v5,Builtin('ADR',[v9]),v7]),v3]);
    end;
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v1]),v3]);
    H.Call('BIO.SetEof',[v2,Binary('+',Binary('*',v5,Num(4096)),v7)]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Link',[H.Call('BIO.CD',[]),v3,v2]),v3]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v2]),v3]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['ASCII.NL','Args.Flag?','Args.ScanFlags','Args.TakeWord','BIO.CD','BIO.Close','BIO.Create','BIO.GetEof','BIO.Link','BIO.OpenOnDir','BIO.SetEof','BIO.bRead','BIO.bWrite','BIO.checkHALT','FsPublic.File','FsPublic.FileName']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

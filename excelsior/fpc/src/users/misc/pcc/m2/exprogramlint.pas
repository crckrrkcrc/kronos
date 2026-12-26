unit ExProgramlint;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { lint }
  var
    v1: ICell; { buf }
    v2: ICell; { buf1 }
    v3: ICell; { look }
    v4: ICell; { all }
    v5: ICell; { dirto }
    v6: ICell; { ft }
    v7: ICell; { cd }
    v8: ICell; { f }
    v9: ICell; { vnimi }
    v10: ICell; { todsk }
    v11: ICell; { w }
    v12: ICell; { hdr }
    v13: ICell; { eof }
    v14: ICell; { nimi }
    v15: ICell; { todir }
    v16: ICell; { ap }
    v17: ICell; { yes }
    v18: ICell; { u }
    v19: ICell; { i }
    v20: ICell; { j }
    v21: ICell; { b }
    v22: ICell; { bl }
    v23: ICell; { ln }
    v24: ICell; { con }
    v25: ICell; { cc }
    function proc26(const A: array of ICell): ICell; { AskInt }
    var
      v27: ICell; { s }
      v28: ICell; { i }
      v29: ICell; { s1 }
    begin
      Result := nil;
      CheckCount(A,2);
      v27 := A[0].V.Clone;
      v28 := A[1];
      v29 := Vector(Num(80).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      H.Call('StdIO.AskStr',[v27,v29]);
      Exit(Binary('>=',H.Call('Image.GetNum',[v29,v28]),Num(0)).V.Clone);
    end;
    function proc30(const A: array of ICell): ICell; { readlab }
    var
      v31: ICell; { u }
      v32: ICell; { b }
      v33: ICell; { buf }
      v34: ICell; { buff }
      v35: ICell; { noko }
      v36: ICell; { nok }
      v37: ICell; { trk }
      v38: ICell; { sec }
      v39: ICell; { i }
      v40: ICell; { ii }
      v41: ICell; { ph }
      v42: ICell; { ll }
      v43: ICell; { lk }
      tmp44: Integer;
      tmp45: Integer;
      tmp46: Integer;
      tmp47: Integer;
      tmp48: Integer;
      tmp49: Integer;
    begin
      Result := nil;
      CheckCount(A,3);
      v31 := A[0].V.Clone;
      v32 := A[1].V.Clone;
      v33 := A[2];
      v34 := Vector(Num(4095).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v35 := Scalar('INTEGER');
      v36 := Scalar('INTEGER');
      v37 := Scalar('INTEGER');
      v38 := Scalar('INTEGER');
      v39 := Scalar('INTEGER');
      v40 := Scalar('INTEGER');
      v41 := Scalar('INTEGER');
      v42 := Scalar('INTEGER');
      v43 := Scalar('INTEGER');
      v35.V.Put(Num(0));
      v37.V.Put(Binary('DIV',Binary('*',v32,Num(32)),Num(26)));
      v38.V.Put(Binary('MOD',Binary('*',v32,Num(32)),Num(26)));
      v41.V.Put(Num(0));
      if Binary('#',v38,Num(0)).V.Truth then begin
        v39.V.Put(Num(0));
        tmp44 := Binary('-',v38,Num(1)).V.N;
        tmp45 := Num(1).V.N;
        while InLoop(v39,tmp44,tmp45) do begin
          ExCheckpoint;
          v41.V.Put(Binary('MOD',Binary('+',v41,v24.V.Item(Binary('MOD',v39,Num(4)).V.N)),Num(26)));
          Advance(v39,tmp45);
        end;
      end;
      v39.V.Put(Num(0));
      tmp46 := Num(31).V.N;
      tmp47 := Num(1).V.N;
      while InLoop(v39,tmp46,tmp47) do begin
        ExCheckpoint;
        v42.V.Put(Binary('+',Binary('+',Binary('MOD',Binary('*',v37,Num(26)),Num(32)),Binary('DIV',v41,Num(3))),Binary('*',Binary('MOD',v41,Num(3)),Num(9))));
        v43.V.Put(Binary('MOD',v42,Num(32)));
        v36.V.Put(Binary('+',Binary('DIV',Binary('*',v37,Num(26)),Num(32)),Binary('DIV',v42,Num(32))));
        if Binary('#',v36,v35).V.Truth then begin
          if H.Call('Media.ReadDisk',[v31,v36,Builtin('ADR',[v34]),Num(4096)]).V.Truth then begin
            Exit(Bool(True).V.Clone);
          end
          else begin
            v35.V.Put(v36);
          end;
        end;
        v40.V.Put(Num(0));
        tmp48 := Num(127).V.N;
        tmp49 := Num(1).V.N;
        while InLoop(v40,tmp48,tmp49) do begin
          ExCheckpoint;
          v33.V.Item(Binary('+',Binary('*',v39,Num(128)),v40).V.N).V.Put(v34.V.Item(Binary('+',Binary('*',v43,Num(128)),v40).V.N));
          Advance(v40,tmp49);
        end;
        if Binary('=',v38,Num(25)).V.Truth then begin
          v38.V.Put(Num(0));
          Builtin('INC',[v37]);
          v41.V.Put(Num(0));
        end
        else begin
          v41.V.Put(Binary('MOD',Binary('+',v41,v24.V.Item(Binary('MOD',v38,Num(4)).V.N)),Num(26)));
          Builtin('INC',[v38]);
        end;
        Advance(v39,tmp47);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function proc50(const A: array of ICell): ICell; { err }
    var
      v51: ICell; { r }
      v52: ICell; { s }
      v53: ICell; { msg }
    begin
      Result := nil;
      CheckCount(A,2);
      v51 := A[0].V.Clone;
      v52 := A[1].V.Clone;
      v53 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      if v51.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v51,v53]);
        H.Call('StdIO.WriteString',[v53]);
        H.Call('StdIO.WriteString',[v52]);
        H.Call('StdIO.WriteLn',[]);
        Builtin('HALT',[]);
      end;
    end;
    function proc54(const A: array of ICell): ICell; { Perr }
    var
      v55: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v55 := A[0].V.Clone;
      H.Call('StdIO.Show',[v55]);
      Builtin('HALT',[]);
    end;
    function proc56(const A: array of ICell): ICell; { rdnext }
    var
      v57: ICell; { ii }
      tmp58: Integer;
      tmp59: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v57 := Scalar('INTEGER');
      if proc30([v18,v21,v1]).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#86#73#71#65#32#80#76#79#75#73#83#32#35#32#37#100),v21]);
        Exit;
      end;
      H.Call('StdIO.WriteLn',[]);
      H.Call('StdIO.print',[TextValue(#80#76#79#75#75#32#35#32#37#100),v21]);
      v19.V.Put(Num(0));
      H.Call('StdIO.WriteLn',[]);
      if v3.V.Truth then begin
        v57.V.Put(Num(0));
        tmp58 := Num(4095).V.N;
        tmp59 := Num(1).V.N;
        while InLoop(v57,tmp58,tmp59) do begin
          ExCheckpoint;
          v25.V.Put(v1.V.Item(v57.V.N));
          if Binary('<',Binary('MOD',Builtin('ORD',[v25]),Num(128)),Num(32)).V.Truth then begin
            H.Call('StdIO.Write',[TextValue(#46)]);
          end
          else begin
            H.Call('StdIO.Write',[v25]);
          end;
          Advance(v57,tmp59);
        end;
      end;
      v21.V.Put(Binary('+',v21,Num(1)));
    end;
    function proc60(const A: array of ICell): ICell; { check }
    var
      v61: ICell; { pat }
      v62: ICell; { ii }
      tmp63: Integer;
      tmp64: Integer;
      tmp65: Integer;
      tmp66: Integer;
    begin
      Result := nil;
      CheckCount(A,1);
      v61 := A[0].V.Clone;
      v62 := Scalar('INTEGER');
      if Binary('>',v19,Num(4069)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v62.V.Put(Num(0));
      tmp63 := Num(8).V.N;
      tmp64 := Num(1).V.N;
      while InLoop(v62,tmp63,tmp64) do begin
        ExCheckpoint;
        v25.V.Put(v1.V.Item(Binary('+',v19,v62).V.N));
        if Binary('<',Binary('MOD',Builtin('ORD',[v25]),Num(128)),Num(32)).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end
        else begin
          v11.V.Item(v62.V.N).V.Put(v25);
        end;
        Advance(v62,tmp64);
      end;
      v11.V.Item(Num(9).V.N).V.Put(Character(0));
      if Binary('=',v61,v11).V.Truth then begin
        if Binary('=',v61,v12).V.Truth then begin
          H.Call('Strings.Str0',[v16]);
          v62.V.Put(Num(0));
          tmp65 := Num(15).V.N;
          tmp66 := Num(1).V.N;
          while InLoop(v62,tmp65,tmp66) do begin
            ExCheckpoint;
            if Binary('=',v1.V.Item(Binary('+',Binary('+',v19,Num(10)),v62).V.N),TextValue(#46)).V.Truth then begin
              v14.V.Item(v62.V.N).V.Put(Character(0));
              v14.V.Item(Builtin('HIGH',[v14]).V.N).V.Put(Builtin('CHAR',[v62]));
              while Binary('#',v1.V.Item(Binary('+',Binary('+',v19,Num(10)),v62).V.N),TextValue(#32)).V.Truth do begin
                ExCheckpoint;
                H.Call('Strings.App',[v16,v1.V.Item(Binary('+',Binary('+',v19,Num(10)),v62).V.N)]);
                Builtin('INC',[v62]);
              end;
            end
            else begin
              v14.V.Item(v62.V.N).V.Put(v1.V.Item(Binary('+',Binary('+',v19,Num(10)),v62).V.N));
            end;
            Advance(v62,tmp66);
          end;
        end;
        Exit(Bool(True).V.Clone);
      end
      else begin
        Exit(Bool(False).V.Clone);
      end;
    end;
    function proc67(const A: array of ICell): ICell; { header }
    begin
      Result := nil;
      CheckCount(A,0);
      while Binary('<',v19,Num(4069)).V.Truth do begin
        ExCheckpoint;
        if proc60([v12]).V.Truth then begin
          v19.V.Put(Binary('+',v19,Num(27)));
          Exit(Bool(False).V.Clone);
        end
        else begin
          v19.V.Put(Binary('+',v19,Num(1)));
        end;
      end;
      Exit(Bool(True).V.Clone);
    end;
    function proc68(const A: array of ICell): ICell; { otsi }
    begin
      Result := nil;
      CheckCount(A,0);
      while proc67([]).V.Truth do begin
        ExCheckpoint;
        proc56([]);
      end;
      H.Call('StdIO.WriteLn',[]);
      H.Call('StdIO.print',[TextValue(#79#76#68#32#78#65#77#69#58#37#115#37#115),v14,v16]);
      H.Call('StdIO.WriteString',[TextValue(#32#32#32#32#32#78#69#87#32#78#65#77#69#58)]);
      if v4.V.Truth then begin
        if Binary('=',v16,TextValue(#46#108)).V.Truth then begin
          H.Call('Strings.AppStr',[v14,TextValue(#46#99#111#100)]);
        end
        else begin
          H.Call('Strings.AppStr',[v14,v16]);
        end;
        H.Call('StdIO.Show',[v14]);
        H.Call('Strings.Str1',[v9,v14]);
      end
      else begin
        H.Call('StdIO.Bell',[]);
        H.Call('StdIO.ReadStr',[v9]);
        H.Call('StdIO.WriteLn',[]);
      end;
    end;
    function proc69(const A: array of ICell): ICell; { sulge }
    begin
      Result := nil;
      CheckCount(A,0);
      proc50([H.Call('BIO.bWrite',[v6,v22,Builtin('ADR',[v2]),v20]),v10]);
      v23.V.Put(Binary('+',v23,v20));
      H.Call('StdIO.print',[TextValue(#80#73#75#75#85#83#32#37#100),v23]);
      H.Call('BIO.SetEof',[v6,v23]);
      proc50([H.Call('BIO.Link',[v5,v9,v6]),v9]);
      proc50([H.Call('BIO.Close',[v6]),v9]);
      proc50([H.Call('BIO.Close',[v5]),v15]);
    end;
    function proc70(const A: array of ICell): ICell; { nextfile }
    begin
      Result := nil;
      CheckCount(A,0);
      if Binary('=',v9.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        while Unary('NOT',Bool(proc60([v12]).V.Truth or proc60([v13]).V.Truth)).V.Truth do begin
          ExCheckpoint;
          if Binary('>',v19,Num(4069)).V.Truth then begin
            proc56([]);
          end
          else begin
            Builtin('INC',[v19]);
          end;
        end;
        Exit(proc60([v12]).V.Clone);
      end;
      if proc60([v12]).V.Truth then begin
        H.Call('StdIO.Show',[TextValue(#83#73#83#69#78#68#70#65#73#76#73#32#80#73#75#75#85#83#32#48)]);
        Exit(Bool(True).V.Clone);
      end;
      H.Call('Strings.Str1',[v11,v15]);
      H.Call('BIO.GoPath',[v7,v5,v11,Callback(@proc54)]);
      if Unary('NOT',H.Call('BIO.OpenOnDir',[v5,v8,v9])).V.Truth then begin
        proc50([H.Call('BIO.UnLink',[v5,v9]),v9]);
        proc50([H.Call('BIO.Close',[v8]),v9]);
      end;
      proc50([H.Call('BIO.CreateOnVolume',[v6,v10]),v10]);
      v22.V.Put(Num(0));
      v20.V.Put(Num(0));
      v23.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        if Binary('=',v1.V.Item(v19.V.N),TextValue(#35)).V.Truth then begin
          if proc60([v13]).V.Truth then begin
            proc69([]);
            Exit(Bool(False).V.Clone);
          end;
          if proc60([v12]).V.Truth then begin
            proc69([]);
            Exit(Bool(True).V.Clone);
          end;
        end;
        if Binary('=',v19,Num(4096)).V.Truth then begin
          proc56([]);
        end;
        if Binary('=',v20,Num(4096)).V.Truth then begin
          proc50([H.Call('BIO.bWrite',[v6,v22,Builtin('ADR',[v2]),v20]),v10]);
          v23.V.Put(Binary('+',v23,Num(4096)));
          v22.V.Put(Binary('+',v22,Num(1)));
          v20.V.Put(Num(0));
        end;
        v2.V.Item(v20.V.N).V.Put(v1.V.Item(v19.V.N));
        v20.V.Put(Binary('+',v20,Num(1)));
        v19.V.Put(Binary('+',v19,Num(1)));
      end;
    end;
  begin
    Result := nil;
    v1 := Vector(Num(4099).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := Vector(Num(4099).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v3 := Scalar('BOOLEAN');
    v4 := Scalar('BOOLEAN');
    v5 := H.NewValue('FsPublic.File');
    v6 := H.NewValue('FsPublic.File');
    v7 := H.NewValue('FsPublic.File');
    v8 := H.NewValue('FsPublic.File');
    v9 := H.NewValue('FsPublic.FileName');
    v10 := H.NewValue('FsPublic.VolumeName');
    v11 := Vector(Num(63).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v12 := Vector(Num(63).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v13 := Vector(Num(63).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v14 := Vector(Num(63).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v15 := Vector(Num(63).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v16 := Vector(Num(63).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v17 := Vector(Num(63).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v18 := Scalar('INTEGER');
    v19 := Scalar('INTEGER');
    v20 := Scalar('INTEGER');
    v21 := Scalar('INTEGER');
    v22 := Scalar('INTEGER');
    v23 := Scalar('INTEGER');
    v24 := Vector(Num(3).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
    v25 := Scalar('CHAR');
    v24.V.Item(Num(0).V.N).V.Put(Num(13));
    v24.V.Item(Num(1).V.N).V.Put(Num(8));
    v24.V.Item(Num(2).V.N).V.Put(Num(13));
    v24.V.Item(Num(3).V.N).V.Put(Num(21));
    v7.V.Put(H.Call('BIO.CD',[]));
    H.Call('Args.ScanFlags',[]);
    v4.V.Put(H.Call('Args.Flag?',[TextValue(#97)]));
    v3.V.Put(H.Call('Args.Flag?',[TextValue(#108)]));
    H.Call('Args.TakeWord',[v11]);
    proc50([H.Call('Media.VolDrv',[v11,v18]),v11]);
    H.Call('StdIO.AskStr',[TextValue(#32#32#84#79#32#68#73#83#75#58),v10]);
    H.Call('StdIO.AskStr',[TextValue(#32#32#84#79#32#68#73#82#32#58),v15]);
    H.Call('StdIO.print',[TextValue(#32#32#32#70#114#111#109#32#37#115#32#116#111#32),v11]);
    H.Call('StdIO.print',[TextValue(#37#115#32#37#115#92#110),v10,v15]);
    if Unary('NOT',H.Call('StdIO.QueryLn',[TextValue(#79#75#63)])).V.Truth then begin
      Builtin('HALT',[]);
    end;
    H.Call('Strings.AppStr',[v15,TextValue(#47#42)]);
    v19.V.Put(Num(4096));
    v21.V.Put(Num(0));
    while Bool(Binary('<',v21,Num(4)).V.Truth or Binary('>',v21,Num(58)).V.Truth).V.Truth do begin
      ExCheckpoint;
      if proc26([TextValue(#77#105#108#108#105#115#101#115#116#32#112#108#111#107#105#115#116#32#97#108#97#116#101#115#63#32#40#52#46#46#53#56#41#44#32#82#69#84#85#82#78#45#97#108#103#117#115#101#115#116#32),v21]).V.Truth then begin
        v21.V.Put(Num(4));
      end;
      H.Call('StdIO.WriteLn',[]);
    end;
    H.Call('Strings.Str1',[v12,TextValue(#35#35#35#72#68#82#35#35#35)]);
    H.Call('Strings.Str1',[v13,TextValue(#35#35#35#69#79#70#35#35#35)]);
    proc68([]);
    while proc70([]).V.Truth do begin
      ExCheckpoint;
      proc68([]);
    end;
    H.Call('StdIO.WriteLn',[]);
    H.Call('StdIO.Show',[TextValue(#66#89#69)]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.Flag?','Args.ScanFlags','Args.TakeWord','BIO.CD','BIO.Close','BIO.CreateOnVolume','BIO.GoPath','BIO.Link','BIO.OpenOnDir','BIO.SetEof','BIO.UnLink','BIO.bWrite','FsPublic.File','FsPublic.FileName','FsPublic.VisFSerr','FsPublic.VolumeName','Image.GetNum','Media.ReadDisk','Media.VolDrv','StdIO.AskStr','StdIO.Bell','StdIO.QueryLn','StdIO.ReadStr','StdIO.Show','StdIO.Write','StdIO.WriteLn','StdIO.WriteString','StdIO.print','Strings.App','Strings.AppStr','Strings.Str0','Strings.Str1']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

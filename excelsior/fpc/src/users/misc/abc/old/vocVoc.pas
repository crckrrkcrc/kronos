unit vocVoc;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { vocVoc }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v115: ICell;
    v116: ICell;
    v117: ICell;
    tmp118: Integer;
    tmp119: Integer;
    tmp120: Integer;
    tmp121: Integer;
    function p5(const A: array of ICell): ICell; { open }
    var
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v6:=A[0];
      v7:=A[1].V.Clone;
      v8:=H.NewValue('FsPublic.FileName');
      v9:=Scalar('INTEGER');
      v10:=Scalar('BOOLEAN');
      v9.V.Put(Num(0));
      while ArcBinary('>=',v3.V.Item(v9.V.N).V.Field('index'),Num(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v9]);
        if ArcBinary('>',v9,Builtin('HIGH',[v3])).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
      end;
      v6.V.Put(Builtin('ADR',[v3.V.Item(v9.V.N)]));
      v9.V.Put(Num(0));
      while Bool(Bool(ArcBinary('<',v9,Builtin('HIGH',[v8])).V.Truth and ArcBinary('<=',v9,Builtin('HIGH',[v7])).V.Truth).V.Truth and ArcBinary('#',v7.V.Item(v9.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v8.V.Item(v9.V.N).V.Put(v7.V.Item(v9.V.N));
        Builtin('INC',[v9]);
      end;
      v8.V.Item(v9.V.N).V.Put(Character(0));
      v8.V.Item(Builtin('HIGH',[v8]).V.N).V.Put(CastTo(Scalar('CHAR'),v9));
      v10.V.Put(Bool(False));
      H.Call('FileNames.ChangeExt',[v8,TextValue(#120)]);
      v10.V.Put(Bool(v10.V.Truth or H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v6.V.Deref.V.Field('index'),v8]).V.Truth));
      H.Call('FileNames.ChangeExt',[v8,TextValue(#114)]);
      v10.V.Put(Bool(v10.V.Truth or H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v6.V.Deref.V.Field('keys'),v8]).V.Truth));
      H.Call('FileNames.ChangeExt',[v8,TextValue(#116)]);
      v10.V.Put(Bool(v10.V.Truth or H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v6.V.Deref.V.Field('trns'),v8]).V.Truth));
      if v10.V.Truth then begin
        StoreValue(v6.V.Deref.V.Field('index'),ArcUnary('-',Num(1)));
        v6.V.Put(Scalar('ADDRESS'));
        Exit(v10.V.Clone);
      end;
      v10.V.Put(H.Call('BIO.bRead',[v6.V.Deref.V.Field('index'),Num(0),Builtin('ADR',[v6.V.Deref.V.Field('map')]),ArcBinary('*',Builtin('SIZE',[v6.V.Deref.V.Field('map')]),Num(4))]));
      StoreValue(v6.V.Deref.V.Field('i_blk'),ArcUnary('-',Num(1)));
      StoreValue(v6.V.Deref.V.Field('k_blk'),ArcUnary('-',Num(1)));
      StoreValue(v6.V.Deref.V.Field('t_blk'),ArcUnary('-',Num(1)));
      Exit(v10.V.Clone);
    end;
    function p11(const A: array of ICell): ICell; { close }
    var
      v12: ICell;
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0];
      v13:=Scalar('BOOLEAN');
      if ArcBinary('=',v12,Scalar('ADDRESS')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v13.V.Put(H.Call('BIO.Close',[v12.V.Deref.V.Field('index')]));
      v13.V.Put(Bool(H.Call('BIO.Close',[v12.V.Deref.V.Field('keys')]).V.Truth or v13.V.Truth));
      v13.V.Put(Bool(H.Call('BIO.Close',[v12.V.Deref.V.Field('trns')]).V.Truth or v13.V.Truth));
      StoreValue(v12.V.Deref.V.Field('index'),ArcUnary('-',Num(1)));
      v12.V.Put(Scalar('ADDRESS'));
      Exit(v13.V.Clone);
    end;
    function p14(const A: array of ICell): ICell; { create }
    var
      v15: ICell;
      v16: ICell;
      v17: ICell;
      v18: ICell;
      v19: ICell;
      tmp20: Integer;
      tmp21: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v15:=A[0];
      v16:=A[1].V.Clone;
      v17:=H.NewValue('FsPublic.FileName');
      v18:=Scalar('INTEGER');
      v19:=Scalar('BOOLEAN');
      v18.V.Put(Num(0));
      while ArcBinary('>=',v3.V.Item(v18.V.N).V.Field('index'),Num(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v18]);
        if ArcBinary('>',v18,Builtin('HIGH',[v3])).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
      end;
      v15.V.Put(Builtin('ADR',[v3.V.Item(v18.V.N)]));
      v18.V.Put(Num(0));
      while Bool(Bool(ArcBinary('<',v18,Builtin('HIGH',[v17])).V.Truth and ArcBinary('<=',v18,Builtin('HIGH',[v16])).V.Truth).V.Truth and ArcBinary('#',v16.V.Item(v18.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v17.V.Item(v18.V.N).V.Put(v16.V.Item(v18.V.N));
        Builtin('INC',[v18]);
      end;
      v17.V.Item(v18.V.N).V.Put(Character(0));
      v17.V.Item(Builtin('HIGH',[v17]).V.N).V.Put(CastTo(Scalar('CHAR'),v18));
      v19.V.Put(Bool(Bool(H.Call('BIO.Create',[v15.V.Deref.V.Field('index')]).V.Truth or H.Call('BIO.Create',[v15.V.Deref.V.Field('keys')]).V.Truth).V.Truth or H.Call('BIO.Create',[v15.V.Deref.V.Field('trns')]).V.Truth));
      H.Call('FileNames.ChangeExt',[v17,TextValue(#120)]);
      v19.V.Put(Bool(v19.V.Truth or H.Call('BIO.Link',[H.Call('BIO.CD',[]),v17,v15.V.Deref.V.Field('index')]).V.Truth));
      H.Call('FileNames.ChangeExt',[v17,TextValue(#114)]);
      v19.V.Put(Bool(v19.V.Truth or H.Call('BIO.Link',[H.Call('BIO.CD',[]),v17,v15.V.Deref.V.Field('keys')]).V.Truth));
      H.Call('FileNames.ChangeExt',[v17,TextValue(#116)]);
      v19.V.Put(Bool(v19.V.Truth or H.Call('BIO.Link',[H.Call('BIO.CD',[]),v17,v15.V.Deref.V.Field('trns')]).V.Truth));
      if v19.V.Truth then begin
        StoreValue(v15.V.Deref.V.Field('index'),ArcUnary('-',Num(1)));
        v15.V.Put(Scalar('ADDRESS'));
        Exit(v19.V.Clone);
      end;
      v18.V.Put(Num(0));
      tmp20 := Builtin('HIGH',[v15.V.Deref.V.Field('map')]).V.N;
      tmp21 := Num(1).V.N;
      while InLoop(v18,tmp20,tmp21) do begin
        ExCheckpoint;
        StoreValue(v15.V.Deref.V.Field('map').V.Item(v18.V.N),Num(0));
        Advance(v18,tmp21);
      end;
      v19.V.Put(H.Call('BIO.bWrite',[v15.V.Deref.V.Field('index'),Num(0),Builtin('ADR',[v15.V.Deref.V.Field('map')]),ArcBinary('*',Builtin('SIZE',[v15.V.Deref.V.Field('map')]),Num(4))]));
      H.Call('BIO.SetEof',[v15.V.Deref.V.Field('index'),ArcBinary('*',Builtin('SIZE',[v15.V.Deref.V.Field('map')]),Num(4))]);
      StoreValue(v15.V.Deref.V.Field('i_blk'),ArcUnary('-',Num(1)));
      StoreValue(v15.V.Deref.V.Field('k_blk'),ArcUnary('-',Num(1)));
      StoreValue(v15.V.Deref.V.Field('t_blk'),ArcUnary('-',Num(1)));
      Exit(v19.V.Clone);
    end;
    function p22(const A: array of ICell): ICell; { read_key }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v23:=A[0].V.Clone;
      v24:=A[1].V.Clone;
      v25:=A[2];
      v26:=Scalar('INTEGER');
      v27:=Scalar('INTEGER');
      v28:=Scalar('BOOLEAN');
      v26.V.Put(Num(0));
      v27.V.Put(ArcBinary('DIV',v24,Num(4096)));
      v24.V.Put(ArcBinary('MOD',v24,Num(4096)));
      while True do begin
        ExCheckpoint;
        if ArcBinary('#',v23.V.Deref.V.Field('k_blk'),v27).V.Truth then begin
          v28.V.Put(H.Call('BIO.bRead',[v23.V.Deref.V.Field('keys'),v27,Builtin('ADR',[v23.V.Deref.V.Field('k_bf')]),Num(4096)]));
          StoreValue(v23.V.Deref.V.Field('k_blk'),v27);
          if v28.V.Truth then begin
            v25.V.Item(v26.V.N).V.Put(Character(0));
            StoreValue(v23.V.Deref.V.Field('k_blk'),ArcUnary('-',Num(1)));
            Exit(v28.V.Clone);
          end;
        end;
        while ArcBinary('<',v24,Num(4096)).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v23.V.Deref.V.Field('k_bf').V.Item(v24.V.N),H.Lookup('ASCII.NL')).V.Truth then begin
            v25.V.Item(v26.V.N).V.Put(Character(0));
            Exit(Bool(False).V.Clone);
          end;
          if ArcBinary('=',v26,Builtin('HIGH',[v25])).V.Truth then begin
            v25.V.Item(v26.V.N).V.Put(Character(0));
            Exit(Bool(False).V.Clone);
          end;
          v25.V.Item(v26.V.N).V.Put(v23.V.Deref.V.Field('k_bf').V.Item(v24.V.N));
          Builtin('INC',[v26]);
          Builtin('INC',[v24]);
        end;
        v24.V.Put(Num(0));
        Builtin('INC',[v27]);
      end;
    end;
    function p29(const A: array of ICell): ICell; { read_tns }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v30:=A[0].V.Clone;
      v31:=A[1].V.Clone;
      v32:=A[2];
      v33:=Scalar('INTEGER');
      v34:=Scalar('INTEGER');
      v35:=Scalar('BOOLEAN');
      v33.V.Put(Num(0));
      v34.V.Put(ArcBinary('DIV',v31,Num(4096)));
      v31.V.Put(ArcBinary('MOD',v31,Num(4096)));
      while True do begin
        ExCheckpoint;
        if ArcBinary('#',v30.V.Deref.V.Field('t_blk'),v34).V.Truth then begin
          v35.V.Put(H.Call('BIO.bRead',[v30.V.Deref.V.Field('trns'),v34,Builtin('ADR',[v30.V.Deref.V.Field('t_bf')]),Num(4096)]));
          StoreValue(v30.V.Deref.V.Field('t_blk'),v34);
          if v35.V.Truth then begin
            v32.V.Item(v33.V.N).V.Put(Character(0));
            StoreValue(v30.V.Deref.V.Field('t_blk'),ArcUnary('-',Num(1)));
            Exit(v35.V.Clone);
          end;
        end;
        while ArcBinary('<',v31,Num(4096)).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v30.V.Deref.V.Field('t_bf').V.Item(v31.V.N),H.Lookup('ASCII.NL')).V.Truth then begin
            v32.V.Item(v33.V.N).V.Put(Character(0));
            Exit(Bool(False).V.Clone);
          end;
          if ArcBinary('=',v33,Builtin('HIGH',[v32])).V.Truth then begin
            v32.V.Item(v33.V.N).V.Put(Character(0));
            Exit(Bool(False).V.Clone);
          end;
          v32.V.Item(v33.V.N).V.Put(v30.V.Deref.V.Field('t_bf').V.Item(v31.V.N));
          Builtin('INC',[v33]);
          Builtin('INC',[v31]);
        end;
        v31.V.Put(Num(0));
        Builtin('INC',[v34]);
      end;
    end;
    function p36(const A: array of ICell): ICell; { read_item }
    var
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v37:=A[0].V.Clone;
      v38:=A[1].V.Clone;
      v39:=A[2];
      v40:=Scalar('INTEGER');
      v41:=Scalar('INTEGER');
      v42:=Scalar('BOOLEAN');
      v43:=Scalar('ADDRESS');
      v43.V.Put(Builtin('ADR',[v39]));
      v40.V.Put(Num(0));
      v41.V.Put(ArcBinary('DIV',v38,Num(4096)));
      v38.V.Put(ArcBinary('MOD',v38,Num(4096)));
      while True do begin
        ExCheckpoint;
        if ArcBinary('#',v37.V.Deref.V.Field('i_blk'),v41).V.Truth then begin
          v42.V.Put(H.Call('BIO.bRead',[v37.V.Deref.V.Field('index'),v41,Builtin('ADR',[v37.V.Deref.V.Field('i_bf')]),Num(4096)]));
          StoreValue(v37.V.Deref.V.Field('i_blk'),v41);
          if v42.V.Truth then begin
            StoreValue(v37.V.Deref.V.Field('i_blk'),ArcUnary('-',Num(1)));
            Exit(v42.V.Clone);
          end;
        end;
        while ArcBinary('<',v38,Num(4096)).V.Truth do begin
          ExCheckpoint;
          StoreValue(v43.V.Deref.V.Item(v40.V.N),v37.V.Deref.V.Field('i_bf').V.Item(v38.V.N));
          Builtin('INC',[v40]);
          Builtin('INC',[v38]);
          if ArcBinary('>',v40,Builtin('HIGH',[v43.V.Deref])).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
        end;
        v38.V.Put(Num(0));
        Builtin('INC',[v41]);
      end;
    end;
    function p44(const A: array of ICell): ICell; { cmp }
    var
      v45: ICell;
      v49: ICell;
      v50: ICell;
      function p46(const A: array of ICell): ICell; { Match }
      var
        v47: ICell;
        v48: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v47:=A[0].V.Clone;
        v48:=A[1].V.Clone;
        while ArcBinary('#',H.Lookup('vocVoc.key').V.Item(v47.V.N),TextValue(#42)).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',H.Lookup('vocVoc.key').V.Item(v47.V.N),Character(0)).V.Truth then begin
            Exit(ArcBinary('=',v45.V.Item(v48.V.N),Character(0)).V.Clone);
          end
          else
          if ArcBinary('=',H.Lookup('vocVoc.key').V.Item(v47.V.N),v45.V.Item(v48.V.N)).V.Truth then begin
            Builtin('INC',[v48]);
            Builtin('INC',[v47]);
          end
          else begin
            Exit(Bool(False).V.Clone);
          end;
        end;
        while ArcBinary('=',H.Lookup('vocVoc.key').V.Item(v47.V.N),TextValue(#42)).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v47]);
        end;
        if ArcBinary('=',H.Lookup('vocVoc.key').V.Item(v47.V.N),Character(0)).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        while ArcBinary('#',v45.V.Item(v48.V.N),Character(0)).V.Truth do begin
          ExCheckpoint;
          if p46([v47,v48]).V.Truth then begin
            Exit(Bool(True).V.Clone);
          end;
          Builtin('INC',[v48]);
        end;
        Exit(Bool(False).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v45:=A[0];
      v49:=Scalar('INTEGER');
      v50:=Scalar('INTEGER');
      v49.V.Put(Num(0));
      v50.V.Put(Num(0));
      while ArcBinary('#',H.Lookup('vocVoc.key').V.Item(v49.V.N),TextValue(#42)).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',H.Lookup('vocVoc.key').V.Item(v49.V.N),Character(0)).V.Truth then begin
          if ArcBinary('=',v45.V.Item(v50.V.N),Character(0)).V.Truth then begin
            Exit(AddRange(Scalar('BITSET'),Num(1),nil).V.Clone);
          end
          else begin
            Exit(AddRange(Scalar('BITSET'),Num(0),nil).V.Clone);
          end;
        end
        else
        if ArcBinary('=',v45.V.Item(v50.V.N),Character(0)).V.Truth then begin
          Exit(AddRange(Scalar('BITSET'),Num(2),nil).V.Clone);
        end
        else
        if ArcBinary('=',H.Lookup('vocVoc.key').V.Item(v49.V.N),v45.V.Item(v50.V.N)).V.Truth then begin
          Builtin('INC',[v50]);
          Builtin('INC',[v49]);
        end
        else
        if ArcBinary('>',H.Lookup('vocVoc.key').V.Item(v49.V.N),v45.V.Item(v50.V.N)).V.Truth then begin
          Exit(AddRange(Scalar('BITSET'),Num(2),nil).V.Clone);
        end
        else begin
          Exit(AddRange(Scalar('BITSET'),Num(0),nil).V.Clone);
        end;
      end;
      while ArcBinary('=',H.Lookup('vocVoc.key').V.Item(v49.V.N),TextValue(#42)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v49]);
      end;
      if ArcBinary('=',H.Lookup('vocVoc.key').V.Item(v49.V.N),Character(0)).V.Truth then begin
        Exit(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(2),nil).V.Clone);
      end;
      while ArcBinary('#',v45.V.Item(v50.V.N),Character(0)).V.Truth do begin
        ExCheckpoint;
        if p46([v49,v50]).V.Truth then begin
          Exit(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(2),nil).V.Clone);
        end;
        Builtin('INC',[v50]);
      end;
      Exit(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil).V.Clone);
    end;
    function p51(const A: array of ICell): ICell; { find_scan }
    var
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v52:=A[0].V.Clone;
      v53:=A[1].V.Clone;
      v54:=A[2].V.Clone;
      v55:=ArcVector(Num(0),H.Lookup('vocVoc.HIGH.ptrs'),Scalar('INTEGER'));
      v56:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v57:=Scalar('BOOLEAN');
      v58:=Scalar('BITSET');
      if ArcBinary('<=',v53,Num(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v57.V.Put(Bool(p36([v52,v53,v55]).V.Truth or p22([v52,v55.V.Item(Num(2).V.N),v56]).V.Truth));
      if v57.V.Truth then begin
        Exit(v57.V.Clone);
      end;
      v58.V.Put(p44([v56]));
      if ArcBinary('IN',Num(0),v58).V.Truth then begin
        v57.V.Put(p51([v52,v55.V.Item(Num(0).V.N),v54]));
        if v57.V.Truth then begin
          Exit(v57.V.Clone);
        end;
      end;
      if Bool(ArcBinary('IN',Num(1),v58).V.Truth and ArcBinary('>=',v55.V.Item(Num(3).V.N),Num(0)).V.Truth).V.Truth then begin
        H.Lookup('vocVoc.word').V.Put(v56);
        v57.V.Put(p29([v52,v55.V.Item(Num(3).V.N),H.Lookup('vocVoc.trn')]));
        if v57.V.Truth then begin
          Exit(v57.V.Clone);
        end;
        if v54.V.Invoke([]).V.Truth then begin
          Exit(v2.V.Clone);
        end;
      end;
      if ArcBinary('IN',Num(2),v58).V.Truth then begin
        v57.V.Put(p51([v52,v55.V.Item(Num(1).V.N),v54]));
        if v57.V.Truth then begin
          Exit(v57.V.Clone);
        end;
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p59(const A: array of ICell): ICell; { find }
    var
      v60: ICell;
      v61: ICell;
      v62: ICell;
      v63: ICell;
      tmp64: Integer;
      tmp65: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v60:=A[0].V.Clone;
      v61:=A[1].V.Clone;
      v62:=Scalar('BOOLEAN');
      v63:=Scalar('CHAR');
      if ArcBinary('=',v60,Scalar('ADDRESS')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if ArcBinary('=',H.Lookup('vocVoc.key').V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if ArcBinary('=',H.Lookup('vocVoc.key').V.Item(Num(0).V.N),TextValue(#42)).V.Truth then begin
        v63.V.Put(Character(0));
        tmp64 := CastTo(Scalar('CHAR'),v1).V.N;
        tmp65 := Num(1).V.N;
        while InLoop(v63,tmp64,tmp65) do begin
          ExCheckpoint;
          v62.V.Put(p51([v60,v60.V.Deref.V.Field('map').V.Item(CastTo(Scalar('INTEGER'),v63).V.N),v61]));
          if ArcBinary('=',v62,v2).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          if v62.V.Truth then begin
            Exit(v62.V.Clone);
          end;
          Advance(v63,tmp65);
        end;
      end
      else begin
        v62.V.Put(p51([v60,v60.V.Deref.V.Field('map').V.Item(CastTo(Scalar('INTEGER'),v4.V.Item(H.Lookup('vocVoc.key').V.Item(Num(0).V.N).V.N)).V.N),v61]));
        if ArcBinary('=',v62,v2).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        if v62.V.Truth then begin
          Exit(v62.V.Clone);
        end;
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p66(const A: array of ICell): ICell; { put_ind }
    var
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v67:=A[0].V.Clone;
      v68:=A[1].V.Clone;
      v69:=A[2].V.Clone;
      v70:=A[3].V.Clone;
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v73:=Scalar('BOOLEAN');
      v74:=Scalar('ADDRESS');
      if ArcBinary('<=',v70,Num(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v74.V.Put(v69);
      v71.V.Put(Num(0));
      v72.V.Put(ArcBinary('DIV',v68,Num(4096)));
      v68.V.Put(ArcBinary('MOD',v68,Num(4096)));
      while True do begin
        ExCheckpoint;
        if ArcBinary('#',v67.V.Deref.V.Field('i_blk'),v72).V.Truth then begin
          v73.V.Put(H.Call('BIO.bRead',[v67.V.Deref.V.Field('index'),v72,Builtin('ADR',[v67.V.Deref.V.Field('i_bf')]),Num(4096)]));
          StoreValue(v67.V.Deref.V.Field('i_blk'),v72);
          if ArcBinary('=',v73,H.Lookup('FsPublic.NoSuchBlock')).V.Truth then begin
            v73.V.Put(Bool(False));
          end;
          if v73.V.Truth then begin
            StoreValue(v67.V.Deref.V.Field('i_blk'),ArcUnary('-',Num(1)));
            Exit(v73.V.Clone);
          end;
        end;
        while ArcBinary('<',v68,Num(4096)).V.Truth do begin
          ExCheckpoint;
          StoreValue(v67.V.Deref.V.Field('i_bf').V.Item(v68.V.N),v74.V.Deref.V.Item(v71.V.N));
          Builtin('INC',[v71]);
          Builtin('INC',[v68]);
          if ArcBinary('>=',v71,v70).V.Truth then begin
            v73.V.Put(H.Call('BIO.bWrite',[v67.V.Deref.V.Field('index'),v72,Builtin('ADR',[v67.V.Deref.V.Field('i_bf')]),Num(4096)]));
            Exit(v73.V.Clone);
          end;
        end;
        v73.V.Put(H.Call('BIO.bWrite',[v67.V.Deref.V.Field('index'),v72,Builtin('ADR',[v67.V.Deref.V.Field('i_bf')]),Num(4096)]));
        if v73.V.Truth then begin
          Exit(v73.V.Clone);
        end;
        v68.V.Put(Num(0));
        Builtin('INC',[v72]);
      end;
    end;
    function p75(const A: array of ICell): ICell; { remove }
    var
      v76: ICell;
      v83: ICell;
      v84: ICell;
      function p77(const A: array of ICell): ICell; { rem_scan }
      var
        v78: ICell;
        v79: ICell;
        v80: ICell;
        v81: ICell;
        v82: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v78:=A[0].V.Clone;
        v79:=ArcVector(Num(0),H.Lookup('vocVoc.HIGH.ptrs'),Scalar('INTEGER'));
        v80:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
        v81:=Scalar('BOOLEAN');
        v82:=Scalar('INTEGER');
        if ArcBinary('<=',v78,Num(0)).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        v81.V.Put(Bool(p36([v76,v78,v79]).V.Truth or p22([v76,v79.V.Item(Num(2).V.N),v80]).V.Truth));
        if v81.V.Truth then begin
          Exit(v81.V.Clone);
        end;
        if ArcBinary('>',v80,H.Lookup('vocVoc.key')).V.Truth then begin
          v81.V.Put(p77([v79.V.Item(Num(0).V.N)]));
        end
        else
        if ArcBinary('=',v80,H.Lookup('vocVoc.key')).V.Truth then begin
          v82.V.Put(ArcUnary('-',Num(1)));
          v81.V.Put(p66([v76,ArcBinary('+',v78,Num(12)),Builtin('ADR',[v82]),Num(4)]));
        end
        else begin
          v81.V.Put(p77([v79.V.Item(Num(1).V.N)]));
        end;
        Exit(v81.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v76:=A[0].V.Clone;
      v83:=Scalar('BOOLEAN');
      v84:=Scalar('CHAR');
      if ArcBinary('=',v76,Scalar('ADDRESS')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      if ArcBinary('=',H.Lookup('vocVoc.key').V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      Exit(p77([v76.V.Deref.V.Field('map').V.Item(CastTo(Scalar('INTEGER'),v4.V.Item(H.Lookup('vocVoc.key').V.Item(Num(0).V.N).V.N)).V.N)]).V.Clone);
    end;
    function p85(const A: array of ICell): ICell; { put }
    var
      v86: ICell;
      v113: ICell;
      v114: ICell;
      function p87(const A: array of ICell): ICell; { put_key }
      var
        v88: ICell;
        v89: ICell;
        v90: ICell;
        v91: ICell;
        v92: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v88:=Scalar('INTEGER');
        v89:=Scalar('INTEGER');
        v90:=Scalar('INTEGER');
        v91:=Scalar('BOOLEAN');
        v92:=Scalar('ADDRESS');
        v90.V.Put(H.Call('BIO.GetEof',[v86.V.Deref.V.Field('keys')]));
        v88.V.Put(Num(0));
        v89.V.Put(ArcBinary('DIV',v90,Num(4096)));
        v90.V.Put(ArcBinary('MOD',v90,Num(4096)));
        while True do begin
          ExCheckpoint;
          if ArcBinary('#',v86.V.Deref.V.Field('k_blk'),v89).V.Truth then begin
            if ArcBinary('#',v90,Num(0)).V.Truth then begin
              v91.V.Put(H.Call('BIO.bRead',[v86.V.Deref.V.Field('keys'),v89,Builtin('ADR',[v86.V.Deref.V.Field('k_bf')]),Num(4096)]));
              if v91.V.Truth then begin
                StoreValue(v86.V.Deref.V.Field('k_blk'),ArcUnary('-',Num(1)));
                Exit(v91.V.Clone);
              end;
            end;
            StoreValue(v86.V.Deref.V.Field('k_blk'),v89);
          end;
          while ArcBinary('<',v90,Num(4096)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',H.Lookup('vocVoc.word').V.Item(v88.V.N),Character(0)).V.Truth then begin
              StoreValue(v86.V.Deref.V.Field('k_bf').V.Item(v90.V.N),H.Lookup('ASCII.NL'));
            end
            else begin
              StoreValue(v86.V.Deref.V.Field('k_bf').V.Item(v90.V.N),H.Lookup('vocVoc.word').V.Item(v88.V.N));
            end;
            if ArcBinary('=',H.Lookup('vocVoc.word').V.Item(v88.V.N),Character(0)).V.Truth then begin
              Builtin('INC',[v88]);
              Builtin('INC',[v90]);
              v91.V.Put(H.Call('BIO.bWrite',[v86.V.Deref.V.Field('keys'),v89,Builtin('ADR',[v86.V.Deref.V.Field('k_bf')]),Num(4096)]));
              H.Call('BIO.SetEof',[v86.V.Deref.V.Field('keys'),ArcBinary('+',ArcBinary('*',v89,Num(4096)),v90)]);
              Exit(v91.V.Clone);
            end;
            Builtin('INC',[v88]);
            Builtin('INC',[v90]);
          end;
          v91.V.Put(H.Call('BIO.bWrite',[v86.V.Deref.V.Field('keys'),v89,Builtin('ADR',[v86.V.Deref.V.Field('k_bf')]),Num(4096)]));
          if v91.V.Truth then begin
            Exit(v91.V.Clone);
          end;
          v90.V.Put(Num(0));
          Builtin('INC',[v89]);
        end;
      end;
      function p93(const A: array of ICell): ICell; { put_trn }
      var
        v94: ICell;
        v95: ICell;
        v96: ICell;
        v97: ICell;
        v98: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v94:=Scalar('INTEGER');
        v95:=Scalar('INTEGER');
        v96:=Scalar('INTEGER');
        v97:=Scalar('BOOLEAN');
        v98:=Scalar('ADDRESS');
        v96.V.Put(H.Call('BIO.GetEof',[v86.V.Deref.V.Field('trns')]));
        v94.V.Put(Num(0));
        v95.V.Put(ArcBinary('DIV',v96,Num(4096)));
        v96.V.Put(ArcBinary('MOD',v96,Num(4096)));
        while True do begin
          ExCheckpoint;
          if ArcBinary('#',v86.V.Deref.V.Field('t_blk'),v95).V.Truth then begin
            if ArcBinary('#',v96,Num(0)).V.Truth then begin
              v97.V.Put(H.Call('BIO.bRead',[v86.V.Deref.V.Field('trns'),v95,Builtin('ADR',[v86.V.Deref.V.Field('t_bf')]),Num(4096)]));
              if v97.V.Truth then begin
                StoreValue(v86.V.Deref.V.Field('t_blk'),ArcUnary('-',Num(1)));
                Exit(v97.V.Clone);
              end;
            end;
            StoreValue(v86.V.Deref.V.Field('t_blk'),v95);
          end;
          while ArcBinary('<',v96,Num(4096)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',H.Lookup('vocVoc.trn').V.Item(v94.V.N),Character(0)).V.Truth then begin
              StoreValue(v86.V.Deref.V.Field('t_bf').V.Item(v96.V.N),H.Lookup('ASCII.NL'));
            end
            else begin
              StoreValue(v86.V.Deref.V.Field('t_bf').V.Item(v96.V.N),H.Lookup('vocVoc.trn').V.Item(v94.V.N));
            end;
            if ArcBinary('=',H.Lookup('vocVoc.trn').V.Item(v94.V.N),Character(0)).V.Truth then begin
              Builtin('INC',[v94]);
              Builtin('INC',[v96]);
              v97.V.Put(H.Call('BIO.bWrite',[v86.V.Deref.V.Field('trns'),v95,Builtin('ADR',[v86.V.Deref.V.Field('t_bf')]),Num(4096)]));
              H.Call('BIO.SetEof',[v86.V.Deref.V.Field('trns'),ArcBinary('+',ArcBinary('*',v95,Num(4096)),v96)]);
              Exit(v97.V.Clone);
            end;
            Builtin('INC',[v94]);
            Builtin('INC',[v96]);
          end;
          v97.V.Put(H.Call('BIO.bWrite',[v86.V.Deref.V.Field('trns'),v95,Builtin('ADR',[v86.V.Deref.V.Field('t_bf')]),Num(4096)]));
          if v97.V.Truth then begin
            Exit(v97.V.Clone);
          end;
          v96.V.Put(Num(0));
          Builtin('INC',[v95]);
        end;
      end;
      function p99(const A: array of ICell): ICell; { new_item }
      var
        v100: ICell;
        v101: ICell;
        v102: ICell;
        v103: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v100:=A[0].V.Clone;
        v101:=ArcVector(Num(0),H.Lookup('vocVoc.HIGH.ptrs'),Scalar('INTEGER'));
        v102:=Scalar('INTEGER');
        v103:=Scalar('BOOLEAN');
        v101.V.Item(Num(0).V.N).V.Put(Num(0));
        v101.V.Item(Num(1).V.N).V.Put(Num(0));
        v101.V.Item(Num(2).V.N).V.Put(H.Call('BIO.GetEof',[v86.V.Deref.V.Field('keys')]));
        v101.V.Item(Num(3).V.N).V.Put(H.Call('BIO.GetEof',[v86.V.Deref.V.Field('trns')]));
        v102.V.Put(H.Call('BIO.GetEof',[v86.V.Deref.V.Field('index')]));
        if ArcBinary('<',v100,ArcBinary('*',Builtin('SIZE',[v86.V.Deref.V.Field('map')]),Num(4))).V.Truth then begin
          StoreValue(v86.V.Deref.V.Field('map').V.Item(ArcBinary('DIV',v100,Num(4)).V.N),v102);
        end;
        v103.V.Put(Bool(Bool(Bool(p66([v86,v100,Builtin('ADR',[v102]),Num(4)]).V.Truth or p66([v86,v102,Builtin('ADR',[v101]),ArcBinary('*',Builtin('SIZE',[v101]),Num(4))]).V.Truth).V.Truth or p87([]).V.Truth).V.Truth or p93([]).V.Truth));
        H.Call('BIO.SetEof',[v86.V.Deref.V.Field('index'),ArcBinary('+',v102,ArcBinary('*',Builtin('SIZE',[v101]),Num(4)))]);
        Exit(v103.V.Clone);
      end;
      function p104(const A: array of ICell): ICell; { change_item }
      var
        v105: ICell;
        v106: ICell;
        v107: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v105:=A[0].V.Clone;
        v106:=Scalar('INTEGER');
        v107:=Scalar('INTEGER');
        v106.V.Put(H.Call('BIO.GetEof',[v86.V.Deref.V.Field('keys')]));
        v107.V.Put(H.Call('BIO.GetEof',[v86.V.Deref.V.Field('trns')]));
        Exit(Bool(Bool(Bool(p66([v86,ArcBinary('+',v105,Num(8)),Builtin('ADR',[v106]),Num(4)]).V.Truth or p66([v86,ArcBinary('+',v105,Num(12)),Builtin('ADR',[v107]),Num(4)]).V.Truth).V.Truth or p87([]).V.Truth).V.Truth or p93([]).V.Truth).V.Clone);
      end;
      function p108(const A: array of ICell): ICell; { find_free }
      var
        v109: ICell;
        v110: ICell;
        v111: ICell;
        v112: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v109:=A[0].V.Clone;
        v110:=ArcVector(Num(0),H.Lookup('vocVoc.HIGH.ptrs'),Scalar('INTEGER'));
        v111:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
        v112:=Scalar('BOOLEAN');
        v112.V.Put(Bool(p36([v86,v109,v110]).V.Truth or p22([v86,v110.V.Item(Num(2).V.N),v111]).V.Truth));
        if v112.V.Truth then begin
          Exit(v112.V.Clone);
        end;
        if ArcBinary('>',v111,H.Lookup('vocVoc.word')).V.Truth then begin
          if ArcBinary('<=',v110.V.Item(Num(0).V.N),Num(0)).V.Truth then begin
            Exit(p99([v109]).V.Clone);
          end
          else begin
            Exit(p108([v110.V.Item(Num(0).V.N)]).V.Clone);
          end;
        end
        else
        if ArcBinary('=',v111,H.Lookup('vocVoc.word')).V.Truth then begin
          Exit(p104([v109]).V.Clone);
        end
        else begin
          if ArcBinary('<=',v110.V.Item(Num(1).V.N),Num(0)).V.Truth then begin
            Exit(p99([ArcBinary('+',v109,Num(4))]).V.Clone);
          end
          else begin
            Exit(p108([v110.V.Item(Num(1).V.N)]).V.Clone);
          end;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v86:=A[0].V.Clone;
      v113:=Scalar('INTEGER');
      v114:=Scalar('INTEGER');
      if ArcBinary('=',v86,Scalar('ADDRESS')).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('=',H.Lookup('vocVoc.word').V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v113.V.Put(CastTo(Scalar('INTEGER'),v4.V.Item(H.Lookup('vocVoc.word').V.Item(Num(0).V.N).V.N)));
      v114.V.Put(v86.V.Deref.V.Field('map').V.Item(v113.V.N));
      if ArcBinary('<=',v114,Num(0)).V.Truth then begin
        Exit(p99([ArcBinary('*',v113,Num(4))]).V.Clone);
      end
      else begin
        Exit(p108([v114]).V.Clone);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(116);
    v2:=CastTo(Scalar('BOOLEAN'),Num(1000));
    v3:=ArcVector(Num(0),Num(1),ArcRecord(['index','keys','trns','i_bf','k_bf','t_bf','i_blk','k_blk','t_blk','map'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),Num(4095),Scalar('CHAR')),ArcVector(Num(0),Num(4095),Scalar('CHAR')),ArcVector(Num(0),Num(4095),Scalar('CHAR')),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),ArcVector(Num(0),v1,Scalar('INTEGER'))]));
    v4:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v115:=Scalar('INTEGER');
    v116:=Scalar('CHAR');
    v117:=Scalar('CHAR');
    v115.V.Put(Num(0));
    tmp118 := Builtin('HIGH',[v3]).V.N;
    tmp119 := Num(1).V.N;
    while InLoop(v115,tmp118,tmp119) do begin
      ExCheckpoint;
      v3.V.Item(v115.V.N).V.Field('index').V.Put(ArcUnary('-',Num(1)));
      Advance(v115,tmp119);
    end;
    v117.V.Put(Character(0));
    v116.V.Put(Character(0));
    tmp120 := Character(255).V.N;
    tmp121 := Num(1).V.N;
    while InLoop(v116,tmp120,tmp121) do begin
      ExCheckpoint;
      if H.Call('Misc.Letter?',[v116]).V.Truth then begin
        v4.V.Item(v116.V.N).V.Put(v117);
        Builtin('INC',[v117]);
      end
      else begin
        v4.V.Item(v116.V.N).V.Put(CastTo(Scalar('CHAR'),v1));
      end;
      Advance(v116,tmp121);
    end;
    if Entry='open' then Exit(p5(Args));
    if Entry='close' then Exit(p11(Args));
    if Entry='create' then Exit(p14(Args));
    if Entry='read_key' then Exit(p22(Args));
    if Entry='read_tns' then Exit(p29(Args));
    if Entry='read_item' then Exit(p36(Args));
    if Entry='cmp' then Exit(p44(Args));
    if Entry='find_scan' then Exit(p51(Args));
    if Entry='find' then Exit(p59(Args));
    if Entry='put_ind' then Exit(p66(Args));
    if Entry='remove' then Exit(p75(Args));
    if Entry='put' then Exit(p85(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.NL']);
  H.Require(['BIO.CD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.Create']);
  H.Require(['BIO.GetEof']);
  H.Require(['BIO.Link']);
  H.Require(['BIO.OpenOnDir']);
  H.Require(['BIO.SetEof']);
  H.Require(['BIO.bRead']);
  H.Require(['BIO.bWrite']);
  H.Require(['FileNames.ChangeExt']);
  H.Require(['FsPublic.FileName']);
  H.Require(['FsPublic.NoSuchBlock']);
  H.Require(['Misc.Letter?']);
  H.Require(['vocVoc.HIGH.ptrs']);
  H.Require(['vocVoc.dict_rec']);
  H.Require(['vocVoc.iter_proc']);
  H.Require(['vocVoc.key']);
  H.Require(['vocVoc.trn']);
  H.Require(['vocVoc.word']);
  Result:=Main([]);
end;
end.

unit c_run;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { c_run }
  var
    v6: ICell;
    v7: ICell;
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
    v159: ICell;
    tmp160: Integer;
    tmp161: Integer;
    function p1(const A: array of ICell): ICell; { print0 }
    var
      v2: ICell;
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v2:=A[0].V.Clone;
      v3:=A[1];
    end;
    function p4(const A: array of ICell): ICell; { shell }
    var
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v5:=A[0].V.Clone;
      H.Call('myShell.system',[v5,H.Lookup('Terminal.print')]);
      Exit(ArcBinary('MOD',H.Lookup('myShell.result'),Num(256)).V.Clone);
    end;
    function p8(const A: array of ICell): ICell; { DROP }
    var
      v9: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v9:=A[0].V.Clone;
      Result:=H.Call('c_run.CODE.DROP.6178747895',A);
    end;
    function p24(const A: array of ICell): ICell; { pcch }
    var
      v25: ICell;
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v25:=A[0].V.Clone;
      v26:=A[1].V.Clone;
      Exit(ArcBinary('+',ArcBinary('*',v25,Num(4)),v26).V.Clone);
    end;
    function p27(const A: array of ICell): ICell; { KTOC }
    var
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v28:=A[0];
      v29:=A[1].V.Clone;
      v30:=Scalar('INTEGER');
      v31:=Scalar('INTEGER');
      v32:=Scalar('CHAR');
      v29.V.Put(H.Call('k_run.pind',[v29,v12]));
      v31.V.Put(Num(0));
      repeat
        ExCheckpoint;
        v32.V.Put(v28.V.Item(v31.V.N));
        StoreValue(v12.V.Deref.V.Item(v29.V.N),v32);
        Builtin('INC',[v31]);
        Builtin('INC',[v29]);
      until ArcBinary('=',v32,Character(0)).V.Truth;
    end;
    function p33(const A: array of ICell): ICell; { CTOK }
    var
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v34:=A[0].V.Clone;
      v35:=A[1];
      v36:=Scalar('INTEGER');
      v37:=Scalar('INTEGER');
      v34.V.Put(H.Call('k_run.pind',[v34,v12]));
      v37.V.Put(Num(0));
      v36.V.Put(Builtin('HIGH',[v35]));
      while Bool(ArcBinary('#',v12.V.Deref.V.Item(ArcBinary('+',v34,v37).V.N),Character(0)).V.Truth and ArcBinary('<',v37,v36).V.Truth).V.Truth do begin
        ExCheckpoint;
        v35.V.Item(v37.V.N).V.Put(v12.V.Deref.V.Item(ArcBinary('+',v34,v37).V.N));
        Builtin('INC',[v37]);
      end;
      v35.V.Item(v37.V.N).V.Put(Character(0));
      v35.V.Item(Builtin('HIGH',[v35]).V.N).V.Put(CastTo(Scalar('CHAR'),v37));
      if v16.V.Truth then begin
        H.Call('k_run.Show2',[TextValue(#67#32#116#111#32#75#32),v35]);
      end;
    end;
    function p38(const A: array of ICell): ICell; { _system }
    var
      v39: ICell;
      v40: ICell;
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v39:=A[0].V.Clone;
      v40:=Scalar('INTEGER');
      v41:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      p33([v39,v41]);
      if v16.V.Truth then begin
        H.Call('k_run.Show2',[TextValue(#95#115#121#115#116#101#109#32#99#97#108#108#58#32),v41]);
      end;
      if ArcBinary('>',H.Call('Strings.Len',[H.Lookup('k_run.options')]),Num(0)).V.Truth then begin
        H.Call('Strings.App',[v41,TextValue(#32)]);
        H.Call('Strings.AppStr',[v41,H.Lookup('k_run.options')]);
        H.Call('Strings.App',[v41,TextValue(#97)]);
      end;
      if v16.V.Truth then begin
        H.Call('k_run.Show2',[TextValue(#105#110#116#101#114#110#97#108#32#95#115#121#115#116#101#109#32#99#97#108#108#58#32),v41]);
      end;
      if ArcBinary('#',H.Lookup('k_run.trfp').V.Deref.V.Field('fbuf'),Scalar('ADDRESS')).V.Truth then begin
        H.Lookup('k_run.trace').V.Put(Bool(False));
        p8([H.Call('k_run.kclose',[H.Lookup('k_run.trfp').V.Deref])]);
        StoreValue(H.Lookup('k_run.trfp').V.Deref.V.Field('oflag'),H.Lookup('k_run.closed'));
      end;
      v40.V.Put(p4([v41]));
      if ArcBinary('#',H.Lookup('k_run.trfp').V.Deref.V.Field('fbuf'),Scalar('ADDRESS')).V.Truth then begin
        StoreValue(H.Lookup('k_run.trfp').V.Deref.V.Field('fmode'),AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('k_run.O_WRONLY'),nil),H.Lookup('k_run.O_CREAT'),nil),H.Lookup('k_run.O_APPEND'),nil));
        p8([H.Call('k_run.kopen',[H.Lookup('k_run.trfp').V.Deref])]);
        StoreValue(H.Lookup('k_run.trfp').V.Deref.V.Field('oflag'),H.Lookup('k_run.opened'));
        H.Lookup('k_run.trace').V.Put(Bool(True));
      end;
      if v16.V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#114#101#116#117#114#110#32#102#114#111#109#32#95#115#121#115#116#101#109#32#119#105#116#104#32#99#111#100#101#32#37#100#92#108),v40]);
      end;
      Exit(v40.V.Clone);
    end;
    function p42(const A: array of ICell): ICell; { _time }
    var
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v43:=A[0].V.Clone;
      v44:=Scalar('INTEGER');
      v44.V.Put(H.Call('Clock.SystemClock',[]));
      if ArcBinary('#',v43,v23).V.Truth then begin
        StoreValue(v43.V.Deref,v44);
      end;
      if v16.V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#83#121#115#116#101#109#32#67#108#111#99#107#58#32#37#100#92#108),v44]);
      end;
      Exit(v44.V.Clone);
    end;
    function p45(const A: array of ICell): ICell; { _ctime }
    var
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v46:=A[0].V.Clone;
      H.Call('Strings.Str0',[v22]);
      H.Call('Time.AppTime',[v22,TextValue(#37#119#51#32#37#109#51#32#37#100#32#37#104#58#37#39#58#37#115#32#37#121#32),v46.V.Deref]);
      Exit(p24([Builtin('ADR',[v22]),Num(0)]).V.Clone);
    end;
    function p47(const A: array of ICell): ICell; { _perror }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('<',H.Lookup('k_run.errnro').V.Deref,H.Lookup('k_run.minfserr')).V.Truth then begin
        H.Call('Strings.Str1',[H.Lookup('k_run.errmsg'),TextValue(#85#110#107#110#111#119#110#32#101#114#114#111#114)]);
      end
      else
      if ArcBinary('<',H.Lookup('k_run.errnro').V.Deref,Num(200)).V.Truth then begin
        v15.V.Put(H.Call('k_run.fserr',[CastTo(Scalar('BOOLEAN'),ArcBinary('-',H.Lookup('k_run.errnro').V.Deref,H.Lookup('k_run.minfserr')))]));
      end
      else begin
        v15.V.Put(H.Call('k_run.fserr',[CastTo(Scalar('BOOLEAN'),H.Lookup('k_run.errnro').V.Deref)]));
      end;
      Exit(p24([Builtin('ADR',[H.Lookup('k_run.errmsg')]),Num(0)]).V.Clone);
    end;
    function p48(const A: array of ICell): ICell; { _look }
    var
      v49: ICell;
      tmp50: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v49:=A[0].V.Clone;
      H.Call('k_run.WriteLn',[]);
      H.Call('k_run.tprint',[TextValue(#70#73#76#69#32#82#69#67#79#82#68#32#35#32#37#100#92#108),v49]);
      if ArcBinary('=',v10.V.Item(v49.V.N),Scalar('ADDRESS')).V.Truth then begin
        H.Call('k_run.Show',[TextValue(#110#111#116#32#117#115#101#100)]);
        Exit;
      end;
      v11.V.Put(v10.V.Item(v49.V.N));
      H.Call('k_run.tprint',[TextValue(#70#82#32#65#68#68#82#69#83#83#32#32#32#32#37#120#92#108),v11]);
      H.Call('k_run.Show2',[TextValue(#70#73#76#69#78#65#77#69#32#32#32#32#32#32),v11.V.Deref.V.Field('ffn')]);
      H.Call('k_run.tprint',[TextValue(#70#70#68#32#32#32#32#32#32#32#32#32#32#32#37#100#92#108),v11.V.Deref.V.Field('ffd')]);
      H.Call('k_run.tprint',[TextValue(#70#68#73#82#32#32#32#32#32#32#32#32#32#32#37#100#92#108),v11.V.Deref.V.Field('fdir')]);
      H.Call('k_run.WrStr',[TextValue(#70#77#79#68#69#32#32#32#32#32#32#32#32#32)]);
      tmp50 := CastTo(Scalar('INTEGER'),ArcBinary('*',v11.V.Deref.V.Field('fmode'),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))).V.Clone;
      if Matches(tmp50,Num(0),nil) then begin
        H.Call('k_run.WrStr',[TextValue(#114#100#111#110#108#121)]);
      end else
      if Matches(tmp50,Num(1),nil) then begin
        H.Call('k_run.WrStr',[TextValue(#119#114#111#110#108#121)]);
      end else
      if Matches(tmp50,Num(2),nil) then begin
        H.Call('k_run.WrStr',[TextValue(#114#100#119#114)]);
      end else
      begin
        H.Call('k_run.WrStr',[TextValue(#105#108#108#101#103#97#108)]);
      end;
      if ArcBinary('IN',H.Lookup('k_run.O_NDELAY'),v11.V.Deref.V.Field('fmode')).V.Truth then begin
        H.Call('k_run.WrStr',[TextValue(#44#110#100#101#108#97#121)]);
      end;
      if ArcBinary('IN',H.Lookup('k_run.O_APPEND'),v11.V.Deref.V.Field('fmode')).V.Truth then begin
        H.Call('k_run.WrStr',[TextValue(#44#97#112#112#101#110#100)]);
      end;
      if ArcBinary('IN',H.Lookup('k_run.O_SYNC'),v11.V.Deref.V.Field('fmode')).V.Truth then begin
        H.Call('k_run.WrStr',[TextValue(#44#115#121#110#99)]);
      end;
      if ArcBinary('IN',H.Lookup('k_run.O_CREAT'),v11.V.Deref.V.Field('fmode')).V.Truth then begin
        H.Call('k_run.WrStr',[TextValue(#44#99#114#101#97#116)]);
      end;
      if ArcBinary('IN',H.Lookup('k_run.O_TRUNC'),v11.V.Deref.V.Field('fmode')).V.Truth then begin
        H.Call('k_run.WrStr',[TextValue(#44#116#114#117#110#99)]);
      end;
      if ArcBinary('IN',H.Lookup('k_run.O_EXCL'),v11.V.Deref.V.Field('fmode')).V.Truth then begin
        H.Call('k_run.WrStr',[TextValue(#44#101#120#99#108)]);
      end;
      if v11.V.Deref.V.Field('oflag').V.Truth then begin
        H.Call('k_run.Show',[TextValue(#44#99#108#111#115#101#100)]);
      end
      else begin
        H.Call('k_run.Show',[TextValue(#44#111#112#101#110#101#100)]);
      end;
      H.Call('k_run.tprint',[TextValue(#70#85#78#73#84#32#32#32#32#32#32#32#32#32#37#120#92#108),v11.V.Deref.V.Field('funit')]);
      H.Call('k_run.tprint',[TextValue(#70#67#79#85#78#84#32#32#32#32#32#32#32#32#37#100#92#108),v11.V.Deref.V.Field('fcount')]);
      H.Call('k_run.tprint',[TextValue(#70#83#73#90#69#32#32#32#32#32#32#32#32#32#37#100#92#108),v11.V.Deref.V.Field('fsize')]);
      H.Call('k_run.tprint',[TextValue(#66#76#79#67#75#32#32#32#32#32#32#32#32#32#37#100#92#108),v11.V.Deref.V.Field('bl')]);
      H.Call('k_run.tprint',[TextValue(#70#68#69#86#32#32#32#32#32#32#32#32#32#32#37#120#92#108),v11.V.Deref.V.Field('fdev')]);
      H.Call('k_run.tprint',[TextValue(#70#66#85#70#32#65#68#68#82#32#32#32#32#32#37#120#92#108),v11.V.Deref.V.Field('fbuf')]);
    end;
    function p51(const A: array of ICell): ICell; { _sbrk }
    var
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v52:=A[0].V.Clone;
      v53:=H.NewValue('k_run.PCCH');
      v52.V.Put(ArcBinary('*',ArcBinary('DIV',ArcBinary('+',v52,Num(3)),Num(4)),Num(4)));
      if ArcBinary('>',ArcBinary('+',v19,v52),H.Lookup('k_run.sbrklim')).V.Truth then begin
        v15.V.Put(H.Call('k_run.fserr',[CastTo(Scalar('BOOLEAN'),H.Lookup('k_run.Smemlim'))]));
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        v53.V.Put(p24([v13,v19]));
        Builtin('INC',[v19,v52]);
        if v16.V.Truth then begin
          H.Call('k_run.tprint',[TextValue(#32#115#98#114#107#32#97#100#100#114#101#115#115#32#37#120),v53]);
          H.Call('k_run.tprint',[TextValue(#32#108#101#110#103#116#104#32#37#100#92#108),v52]);
        end;
        Exit(v53.V.Clone);
      end;
    end;
    function p54(const A: array of ICell): ICell; { findfree }
    var
      v55: ICell;
      v56: ICell;
      tmp57: Integer;
      tmp58: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v55:=Scalar('INTEGER');
      v56:=Scalar('INTEGER');
      v55.V.Put(Num(0));
      tmp57 := H.Lookup('k_run.fmax').V.N;
      tmp58 := Num(1).V.N;
      while InLoop(v55,tmp57,tmp58) do begin
        ExCheckpoint;
        if ArcBinary('#',v10.V.Item(v55.V.N),Scalar('ADDRESS')).V.Truth then begin
          v11.V.Put(v10.V.Item(v55.V.N));
          if v11.V.Deref.V.Field('oflag').V.Truth then begin
            Exit(v55.V.Clone);
          end;
        end
        else begin
          Exit(v55.V.Clone);
        end;
        Advance(v55,tmp58);
      end;
      v15.V.Put(H.Call('k_run.fserr',[CastTo(Scalar('BOOLEAN'),H.Lookup('k_run.Filelim'))]));
      Exit(H.Lookup('k_run.fail').V.Clone);
    end;
    function p59(const A: array of ICell): ICell; { _open }
    var
      v60: ICell;
      v61: ICell;
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v60:=A[0].V.Clone;
      v61:=A[1].V.Clone;
      v62:=Scalar('INTEGER');
      if v16.V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#111#112#101#110#32#101#110#116#114#121#32#37#120#92#108),v60]);
      end;
      p33([v60,v21]);
      v62.V.Put(p54([]));
      if ArcBinary('=',v62,H.Lookup('k_run.fail')).V.Truth then begin
        Exit(v62.V.Clone);
      end;
      if ArcBinary('=',v10.V.Item(v62.V.N),Scalar('ADDRESS')).V.Truth then begin
        v11.V.Put(v14);
        Builtin('INC',[v14,Builtin('SIZE',[H.Lookup('k_run.FR')])]);
        StoreValue(v11.V.Deref.V.Field('fbuf'),Scalar('ADDRESS'));
        StoreValue(v11.V.Deref.V.Field('oflag'),H.Lookup('k_run.closed'));
      end
      else begin
        v11.V.Put(v10.V.Item(v62.V.N));
      end;
      H.Call('Strings.Str1',[v11.V.Deref.V.Field('ffn'),v21]);
      StoreValue(v11.V.Deref.V.Field('fmode'),ArcBinary('*',CastTo(Scalar('BITSET'),v61),AddRange(Scalar('BITSET'),Num(0),Num(10))));
      if H.Call('k_run.kopen',[v11.V.Deref]).V.Truth then begin
        if v16.V.Truth then begin
          H.Call('k_run.Show',[TextValue(#79#112#101#110#32#102#97#105#108#101#100)]);
        end;
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        v10.V.Item(v62.V.N).V.Put(v11);
        StoreValue(v11.V.Deref.V.Field('oflag'),H.Lookup('k_run.opened'));
        if v16.V.Truth then begin
          p48([v62]);
        end;
        Exit(v62.V.Clone);
      end;
    end;
    function p63(const A: array of ICell): ICell; { check }
    var
      v64: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v64:=A[0].V.Clone;
      if Bool(ArcBinary('<',v64,Num(0)).V.Truth or ArcBinary('>',v64,H.Lookup('k_run.fmax')).V.Truth).V.Truth then begin
        v15.V.Put(H.Call('k_run.fserr',[CastTo(Scalar('BOOLEAN'),H.Lookup('k_run.Descrout'))]));
        Exit(Bool(True).V.Clone);
      end;
      v11.V.Put(v10.V.Item(v64.V.N));
      if Bool(ArcBinary('=',v11,Scalar('ADDRESS')).V.Truth or ArcBinary('=',v11.V.Deref.V.Field('oflag'),H.Lookup('k_run.closed')).V.Truth).V.Truth then begin
        v15.V.Put(H.Call('k_run.fserr',[CastTo(Scalar('BOOLEAN'),H.Lookup('k_run.Notop'))]));
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p65(const A: array of ICell): ICell; { _close }
    var
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v66:=A[0].V.Clone;
      if v16.V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#32#99#108#111#115#101#32#101#110#116#114#121#32#102#100#58#32#37#100#92#108),v66]);
      end;
      if p63([v66]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end;
      v15.V.Put(H.Call('k_run.kclose',[v11.V.Deref]));
      if v15.V.Truth then begin
        H.Call('Strings.AppStr',[H.Lookup('k_run.errmsg'),TextValue(#58#32#32#102#105#108#101#58)]);
        H.Call('Strings.AppStr',[H.Lookup('k_run.errmsg'),v11.V.Deref.V.Field('ffn')]);
        if v16.V.Truth then begin
          p48([v66]);
        end;
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        StoreValue(v11.V.Deref.V.Field('oflag'),H.Lookup('k_run.closed'));
        if v16.V.Truth then begin
          p48([v66]);
        end;
        Exit(H.Lookup('k_run.ok').V.Clone);
      end;
    end;
    function p67(const A: array of ICell): ICell; { _read }
    var
      v68: ICell;
      v69: ICell;
      v70: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v68:=A[0].V.Clone;
      v69:=A[1].V.Clone;
      v70:=A[2].V.Clone;
      if v16.V.Truth then begin
        H.Call('k_run.WriteLn',[]);
        H.Call('k_run.tprint',[TextValue(#114#101#97#100#32#102#114#111#109#32#102#100#58#32#37#100),v68]);
        H.Call('k_run.tprint',[TextValue(#32#105#110#116#111#32#98#117#102#102#101#114#32#97#116#32#37#120),v69]);
        H.Call('k_run.tprint',[TextValue(#32#99#111#117#110#116#32#37#100#92#108),v70]);
      end;
      if Bool(p63([v68]).V.Truth or ArcBinary('IN',H.Lookup('k_run.O_WRONLY'),v11.V.Deref.V.Field('fmode')).V.Truth).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        Exit(H.Call('k_run.kread',[v11.V.Deref,v69,v70]).V.Clone);
      end;
    end;
    function p71(const A: array of ICell): ICell; { _write }
    var
      v72: ICell;
      v73: ICell;
      v74: ICell;
      v75: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v72:=A[0].V.Clone;
      v73:=A[1].V.Clone;
      v74:=A[2].V.Clone;
      v75:=Scalar('INTEGER');
      if v16.V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#119#114#105#116#101#32#116#111#32#102#100#58#32#37#100),v72]);
        H.Call('k_run.tprint',[TextValue(#32#102#114#111#109#32#98#117#102#102#101#114#32#97#116#32#37#120),v73]);
        H.Call('k_run.tprint',[TextValue(#32#99#111#117#110#116#32#37#100#92#108),v74]);
      end;
      if Bool(p63([v72]).V.Truth or ArcUnary('NOT',CastTo(Scalar('BOOLEAN'),ArcBinary('*',v11.V.Deref.V.Field('fmode'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('k_run.O_WRONLY'),nil),H.Lookup('k_run.O_RDWR'),nil)))).V.Truth).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        if Bool(ArcBinary('>',v11.V.Deref.V.Field('fcount'),v11.V.Deref.V.Field('fsize')).V.Truth and CastTo(Scalar('BOOLEAN'),ArcBinary('*',v11.V.Deref.V.Field('fdev'),AddRange(AddRange(Scalar('BITSET'),H.Lookup('k_run.D_FS'),nil),H.Lookup('k_run.D_RA'),nil))).V.Truth).V.Truth then begin
          v75.V.Put(v11.V.Deref.V.Field('fcount'));
          StoreValue(v11.V.Deref.V.Field('fcount'),v11.V.Deref.V.Field('fsize'));
          if ArcBinary('=',H.Call('k_run.kwrite',[v11.V.Deref,Num(0),ArcBinary('-',v75,v11.V.Deref.V.Field('fsize'))]),H.Lookup('k_run.fail')).V.Truth then begin
            Exit(H.Lookup('k_run.fail').V.Clone);
          end;
        end;
        Exit(H.Call('k_run.kwrite',[v11.V.Deref,v73,v74]).V.Clone);
      end;
    end;
    function p76(const A: array of ICell): ICell; { _lseek }
    var
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v77:=A[0].V.Clone;
      v78:=A[1].V.Clone;
      v79:=A[2].V.Clone;
      v80:=Scalar('INTEGER');
      if v16.V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#108#115#101#101#107#32#102#100#58#32#37#100),v77]);
        H.Call('k_run.tprint',[TextValue(#32#111#102#102#115#58#32#37#100),v78]);
        H.Call('k_run.tprint',[TextValue(#32#119#104#37#100#92#108#58#32),v79]);
      end;
      if p63([v77]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        v80.V.Put(H.Call('k_run.klseek',[v11.V.Deref,v78,v79]));
      end;
      if v16.V.Truth then begin
        H.Call('k_run.Show2',[TextValue(#102#105#108#101#32),v11.V.Deref.V.Field('ffn')]);
        H.Call('k_run.tprint',[TextValue(#32#112#111#115#105#116#105#111#110#101#100#32#97#116#32#37#100#92#108),v80]);
      end;
      Exit(v80.V.Clone);
    end;
    function p81(const A: array of ICell): ICell; { _termid }
    var
      v82: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v82:=A[0].V.Clone;
      p27([H.Lookup('k_run.termstr'),v82]);
    end;
    function p83(const A: array of ICell): ICell; { _isatty }
    var
      v84: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v84:=A[0].V.Clone;
      Exit(Bool(ArcUnary('NOT',p63([v84])).V.Truth and ArcBinary('IN',H.Lookup('k_run.D_TTY'),v11.V.Deref.V.Field('fdev')).V.Truth).V.Clone);
    end;
    function p85(const A: array of ICell): ICell; { release }
    var
      v86: ICell;
      v87: ICell;
      tmp88: Integer;
      tmp89: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v86:=Scalar('INTEGER');
      v87:=Scalar('INTEGER');
      if H.Lookup('k_run.ts').V.Truth then begin
        v86.V.Put(ArcBinary('DIV',v19,Num(1024)));
        if ArcBinary('#',ArcBinary('MOD',v19,Num(1024)),Num(0)).V.Truth then begin
          Builtin('INC',[v86]);
        end;
        H.Call('k_run.tprint',[TextValue(#72#101#97#112#32#32#32#32#117#115#101#100#32#37#100),v86]);
        H.Call('k_run.Show',[TextValue(#32#75)]);
        H.Call('k_run.tprint',[TextValue(#66#117#102#102#101#114#115#32#117#115#101#100#32#37#100),ArcBinary('DIV',ArcBinary('*',H.Lookup('k_run.bufcnt'),H.Lookup('k_run.blksize')),Num(1024))]);
        H.Call('k_run.Show',[TextValue(#32#75)]);
      end;
      v86.V.Put(Num(0));
      tmp88 := H.Lookup('k_run.fmax').V.N;
      tmp89 := Num(1).V.N;
      while InLoop(v86,tmp88,tmp89) do begin
        ExCheckpoint;
        if ArcBinary('#',v10.V.Item(v86.V.N),Scalar('ADDRESS')).V.Truth then begin
          v11.V.Put(v10.V.Item(v86.V.N));
          if ArcBinary('=',v11.V.Deref.V.Field('oflag'),H.Lookup('k_run.opened')).V.Truth then begin
            v87.V.Put(p65([v86]));
          end;
        end;
        Advance(v86,tmp89);
      end;
      if H.Lookup('k_run.ts').V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#84#105#109#101#32#32#32#32#117#115#101#100#32#37#100),ArcBinary('-',p42([v23]),v20)]);
        H.Call('k_run.Show',[TextValue(#32#115#101#99)]);
      end;
      if ArcBinary('#',H.Lookup('k_run.trfp').V.Deref.V.Field('fbuf'),Scalar('ADDRESS')).V.Truth then begin
        H.Lookup('k_run.trace').V.Put(Bool(False));
        p8([H.Call('k_run.kclose',[H.Lookup('k_run.trfp').V.Deref])]);
        H.Call('Heap.DEALLOCATE',[H.Lookup('k_run.trfp').V.Deref.V.Field('fbuf'),ArcBinary('DIV',H.Lookup('k_run.blksize'),Num(4))]);
      end;
    end;
    function p90(const A: array of ICell): ICell; { deallocate }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('#',v13,Scalar('ADDRESS')).V.Truth then begin
        if v16.V.Truth then begin
          H.Call('k_run.tprint',[TextValue(#72#101#97#112#32#32#32#32#114#101#108#101#97#115#101#100#58#32#37#120),v13]);
          H.Call('k_run.tprint',[TextValue(#32#32#37#100),ArcBinary('DIV',H.Lookup('k_run.sbrklim'),Num(1024))]);
          H.Call('k_run.Show',[TextValue(#32#75)]);
        end;
        H.Call('Heap.DEALLOCATE',[v13,ArcBinary('DIV',H.Lookup('k_run.sbrklim'),Num(4))]);
      end;
      if ArcBinary('#',H.Lookup('k_run.bufpool'),Scalar('ADDRESS')).V.Truth then begin
        if v16.V.Truth then begin
          H.Call('k_run.tprint',[TextValue(#66#117#102#102#101#114#115#32#114#101#108#101#97#115#101#100#58#32#37#120),H.Lookup('k_run.bufpool')]);
          H.Call('k_run.tprint',[TextValue(#32#32#37#100),ArcBinary('DIV',ArcBinary('*',H.Lookup('k_run.maxbuf'),H.Lookup('k_run.blksize')),Num(1024))]);
          H.Call('k_run.Show',[TextValue(#32#75)]);
        end;
        H.Call('Heap.DEALLOCATE',[H.Lookup('k_run.bufpool'),ArcBinary('DIV',ArcBinary('*',H.Lookup('k_run.maxbuf'),H.Lookup('k_run.blksize')),Num(4))]);
      end;
    end;
    function p91(const A: array of ICell): ICell; { _exit }
    var
      v92: ICell;
      v93: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v92:=A[0].V.Clone;
      v93:=Scalar('INTEGER');
      if v16.V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#95#101#120#105#116#32#101#110#116#114#121#46#32#83#116#97#116#117#115#32#61#32#37#100#92#108),v92]);
      end;
      p85([]);
      if ArcBinary('=',v92,Num(0)).V.Truth then begin
        Builtin('HALT',[]);
      end
      else begin
        Builtin('HALT',[v92]);
      end;
    end;
    function p94(const A: array of ICell): ICell; { _abort }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v16.V.Truth then begin
        H.Call('k_run.Show',[TextValue(#32#95#97#98#111#114#116#32#101#110#116#114#121)]);
      end;
      p85([]);
      Builtin('HALT',[Num(1)]);
    end;
    function p95(const A: array of ICell): ICell; { DeRef }
    var
      v96: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v96:=A[0].V.Clone;
      Result:=H.Call('c_run.CODE.DeRef.2d8f14b408',A);
    end;
    function p97(const A: array of ICell): ICell; { MyHost }
    var
      v98: ICell;
      v99: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
      function p103(const A: array of ICell): ICell; { LGA00 }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('c_run.CODE.LGA00.27e541251e',A);
      end;
      function p104(const A: array of ICell): ICell; { LLA00 }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('c_run.CODE.LLA00.3987054629',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v98:=A[0];
      v99:=Scalar('ADDRESS');
      v100:=Scalar('ADDRESS');
      v101:=Scalar('ADDRESS');
      v102:=Scalar('ADDRESS');
      H.Call('Strings.Str0',[v98]);
      v102.V.Put(p103([]));
      v99.V.Put(p104([]));
      v100.V.Put(v99.V.Deref.V.Field('L?'));
      while ArcBinary('#',v100.V.Deref.V.Field('L?'),Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('IN',v6,v99.V.Deref.V.Field('PC?')).V.Truth then begin
          v102.V.Put(v99.V.Deref.V.Field('G?'));
        end;
        v99.V.Put(v100);
        v100.V.Put(v100.V.Deref.V.Field('L?'));
      end;
      if ArcBinary('IN',v6,v99.V.Deref.V.Field('PC?')).V.Truth then begin
        v101.V.Put(p95([ArcBinary('+',v99.V.Deref.V.Field('G?'),Num(1))]));
        if ArcBinary('#',v101.V.Deref,TextValue(#84#97#115#107#115)).V.Truth then begin
          H.Call('Strings.AppStr',[v98,v101.V.Deref]);
          Exit;
        end;
      end;
      v101.V.Put(p95([ArcBinary('+',v102,Num(1))]));
      H.Call('Strings.AppStr',[v98,v101.V.Deref]);
    end;
    function p105(const A: array of ICell): ICell; { finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      p90([]);
    end;
    function p106(const A: array of ICell): ICell; { _stargs }
    var
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v107:=A[0].V.Clone;
      v108:=A[1].V.Clone;
      v109:=A[2].V.Clone;
      v110:=A[3].V.Clone;
      v111:=A[4].V.Clone;
      v112:=H.NewValue('k_run.PCCH');
      v113:=Scalar('INTEGER');
      H.Lookup('k_run.errnro').V.Put(CastTo(Scalar('ADDRESS'),v111));
      p27([H.Lookup('k_run.kparm'),v107]);
      p97([v21]);
      p27([v21,v108]);
      if v16.V.Truth then begin
        H.Call('k_run.Show',[TextValue(#95#115#116#97#114#103#115#32#108#105#109#105#116#115#58)]);
        H.Call('k_run.tprint',[TextValue(#72#101#97#112#61#37#100),v109]);
        H.Call('k_run.tprint',[TextValue(#32#32#32#66#117#102#99#61#37#100#92#108),v110]);
        H.Call('Terminal.print',[TextValue(#32#32#32#65#114#103#115#58#37#115#92#110),H.Lookup('k_run.kparm')]);
      end;
      if ArcBinary('<',H.Lookup('k_run.sbrklim'),Num(0)).V.Truth then begin
        H.Lookup('k_run.sbrklim').V.Put(v109);
      end;
      if ArcBinary('<',H.Lookup('k_run.maxbuf'),Num(0)).V.Truth then begin
        H.Lookup('k_run.maxbuf').V.Put(v110);
      end;
      H.Lookup('k_run.sbrklim').V.Put(ArcBinary('*',H.Lookup('k_run.sbrklim'),Num(1024)));
      if ArcBinary('>',H.Lookup('k_run.sbrklim'),Num(0)).V.Truth then begin
        H.Call('Heap.ALLOCATE',[v13,ArcBinary('DIV',H.Lookup('k_run.sbrklim'),Num(4))]);
      end
      else begin
        v13.V.Put(Scalar('ADDRESS'));
      end;
      if ArcBinary('>',H.Lookup('k_run.maxbuf'),Num(0)).V.Truth then begin
        H.Call('Heap.ALLOCATE',[H.Lookup('k_run.bufpool'),ArcBinary('DIV',ArcBinary('*',H.Lookup('k_run.maxbuf'),H.Lookup('k_run.blksize')),Num(4))]);
      end
      else begin
        H.Lookup('k_run.bufpool').V.Put(Scalar('ADDRESS'));
      end;
      if v16.V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#72#101#97#112#32#32#32#32#37#100),ArcBinary('DIV',H.Lookup('k_run.sbrklim'),Num(1024))]);
        H.Call('k_run.tprint',[TextValue(#75#32#97#116#32#37#120#92#108),v13]);
        H.Call('k_run.tprint',[TextValue(#66#117#102#102#101#114#115#32#37#100),ArcBinary('DIV',ArcBinary('*',H.Lookup('k_run.maxbuf'),H.Lookup('k_run.blksize')),Num(1024))]);
        H.Call('k_run.tprint',[TextValue(#75#32#97#116#32#37#120#92#108),H.Lookup('k_run.bufpool')]);
      end;
      if Bool(Bool(ArcBinary('=',v13,Scalar('ADDRESS')).V.Truth and ArcBinary('>',H.Lookup('k_run.sbrklim'),Num(0)).V.Truth).V.Truth or Bool(ArcBinary('=',H.Lookup('k_run.bufpool'),Scalar('ADDRESS')).V.Truth and ArcBinary('>',H.Lookup('k_run.maxbuf'),Num(0)).V.Truth).V.Truth).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#78#111#116#32#101#110#111#117#103#104#32#109#101#109#111#114#121#32#102#111#114#32#104#101#97#112#32#111#114#32#98#117#102#102#101#114#115#92#110)]);
        p90([]);
        p94([]);
      end
      else begin
        H.Call('Resource.Final',[Callback(@p105)]);
      end;
      v112.V.Put(p24([Builtin('ADR',[H.Lookup('k_run.termstr')]),Num(0)]));
      if Bool(Bool(ArcBinary('#',p59([v112,Num(0)]),Num(0)).V.Truth or ArcBinary('#',p59([v112,Num(1)]),Num(1)).V.Truth).V.Truth or ArcBinary('#',p59([v112,Num(1)]),Num(2)).V.Truth).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#67#97#110#39#116#32#111#112#101#110#32#115#116#97#110#100#97#114#100#32#102#105#108#101#115#92#110)]);
        p94([]);
      end;
    end;
    function p114(const A: array of ICell): ICell; { prch }
    var
      v115: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v115:=A[0].V.Clone;
    end;
    function p116(const A: array of ICell): ICell; { _zero }
    var
      v117: ICell;
      v118: ICell;
      function p119(const A: array of ICell): ICell; { move }
      var
        v120: ICell;
        v121: ICell;
        v122: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v120:=A[0].V.Clone;
        v121:=A[1].V.Clone;
        v122:=A[2].V.Clone;
        ArcMove(A[0],A[1],A[2]);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v117:=A[0].V.Clone;
      v118:=A[1].V.Clone;
      StoreValue(v117.V.Deref,Num(0));
      if ArcBinary('>',v118,Num(1)).V.Truth then begin
        p119([ArcBinary('+',v117,Num(1)),v117,ArcBinary('-',v118,Num(1))]);
      end;
    end;
    function p123(const A: array of ICell): ICell; { _access }
    var
      v124: ICell;
      v125: ICell;
      v126: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v124:=A[0].V.Clone;
      v125:=A[1].V.Clone;
      v126:=Scalar('INTEGER');
      v126.V.Put(p59([v124,Num(0)]));
      if ArcBinary('=',v126,H.Lookup('k_run.fail')).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        Exit(p65([v126]).V.Clone);
      end;
    end;
    function p127(const A: array of ICell): ICell; { _getpid }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v18.V.Clone);
    end;
    function p128(const A: array of ICell): ICell; { _unlink }
    var
      v129: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v129:=A[0].V.Clone;
      p33([v129,v21]);
      Exit(H.Call('k_run.kunlink',[v21]).V.Clone);
    end;
    function p130(const A: array of ICell): ICell; { _rename }
    var
      v131: ICell;
      v132: ICell;
      v133: ICell;
      v134: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v131:=A[0].V.Clone;
      v132:=A[1].V.Clone;
      v133:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v134:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      p33([v131,v133]);
      p33([v132,v134]);
      Exit(H.Call('k_run.krename',[v133,v134]).V.Clone);
    end;
    function p135(const A: array of ICell): ICell; { _chdir }
    var
      v136: ICell;
      v137: ICell;
      v138: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v136:=A[0].V.Clone;
      v137:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v138:=ArcVector(Num(0),Num(35),Scalar('CHAR'));
      p33([v136,v137]);
      if ArcBinary('=',H.Call('k_run.kchd',[v137]),H.Lookup('k_run.ok')).V.Truth then begin
        H.Call('Strings.Str1',[v138,TextValue(#99#100#32)]);
        p33([v136,v137]);
        H.Call('Strings.AppStr',[v138,v137]);
        if ArcBinary('=',p4([v138]),Num(0)).V.Truth then begin
          if v16.V.Truth then begin
            H.Call('k_run.WrStr',[TextValue(#99#104#100#105#114#32)]);
            H.Call('k_run.Show2',[v137,TextValue(#58#32#111#107)]);
          end;
          Exit(H.Lookup('k_run.ok').V.Clone);
        end;
      end;
      if v16.V.Truth then begin
        H.Call('k_run.WrStr',[TextValue(#99#104#100#105#114#32)]);
        H.Call('k_run.Show2',[v137,TextValue(#58#32#102#97#105#108#101#100)]);
      end;
      Exit(H.Lookup('k_run.fail').V.Clone);
    end;
    function p139(const A: array of ICell): ICell; { _mkdir }
    var
      v140: ICell;
      v141: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v140:=A[0].V.Clone;
      v141:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      p33([v140,v141]);
      if v16.V.Truth then begin
        H.Call('k_run.Show2',[TextValue(#109#107#100#105#114#32),v141]);
      end;
      Exit(H.Call('k_run.kmkdir',[v141]).V.Clone);
    end;
    function p142(const A: array of ICell): ICell; { _rmdir }
    var
      v143: ICell;
      v144: ICell;
      v145: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v143:=A[0].V.Clone;
      v144:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v145:=ArcVector(Num(0),Num(35),Scalar('CHAR'));
      H.Call('Strings.Str1',[v145,TextValue(#114#109#32)]);
      p33([v143,v144]);
      H.Call('Strings.AppStr',[v145,v144]);
      H.Call('Strings.AppStr',[v145,TextValue(#32#45#113#108)]);
      if v16.V.Truth then begin
        H.Call('k_run.Show2',[TextValue(#114#109#100#105#114#32),v144]);
      end;
      if ArcBinary('=',p4([v145]),Num(0)).V.Truth then begin
        Exit(H.Lookup('k_run.ok').V.Clone);
      end;
      Exit(H.Lookup('k_run.fail').V.Clone);
    end;
    function p146(const A: array of ICell): ICell; { _iocntrl }
    var
      v147: ICell;
      v148: ICell;
      v149: ICell;
      v150: ICell;
      v151: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v147:=A[0].V.Clone;
      v148:=A[1].V.Clone;
      v149:=A[2].V.Clone;
      v150:=Scalar('INTEGER');
      v151:=Scalar('ADDRESS');
      if p63([v147]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        v150.V.Put(H.Call('k_run.pind',[v149,v151]));
        if H.Call('k_run.kiocntrl',[v11.V.Deref,v148,v151]).V.Truth then begin
          Exit(H.Lookup('k_run.fail').V.Clone);
        end
        else begin
          Exit(H.Lookup('k_run.ok').V.Clone);
        end;
      end;
    end;
    function p152(const A: array of ICell): ICell; { _setipt }
    var
      v153: ICell;
      v154: ICell;
      v157: ICell;
      v158: ICell;
      function p155(const A: array of ICell): ICell; { lla03 }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('c_run.CODE.lla03.e22dff280f',A);
      end;
      function p156(const A: array of ICell): ICell; { getm }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('c_run.CODE.getm.30891d1675',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v153:=A[0].V.Clone;
      v154:=A[1].V.Clone;
      v157:=Scalar('ADDRESS');
      v158:=Scalar('ADDRESS');
      v157.V.Put(p155([]));
      v158.V.Put(ArcBinary('-',p155([]),Num(1)));
      if ArcBinary('>=',v153,Num(64)).V.Truth then begin
        v153.V.Put(Num(31));
      end
      else
      if ArcBinary('>=',v153,Num(32)).V.Truth then begin
        v153.V.Put(Num(0));
      end;
      if v154.V.Truth then begin
        StoreValue(v157.V.Deref,ArcBinary('+',p156([]),AddRange(Scalar('BITSET'),v153,nil)));
      end
      else begin
        StoreValue(v157.V.Deref,ArcBinary('-',p156([]),AddRange(Scalar('BITSET'),v153,nil)));
      end;
      Builtin('INCL',[v158.V.Deref,v7]);
    end;
  begin
    Result:=nil;
    v6:=Num(31);
    v7:=Num(30);
    v10:=ArcVector(Num(0),H.Lookup('k_run.fmax'),Scalar('ADDRESS'));
    v11:=Scalar('ADDRESS');
    v12:=Scalar('ADDRESS');
    v13:=Scalar('ADDRESS');
    v14:=Scalar('ADDRESS');
    v15:=Scalar('BOOLEAN');
    v16:=Scalar('BOOLEAN');
    v17:=ArcVector(Num(0),H.Lookup('k_run.fmax'),H.NewValue('k_run.FR'));
    v18:=Scalar('INTEGER');
    v19:=Scalar('INTEGER');
    v20:=Scalar('INTEGER');
    v21:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
    v22:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
    v23:=H.NewValue('c_run.PINT');
    v159:=Scalar('INTEGER');
    v159.V.Put(Num(0));
    tmp160 := Builtin('HIGH',[v10]).V.N;
    tmp161 := Num(1).V.N;
    while InLoop(v159,tmp160,tmp161) do begin
      ExCheckpoint;
      v10.V.Item(v159.V.N).V.Put(Scalar('ADDRESS'));
      Advance(v159,tmp161);
    end;
    v14.V.Put(Builtin('ADR',[v17.V.Item(Num(0).V.N)]));
    p116([v14,ArcBinary('*',ArcBinary('+',H.Lookup('k_run.fmax'),Num(1)),Builtin('SIZE',[H.Lookup('k_run.FR')]))]);
    v19.V.Put(Num(0));
    v16.V.Put(H.Lookup('k_run.tc'));
    v18.V.Put(H.Call('Scheduler.Ticker',[]));
    v23.V.Put(CastTo(Scalar('ADDRESS'),Num(0)));
    v20.V.Put(p42([v23]));
    if v16.V.Truth then begin
      H.Call('k_run.tprint',[TextValue(#80#114#111#99#101#115#115#32#73#100#32#37#100#92#108),v18]);
      H.Call('k_run.WriteLn',[]);
    end;
    if Entry='print0' then Exit(p1(Args));
    if Entry='shell' then Exit(p4(Args));
    if Entry='DROP' then Exit(p8(Args));
    if Entry='pcch' then Exit(p24(Args));
    if Entry='KTOC' then Exit(p27(Args));
    if Entry='CTOK' then Exit(p33(Args));
    if Entry='_system' then Exit(p38(Args));
    if Entry='_time' then Exit(p42(Args));
    if Entry='_ctime' then Exit(p45(Args));
    if Entry='_perror' then Exit(p47(Args));
    if Entry='_look' then Exit(p48(Args));
    if Entry='_sbrk' then Exit(p51(Args));
    if Entry='findfree' then Exit(p54(Args));
    if Entry='_open' then Exit(p59(Args));
    if Entry='check' then Exit(p63(Args));
    if Entry='_close' then Exit(p65(Args));
    if Entry='_read' then Exit(p67(Args));
    if Entry='_write' then Exit(p71(Args));
    if Entry='_lseek' then Exit(p76(Args));
    if Entry='_termid' then Exit(p81(Args));
    if Entry='_isatty' then Exit(p83(Args));
    if Entry='release' then Exit(p85(Args));
    if Entry='deallocate' then Exit(p90(Args));
    if Entry='_exit' then Exit(p91(Args));
    if Entry='_abort' then Exit(p94(Args));
    if Entry='DeRef' then Exit(p95(Args));
    if Entry='MyHost' then Exit(p97(Args));
    if Entry='finish' then Exit(p105(Args));
    if Entry='_stargs' then Exit(p106(Args));
    if Entry='prch' then Exit(p114(Args));
    if Entry='_zero' then Exit(p116(Args));
    if Entry='_access' then Exit(p123(Args));
    if Entry='_getpid' then Exit(p127(Args));
    if Entry='_unlink' then Exit(p128(Args));
    if Entry='_rename' then Exit(p130(Args));
    if Entry='_chdir' then Exit(p135(Args));
    if Entry='_mkdir' then Exit(p139(Args));
    if Entry='_rmdir' then Exit(p142(Args));
    if Entry='_iocntrl' then Exit(p146(Args));
    if Entry='_setipt' then Exit(p152(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Clock.SystemClock']);
  H.Require(['Heap.ALLOCATE']);
  H.Require(['Heap.DEALLOCATE']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.Ticker']);
  H.Require(['Strings.App']);
  H.Require(['Strings.AppStr']);
  H.Require(['Strings.Len']);
  H.Require(['Strings.Str0']);
  H.Require(['Strings.Str1']);
  H.Require(['Terminal.print']);
  H.Require(['Time.AppTime']);
  H.Require(['c_run.CODE.DROP.6178747895']);
  H.Require(['c_run.CODE.DeRef.2d8f14b408']);
  H.Require(['c_run.CODE.LGA00.27e541251e']);
  H.Require(['c_run.CODE.LLA00.3987054629']);
  H.Require(['c_run.CODE.getm.30891d1675']);
  H.Require(['c_run.CODE.lla03.e22dff280f']);
  H.Require(['c_run.PINT']);
  H.Require(['k_run.CCH']);
  H.Require(['k_run.CSTR']);
  H.Require(['k_run.D_FS']);
  H.Require(['k_run.D_RA']);
  H.Require(['k_run.D_TTY']);
  H.Require(['k_run.Descrout']);
  H.Require(['k_run.FR']);
  H.Require(['k_run.Filelim']);
  H.Require(['k_run.Notop']);
  H.Require(['k_run.O_APPEND']);
  H.Require(['k_run.O_CREAT']);
  H.Require(['k_run.O_EXCL']);
  H.Require(['k_run.O_NDELAY']);
  H.Require(['k_run.O_RDWR']);
  H.Require(['k_run.O_SYNC']);
  H.Require(['k_run.O_TRUNC']);
  H.Require(['k_run.O_WRONLY']);
  H.Require(['k_run.PCCH']);
  H.Require(['k_run.Show']);
  H.Require(['k_run.Show2']);
  H.Require(['k_run.Smemlim']);
  H.Require(['k_run.WrStr']);
  H.Require(['k_run.WriteLn']);
  H.Require(['k_run.blksize']);
  H.Require(['k_run.bufcnt']);
  H.Require(['k_run.bufpool']);
  H.Require(['k_run.closed']);
  H.Require(['k_run.errmsg']);
  H.Require(['k_run.errnro']);
  H.Require(['k_run.fail']);
  H.Require(['k_run.fmax']);
  H.Require(['k_run.fserr']);
  H.Require(['k_run.kchd']);
  H.Require(['k_run.kclose']);
  H.Require(['k_run.kiocntrl']);
  H.Require(['k_run.klseek']);
  H.Require(['k_run.kmkdir']);
  H.Require(['k_run.kopen']);
  H.Require(['k_run.kparm']);
  H.Require(['k_run.kread']);
  H.Require(['k_run.krename']);
  H.Require(['k_run.kunlink']);
  H.Require(['k_run.kwrite']);
  H.Require(['k_run.maxbuf']);
  H.Require(['k_run.minfserr']);
  H.Require(['k_run.ok']);
  H.Require(['k_run.opened']);
  H.Require(['k_run.options']);
  H.Require(['k_run.pind']);
  H.Require(['k_run.sbrklim']);
  H.Require(['k_run.tc']);
  H.Require(['k_run.termstr']);
  H.Require(['k_run.tprint']);
  H.Require(['k_run.trace']);
  H.Require(['k_run.trfp']);
  H.Require(['k_run.ts']);
  H.Require(['myShell.result']);
  H.Require(['myShell.system']);
  Result:=Main([]);
end;
end.

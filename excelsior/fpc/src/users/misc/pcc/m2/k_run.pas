unit k_run;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { k_run }
  var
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
    v35: ICell;
    v36: ICell;
    v37: ICell;
    v38: ICell;
    v218: ICell;
    function p1(const A: array of ICell): ICell; { MOVE }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v2:=A[0].V.Clone;
      v3:=A[1].V.Clone;
      v4:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p5(const A: array of ICell): ICell; { Min }
    var
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v6:=A[0].V.Clone;
      v7:=A[1].V.Clone;
      if ArcBinary('<',v6,v7).V.Truth then begin
        Exit(v6.V.Clone);
      end
      else begin
        Exit(v7.V.Clone);
      end;
    end;
    function p8(const A: array of ICell): ICell; { Max }
    var
      v9: ICell;
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v9:=A[0].V.Clone;
      v10:=A[1].V.Clone;
      if ArcBinary('>',v9,v10).V.Truth then begin
        Exit(v9.V.Clone);
      end
      else begin
        Exit(v10.V.Clone);
      end;
    end;
    function p11(const A: array of ICell): ICell; { Dig? }
    var
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0].V.Clone;
      Exit(Bool(ArcBinary('<=',TextValue(#48),v12).V.Truth and ArcBinary('<=',v12,TextValue(#57)).V.Truth).V.Clone);
    end;
    function p13(const A: array of ICell): ICell; { Ord16? }
    var
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0].V.Clone;
      if Bool(ArcBinary('<=',TextValue(#48),v14).V.Truth and ArcBinary('<=',v14,TextValue(#57)).V.Truth).V.Truth then begin
        Exit(ArcBinary('-',Builtin('ORD',[v14]),Builtin('ORD',[TextValue(#48)])).V.Clone);
      end;
      v14.V.Put(Builtin('CAP',[v14]));
      if Bool(ArcBinary('<=',TextValue(#65),v14).V.Truth and ArcBinary('<=',v14,TextValue(#70)).V.Truth).V.Truth then begin
        Exit(ArcBinary('+',ArcBinary('-',Builtin('ORD',[v14]),Builtin('ORD',[TextValue(#65)])),Num(10)).V.Clone);
      end;
    end;
    function p15(const A: array of ICell): ICell; { Letter? }
    var
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v16:=A[0].V.Clone;
      if ArcBinary('>',v16,Character(192)).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v16.V.Put(Builtin('CAP',[v16]));
      if Bool(ArcBinary('<=',TextValue(#65),v16).V.Truth and ArcBinary('<=',v16,TextValue(#90)).V.Truth).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p39(const A: array of ICell): ICell; { ABORT }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('HALT',[Num(1)]);
    end;
    function p40(const A: array of ICell): ICell; { kwrch }
    var
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v41:=A[0].V.Clone;
      if ArcBinary('=',v41,H.Lookup('ASCII.LF')).V.Truth then begin
        H.Call('TTYs.Write',[H.Lookup('ASCII.CR')]);
        H.Call('TTYs.Write',[H.Lookup('ASCII.LF')]);
      end
      else begin
        H.Call('TTYs.Write',[v41]);
      end;
    end;
    function p42(const A: array of ICell): ICell; { kprch }
    var
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v43:=A[0].V.Clone;
      v44:=A[1].V.Clone;
      if ArcBinary('=',v44,H.Lookup('ASCII.NL')).V.Truth then begin
        v44.V.Put(H.Lookup('ASCII.LF'));
      end;
      if v31.V.Truth then begin
        H.Call('k_run.tprint',[TextValue(#108#112#32#45#62#32#37#120#92#108),Builtin('ORD',[v44])]);
      end;
      if H.Call('FsDrv.WriteBlock',[v43,Num(0),Builtin('ADR',[v44]),Num(1)]).V.Truth then begin
      end;
    end;
    function p45(const A: array of ICell): ICell; { WrStr }
    var
      v46: ICell;
      v47: ICell;
      v48: ICell;
      tmp49: Integer;
      tmp50: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v46:=A[0].V.Clone;
      v47:=Scalar('INTEGER');
      v48:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      if Bool(H.Lookup('k_run.trace').V.Truth and v34.V.Truth).V.Truth then begin
        H.Call('Strings.Str1',[v48,v46]);
        if v33.V.Truth then begin
          v34.V.Put(Bool(False));
          if ArcBinary('#',H.Call('k_run.kwrite',[H.Lookup('k_run.trfp').V.Deref,ArcBinary('*',Builtin('ADR',[v48]),Num(4)),H.Call('Strings.Len',[v48])]),Num(0)).V.Truth then begin
          end;
          v34.V.Put(Bool(True));
        end
        else begin
          v47.V.Put(Num(0));
          tmp49 := ArcBinary('-',H.Call('Strings.Len',[v48]),Num(1)).V.N;
          tmp50 := Num(1).V.N;
          while InLoop(v47,tmp49,tmp50) do begin
            ExCheckpoint;
            p40([v48.V.Item(v47.V.N)]);
            Advance(v47,tmp50);
          end;
        end;
      end;
    end;
    function p51(const A: array of ICell): ICell; { tprint }
    var
      v52: ICell;
      v53: ICell;
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v52:=A[0].V.Clone;
      v53:=A[1].V.Clone;
      v54:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      H.Call('Strings.Str0',[v54]);
      H.Call('Image.image',[v54,v52,v53]);
      p45([v54]);
    end;
    function p55(const A: array of ICell): ICell; { WriteLn }
    var
      v56: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v56:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
      H.Call('Strings.Str0',[v56]);
      H.Call('Strings.App',[v56,H.Lookup('ASCII.LF')]);
      p45([v56]);
    end;
    function p57(const A: array of ICell): ICell; { Show }
    var
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v58:=A[0].V.Clone;
      p45([v58]);
      p55([]);
    end;
    function p59(const A: array of ICell): ICell; { Show2 }
    var
      v60: ICell;
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v60:=A[0].V.Clone;
      v61:=A[1].V.Clone;
      p45([v60]);
      p57([v61]);
    end;
    function p62(const A: array of ICell): ICell; { tty? }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v63:=A[0].V.Clone;
      v64:=A[1];
      v65:=H.NewValue('FsPublic.FileName');
      H.Call('Strings.SubStr',[v63,Num(0),ArcBinary('-',v20,Num(1)),v65]);
      if ArcBinary('=',v65,H.Lookup('k_run.termstr')).V.Truth then begin
        if Bool(p11([v63.V.Item(v20.V.N)]).V.Truth and ArcBinary('=',v63.V.Item(ArcBinary('+',v20,Num(1)).V.N),Character(0)).V.Truth).V.Truth then begin
          v64.V.Put(p13([v63.V.Item(v20.V.N)]));
          if ArcUnary('NOT',H.Call('TTYs.TermExist',[v64])).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
        end
        else
        if ArcBinary('=',v63.V.Item(v20.V.N),Character(0)).V.Truth then begin
          v64.V.Put(v21);
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
      end
      else begin
        Exit(Bool(False).V.Clone);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p66(const A: array of ICell): ICell; { reset }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('TTYs.SetTerm',[v38,v21]);
    end;
    function p67(const A: array of ICell): ICell; { log2 }
    var
      v68: ICell;
      v69: ICell;
      tmp70: Integer;
      tmp71: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v68:=A[0].V.Clone;
      v69:=Scalar('INTEGER');
      v69.V.Put(Num(0));
      tmp70 := Num(31).V.N;
      tmp71 := Num(1).V.N;
      while InLoop(v69,tmp70,tmp71) do begin
        ExCheckpoint;
        if ArcBinary('IN',v69,CastTo(Scalar('BITSET'),v68)).V.Truth then begin
          Exit(v69.V.Clone);
        end;
        Advance(v69,tmp71);
      end;
      Exit(ArcUnary('-',Num(1)).V.Clone);
    end;
    function p72(const A: array of ICell): ICell; { dev? }
    var
      v73: ICell;
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v73:=A[0].V.Clone;
      v74:=H.NewValue('FsPublic.FileName');
      H.Call('Strings.SubStr',[v73,Num(0),Num(4),v74]);
      Exit(ArcBinary('=',v74,TextValue(#47#100#101#118#47)).V.Clone);
    end;
    function p75(const A: array of ICell): ICell; { unit? }
    var
      v76: ICell;
      v77: ICell;
      v78: ICell;
      v79: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v76:=A[0].V.Clone;
      v77:=A[1];
      v78:=A[2];
      v79:=H.NewValue('FsPublic.FileName');
      if p62([v76,v77]).V.Truth then begin
        v78.V.Put(AddRange(Scalar('BITSET'),H.Lookup('k_run.D_TTY'),nil));
        Exit(Bool(True).V.Clone);
      end;
      H.Call('Strings.SubStr',[v76,Num(5),ArcBinary('-',H.Call('Strings.Len',[v76]),Num(1)),v79]);
      if ArcBinary('=',v79,TextValue(#110#117#108#108)).V.Truth then begin
        v78.V.Put(AddRange(Scalar('BITSET'),H.Lookup('k_run.D_NULL'),nil));
        Exit(Bool(True).V.Clone);
      end
      else
      if H.Call('k_run.fserr',[H.Call('FsDrv.DevDrv',[v79,v77])]).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      H.Call('Strings.SubStr',[v76,Num(5),Num(6),v79]);
      if Bool(ArcBinary('=',v79,TextValue(#108#112)).V.Truth or ArcBinary('=',v79,TextValue(#115#101)).V.Truth).V.Truth then begin
        v78.V.Put(AddRange(Scalar('BITSET'),H.Lookup('k_run.D_LP'),nil));
      end
      else
      if Bool(Bool(Bool(ArcBinary('=',v79,TextValue(#102#100)).V.Truth or ArcBinary('=',v79,TextValue(#102#101)).V.Truth).V.Truth or ArcBinary('=',v79,TextValue(#109#119)).V.Truth).V.Truth or ArcBinary('=',v79,TextValue(#100#120)).V.Truth).V.Truth then begin
        v78.V.Put(AddRange(Scalar('BITSET'),H.Lookup('k_run.D_RA'),nil));
      end
      else begin
        Exit(Bool(False).V.Clone);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p80(const A: array of ICell): ICell; { kiocntrl }
    var
      v81: ICell;
      v82: ICell;
      v83: ICell;
      v84: ICell;
      v85: ICell;
      tmp86: ICell;
      tmp87: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v81:=A[0];
      v82:=A[1].V.Clone;
      v83:=A[2].V.Clone;
      v84:=Scalar('INTEGER');
      v85:=H.NewValue('FsPublic.FileName');
      tmp86:=v81;
      tmp87 := p67([ArcBinary('*',ArcField(H,[tmp86],'fdev','k_run.fdev'),AddRange(Scalar('BITSET'),Num(0),ArcBinary('-',ArcField(H,[tmp86],'maxdev','k_run.maxdev'),Num(1))))]).V.Clone;
      if Matches(tmp87,ArcField(H,[tmp86],'D_NULL','k_run.D_NULL'),nil) then begin
        Exit(Bool(False).V.Clone);
      end else
      if Matches(tmp87,ArcField(H,[tmp86],'D_TTY','k_run.D_TTY'),nil) then begin
        H.Call('Strings.SubStr',[ArcField(H,[tmp86],'ffn','k_run.ffn'),Num(5),Num(6),v85]);
        if ArcBinary('=',ArcField(H,[tmp86],'ffn','k_run.ffn').V.Item(v20.V.N),Character(0)).V.Truth then begin
          if ArcBinary('<',v21,Num(10)).V.Truth then begin
            H.Call('Strings.App',[v85,CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v21))]);
          end
          else begin
            H.Call('Strings.App',[v85,CastTo(Scalar('CHAR'),ArcBinary('-',ArcBinary('+',Builtin('ORD',[TextValue(#97)]),v21),Num(10)))]);
          end;
        end
        else begin
          H.Call('Strings.App',[v85,ArcField(H,[tmp86],'ffn','k_run.ffn').V.Item(v20.V.N)]);
        end;
        if H.Call('k_run.fserr',[H.Call('FsDrv.DevDrv',[v85,v84])]).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
      end else
      if Matches(tmp87,ArcField(H,[tmp86],'D_LP','k_run.D_LP'),nil) or Matches(tmp87,ArcField(H,[tmp86],'D_RA','k_run.D_RA'),nil) then begin
        v84.V.Put(ArcField(H,[tmp86],'funit','k_run.funit'));
      end else
      if Matches(tmp87,ArcField(H,[tmp86],'D_FS','k_run.D_FS'),nil) then begin
        if H.Call('k_run.fserr',[H.Call('BIO.Driver',[ArcField(H,[tmp86],'ffd','k_run.ffd'),v84])]).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
      end else
      begin
        Exit(H.Call('k_run.fserr',[CastTo(Scalar('BOOLEAN'),ArcField(H,[tmp86],'Notsupp','k_run.Notsupp'))]).V.Clone);
      end;
      if v31.V.Truth then begin
        p59([TextValue(#105#111#99#110#116#114#108#58#32#32#102#105#108#101#110#97#109#101#58#32),ArcField(H,[tmp86],'ffn','k_run.ffn')]);
        p59([TextValue(#32#32#32#32#32#32#32#32#32#32#117#110#105#116#58#32),v85]);
        p51([TextValue(#32#32#32#32#32#32#32#32#32#32#100#114#105#118#101#114#58#32#37#120#92#108),v84]);
        p51([TextValue(#32#32#32#32#32#32#32#32#32#32#111#112#58#32#37#100#92#108),v82]);
      end;
      if H.Call('FsDrv.DoCFE',[v84,v82,v83]).V.Truth then begin
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p88(const A: array of ICell): ICell; { pind }
    var
      v89: ICell;
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v89:=A[0].V.Clone;
      v90:=A[1];
      v90.V.Put(ArcBinary('DIV',v89,Num(4)));
      Exit(ArcBinary('MOD',v89,Num(4)).V.Clone);
    end;
    function p91(const A: array of ICell): ICell; { errf }
    var
      v92: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v92:=A[0];
      H.Call('Strings.AppStr',[H.Lookup('k_run.errmsg'),TextValue(#58#32#32#102#105#108#101#58)]);
      H.Call('Strings.AppStr',[H.Lookup('k_run.errmsg'),v92.V.Field('ffn')]);
      if H.Lookup('k_run.erro').V.Truth then begin
        p59([TextValue(#32#32#32#32#32#32#32#102#105#108#101#58#32),v92.V.Field('ffn')]);
      end;
    end;
    function p93(const A: array of ICell): ICell; { err }
    var
      v94: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v94:=A[0].V.Clone;
      H.Call('Strings.Str1',[H.Lookup('k_run.errmsg'),v94]);
      if H.Lookup('k_run.erro').V.Truth then begin
        p55([]);
        p45([TextValue(#67#45#82#84#83#58#32)]);
        p57([v94]);
      end;
    end;
    function p95(const A: array of ICell): ICell; { fserr }
    var
      v96: ICell;
      v97: ICell;
      tmp98: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v96:=A[0].V.Clone;
      v97:=ArcVector(Num(0),Num(71),Scalar('CHAR'));
      if ArcBinary('>=',CastTo(Scalar('INTEGER'),v96),Num(200)).V.Truth then begin
        StoreValue(H.Lookup('k_run.errnro').V.Deref,CastTo(Scalar('INTEGER'),v96));
        tmp98 := H.Lookup('k_run.errnro').V.Deref.V.Clone;
        if Matches(tmp98,H.Lookup('k_run.Buflim'),nil) then begin
          H.Call('Terminal.print',[TextValue(#66#117#102#102#101#114#32#108#105#109#105#116#32#101#120#104#97#117#115#116#101#100#92#110)]);
          p39([]);
        end else
        if Matches(tmp98,H.Lookup('k_run.Dirop'),nil) then begin
          p93([TextValue(#79#112#101#110#32#102#111#114#32#100#105#114#101#99#116#111#114#121#32#102#105#108#101#32#110#111#116#32#97#108#108#111#119#101#100)]);
        end else
        if Matches(tmp98,H.Lookup('k_run.Illmode'),nil) then begin
          p93([TextValue(#73#108#108#101#103#97#108#32#109#111#100#101#32#105#110#32#111#112#101#110)]);
        end else
        if Matches(tmp98,H.Lookup('k_run.Alrclo'),nil) then begin
          p93([TextValue(#70#105#108#101#32#97#108#114#101#97#100#121#32#99#108#111#115#101#100)]);
        end else
        if Matches(tmp98,H.Lookup('k_run.Smemlim'),nil) then begin
          H.Call('Terminal.print',[TextValue(#115#98#114#107#32#109#101#109#111#114#121#32#108#105#109#105#116#32#101#120#104#97#117#115#116#101#100#92#110)]);
          p39([]);
        end else
        if Matches(tmp98,H.Lookup('k_run.Descrout'),nil) then begin
          p93([TextValue(#70#105#108#101#32#100#101#115#99#114#105#112#116#111#114#32#111#117#116#32#111#102#32#114#97#110#103#101)]);
        end else
        if Matches(tmp98,H.Lookup('k_run.Notop'),nil) then begin
          p93([TextValue(#70#105#108#101#32#110#111#116#32#111#112#101#110#101#100)]);
        end else
        if Matches(tmp98,H.Lookup('k_run.Filelim'),nil) then begin
          p93([TextValue(#70#105#108#101#32#108#105#109#105#116#32#101#120#104#97#117#115#116#101#100)]);
        end else
        if Matches(tmp98,H.Lookup('k_run.Notsupp'),nil) then begin
          p93([TextValue(#68#101#118#105#99#101#32#110#111#116#32#115#117#112#112#111#114#116#101#100#32#98#121#32#82#84#83)]);
        end else
        begin
          p93([TextValue(#85#110#107#110#111#119#110#32#101#114#114#111#114)]);
        end;
      end
      else begin
        if v96.V.Truth then begin
          StoreValue(H.Lookup('k_run.errnro').V.Deref,ArcBinary('+',CastTo(Scalar('INTEGER'),v96),H.Lookup('k_run.minfserr')));
          H.Call('FsPublic.VisFSerr',[v96,v97]);
          p93([v97]);
        end;
      end;
      Exit(v96.V.Clone);
    end;
    function p99(const A: array of ICell): ICell; { trygo }
    var
      v100: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v100:=A[0];
      Exit(p95([H.Call('BIO.Go',[v23,v25,v100,H.Lookup('BIO.dummyErr')])]).V.Clone);
    end;
    function p101(const A: array of ICell): ICell; { tryopen }
    var
      v102: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v102:=A[0];
      Exit(p95([H.Call('BIO.OpenOnDir',[v25,v24,v102])]).V.Clone);
    end;
    function p103(const A: array of ICell): ICell; { tryclose }
    var
      v104: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v104:=A[0].V.Clone;
      v27.V.Put(Bool(H.Call('BIO.Close',[v104]).V.Truth or v27.V.Truth));
    end;
    function p105(const A: array of ICell): ICell; { trywrite }
    var
      v106: ICell;
      v107: ICell;
      v108: ICell;
      tmp109: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v106:=A[0];
      v107:=A[1].V.Clone;
      v108:=Scalar('ADDRESS');
      tmp109:=v106;
      if Bool(Bool(ArcUnary('NOT',ArcBinary('IN',ArcField(H,[tmp109],'B_CHANGED','k_run.B_CHANGED'),ArcField(H,[tmp109],'fmode','k_run.fmode'))).V.Truth or ArcBinary('=',v107,Num(0)).V.Truth).V.Truth or ArcBinary('<',ArcField(H,[tmp109],'bl','k_run.bl'),Num(0)).V.Truth).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v108.V.Put(ArcField(H,[tmp109],'fbuf','k_run.fbuf'));
      if v31.V.Truth then begin
        p59([TextValue(#80#104#121#115#105#99#97#108#32#119#114#105#116#101#32#116#111#32#102#105#108#101#58#32),ArcField(H,[tmp109],'ffn','k_run.ffn')]);
        p51([TextValue(#66#108#111#99#107#32#35#32#37#100#92#108),ArcField(H,[tmp109],'bl','k_run.bl')]);
        p51([TextValue(#66#117#102#102#101#114#32#37#120#92#108),v108]);
        p51([TextValue(#67#111#117#110#116#32#61#32#37#100#92#108),v107]);
      end;
      if ArcBinary('IN',ArcField(H,[tmp109],'D_FS','k_run.D_FS'),ArcField(H,[tmp109],'fdev','k_run.fdev')).V.Truth then begin
        if p95([H.Call('BIO.bWrite',[ArcField(H,[tmp109],'ffd','k_run.ffd'),ArcField(H,[tmp109],'bl','k_run.bl'),v108,v107])]).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
      end
      else begin
        if p95([H.Call('FsDrv.WriteBlock',[ArcField(H,[tmp109],'funit','k_run.funit'),ArcField(H,[tmp109],'bl','k_run.bl'),v108,v107])]).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
      end;
      Builtin('EXCL',[ArcField(H,[tmp109],'fmode','k_run.fmode'),ArcField(H,[tmp109],'B_CHANGED','k_run.B_CHANGED')]);
      Exit(Bool(False).V.Clone);
    end;
    function p110(const A: array of ICell): ICell; { tryread }
    var
      v111: ICell;
      v112: ICell;
      v113: ICell;
      tmp114: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v111:=A[0];
      v112:=A[1].V.Clone;
      v113:=Scalar('ADDRESS');
      tmp114:=v111;
      if ArcBinary('=',v112,Num(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v113.V.Put(ArcField(H,[tmp114],'fbuf','k_run.fbuf'));
      if v31.V.Truth then begin
        p59([TextValue(#80#104#121#115#105#99#97#108#32#114#101#97#100#32#102#114#111#109#32#102#105#108#101#58#32),ArcField(H,[tmp114],'ffn','k_run.ffn')]);
        p51([TextValue(#66#108#111#99#107#32#35#32#37#100#92#108),ArcField(H,[tmp114],'bl','k_run.bl')]);
        p51([TextValue(#66#117#102#102#101#114#32#37#120#92#108),v113]);
        p51([TextValue(#67#111#117#110#116#32#61#32#37#100#92#108),v112]);
      end;
      if ArcBinary('IN',ArcField(H,[tmp114],'D_FS','k_run.D_FS'),ArcField(H,[tmp114],'fdev','k_run.fdev')).V.Truth then begin
        Exit(p95([H.Call('BIO.bRead',[ArcField(H,[tmp114],'ffd','k_run.ffd'),ArcField(H,[tmp114],'bl','k_run.bl'),v113,v112])]).V.Clone);
      end
      else begin
        Exit(p95([H.Call('FsDrv.ReadBlock',[ArcField(H,[tmp114],'funit','k_run.funit'),ArcField(H,[tmp114],'bl','k_run.bl'),v113,v112])]).V.Clone);
      end;
    end;
    function p115(const A: array of ICell): ICell; { closedd }
    begin
      Result:=nil;
      CheckCount(A,0);
      p103([v25]);
    end;
    function p116(const A: array of ICell): ICell; { closedf }
    begin
      Result:=nil;
      CheckCount(A,0);
      p103([v24]);
      p115([]);
    end;
    function p117(const A: array of ICell): ICell; { getbuf }
    var
      v118: ICell;
      tmp119: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v118:=A[0];
      tmp119:=v118;
      if ArcBinary('=',ArcField(H,[tmp119],'fbuf','k_run.fbuf'),Scalar('ADDRESS')).V.Truth then begin
        if ArcBinary('>=',ArcField(H,[tmp119],'bufcnt','k_run.bufcnt'),ArcField(H,[tmp119],'maxbuf','k_run.maxbuf')).V.Truth then begin
          v27.V.Put(p95([CastTo(Scalar('BOOLEAN'),ArcField(H,[tmp119],'Buflim','k_run.Buflim'))]));
          if ArcBinary('IN',ArcField(H,[tmp119],'D_FS','k_run.D_FS'),ArcField(H,[tmp119],'fdev','k_run.fdev')).V.Truth then begin
            p116([]);
          end;
          Exit(Bool(True).V.Clone);
        end
        else begin
          ArcField(H,[tmp119],'fbuf','k_run.fbuf').V.Put(ArcBinary('+',ArcField(H,[tmp119],'bufpool','k_run.bufpool'),ArcBinary('DIV',ArcBinary('*',ArcField(H,[tmp119],'bufcnt','k_run.bufcnt'),ArcField(H,[tmp119],'blksize','k_run.blksize')),Num(4))));
          Builtin('INC',[ArcField(H,[tmp119],'bufcnt','k_run.bufcnt')]);
        end;
      end;
      Builtin('EXCL',[ArcField(H,[tmp119],'fmode','k_run.fmode'),ArcField(H,[tmp119],'B_CHANGED','k_run.B_CHANGED')]);
      ArcField(H,[tmp119],'fcount','k_run.fcount').V.Put(Num(0));
      ArcField(H,[tmp119],'bl','k_run.bl').V.Put(ArcUnary('-',Num(1)));
      Exit(Bool(False).V.Clone);
    end;
    function p120(const A: array of ICell): ICell; { kopen }
    var
      v121: ICell;
      v122: ICell;
      v123: ICell;
      v124: ICell;
      v125: ICell;
      tmp126: ICell;
      tmp127: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v121:=A[0];
      v122:=Scalar('BOOLEAN');
      v123:=Scalar('INTEGER');
      v124:=Scalar('ADDRESS');
      v125:=Num(2);
      v124.V.Put(Builtin('ADR',[v121]));
      tmp126:=v121;
      if p72([ArcField(H,[tmp126],'ffn','k_run.ffn')]).V.Truth then begin
        if p75([ArcField(H,[tmp126],'ffn','k_run.ffn'),ArcField(H,[tmp126],'funit','k_run.funit'),ArcField(H,[tmp126],'fdev','k_run.fdev')]).V.Truth then begin
          tmp127 := p67([ArcBinary('*',ArcField(H,[tmp126],'fdev','k_run.fdev'),AddRange(Scalar('BITSET'),Num(0),ArcBinary('-',ArcField(H,[tmp126],'maxdev','k_run.maxdev'),Num(1))))]).V.Clone;
          if Matches(tmp127,ArcField(H,[tmp126],'D_NULL','k_run.D_NULL'),nil) then begin
          end else
          if Matches(tmp127,ArcField(H,[tmp126],'D_TTY','k_run.D_TTY'),nil) then begin
            v123.V.Put(v125);
            if p80([v124.V.Deref,Num(21),Builtin('ADR',[v123])]).V.Truth then begin
            end;
          end else
          if Matches(tmp127,ArcField(H,[tmp126],'D_LP','k_run.D_LP'),nil) then begin
            if H.Call('FsDrv.DoCFE',[ArcField(H,[tmp126],'funit','k_run.funit'),Num(20),Scalar('ADDRESS')]).V.Truth then begin
            end;
          end else
          if Matches(tmp127,ArcField(H,[tmp126],'D_RA','k_run.D_RA'),nil) then begin
            if p117([v124.V.Deref]).V.Truth then begin
              Exit(Bool(True).V.Clone);
            end;
            if ArcBinary('IN',ArcField(H,[tmp126],'O_TRUNC','k_run.O_TRUNC'),ArcField(H,[tmp126],'fmode','k_run.fmode')).V.Truth then begin
              ArcField(H,[tmp126],'fsize','k_run.fsize').V.Put(Num(0));
            end
            else begin
              ArcField(H,[tmp126],'fsize','k_run.fsize').V.Put(ArcBinary('*',H.Call('FsDrv.DeviceSize',[ArcField(H,[tmp126],'funit','k_run.funit')]),ArcField(H,[tmp126],'blksize','k_run.blksize')));
            end;
          end else
          begin
            Exit(p95([CastTo(Scalar('BOOLEAN'),ArcField(H,[tmp126],'Notsupp','k_run.Notsupp'))]).V.Clone);
          end;
          Exit(Bool(False).V.Clone);
        end
        else begin
          Exit(Bool(True).V.Clone);
        end;
      end;
      if p99([ArcField(H,[tmp126],'ffn','k_run.ffn')]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v122.V.Put(H.Call('BIO.OpenOnDir',[v25,v24,ArcField(H,[tmp126],'ffn','k_run.ffn')]));
      if Bool(v122.V.Truth and ArcBinary('#',v122,H.Lookup('FsPublic.FileNotFound')).V.Truth).V.Truth then begin
        p115([]);
        Exit(Bool(True).V.Clone);
      end;
      if Bool(v28.V.Truth and ArcUnary('NOT',v122).V.Truth).V.Truth then begin
        p59([TextValue(#79#108#100#32#102#105#108#101#32#102#111#117#110#100#58#32),ArcField(H,[tmp126],'ffn','k_run.ffn')]);
      end;
      if Bool(Bool(ArcUnary('NOT',v122).V.Truth and ArcBinary('IN',ArcField(H,[tmp126],'O_CREAT','k_run.O_CREAT'),ArcField(H,[tmp126],'fmode','k_run.fmode')).V.Truth).V.Truth and ArcBinary('IN',ArcField(H,[tmp126],'O_EXCL','k_run.O_EXCL'),ArcField(H,[tmp126],'fmode','k_run.fmode')).V.Truth).V.Truth then begin
        p115([]);
        Exit(Bool(True).V.Clone);
      end;
      if Bool(v122.V.Truth and ArcBinary('IN',ArcField(H,[tmp126],'O_CREAT','k_run.O_CREAT'),ArcField(H,[tmp126],'fmode','k_run.fmode')).V.Truth).V.Truth then begin
        ArcField(H,[tmp126],'fsize','k_run.fsize').V.Put(Num(0));
        if p95([H.Call('BIO.CreateOn',[v24,v25])]).V.Truth then begin
          p115([]);
          Exit(Bool(True).V.Clone);
        end
        else
        if v28.V.Truth then begin
          p59([TextValue(#78#101#119#32#102#105#108#101#32#99#114#101#97#116#101#100#58#32),ArcField(H,[tmp126],'ffn','k_run.ffn')]);
        end;
        Builtin('INCL',[ArcField(H,[tmp126],'fmode','k_run.fmode'),ArcField(H,[tmp126],'F_UNLINK','k_run.F_UNLINK')]);
      end
      else
      if v122.V.Truth then begin
        v27.V.Put(p95([v122]));
        p115([]);
        Exit(Bool(True).V.Clone);
      end
      else
      if H.Call('BIO.IsDir?',[v24]).V.Truth then begin
        v27.V.Put(p95([CastTo(Scalar('BOOLEAN'),ArcField(H,[tmp126],'Dirop','k_run.Dirop'))]));
        p116([]);
        Exit(Bool(True).V.Clone);
      end
      else
      if ArcBinary('IN',ArcField(H,[tmp126],'O_TRUNC','k_run.O_TRUNC'),ArcField(H,[tmp126],'fmode','k_run.fmode')).V.Truth then begin
        ArcField(H,[tmp126],'fsize','k_run.fsize').V.Put(Num(0));
        H.Call('BIO.SetEof',[v24,Num(0)]);
      end
      else begin
        ArcField(H,[tmp126],'fsize','k_run.fsize').V.Put(H.Call('BIO.GetEof',[v24]));
      end;
      if p117([v124.V.Deref]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      ArcField(H,[tmp126],'ffd','k_run.ffd').V.Put(v24);
      ArcField(H,[tmp126],'fdev','k_run.fdev').V.Put(AddRange(Scalar('BITSET'),ArcField(H,[tmp126],'D_FS','k_run.D_FS'),nil));
      ArcField(H,[tmp126],'fdir','k_run.fdir').V.Put(v25);
      Exit(Bool(False).V.Clone);
    end;
    function p128(const A: array of ICell): ICell; { kclose }
    var
      v129: ICell;
      v130: ICell;
      tmp131: ICell;
      tmp132: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v129:=A[0];
      v130:=Scalar('ADDRESS');
      tmp131:=v129;
      if ArcBinary('=',ArcField(H,[tmp131],'oflag','k_run.oflag'),ArcField(H,[tmp131],'closed','k_run.closed')).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v27.V.Put(Bool(False));
      v22.V.Put(ArcField(H,[tmp131],'fbuf','k_run.fbuf'));
      v130.V.Put(Builtin('ADR',[v129]));
      tmp132 := p67([ArcBinary('*',ArcField(H,[tmp131],'fdev','k_run.fdev'),AddRange(Scalar('BITSET'),Num(0),ArcBinary('-',ArcField(H,[tmp131],'maxdev','k_run.maxdev'),Num(1))))]).V.Clone;
      if Matches(tmp132,ArcField(H,[tmp131],'D_NULL','k_run.D_NULL'),nil) then begin
      end else
      if Matches(tmp132,ArcField(H,[tmp131],'D_TTY','k_run.D_TTY'),nil) then begin
      end else
      if Matches(tmp132,ArcField(H,[tmp131],'D_LP','k_run.D_LP'),nil) then begin
        if H.Call('FsDrv.DoCFE',[ArcField(H,[tmp131],'funit','k_run.funit'),Num(21),Scalar('ADDRESS')]).V.Truth then begin
        end;
      end else
      if Matches(tmp132,ArcField(H,[tmp131],'D_RA','k_run.D_RA'),nil) then begin
        v27.V.Put(p105([v130.V.Deref,p5([ArcBinary('-',ArcField(H,[tmp131],'fsize','k_run.fsize'),ArcBinary('*',ArcField(H,[tmp131],'bl','k_run.bl'),ArcField(H,[tmp131],'blksize','k_run.blksize'))),ArcField(H,[tmp131],'blksize','k_run.blksize')])]));
      end else
      if Matches(tmp132,ArcField(H,[tmp131],'D_FS','k_run.D_FS'),nil) then begin
        if ArcUnary('NOT',Bool(H.Call('BIO.Opened?',[ArcField(H,[tmp131],'ffd','k_run.ffd')]).V.Truth and H.Call('BIO.Opened?',[ArcField(H,[tmp131],'fdir','k_run.fdir')]).V.Truth)).V.Truth then begin
          v27.V.Put(p95([CastTo(Scalar('BOOLEAN'),ArcField(H,[tmp131],'Alrclo','k_run.Alrclo'))]));
          Exit(Bool(True).V.Clone);
        end;
        if Bool(ArcBinary('IN',ArcField(H,[tmp131],'O_WRONLY','k_run.O_WRONLY'),ArcField(H,[tmp131],'fmode','k_run.fmode')).V.Truth or ArcBinary('IN',ArcField(H,[tmp131],'O_RDWR','k_run.O_RDWR'),ArcField(H,[tmp131],'fmode','k_run.fmode')).V.Truth).V.Truth then begin
          H.Call('BIO.SetEof',[ArcField(H,[tmp131],'ffd','k_run.ffd'),ArcField(H,[tmp131],'fsize','k_run.fsize')]);
          v27.V.Put(p105([v130.V.Deref,p5([ArcBinary('-',ArcField(H,[tmp131],'fsize','k_run.fsize'),ArcBinary('*',ArcField(H,[tmp131],'bl','k_run.bl'),ArcField(H,[tmp131],'blksize','k_run.blksize'))),ArcField(H,[tmp131],'blksize','k_run.blksize')])]));
        end;
        if ArcBinary('IN',ArcField(H,[tmp131],'F_UNLINK','k_run.F_UNLINK'),ArcField(H,[tmp131],'fmode','k_run.fmode')).V.Truth then begin
          v27.V.Put(Bool(v27.V.Truth or H.Call('BIO.Link',[ArcField(H,[tmp131],'fdir','k_run.fdir'),ArcField(H,[tmp131],'ffn','k_run.ffn'),ArcField(H,[tmp131],'ffd','k_run.ffd')]).V.Truth));
          Builtin('EXCL',[ArcField(H,[tmp131],'fmode','k_run.fmode'),ArcField(H,[tmp131],'F_UNLINK','k_run.F_UNLINK')]);
        end;
        p103([ArcField(H,[tmp131],'ffd','k_run.ffd')]);
        p103([ArcField(H,[tmp131],'fdir','k_run.fdir')]);
        if Bool(v28.V.Truth and ArcUnary('NOT',v27).V.Truth).V.Truth then begin
          p45([TextValue(#102#105#108#101#32)]);
          p45([ArcField(H,[tmp131],'ffn','k_run.ffn')]);
          p45([TextValue(#32#99#108#111#115#101#100#58#32)]);
          p51([TextValue(#108#101#110#103#116#104#32#61#32#37#100#92#108),ArcField(H,[tmp131],'fsize','k_run.fsize')]);
        end;
      end else
      begin
        Exit(Bool(True).V.Clone);
      end;
      Exit(v27.V.Clone);
    end;
    function p133(const A: array of ICell): ICell; { rwtrace }
    var
      v134: ICell;
      v135: ICell;
      v136: ICell;
      v137: ICell;
      v138: ICell;
      v139: ICell;
      v140: ICell;
      v141: ICell;
      tmp142: Integer;
      tmp143: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v134:=A[0].V.Clone;
      v135:=A[1].V.Clone;
      v136:=A[2].V.Clone;
      v137:=A[3].V.Clone;
      v138:=Scalar('INTEGER');
      v139:=Scalar('CHAR');
      v140:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
      v141:=Scalar('ADDRESS');
      if ArcUnary('NOT',v34).V.Truth then begin
        Exit;
      end;
      v141.V.Put(v137);
      v135.V.Put(ArcBinary('MOD',v135,H.Lookup('k_run.blksize')));
      p55([]);
      p45([v134]);
      p51([TextValue(#32#32#32#66#117#102#102#101#114#32#97#116#32#37#120),v141]);
      p51([TextValue(#32#32#32#111#102#102#115#101#116#32#37#120),v135]);
      p51([TextValue(#32#32#32#99#111#117#110#116#32#37#100#92#108),v136]);
      v138.V.Put(v135);
      tmp142 := ArcBinary('-',ArcBinary('+',v135,v136),Num(1)).V.N;
      tmp143 := Num(1).V.N;
      while InLoop(v138,tmp142,tmp143) do begin
        ExCheckpoint;
        v139.V.Put(v141.V.Deref.V.Item(v138.V.N));
        p51([TextValue(#37#120),v138]);
        p51([TextValue(#32#32#32#37#120),Builtin('ORD',[v139])]);
        if ArcBinary('>=',ArcBinary('MOD',Builtin('ORD',[v139]),Num(128)),Num(32)).V.Truth then begin
          H.Call('Strings.Str0',[v140]);
          H.Call('Strings.App',[v140,TextValue(#32)]);
          H.Call('Strings.App',[v140,v139]);
          p45([v140]);
        end;
        p55([]);
        Advance(v138,tmp143);
      end;
    end;
    function p144(const A: array of ICell): ICell; { move }
    var
      v145: ICell;
      v146: ICell;
      v147: ICell;
      v148: ICell;
      v149: ICell;
      v150: ICell;
      v151: ICell;
      v152: ICell;
      v153: ICell;
      v154: ICell;
      v155: ICell;
      v156: ICell;
      v157: ICell;
      v158: ICell;
      v159: ICell;
      v160: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v145:=A[0].V.Clone;
      v146:=A[1].V.Clone;
      v147:=A[2];
      v148:=A[3];
      v149:=A[4];
      v150:=A[5].V.Clone;
      v151:=A[6].V.Clone;
      v152:=Scalar('INTEGER');
      v153:=Scalar('INTEGER');
      v154:=Scalar('INTEGER');
      v155:=Scalar('ADDRESS');
      v156:=Scalar('ADDRESS');
      v157:=Scalar('ADDRESS');
      v158:=Scalar('ADDRESS');
      v159:=ArcVector(Num(0),Num(-1),Scalar('INTEGER'));
      v160:=ArcVector(Num(0),Num(-1),Scalar('INTEGER'));
      v157.V.Put(v150);
      v158.V.Put(v151);
      v147.V.Put(p5([ArcBinary('-',H.Lookup('k_run.blksize'),v148),v146]));
      v152.V.Put(ArcBinary('+',v145,v149));
      v153.V.Put(ArcBinary('-',ArcBinary('+',v148,v147),Num(1)));
      if Bool(ArcBinary('=',ArcBinary('MOD',v148,Num(4)),Num(0)).V.Truth and ArcBinary('=',ArcBinary('MOD',v152,Num(4)),Num(0)).V.Truth).V.Truth then begin
        v154.V.Put(ArcBinary('DIV',v147,Num(4)));
        if ArcBinary('>',v154,Num(0)).V.Truth then begin
          v155.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v158),CastTo(Scalar('ADDRESS'),ArcBinary('DIV',v148,Num(4)))));
          v156.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v157),CastTo(Scalar('ADDRESS'),ArcBinary('DIV',v152,Num(4)))));
          if v26.V.Truth then begin
            p1([v156,v155,v154]);
          end
          else
          if v32.V.Truth then begin
            StoreValue(v155.V.Deref,Num(0));
            if ArcBinary('>',v154,Num(1)).V.Truth then begin
              p1([ArcBinary('+',v155,Num(1)),v155,ArcBinary('-',v154,Num(1))]);
            end;
          end
          else begin
            p1([v155,v156,v154]);
          end;
          v154.V.Put(ArcBinary('*',v154,Num(4)));
          Builtin('INC',[v148,v154]);
          Builtin('INC',[v152,v154]);
        end;
      end;
      if v26.V.Truth then begin
        while ArcBinary('<=',v148,v153).V.Truth do begin
          ExCheckpoint;
          StoreValue(v157.V.Deref.V.Item(v152.V.N),v158.V.Deref.V.Item(v148.V.N));
          Builtin('INC',[v152]);
          Builtin('INC',[v148]);
        end;
      end
      else begin
        while ArcBinary('<=',v148,v153).V.Truth do begin
          ExCheckpoint;
          if v32.V.Truth then begin
            StoreValue(v158.V.Deref.V.Item(v148.V.N),Character(0));
          end
          else begin
            StoreValue(v158.V.Deref.V.Item(v148.V.N),v157.V.Deref.V.Item(v152.V.N));
            Builtin('INC',[v152]);
          end;
          Builtin('INC',[v148]);
        end;
      end;
      if ArcBinary('=',v148,v153).V.Truth then begin
        Builtin('INC',[v148]);
      end;
      Builtin('INC',[v149,v147]);
    end;
    function p161(const A: array of ICell): ICell; { kread }
    var
      v162: ICell;
      v163: ICell;
      v164: ICell;
      v165: ICell;
      v166: ICell;
      v167: ICell;
      v168: ICell;
      v169: ICell;
      v170: ICell;
      v171: ICell;
      tmp172: ICell;
      tmp173: ICell;
      tmp174: Integer;
      tmp175: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v162:=A[0];
      v163:=A[1].V.Clone;
      v164:=A[2].V.Clone;
      v165:=Scalar('INTEGER');
      v166:=Scalar('INTEGER');
      v167:=Scalar('INTEGER');
      v168:=Scalar('INTEGER');
      v169:=Scalar('CHAR');
      v170:=Scalar('ADDRESS');
      v171:=Scalar('ADDRESS');
      v170.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('DIV',v163,Num(4))));
      v163.V.Put(ArcBinary('MOD',v163,Num(4)));
      tmp172:=v162;
      if ArcUnary('NOT',ArcBinary('IN',ArcField(H,[tmp172],'D_FS','k_run.D_FS'),ArcField(H,[tmp172],'fdev','k_run.fdev'))).V.Truth then begin
        tmp173 := p67([ArcBinary('*',ArcField(H,[tmp172],'fdev','k_run.fdev'),AddRange(Scalar('BITSET'),Num(0),ArcBinary('-',ArcField(H,[tmp172],'maxdev','k_run.maxdev'),Num(1))))]).V.Clone;
        if Matches(tmp173,ArcField(H,[tmp172],'D_NULL','k_run.D_NULL'),nil) then begin
          Exit(ArcField(H,[tmp172],'eof','k_run.eof').V.Clone);
        end else
        if Matches(tmp173,ArcField(H,[tmp172],'D_TTY','k_run.D_TTY'),nil) then begin
          if ArcBinary('#',ArcField(H,[tmp172],'funit','k_run.funit'),v21).V.Truth then begin
            H.Call('TTYs.SetTerm',[v38,ArcField(H,[tmp172],'funit','k_run.funit')]);
          end;
          v167.V.Put(Num(0));
          tmp174 := ArcBinary('-',v164,Num(1)).V.N;
          tmp175 := Num(1).V.N;
          while InLoop(v167,tmp174,tmp175) do begin
            ExCheckpoint;
            if ArcBinary('IN',ArcField(H,[tmp172],'O_NDELAY','k_run.O_NDELAY'),ArcField(H,[tmp172],'fmode','k_run.fmode')).V.Truth then begin
              v169.V.Put(H.Call('TTYs.BusyRead',[]));
            end
            else begin
              v169.V.Put(H.Call('TTYs.Read',[]));
            end;
            if ArcBinary('=',v169,H.Lookup('ASCII.CR')).V.Truth then begin
              v169.V.Put(H.Lookup('ASCII.LF'));
            end
            else
            if ArcBinary('=',v169,v36).V.Truth then begin
              p66([]);
              Exit(v167.V.Clone);
            end;
            if Bool(ArcBinary('=',v169,Character(127)).V.Truth or ArcBinary('=',v169,Character(255)).V.Truth).V.Truth then begin
              if ArcBinary('>',v167,Num(0)).V.Truth then begin
                H.Call('Terminal.Esc',[TextValue(#68)]);
                H.Call('TTYs.Write',[TextValue(#32)]);
                H.Call('Terminal.Esc',[TextValue(#68)]);
                Builtin('DEC',[v167,Num(2)]);
                StoreValue(v170.V.Deref.V.Item(ArcBinary('+',ArcBinary('+',v163,v167),Num(1)).V.N),TextValue(#32));
              end;
            end
            else begin
              StoreValue(v170.V.Deref.V.Item(ArcBinary('+',v163,v167).V.N),v169);
              if Bool(ArcBinary('>',v169,Character(31)).V.Truth or ArcBinary('=',v169,H.Lookup('ASCII.LF')).V.Truth).V.Truth then begin
                p40([v169]);
              end;
            end;
            if ArcBinary('=',v169,H.Lookup('ASCII.LF')).V.Truth then begin
              p66([]);
              Exit(ArcBinary('+',v167,Num(1)).V.Clone);
            end;
            Advance(v167,tmp175);
          end;
          p66([]);
          Exit(v164.V.Clone);
        end else
        if Matches(tmp173,ArcField(H,[tmp172],'D_RA','k_run.D_RA'),nil) then begin
        end else
        begin
          Exit(ArcField(H,[tmp172],'fail','k_run.fail').V.Clone);
        end;
      end;
      if ArcBinary('>=',ArcField(H,[tmp172],'fcount','k_run.fcount'),ArcField(H,[tmp172],'fsize','k_run.fsize')).V.Truth then begin
        Exit(ArcField(H,[tmp172],'eof','k_run.eof').V.Clone);
      end;
      v165.V.Put(ArcBinary('MOD',ArcField(H,[tmp172],'fcount','k_run.fcount'),ArcField(H,[tmp172],'blksize','k_run.blksize')));
      if ArcBinary('>',ArcBinary('+',ArcField(H,[tmp172],'fcount','k_run.fcount'),v164),ArcField(H,[tmp172],'fsize','k_run.fsize')).V.Truth then begin
        v164.V.Put(ArcBinary('-',ArcField(H,[tmp172],'fsize','k_run.fsize'),ArcField(H,[tmp172],'fcount','k_run.fcount')));
      end;
      if v30.V.Truth then begin
        p51([TextValue(#107#114#101#97#100#32#101#110#116#114#121#58#32#66#117#102#102#101#114#32#112#111#105#110#116#101#114#32#61#32#37#120),ArcField(H,[tmp172],'fbuf','k_run.fbuf')]);
        p51([TextValue(#32#32#32#79#102#102#115#101#116#32#61#32#37#120#92#108),v165]);
      end;
      v167.V.Put(Num(0));
      v171.V.Put(Builtin('ADR',[v162]));
      while ArcBinary('<',v167,v164).V.Truth do begin
        ExCheckpoint;
        v168.V.Put(ArcBinary('DIV',ArcField(H,[tmp172],'fcount','k_run.fcount'),ArcField(H,[tmp172],'blksize','k_run.blksize')));
        v165.V.Put(ArcBinary('MOD',v165,ArcField(H,[tmp172],'blksize','k_run.blksize')));
        if ArcBinary('#',v168,ArcField(H,[tmp172],'bl','k_run.bl')).V.Truth then begin
          if ArcBinary('IN',ArcField(H,[tmp172],'O_RDWR','k_run.O_RDWR'),ArcField(H,[tmp172],'fmode','k_run.fmode')).V.Truth then begin
            if p105([v171.V.Deref,p5([ArcBinary('-',ArcField(H,[tmp172],'fsize','k_run.fsize'),ArcBinary('*',ArcField(H,[tmp172],'bl','k_run.bl'),ArcField(H,[tmp172],'blksize','k_run.blksize'))),ArcField(H,[tmp172],'blksize','k_run.blksize')])]).V.Truth then begin
              p91([v162]);
              Exit(ArcField(H,[tmp172],'fail','k_run.fail').V.Clone);
            end;
          end;
          ArcField(H,[tmp172],'bl','k_run.bl').V.Put(v168);
          if p110([v171.V.Deref,p5([ArcBinary('-',ArcField(H,[tmp172],'fsize','k_run.fsize'),ArcBinary('*',ArcField(H,[tmp172],'bl','k_run.bl'),ArcField(H,[tmp172],'blksize','k_run.blksize'))),ArcField(H,[tmp172],'blksize','k_run.blksize')])]).V.Truth then begin
            p91([v162]);
            Exit(ArcField(H,[tmp172],'fail','k_run.fail').V.Clone);
          end;
        end;
        v26.V.Put(Bool(True));
        p144([v163,ArcBinary('-',v164,v167),v166,v165,v167,v170,ArcField(H,[tmp172],'fbuf','k_run.fbuf')]);
        if v30.V.Truth then begin
          p133([TextValue(#107#114#101#97#100),ArcField(H,[tmp172],'fcount','k_run.fcount'),v166,ArcField(H,[tmp172],'fbuf','k_run.fbuf')]);
        end;
        Builtin('INC',[ArcField(H,[tmp172],'fcount','k_run.fcount'),v166]);
      end;
      Exit(v164.V.Clone);
    end;
    function p176(const A: array of ICell): ICell; { kwrite }
    var
      v177: ICell;
      v178: ICell;
      v179: ICell;
      v180: ICell;
      v181: ICell;
      v182: ICell;
      v183: ICell;
      v184: ICell;
      v185: ICell;
      v186: ICell;
      tmp187: ICell;
      tmp188: ICell;
      tmp189: Integer;
      tmp190: Integer;
      tmp191: Integer;
      tmp192: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v177:=A[0];
      v178:=A[1].V.Clone;
      v179:=A[2].V.Clone;
      v180:=Scalar('CHAR');
      v181:=Scalar('INTEGER');
      v182:=Scalar('INTEGER');
      v183:=Scalar('INTEGER');
      v184:=Scalar('INTEGER');
      v185:=Scalar('ADDRESS');
      v186:=Scalar('ADDRESS');
      v32.V.Put(ArcBinary('=',v178,Num(0)));
      v178.V.Put(p88([v178,v186]));
      tmp187:=v177;
      tmp188 := p67([ArcBinary('*',ArcField(H,[tmp187],'fdev','k_run.fdev'),AddRange(Scalar('BITSET'),Num(0),ArcBinary('-',ArcField(H,[tmp187],'maxdev','k_run.maxdev'),Num(1))))]).V.Clone;
      if Matches(tmp188,ArcField(H,[tmp187],'D_NULL','k_run.D_NULL'),nil) then begin
        Exit(v179.V.Clone);
      end else
      if Matches(tmp188,ArcField(H,[tmp187],'D_LP','k_run.D_LP'),nil) then begin
        v183.V.Put(Num(0));
        tmp189 := ArcBinary('-',v179,Num(1)).V.N;
        tmp190 := Num(1).V.N;
        while InLoop(v183,tmp189,tmp190) do begin
          ExCheckpoint;
          p42([ArcField(H,[tmp187],'funit','k_run.funit'),v186.V.Deref.V.Item(ArcBinary('+',v178,v183).V.N)]);
          Advance(v183,tmp190);
        end;
        Exit(v179.V.Clone);
      end else
      if Matches(tmp188,ArcField(H,[tmp187],'D_TTY','k_run.D_TTY'),nil) then begin
        if ArcBinary('#',ArcField(H,[tmp187],'funit','k_run.funit'),v21).V.Truth then begin
          H.Call('TTYs.SetTerm',[v38,ArcField(H,[tmp187],'funit','k_run.funit')]);
        end;
        v183.V.Put(Num(0));
        tmp191 := ArcBinary('-',v179,Num(1)).V.N;
        tmp192 := Num(1).V.N;
        while InLoop(v183,tmp191,tmp192) do begin
          ExCheckpoint;
          v180.V.Put(v186.V.Deref.V.Item(ArcBinary('+',v178,v183).V.N));
          p40([v180]);
          Advance(v183,tmp192);
        end;
        p66([]);
        Exit(v179.V.Clone);
      end else
      if Matches(tmp188,ArcField(H,[tmp187],'D_FS','k_run.D_FS'),nil) then begin
      end else
      if Matches(tmp188,ArcField(H,[tmp187],'D_RA','k_run.D_RA'),nil) then begin
      end else
      begin
        Exit(ArcField(H,[tmp187],'fail','k_run.fail').V.Clone);
      end;
      v185.V.Put(Builtin('ADR',[v177]));
      if Bool(ArcBinary('IN',ArcField(H,[tmp187],'O_APPEND','k_run.O_APPEND'),ArcField(H,[tmp187],'fmode','k_run.fmode')).V.Truth and ArcBinary('#',ArcField(H,[tmp187],'fcount','k_run.fcount'),ArcField(H,[tmp187],'fsize','k_run.fsize')).V.Truth).V.Truth then begin
        if ArcBinary('=',H.Call('k_run.klseek',[v185.V.Deref,Num(0),Num(2)]),ArcField(H,[tmp187],'fail','k_run.fail')).V.Truth then begin
          Exit(ArcField(H,[tmp187],'fail','k_run.fail').V.Clone);
        end;
      end;
      v182.V.Put(ArcBinary('MOD',ArcField(H,[tmp187],'fcount','k_run.fcount'),ArcField(H,[tmp187],'blksize','k_run.blksize')));
      v183.V.Put(Num(0));
      while ArcBinary('<',v183,v179).V.Truth do begin
        ExCheckpoint;
        v184.V.Put(ArcBinary('DIV',ArcField(H,[tmp187],'fcount','k_run.fcount'),ArcField(H,[tmp187],'blksize','k_run.blksize')));
        v182.V.Put(ArcBinary('MOD',v182,ArcField(H,[tmp187],'blksize','k_run.blksize')));
        if ArcBinary('#',v184,ArcField(H,[tmp187],'bl','k_run.bl')).V.Truth then begin
          if p105([v185.V.Deref,ArcField(H,[tmp187],'blksize','k_run.blksize')]).V.Truth then begin
            p91([v177]);
            Exit(ArcField(H,[tmp187],'fail','k_run.fail').V.Clone);
          end;
          ArcField(H,[tmp187],'bl','k_run.bl').V.Put(v184);
          if Bool(ArcBinary('<',ArcField(H,[tmp187],'fcount','k_run.fcount'),ArcField(H,[tmp187],'fsize','k_run.fsize')).V.Truth or Bool(ArcBinary('=',ArcField(H,[tmp187],'fcount','k_run.fcount'),ArcField(H,[tmp187],'fsize','k_run.fsize')).V.Truth and ArcBinary('>',ArcField(H,[tmp187],'fsize','k_run.fsize'),Num(0)).V.Truth).V.Truth).V.Truth then begin
            if p110([v185.V.Deref,p5([ArcBinary('-',ArcField(H,[tmp187],'fsize','k_run.fsize'),ArcBinary('*',v184,ArcField(H,[tmp187],'blksize','k_run.blksize'))),ArcField(H,[tmp187],'blksize','k_run.blksize')])]).V.Truth then begin
              p91([v177]);
              Exit(ArcField(H,[tmp187],'fail','k_run.fail').V.Clone);
            end;
          end;
        end;
        v26.V.Put(Bool(False));
        p144([v178,ArcBinary('-',v179,v183),v181,v182,v183,v186,ArcField(H,[tmp187],'fbuf','k_run.fbuf')]);
        if v29.V.Truth then begin
          p133([TextValue(#107#119#114#105#116#101),ArcField(H,[tmp187],'fcount','k_run.fcount'),v181,ArcField(H,[tmp187],'fbuf','k_run.fbuf')]);
        end;
        Builtin('INC',[ArcField(H,[tmp187],'fcount','k_run.fcount'),v181]);
        Builtin('INCL',[ArcField(H,[tmp187],'fmode','k_run.fmode'),ArcField(H,[tmp187],'B_CHANGED','k_run.B_CHANGED')]);
      end;
      if Bool(ArcBinary('>',ArcField(H,[tmp187],'fcount','k_run.fcount'),Num(0)).V.Truth and ArcBinary('=',ArcBinary('MOD',ArcField(H,[tmp187],'fcount','k_run.fcount'),ArcField(H,[tmp187],'blksize','k_run.blksize')),Num(0)).V.Truth).V.Truth then begin
        if p105([v185.V.Deref,ArcField(H,[tmp187],'blksize','k_run.blksize')]).V.Truth then begin
          p91([v177]);
          Exit(ArcField(H,[tmp187],'fail','k_run.fail').V.Clone);
        end;
      end;
      ArcField(H,[tmp187],'fsize','k_run.fsize').V.Put(p8([ArcField(H,[tmp187],'fcount','k_run.fcount'),ArcField(H,[tmp187],'fsize','k_run.fsize')]));
      Exit(v179.V.Clone);
    end;
    function p193(const A: array of ICell): ICell; { klseek }
    var
      v194: ICell;
      v195: ICell;
      v196: ICell;
      v197: ICell;
      v198: ICell;
      v199: ICell;
      tmp200: ICell;
      tmp201: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v194:=A[0];
      v195:=A[1].V.Clone;
      v196:=A[2].V.Clone;
      v197:=Scalar('INTEGER');
      v198:=Scalar('INTEGER');
      v199:=Scalar('ADDRESS');
      tmp200:=v194;
      if ArcUnary('NOT',Bool(ArcBinary('IN',ArcField(H,[tmp200],'D_FS','k_run.D_FS'),ArcField(H,[tmp200],'fdev','k_run.fdev')).V.Truth or ArcBinary('IN',ArcField(H,[tmp200],'D_RA','k_run.D_RA'),ArcField(H,[tmp200],'fdev','k_run.fdev')).V.Truth)).V.Truth then begin
        Exit(ArcField(H,[tmp200],'ok','k_run.ok').V.Clone);
      end;
      tmp201 := v196.V.Clone;
      if Matches(tmp201,Num(0),nil) then begin
        v197.V.Put(Num(0));
      end else
      if Matches(tmp201,Num(1),nil) then begin
        v197.V.Put(ArcField(H,[tmp200],'fcount','k_run.fcount'));
      end else
      if Matches(tmp201,Num(2),nil) then begin
        v197.V.Put(ArcField(H,[tmp200],'fsize','k_run.fsize'));
      end else
      begin
        Exit(ArcField(H,[tmp200],'fail','k_run.fail').V.Clone);
      end;
      Builtin('INC',[v197,v195]);
      v199.V.Put(Builtin('ADR',[v194]));
      if ArcBinary('<',v197,Num(0)).V.Truth then begin
        Exit(ArcField(H,[tmp200],'fail','k_run.fail').V.Clone);
      end;
      v198.V.Put(ArcBinary('DIV',v197,ArcField(H,[tmp200],'blksize','k_run.blksize')));
      if ArcBinary('#',v198,ArcField(H,[tmp200],'bl','k_run.bl')).V.Truth then begin
        if Bool(ArcBinary('IN',ArcField(H,[tmp200],'O_WRONLY','k_run.O_WRONLY'),ArcField(H,[tmp200],'fmode','k_run.fmode')).V.Truth or ArcBinary('IN',ArcField(H,[tmp200],'O_RDWR','k_run.O_RDWR'),ArcField(H,[tmp200],'fmode','k_run.fmode')).V.Truth).V.Truth then begin
          if p105([v199.V.Deref,p5([ArcBinary('-',ArcField(H,[tmp200],'fsize','k_run.fsize'),ArcBinary('*',ArcField(H,[tmp200],'bl','k_run.bl'),ArcField(H,[tmp200],'blksize','k_run.blksize'))),ArcField(H,[tmp200],'blksize','k_run.blksize')])]).V.Truth then begin
            p91([v194]);
            Exit(ArcField(H,[tmp200],'fail','k_run.fail').V.Clone);
          end;
        end;
      end;
      ArcField(H,[tmp200],'fcount','k_run.fcount').V.Put(v197);
      Exit(v197.V.Clone);
    end;
    function p202(const A: array of ICell): ICell; { kunlink }
    var
      v203: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v203:=A[0].V.Clone;
      if p99([v203]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else
      if p95([H.Call('BIO.UnLink',[v25,v203])]).V.Truth then begin
        p115([]);
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else
      if p95([H.Call('BIO.Close',[v25])]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        Exit(H.Lookup('k_run.ok').V.Clone);
      end;
    end;
    function p204(const A: array of ICell): ICell; { krename }
    var
      v205: ICell;
      v206: ICell;
      v207: ICell;
      v208: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v205:=A[0].V.Clone;
      v206:=A[1].V.Clone;
      v207:=H.NewValue('FsPublic.File');
      v208:=H.NewValue('FsPublic.File');
      v27.V.Put(Bool(False));
      if p99([v205]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else
      if p101([v205]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else
      if H.Call('BIO.IsDir?',[v24]).V.Truth then begin
        p103([v24]);
        v27.V.Put(p95([CastTo(Scalar('BOOLEAN'),H.Lookup('k_run.Dirop'))]));
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        v207.V.Put(v25);
        v208.V.Put(v24);
      end;
      if p99([v206]).V.Truth then begin
        p103([v208]);
        p103([v207]);
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else
      if ArcUnary('NOT',p101([v206])).V.Truth then begin
        p103([v24]);
        v27.V.Put(Bool(True));
      end
      else
      if p95([H.Call('BIO.Link',[v25,v206,v208])]).V.Truth then begin
        v27.V.Put(Bool(True));
      end
      else
      if p95([H.Call('BIO.UnLink',[v207,v205])]).V.Truth then begin
        v27.V.Put(Bool(True));
      end;
      p103([v208]);
      p103([v207]);
      p115([]);
      if v27.V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        Exit(H.Lookup('k_run.ok').V.Clone);
      end;
    end;
    function p209(const A: array of ICell): ICell; { kchd }
    var
      v210: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v210:=A[0].V.Clone;
      if p99([v210]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else
      if p95([H.Call('BIO.ChangeCD',[v25])]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else begin
        v23.V.Put(v25);
      end;
      Exit(H.Lookup('k_run.ok').V.Clone);
    end;
    function p211(const A: array of ICell): ICell; { kmkdir }
    var
      v212: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v212:=A[0].V.Clone;
      if p99([v212]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end
      else
      if p95([H.Call('BIO.CreateDir',[v25,v212])]).V.Truth then begin
        Exit(H.Lookup('k_run.fail').V.Clone);
      end;
      Exit(H.Lookup('k_run.ok').V.Clone);
    end;
    function p213(const A: array of ICell): ICell; { setflags }
    var
      v214: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v214:=A[0].V.Clone;
      v28.V.Put(v214);
      H.Lookup('k_run.ts').V.Put(v214);
      v31.V.Put(v214);
      v30.V.Put(v214);
      v29.V.Put(v214);
      H.Lookup('k_run.tc').V.Put(v214);
      H.Lookup('k_run.erro').V.Put(v214);
      v33.V.Put(v214);
    end;
    function p215(const A: array of ICell): ICell; { initrace }
    var
      v216: ICell;
      tmp217: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v216:=Scalar('BOOLEAN');
      H.Lookup('k_run.trace').V.Put(Bool(False));
      H.Call('Strings.Str0',[H.Lookup('k_run.options')]);
      p213([Bool(False)]);
      v216.V.Put(Bool(False));
      v18.V.Put(Num(0));
      while Bool(ArcBinary('#',H.Lookup('k_run.kparm').V.Item(v18.V.N),Character(0)).V.Truth and ArcBinary('#',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#35)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v18]);
      end;
      if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#35)).V.Truth then begin
        H.Call('Strings.App',[H.Lookup('k_run.options'),H.Lookup('k_run.kparm').V.Item(v18.V.N)]);
        H.Lookup('k_run.kparm').V.Item(v18.V.N).V.Put(TextValue(#32));
        Builtin('INC',[v18]);
        if Bool(ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#32)).V.Truth or ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),Character(0)).V.Truth).V.Truth then begin
          p213([Bool(True)]);
        end
        else
        if Bool(ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#97)).V.Truth and Bool(ArcBinary('=',H.Lookup('k_run.kparm').V.Item(ArcBinary('+',v18,Num(1)).V.N),TextValue(#32)).V.Truth or ArcBinary('=',H.Lookup('k_run.kparm').V.Item(ArcBinary('+',v18,Num(1)).V.N),Character(0)).V.Truth).V.Truth).V.Truth then begin
          p213([Bool(True)]);
          v216.V.Put(Bool(True));
          H.Lookup('k_run.kparm').V.Item(v18.V.N).V.Put(TextValue(#32));
        end
        else begin
          while ArcUnary('NOT',Bool(ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#32)).V.Truth or ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),Character(0)).V.Truth)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#107)).V.Truth then begin
              v28.V.Put(Bool(True));
            end
            else
            if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#99)).V.Truth then begin
              H.Lookup('k_run.tc').V.Put(Bool(True));
            end
            else
            if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#101)).V.Truth then begin
              H.Lookup('k_run.erro').V.Put(Bool(True));
            end
            else
            if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#119)).V.Truth then begin
              v29.V.Put(Bool(True));
            end
            else
            if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#114)).V.Truth then begin
              v30.V.Put(Bool(True));
            end
            else
            if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#112)).V.Truth then begin
              v31.V.Put(Bool(True));
            end
            else
            if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#115)).V.Truth then begin
              H.Lookup('k_run.ts').V.Put(Bool(True));
            end
            else
            if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#102)).V.Truth then begin
              v33.V.Put(Bool(True));
            end
            else
            if ArcBinary('=',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#97)).V.Truth then begin
              v216.V.Put(Bool(True));
            end;
            if ArcBinary('#',H.Lookup('k_run.kparm').V.Item(v18.V.N),TextValue(#97)).V.Truth then begin
              H.Call('Strings.App',[H.Lookup('k_run.options'),H.Lookup('k_run.kparm').V.Item(v18.V.N)]);
            end;
            H.Lookup('k_run.kparm').V.Item(v18.V.N).V.Put(TextValue(#32));
            Builtin('INC',[v18]);
          end;
        end;
      end;
      tmp217:=v37;
      ArcField(H,[tmp217],'trfp','k_run.trfp').V.Put(Builtin('ADR',[v37]));
      if v33.V.Truth then begin
        H.Call('Heap.ALLOCATE',[ArcField(H,[tmp217],'fbuf','k_run.fbuf'),ArcBinary('DIV',ArcField(H,[tmp217],'blksize','k_run.blksize'),Num(4))]);
        if ArcBinary('=',ArcField(H,[tmp217],'fbuf','k_run.fbuf'),Scalar('ADDRESS')).V.Truth then begin
          v33.V.Put(Bool(False));
        end
        else begin
          H.Call('Strings.Str1',[ArcField(H,[tmp217],'ffn','k_run.ffn'),TextValue(#116#114#97#99#101#46#116)]);
          if ArcUnary('NOT',v216).V.Truth then begin
            ArcField(H,[tmp217],'fmode','k_run.fmode').V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),ArcField(H,[tmp217],'O_WRONLY','k_run.O_WRONLY'),nil),ArcField(H,[tmp217],'O_CREAT','k_run.O_CREAT'),nil),ArcField(H,[tmp217],'O_TRUNC','k_run.O_TRUNC'),nil));
          end
          else begin
            ArcField(H,[tmp217],'fmode','k_run.fmode').V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),ArcField(H,[tmp217],'O_WRONLY','k_run.O_WRONLY'),nil),ArcField(H,[tmp217],'O_CREAT','k_run.O_CREAT'),nil),ArcField(H,[tmp217],'O_APPEND','k_run.O_APPEND'),nil));
          end;
          if p120([ArcField(H,[tmp217],'trfp','k_run.trfp').V.Deref]).V.Truth then begin
            v33.V.Put(Bool(False));
          end;
        end;
      end;
      if ArcUnary('NOT',v33).V.Truth then begin
        H.Call('Strings.Str1',[ArcField(H,[tmp217],'ffn','k_run.ffn'),ArcField(H,[tmp217],'termstr','k_run.termstr')]);
        ArcField(H,[tmp217],'fbuf','k_run.fbuf').V.Put(Scalar('ADDRESS'));
        ArcField(H,[tmp217],'fmode','k_run.fmode').V.Put(AddRange(Scalar('BITSET'),ArcField(H,[tmp217],'O_WRONLY','k_run.O_WRONLY'),nil));
        if p120([ArcField(H,[tmp217],'trfp','k_run.trfp').V.Deref]).V.Truth then begin
        end;
      end;
      v34.V.Put(Bool(True));
      ArcField(H,[tmp217],'trace','k_run.trace').V.Put(Bool(True));
      ArcField(H,[tmp217],'oflag','k_run.oflag').V.Put(ArcField(H,[tmp217],'opened','k_run.opened'));
    end;
  begin
    Result:=nil;
    v17:=Scalar('INTEGER');
    v18:=Scalar('INTEGER');
    v19:=Scalar('INTEGER');
    v20:=Scalar('INTEGER');
    v21:=Scalar('INTEGER');
    v22:=Scalar('ADDRESS');
    v23:=H.NewValue('FsPublic.File');
    v24:=H.NewValue('FsPublic.File');
    v25:=H.NewValue('FsPublic.File');
    v26:=Scalar('BOOLEAN');
    v27:=Scalar('BOOLEAN');
    v28:=Scalar('BOOLEAN');
    v29:=Scalar('BOOLEAN');
    v30:=Scalar('BOOLEAN');
    v31:=Scalar('BOOLEAN');
    v32:=Scalar('BOOLEAN');
    v33:=Scalar('BOOLEAN');
    v34:=Scalar('BOOLEAN');
    v35:=Scalar('WORD');
    v36:=Scalar('CHAR');
    v37:=H.NewValue('k_run.FR');
    v38:=H.NewValue('Scheduler.ProcessId');
    v218:=Scalar('INTEGER');
    H.Call('Strings.Str1',[H.Lookup('k_run.termstr'),H.Lookup('k_run.termid')]);
    v20.V.Put(H.Call('Strings.Len',[H.Lookup('k_run.termstr')]));
    v38.V.Put(H.Call('Scheduler.MyTask',[]));
    v21.V.Put(H.Call('TTYs.GetTerm',[v38]));
    v23.V.Put(H.Call('BIO.CD',[]));
    H.Lookup('k_run.bufcnt').V.Put(Num(0));
    v36.V.Put(H.Lookup('k_run.cntrlD'));
    if H.Call('Args.NumFlag?',[TextValue(#104),H.Lookup('k_run.sbrklim')]).V.Truth then begin
      H.Lookup('k_run.sbrklim').V.Put(ArcUnary('-',Num(1)));
    end;
    if H.Call('Args.NumFlag?',[TextValue(#102),H.Lookup('k_run.maxbuf')]).V.Truth then begin
      H.Lookup('k_run.maxbuf').V.Put(ArcUnary('-',Num(1)));
    end;
    H.Call('Args.TakeParm',[H.Lookup('k_run.kparm')]);
    v218.V.Put(Num(0));
    while ArcBinary('#',H.Lookup('k_run.kparm').V.Item(v218.V.N),Character(0)).V.Truth do begin
      ExCheckpoint;
      Builtin('INC',[v218]);
    end;
    while Bool(Bool(ArcBinary('<',v218,ArcBinary('-',Builtin('HIGH',[H.Lookup('k_run.kparm')]),Num(2))).V.Truth and ArcBinary('>',v218,Num(0)).V.Truth).V.Truth and ArcBinary('=',H.Lookup('k_run.kparm').V.Item(ArcBinary('-',v218,Num(1)).V.N),TextValue(#32)).V.Truth).V.Truth do begin
      ExCheckpoint;
      Builtin('DEC',[v218]);
    end;
    H.Lookup('k_run.kparm').V.Item(v218.V.N).V.Put(Character(0));
    H.Lookup('k_run.kparm').V.Item(Builtin('HIGH',[H.Lookup('k_run.kparm')]).V.N).V.Put(CastTo(Scalar('CHAR'),v218));
    p215([]);
    if Entry='MOVE' then Exit(p1(Args));
    if Entry='Min' then Exit(p5(Args));
    if Entry='Max' then Exit(p8(Args));
    if Entry='Dig?' then Exit(p11(Args));
    if Entry='Ord16?' then Exit(p13(Args));
    if Entry='Letter?' then Exit(p15(Args));
    if Entry='ABORT' then Exit(p39(Args));
    if Entry='kwrch' then Exit(p40(Args));
    if Entry='kprch' then Exit(p42(Args));
    if Entry='WrStr' then Exit(p45(Args));
    if Entry='tprint' then Exit(p51(Args));
    if Entry='WriteLn' then Exit(p55(Args));
    if Entry='Show' then Exit(p57(Args));
    if Entry='Show2' then Exit(p59(Args));
    if Entry='tty?' then Exit(p62(Args));
    if Entry='reset' then Exit(p66(Args));
    if Entry='log2' then Exit(p67(Args));
    if Entry='dev?' then Exit(p72(Args));
    if Entry='unit?' then Exit(p75(Args));
    if Entry='kiocntrl' then Exit(p80(Args));
    if Entry='pind' then Exit(p88(Args));
    if Entry='errf' then Exit(p91(Args));
    if Entry='err' then Exit(p93(Args));
    if Entry='fserr' then Exit(p95(Args));
    if Entry='trygo' then Exit(p99(Args));
    if Entry='tryopen' then Exit(p101(Args));
    if Entry='tryclose' then Exit(p103(Args));
    if Entry='trywrite' then Exit(p105(Args));
    if Entry='tryread' then Exit(p110(Args));
    if Entry='closedd' then Exit(p115(Args));
    if Entry='closedf' then Exit(p116(Args));
    if Entry='getbuf' then Exit(p117(Args));
    if Entry='kopen' then Exit(p120(Args));
    if Entry='kclose' then Exit(p128(Args));
    if Entry='rwtrace' then Exit(p133(Args));
    if Entry='move' then Exit(p144(Args));
    if Entry='kread' then Exit(p161(Args));
    if Entry='kwrite' then Exit(p176(Args));
    if Entry='klseek' then Exit(p193(Args));
    if Entry='kunlink' then Exit(p202(Args));
    if Entry='krename' then Exit(p204(Args));
    if Entry='kchd' then Exit(p209(Args));
    if Entry='kmkdir' then Exit(p211(Args));
    if Entry='setflags' then Exit(p213(Args));
    if Entry='initrace' then Exit(p215(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.CR']);
  H.Require(['ASCII.LF']);
  H.Require(['ASCII.NL']);
  H.Require(['Args.NumFlag?']);
  H.Require(['Args.TakeParm']);
  H.Require(['BIO.CD']);
  H.Require(['BIO.ChangeCD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.CreateDir']);
  H.Require(['BIO.CreateOn']);
  H.Require(['BIO.Driver']);
  H.Require(['BIO.GetEof']);
  H.Require(['BIO.Go']);
  H.Require(['BIO.IsDir?']);
  H.Require(['BIO.Link']);
  H.Require(['BIO.OpenOnDir']);
  H.Require(['BIO.Opened?']);
  H.Require(['BIO.SetEof']);
  H.Require(['BIO.UnLink']);
  H.Require(['BIO.bRead']);
  H.Require(['BIO.bWrite']);
  H.Require(['BIO.dummyErr']);
  H.Require(['FsDrv.DevDrv']);
  H.Require(['FsDrv.DeviceSize']);
  H.Require(['FsDrv.DoCFE']);
  H.Require(['FsDrv.ReadBlock']);
  H.Require(['FsDrv.WriteBlock']);
  H.Require(['FsPublic.File']);
  H.Require(['FsPublic.FileName']);
  H.Require(['FsPublic.FileNotFound']);
  H.Require(['FsPublic.VisFSerr']);
  H.Require(['Heap.ALLOCATE']);
  H.Require(['Image.image']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Strings.App']);
  H.Require(['Strings.AppStr']);
  H.Require(['Strings.Len']);
  H.Require(['Strings.Str0']);
  H.Require(['Strings.Str1']);
  H.Require(['Strings.SubStr']);
  H.Require(['TTYs.BusyRead']);
  H.Require(['TTYs.GetTerm']);
  H.Require(['TTYs.Read']);
  H.Require(['TTYs.SetTerm']);
  H.Require(['TTYs.TermExist']);
  H.Require(['TTYs.Write']);
  H.Require(['Terminal.Esc']);
  H.Require(['Terminal.print']);
  H.Require(['k_run.Alrclo']);
  H.Require(['k_run.Buflim']);
  H.Require(['k_run.CSTR']);
  H.Require(['k_run.D_LP']);
  H.Require(['k_run.D_NULL']);
  H.Require(['k_run.D_RA']);
  H.Require(['k_run.D_TTY']);
  H.Require(['k_run.Descrout']);
  H.Require(['k_run.Dirop']);
  H.Require(['k_run.FR']);
  H.Require(['k_run.Filelim']);
  H.Require(['k_run.Illmode']);
  H.Require(['k_run.Notop']);
  H.Require(['k_run.Notsupp']);
  H.Require(['k_run.PCCH']);
  H.Require(['k_run.Smemlim']);
  H.Require(['k_run.blksize']);
  H.Require(['k_run.bufcnt']);
  H.Require(['k_run.cntrlD']);
  H.Require(['k_run.errmsg']);
  H.Require(['k_run.errnro']);
  H.Require(['k_run.erro']);
  H.Require(['k_run.fail']);
  H.Require(['k_run.fserr']);
  H.Require(['k_run.klseek']);
  H.Require(['k_run.kparm']);
  H.Require(['k_run.kwrite']);
  H.Require(['k_run.maxbuf']);
  H.Require(['k_run.minfserr']);
  H.Require(['k_run.ok']);
  H.Require(['k_run.options']);
  H.Require(['k_run.sbrklim']);
  H.Require(['k_run.tc']);
  H.Require(['k_run.termid']);
  H.Require(['k_run.termstr']);
  H.Require(['k_run.tprint']);
  H.Require(['k_run.trace']);
  H.Require(['k_run.trfp']);
  H.Require(['k_run.ts']);
  Result:=Main([]);
end;
end.

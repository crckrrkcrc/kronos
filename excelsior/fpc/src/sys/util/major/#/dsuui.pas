unit dsuui;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { dsu }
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
    v35: ICell;
    v36: ICell;
    v37: ICell;
    v38: ICell;
    v39: ICell;
    v40: ICell;
    v41: ICell;
    v42: ICell;
    v43: ICell;
    v81: ICell;
    function p44(const A: array of ICell): ICell; { show_error }
    var
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v45:=A[0].V.Clone;
      if H.Call('ttyWindows.closed',[v20]).V.Truth then begin
        H.Call('ttyWindows.open',[v20]);
        H.Call('ttyWindows.ontop',[v20]);
      end;
      H.Call('ttyWindows.print',[v20,v45]);
      v14.V.Put(Bool(False));
    end;
    function p46(const A: array of ICell): ICell; { fs_stat }
    var
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      v49:=Scalar('INTEGER');
      H.Call('ttyWindows.era',[v19,Num(2)]);
      H.Call('ttyWindows.open',[v19]);
      H.Call('ttyWindows.ontop',[v19]);
      H.Call('ttyWindows.setpos',[v19,Num(0),Num(0)]);
      H.Call('Statistics.get',[H.Lookup('Statistics.fs_chsize'),v47]);
      H.Call('ttyWindows.print',[v19,TextValue(#92#110#67#65#83#72#32#37#100#75#66#92#110),ArcBinary('DIV',v47,Num(256))]);
      H.Call('Statistics.get',[H.Lookup('Statistics.fs_dkwrite'),v47]);
      H.Call('ttyWindows.print',[v19,TextValue(#119#114#105#116#101#58#32#37#54#100#32#115#101#99#116#111#114#115#92#110),v47]);
      H.Call('Statistics.get',[H.Lookup('Statistics.fs_dkread'),v48]);
      H.Call('Statistics.get',[H.Lookup('Statistics.fs_chread'),v49]);
      H.Call('ttyWindows.print',[v19,TextValue(#114#101#97#100#32#102#114#111#109#58#92#110)]);
      v47.V.Put(ArcBinary('DIV',ArcBinary('*',v48,Num(100)),ArcBinary('+',v48,v49)));
      H.Call('ttyWindows.print',[v19,TextValue(#100#105#115#107#32#58#32#37#54#100#32#115#101#99#116#111#114#115#32#40#37#50#100#37#37#41#92#110),v48,v47]);
      H.Call('ttyWindows.print',[v19,TextValue(#99#97#115#104#32#58#32#37#54#100#32#115#101#99#116#111#114#115#32#40#37#50#100#37#37#41),v49,ArcBinary('-',Num(100),v47)]);
      if v13.V.Truth then begin
        H.Call('Keyboard.read',[v12]);
        H.Call('ttyWindows.close',[v19]);
      end;
    end;
    function p50(const A: array of ICell): ICell; { bio_error }
    var
      v51: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v51:=A[0].V.Clone;
      H.Call('Lexicon.perror',[v11,H.Lookup('BIO.error'),TextValue(#37#115#40#34#37#115#34#41#32#37#37#115#92#110),v51,v4]);
      p44([v11]);
    end;
    function p52(const A: array of ICell): ICell; { false_h }
    begin
      Result:=nil;
      CheckCount(A,0);
      v7.V.Put(Bool(False));
      v9.V.Put(Bool(False));
      v8.V.Put(Bool(False));
      v10.V.Put(Bool(False));
    end;
    function p53(const A: array of ICell): ICell; { show_head }
    var
      v54: ICell;
      function p55(const A: array of ICell): ICell; { p }
      var
        v56: ICell;
        v57: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v56:=A[0];
        v57:=A[1].V.Clone;
        if v56.V.Truth then begin
          Exit;
        end;
        v56.V.Put(Bool(True));
        H.Call('ttyWindows.underline',[v16,Num(1)]);
        H.Call('ttyWindows.print',[v16,v57]);
        H.Call('ttyWindows.underline',[v16,Num(0)]);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v54:=A[0].V.Clone;
      if ArcBinary('#',ArcBinary('*',v54,H.Lookup('BIO.is_disk')),Scalar('BITSET')).V.Truth then begin
        p55([v9,TextValue(#92#110#68#73#83#75#32#32#32#32#32#32#32#32#32#32#99#121#108#115#32#104#100#32#109#105#110#32#109#97#120#32#32#115#115#32#32#114#115#32#32#32#115#101#99#115#32#114#116#32#112#114#101#99#92#110)]);
      end
      else
      if ArcBinary('#',ArcBinary('*',v54,H.Lookup('BIO.is_tty')),Scalar('BITSET')).V.Truth then begin
        p55([v7,TextValue(#92#110#83#69#82#73#65#76#32#32#32#32#32#32#32#32#98#97#117#100#32#120#111#110#32#32#120#111#102#102#32#32#111#110#32#111#102#102#32#32#112#97#114#32#115#116#111#112#115#32#32#32#32#32#92#110)]);
      end
      else
      if ArcBinary('#',ArcBinary('*',v54,H.Lookup('BIO.is_spec')),Scalar('BITSET')).V.Truth then begin
        p55([v8,TextValue(#92#110#83#80#69#67#73#65#76#92#110)]);
      end
      else
      if ArcBinary('=',v54,Scalar('BITSET')).V.Truth then begin
        p55([v10,TextValue(#92#110#85#78#68#69#70#92#110)]);
      end;
    end;
    function p58(const A: array of ICell): ICell; { show_dev }
    var
      v59: ICell;
      v60: ICell;
      tmp61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      v60:=H.NewValue('defRequest.REQUEST');
      if ArcUnary('NOT',H.Call('ttyWindows.top',[v16])).V.Truth then begin
        H.Call('ttyWindows.ontop',[v16]);
      end;
      tmp61:=v60;
      p53([H.Call('BIO.kind',[v59])]);
      if ArcBinary('#',ArcBinary('*',H.Call('BIO.kind',[v59]),H.Lookup('BIO.is_spec')),Scalar('BITSET')).V.Truth then begin
        H.Call('ttyWindows.print',[v16,TextValue(#37#45#49#50#115#92#110),v4]);
        Exit;
      end;
      H.Call('lowLevel.zero',[v60]);
      v60.V.Field('op').V.Put(H.Lookup('defRequest.GET_SPEC'));
      H.Call('BIO.doio',[v59,v60]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p50([TextValue(#103#101#116#95#115#112#101#99)]);
        Exit;
      end;
      if ArcBinary('#',ArcBinary('*',H.Call('BIO.kind',[v59]),H.Lookup('BIO.is_disk')),Scalar('BITSET')).V.Truth then begin
        H.Call('ttyWindows.print',[v16,TextValue(#37#45#49#50#115#32#37#53#100#32#37#50#100#32#37#50#100#32#32#37#50#100#32#37#52#100#32#37#51#100#32#37#54#100#32#37#50#100#32#37#52#100),v4,ArcField(H,[tmp61],'cyls','dsu.cyls'),ArcField(H,[tmp61],'heads','dsu.heads'),ArcField(H,[tmp61],'minsec','dsu.minsec'),ArcField(H,[tmp61],'maxsec','dsu.maxsec'),ArcField(H,[tmp61],'secsize','dsu.secsize'),ArcField(H,[tmp61],'ressec','dsu.ressec'),ArcField(H,[tmp61],'dsecs','dsu.dsecs'),ArcField(H,[tmp61],'rate','dsu.rate'),ArcField(H,[tmp61],'precomp','dsu.precomp')]);
        H.Call('ttyWindows.print',[v16,TextValue(#32#32#123)]);
        if ArcBinary('=',ArcBinary('*',H.Lookup('defRequest.ready'),ArcField(H,[tmp61],'dmode','dsu.dmode')),Scalar('BITSET')).V.Truth then begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#110#114#100#121)]);
        end;
        if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.wint'),ArcField(H,[tmp61],'dmode','dsu.dmode')),Scalar('BITSET')).V.Truth then begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#104#114#100)]);
        end;
        if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.floppy'),ArcField(H,[tmp61],'dmode','dsu.dmode')),Scalar('BITSET')).V.Truth then begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#102#108#112)]);
        end;
        if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.wpro'),ArcField(H,[tmp61],'dmode','dsu.dmode')),Scalar('BITSET')).V.Truth then begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#119#112#114#111)]);
        end;
        if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.fmttrk'),ArcField(H,[tmp61],'dmode','dsu.dmode')),Scalar('BITSET')).V.Truth then begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#102#109#116#84)]);
        end;
        if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.fmtsec'),ArcField(H,[tmp61],'dmode','dsu.dmode')),Scalar('BITSET')).V.Truth then begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#102#109#116#83)]);
        end;
        if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.fmtunit'),ArcField(H,[tmp61],'dmode','dsu.dmode')),Scalar('BITSET')).V.Truth then begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#102#109#116#85)]);
        end;
        H.Call('ttyWindows.print',[v16,TextValue(#32#125#92#110)]);
      end
      else
      if ArcBinary('#',ArcBinary('*',H.Call('BIO.kind',[v59]),H.Lookup('BIO.is_tty')),Scalar('BITSET')).V.Truth then begin
        H.Call('ttyWindows.print',[v16,TextValue(#37#45#49#50#115#32#37#53#100#32#37#48#51#98#99#32#37#48#51#98#99#32#37#51#100#32#37#51#100),v4,ArcField(H,[tmp61],'baud','dsu.baud'),ArcField(H,[tmp61],'xon','dsu.xon'),ArcField(H,[tmp61],'xoff','dsu.xoff'),ArcField(H,[tmp61],'limxon','dsu.limxon'),ArcField(H,[tmp61],'limxoff','dsu.limxoff')]);
        if ArcBinary('#',ArcBinary('*',ArcBinary('+',ArcBinary('+',H.Lookup('defRequest.parNO'),H.Lookup('defRequest.parODD')),H.Lookup('defRequest.parEVEN')),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.parNO'),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v16,TextValue(#32#32#110#111#32#32)]);
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.parODD'),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v16,TextValue(#32#32#111#100#100#32)]);
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.parEVEN'),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v16,TextValue(#32#101#118#101#110#32)]);
          end;
        end
        else begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#32#32#63#32#32)]);
        end;
        if ArcBinary('#',ArcBinary('*',ArcBinary('+',ArcBinary('+',H.Lookup('defRequest.stops1'),H.Lookup('defRequest.stops2')),H.Lookup('defRequest.stops1_5')),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.stops1'),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v16,TextValue(#32#32#49#32#32)]);
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.stops2'),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v16,TextValue(#32#32#50#32#32)]);
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.stops1_5'),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v16,TextValue(#32#49#46#53#32)]);
          end;
        end
        else begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#32#63#32#32)]);
        end;
        if ArcBinary('#',ArcBinary('*',ArcBinary('+',H.Lookup('defRequest.raw'),H.Lookup('defRequest.sync')),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
          H.Call('ttyWindows.print',[v16,TextValue(#32#32#32#32#32#123)]);
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.raw'),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v16,TextValue(#32#114#97#119)]);
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.sync'),ArcField(H,[tmp61],'smode','dsu.smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v16,TextValue(#32#115#121#110#99)]);
          end;
          H.Call('ttyWindows.print',[v16,TextValue(#32#125)]);
        end;
        H.Call('ttyWindows.print',[v16,TextValue(#92#110)]);
      end;
    end;
    function p62(const A: array of ICell): ICell; { open }
    var
      v63: ICell;
      v64: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v63:=A[0].V.Clone;
      v64:=ArcBinary('+',ArcBinary('+',H.Lookup('BIO.is_tty'),H.Lookup('BIO.is_disk')),H.Lookup('BIO.is_spec'));
      H.Call('ttyWindows.era',[v16,Num(2)]);
      H.Call('ttyWindows.setpos',[v16,Num(2),Num(0)]);
      H.Call('Strings.copy',[v2,v63]);
      H.Call('Strings.print',[v4,TextValue(#47#100#101#118#47#37#115),v63]);
      H.Call('BIO.open',[v1,v2,TextValue(#88)]);
      if Bool(H.Lookup('BIO.done').V.Truth and ArcBinary('#',ArcBinary('*',H.Call('BIO.kind',[v1]),v64),Scalar('BITSET')).V.Truth).V.Truth then begin
        Exit;
      end;
      if H.Lookup('BIO.done').V.Truth then begin
        H.Call('BIO.close',[v1]);
      end;
      H.Call('BIO.fopen',[v3,v1,v2,TextValue(#88)]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p50([TextValue(#111#112#101#110)]);
        H.Call('Keyboard.read',[v12]);
        if ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth then begin
          H.Call('ttyWindows.era',[v16,Num(2)]);
          H.Call('ttyWindows.close',[v16]);
        end;
      end;
    end;
    function p65(const A: array of ICell): ICell; { list }
    var
      v66: ICell;
      function p67(const A: array of ICell): ICell; { entry }
      var
        v68: ICell;
        v69: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v68:=A[0].V.Clone;
        v69:=H.NewValue('BIO.FILE');
        H.Call('BIO.fopen',[v3,v69,v4,TextValue('')]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          if ArcBinary('#',H.Lookup('BIO.error'),H.Lookup('defErrors.no_entry')).V.Truth then begin
            p50([TextValue(#42#111#112#101#110)]);
            Exit;
          end;
          if ArcBinary('=',v68,Scalar('BITSET')).V.Truth then begin
            p53([Scalar('BITSET')]);
            H.Call('ttyWindows.print',[v16,TextValue(#37#45#56#115#92#110),v2]);
          end;
        end
        else
        if ArcBinary('#',ArcBinary('*',v68,H.Call('BIO.kind',[v69])),Scalar('BITSET')).V.Truth then begin
          p58([v69]);
          H.Call('BIO.close',[v69]);
        end;
      end;
      function p70(const A: array of ICell): ICell; { _list }
      var
        v71: ICell;
        v72: ICell;
        v73: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v71:=A[0].V.Clone;
        v72:=A[1].V.Clone;
        v73:=Scalar('BITSET');
        H.Call('BIO.dir_walk',[v71,Num(0)]);
        while H.Call('BIO.get_entry',[v71,v4,v73]).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('#',ArcBinary('*',v73,H.Lookup('BIO.e_esc')),Scalar('BITSET')).V.Truth then begin
            p67([v72]);
          end;
        end;
        H.Call('BIO.end_walk',[v71]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v66:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      H.Call('ttyWindows.era',[v16,Num(2)]);
      H.Call('ttyWindows.open',[v16]);
      H.Call('ttyWindows.ontop',[v16]);
      H.Call('ttyWindows.setpos',[v16,Num(2),Num(0)]);
      v66.V.Put(v2);
      H.Call('BIO.open',[v3,TextValue(#47#100#101#118),TextValue(#114#120)]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        v2.V.Put(TextValue(#47#100#101#118));
        p50([TextValue(#111#112#101#110)]);
        Exit;
      end;
      p52([]);
      p70([H.Lookup('BIO.cd'),Scalar('BITSET')]);
      if ArcBinary('#',v3,H.Lookup('BIO.cd')).V.Truth then begin
        p70([v3,Scalar('BITSET')]);
      end;
      p70([H.Lookup('BIO.cd'),H.Lookup('BIO.is_spec')]);
      if ArcBinary('#',v3,H.Lookup('BIO.cd')).V.Truth then begin
        p70([v3,H.Lookup('BIO.is_spec')]);
      end;
      p70([H.Lookup('BIO.cd'),H.Lookup('BIO.is_tty')]);
      if ArcBinary('#',v3,H.Lookup('BIO.cd')).V.Truth then begin
        p70([v3,H.Lookup('BIO.is_tty')]);
      end;
      p70([H.Lookup('BIO.cd'),H.Lookup('BIO.is_disk')]);
      if ArcBinary('#',v3,H.Lookup('BIO.cd')).V.Truth then begin
        p70([v3,H.Lookup('BIO.is_disk')]);
      end;
      if v13.V.Truth then begin
        H.Call('Keyboard.read',[v12]);
        if ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth then begin
          H.Call('ttyWindows.close',[v16]);
        end;
        if ArcBinary('#',v66,TextValue('')).V.Truth then begin
          p62([v66]);
        end;
      end;
    end;
    function p74(const A: array of ICell): ICell; { get_spec }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('lowLevel.zero',[v5]);
      v5.V.Field('op').V.Put(H.Lookup('defRequest.GET_SPEC'));
      H.Call('BIO.doio',[v1,v5]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p50([TextValue(#103#101#116#95#115#112#101#99)]);
      end;
    end;
    function p75(const A: array of ICell): ICell; { lb }
    var
      v76: ICell;
      v77: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v76:=A[0].V.Clone;
      v77:=Scalar('INTEGER');
      v77.V.Put(Num(0));
      while ArcBinary('>',v76,Num(1)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v77]);
        v76.V.Put(ArcBinary('DIV',v76,Num(2)));
      end;
      Exit(v77.V.Clone);
    end;
    function p78(const A: array of ICell): ICell; { set_spec }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('#',ArcBinary('*',H.Call('BIO.kind',[v1]),H.Lookup('BIO.is_disk')),Scalar('BITSET')).V.Truth then begin
        v5.V.Field('ssc').V.Put(p75([v5.V.Field('secsize')]));
      end;
      v5.V.Field('op').V.Put(H.Lookup('defRequest.SET_SPEC'));
      H.Call('BIO.doio',[v1,v5]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p50([TextValue(#115#101#116#95#115#112#101#99)]);
        H.Call('Keyboard.read',[v12]);
      end;
    end;
    function p79(const A: array of ICell): ICell; { sure }
    var
      v80: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v80:=A[0].V.Clone;
      H.Call('ttyWindows.print',[v80,TextValue(#97#114#101#32#121#111#117#32#115#117#114#101#63)]);
      H.Call('Keyboard.read',[v12]);
      if ArcBinary('>=',ArcBinary('MOD',Builtin('ORD',[v12]),Num(128)),Num(32)).V.Truth then begin
        H.Call('ttyWindows.print',[v80,TextValue(#37#99),v12]);
      end;
      H.Call('ttyWindows.print',[v80,TextValue(#92#110)]);
      if ArcBinary('=',v12,H.Lookup('ASCII.BREAK')).V.Truth then begin
        Builtin('HALT',[Num(80)]);
      end;
      Exit(ArcBinary('=',Builtin('CAP',[v12]),TextValue(#89)).V.Clone);
    end;
    function p82(const A: array of ICell): ICell; { restore_res_sectors }
    begin
      Result:=nil;
      CheckCount(A,0);
      if Bool(ArcBinary('<',v81,Num(0)).V.Truth or ArcBinary('=',v1,H.Lookup('BIO.null')).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('lowLevel.zero',[v5]);
      v5.V.Field('op').V.Put(H.Lookup('defRequest.GET_SPEC'));
      H.Call('BIO.doio',[v1,v5]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        Exit;
      end;
      v5.V.Field('ressec').V.Put(v81);
      v5.V.Field('op').V.Put(H.Lookup('defRequest.SET_SPEC'));
      H.Call('BIO.doio',[v1,v5]);
      if H.Lookup('BIO.done').V.Truth then begin
        v81.V.Put(ArcUnary('-',Num(1)));
      end;
    end;
    function p83(const A: array of ICell): ICell; { mark }
    var
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
      v88: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v84:=H.NewValue('defRequest.REQUEST');
      v85:=Scalar('INTEGER');
      v86:=Scalar('ADDRESS');
      v87:=ArcVector(Num(0),Num(4095),Scalar('CHAR'));
      v88:=ArcVector(Num(0),Num(15),Scalar('CHAR'));
      p82([]);
      p74([]);
      if ArcBinary('#',v5.V.Field('ressec'),Num(0)).V.Truth then begin
        v81.V.Put(v5.V.Field('ressec'));
        v5.V.Field('ressec').V.Put(Num(0));
        p78([]);
      end;
      if ArcBinary('>=',v81,Num(0)).V.Truth then begin
        v85.V.Put(v81);
      end
      else begin
        v85.V.Put(Num(0));
      end;
      H.Call('BIO.seek',[v1,Num(0),Num(0)]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p50([TextValue(#115#101#101#107#40#48#41)]);
        Exit;
      end;
      H.Call('BIO.get',[v1,v87,v5.V.Field('secsize')]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p50([TextValue(#114#101#97#100#95#115#101#99#116#111#114#48)]);
        Exit;
      end;
      v88.V.Item(Num(0).V.N).V.Put(TextValue(#88));
      v88.V.Item(Num(1).V.N).V.Put(TextValue(#68));
      v88.V.Item(Num(2).V.N).V.Put(TextValue(#48));
      v88.V.Item(Num(3).V.N).V.Put(Character(0));
      v88.V.Item(Num(4).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('MOD',v5.V.Field('cyls'),Num(256))));
      v88.V.Item(Num(5).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('DIV',v5.V.Field('cyls'),Num(256))));
      v88.V.Item(Num(6).V.N).V.Put(CastTo(Scalar('CHAR'),v5.V.Field('minsec')));
      v88.V.Item(Num(7).V.N).V.Put(CastTo(Scalar('CHAR'),v5.V.Field('maxsec')));
      v88.V.Item(Num(8).V.N).V.Put(CastTo(Scalar('CHAR'),v5.V.Field('heads')));
      v88.V.Item(Num(9).V.N).V.Put(CastTo(Scalar('CHAR'),v5.V.Field('ssc')));
      v88.V.Item(Num(10).V.N).V.Put(CastTo(Scalar('CHAR'),v85));
      v88.V.Item(Num(11).V.N).V.Put(Character(0));
      v86.V.Put(ArcBinary('+',Builtin('ADR',[v88]),Num(3)));
      StoreValue(v86.V.Deref,H.Call('Time.time',[]));
      H.Call('lowLevel.move',[ArcBinary('+',Builtin('ADR',[v87]),Num(2)),Builtin('ADR',[v88]),Builtin('SIZE',[v88])]);
      H.Call('BIO.seek',[v1,Num(0),Num(0)]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p50([TextValue(#115#101#101#107#40#48#41)]);
        Builtin('HALT',[H.Lookup('BIO.error')]);
      end;
      H.Call('BIO.put',[v1,v87,v5.V.Field('secsize')]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        p50([TextValue(#114#101#97#100#95#115#101#99#116#111#114#48)]);
        Builtin('HALT',[H.Lookup('BIO.error')]);
      end;
      p82([]);
    end;
    function p89(const A: array of ICell): ICell; { verify }
    var
      v90: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
      function p101(const A: array of ICell): ICell; { perror }
      var
        v102: ICell;
        v103: ICell;
        v104: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v102:=Scalar('INTEGER');
        v103:=Scalar('INTEGER');
        v104:=Scalar('INTEGER');
        v104.V.Put(ArcBinary('DIV',v91,v5.V.Field('secsize')));
        if Bool(Bool(ArcBinary('<=',v5.V.Field('cyls'),Num(0)).V.Truth or ArcBinary('<=',v5.V.Field('heads'),Num(0)).V.Truth).V.Truth or ArcBinary('<=',v96,Num(0)).V.Truth).V.Truth then begin
          H.Call('Lexicon.perror',[v11,H.Lookup('BIO.error'),TextValue(#34#37#115#34#32#115#101#99#116#111#114#58#32#37#100#32#32#118#101#114#105#102#121#32#101#114#114#111#114#58#32#37#37#115#92#110),v4,v104]);
        end
        else begin
          v103.V.Put(ArcBinary('DIV',v104,v96));
          v102.V.Put(ArcBinary('MOD',v103,v5.V.Field('heads')));
          v104.V.Put(ArcBinary('MOD',v104,v96));
          v103.V.Put(ArcBinary('DIV',v103,v5.V.Field('heads')));
          H.Call('Lexicon.perror',[v11,H.Lookup('BIO.error'),TextValue(#34#37#115#34#32#116#37#48#52#100#32#104#37#100#32#115#37#48#50#100#32#118#101#114#105#102#121#32#101#114#114#111#114#58#32#37#37#115#92#110),v4,v103,v102,v104]);
        end;
        if ArcUnary('NOT',H.Call('ttyWindows.top',[v20])).V.Truth then begin
          H.Call('ttyWindows.ontop',[v20]);
        end;
        if ArcBinary('>',v98,Num(0)).V.Truth then begin
          H.Call('ttyWindows.open',[v20]);
          H.Call('ttyWindows.frameprint',[v20,Num(0),Num(10),TextValue(#32#69#82#82#79#82#115#32)]);
        end;
        H.Call('ttyWindows.print',[v20,v11]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v90:=H.NewValue('defRequest.REQUEST');
      v91:=Scalar('INTEGER');
      v92:=Scalar('INTEGER');
      v93:=Scalar('STRING');
      v94:=Scalar('INTEGER');
      v95:=Scalar('INTEGER');
      v96:=Scalar('INTEGER');
      v97:=Scalar('INTEGER');
      v98:=Scalar('INTEGER');
      v99:=Scalar('INTEGER');
      v100:=Scalar('INTEGER');
      p74([]);
      H.Call('ttyWindows.era',[v17,Num(2)]);
      H.Call('ttyWindows.open',[v17]);
      H.Call('ttyWindows.setpos',[v17,Num(0),Num(0)]);
      H.Call('ttyWindows.ontop',[v17]);
      H.Call('ttyWindows.frameprint',[v17,Num(0),Num(3),TextValue(#32#118#101#114#105#102#121#105#110#103#32#34#37#115#34#32),v4]);
      H.Call('ttyWindows.print',[v17,TextValue(#92#110)]);
      v96.V.Put(ArcBinary('+',ArcBinary('-',v5.V.Field('maxsec'),v5.V.Field('minsec')),Num(1)));
      v94.V.Put(ArcBinary('<<',v96,v5.V.Field('ssc')));
      if ArcBinary('>',ArcBinary('<<',v96,v5.V.Field('ssc')),ArcBinary('*',ArcBinary('*',Num(2),Num(1024)),Num(1024))).V.Truth then begin
        v94.V.Put(ArcBinary('*',v94,v5.V.Field('heads')));
      end;
      if Bool(ArcBinary('>',v94,ArcBinary('*',Num(64),Num(1024))).V.Truth or ArcBinary('<',v94,ArcBinary('*',Num(4),Num(1024))).V.Truth).V.Truth then begin
        v94.V.Put(ArcBinary('*',Num(16),Num(1024)));
      end;
      H.Call('dsu.STORAGE.NEW.Heap.NEW',[v93,v94]);
      v98.V.Put(Num(0));
      v95.V.Put(H.Call('BIO.eof',[v1]));
      v97.V.Put(ArcUnary('-',Num(999999)));
      v99.V.Put(Num(0));
      if ArcBinary('>',v5.V.Field('ressec'),Num(0)).V.Truth then begin
        v81.V.Put(v5.V.Field('ressec'));
        Builtin('INC',[v95,ArcBinary('*',v5.V.Field('ressec'),v5.V.Field('secsize'))]);
        v5.V.Field('ressec').V.Put(Num(0));
        p78([]);
      end;
      v91.V.Put(Num(0));
      v100.V.Put(ArcBinary('DIV',v95,Num(100)));
      while True do begin
        ExCheckpoint;
        if ArcBinary('<',Builtin('ABS',[ArcBinary('-',v91,v97)]),ArcBinary('*',v94,Num(2))).V.Truth then begin
          v92.V.Put(v5.V.Field('secsize'));
        end
        else begin
          v92.V.Put(v94);
        end;
        if ArcBinary('>',ArcBinary('+',v91,v92),v95).V.Truth then begin
          v92.V.Put(ArcBinary('-',v95,v91));
        end;
        if ArcBinary('<=',v92,Num(0)).V.Truth then begin
          Break;
        end;
        H.Call('BIO.seek',[v1,v91,Num(0)]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          p50([TextValue(#115#101#101#107)]);
        end;
        H.Call('ttyWindows.print',[v17,TextValue(#32#32#37#50#100#37#37#32#32#37#104#104#92#114),ArcBinary('DIV',v91,v100),v91]);
        H.Call('BIO.get',[v1,v93,v92]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          if ArcBinary('#',v97,v91).V.Truth then begin
            v97.V.Put(v91);
            v92.V.Put(Num(0));
            Builtin('INC',[v99]);
          end;
          if ArcBinary('=',v92,v5.V.Field('secsize')).V.Truth then begin
            p101([]);
            Builtin('INC',[v98]);
          end;
        end;
        v91.V.Put(ArcBinary('+',v91,v92));
        if ArcBinary('>',H.Call('Keyboard.ready',[]),Num(0)).V.Truth then begin
          H.Call('Keyboard.read',[v12]);
          if ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth then begin
            Break;
          end;
        end;
      end;
      H.Call('ttyWindows.print',[v17,TextValue(#118#101#114#105#102#121#105#110#103#32#99#111#109#112#108#101#116#101#100#92#110)]);
      if ArcBinary('>',v98,Num(0)).V.Truth then begin
        H.Call('ttyWindows.print',[v17,TextValue(#32#119#105#116#104#32#37#100#32#101#114#114#111#114#115),v98]);
      end
      else
      if ArcBinary('>',v99,Num(0)).V.Truth then begin
        H.Call('ttyWindows.print',[v17,TextValue(#32#37#100#32#115#101#99#116#111#114#115#32#114#101#97#100#32#97#102#116#101#114#32#114#101#116#114#121),v99]);
      end;
      p82([]);
      if v13.V.Truth then begin
        H.Call('Keyboard.read',[v12]);
        H.Call('ttyWindows.close',[v17]);
        H.Call('ttyWindows.close',[v20]);
      end;
    end;
    function p105(const A: array of ICell): ICell; { format }
    var
      v106: ICell;
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      tmp119: ICell;
      function p114(const A: array of ICell): ICell; { final }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('ttyWindows.print',[v18,TextValue(#102#111#114#109#97#116#116#105#110#103#32#99#111#109#112#108#101#116#101#100)]);
        if ArcBinary('>',v112,Num(0)).V.Truth then begin
          H.Call('ttyWindows.print',[v18,TextValue(#32#119#105#116#104#32#37#100#32#101#114#114#111#114#115),v112]);
        end;
        H.Call('ttyWindows.print',[v18,TextValue(#92#110)]);
        if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#102)]).V.Truth then begin
          p83([]);
        end;
        p82([]);
        p89([]);
      end;
      function p115(const A: array of ICell): ICell; { prepare }
      begin
        Result:=nil;
        CheckCount(A,0);
        v107.V.Field('ofs').V.Put(ArcUnary('-',Num(1)));
        v107.V.Field('len').V.Put(Num(0));
        v107.V.Field('pos').V.Put(Num(0));
        v107.V.Field('buf').V.Put(Scalar('ADDRESS'));
        v107.V.Field('op').V.Put(H.Lookup('defRequest.FORMAT'));
        H.Call('BIO.doio',[v1,v107]);
        if Bool(ArcBinary('=',v107.V.Field('res'),H.Lookup('defErrors.not_enough')).V.Truth and ArcBinary('>',v107.V.Field('len'),Num(0)).V.Truth).V.Truth then begin
          H.Call('dsu.STORAGE.NEW.Heap.NEW',[v109,v107.V.Field('len')]);
          v107.V.Field('ofs').V.Put(ArcUnary('-',Num(1)));
          v107.V.Field('len').V.Put(Builtin('BYTES',[v109]));
          v107.V.Field('pos').V.Put(Num(0));
          v107.V.Field('buf').V.Put(Builtin('ADR',[v109]));
          v107.V.Field('op').V.Put(H.Lookup('defRequest.FORMAT'));
          H.Call('BIO.doio',[v1,v107]);
        end
        else begin
          H.Call('dsu.STORAGE.NEW.Heap.NEW',[v109,Num(0)]);
        end;
        if H.Lookup('BIO.done').V.Truth then begin
          Exit;
        end;
        H.Call('Lexicon.perror',[v11,H.Lookup('BIO.error'),TextValue(#34#37#115#34#32#112#114#101#112#97#114#101#32#101#114#114#111#114#58#32#37#37#115#92#110),v4]);
        p44([v11]);
        v113.V.Put(Bool(False));
      end;
      function p116(const A: array of ICell): ICell; { unit }
      begin
        Result:=nil;
        CheckCount(A,0);
        if v6.V.Truth then begin
          H.Call('ttyWindows.print',[v20,TextValue(#83#97#118#101#32#102#111#114#109#97#116#32#105#109#112#111#115#115#105#98#108#101#33#87#104#111#108#101#32#100#105#115#107#32#119#105#108#108#32#98#101#32#102#111#114#109#97#116#105#110#103#33#92#110)]);
          if ArcUnary('NOT',p79([v20])).V.Truth then begin
            Exit;
          end;
        end;
        v107.V.Field('ofs').V.Put(Num(0));
        v107.V.Field('len').V.Put(Builtin('BYTES',[v109]));
        v107.V.Field('pos').V.Put(Num(0));
        v107.V.Field('buf').V.Put(Builtin('ADR',[v109]));
        v107.V.Field('op').V.Put(H.Lookup('defRequest.FORMAT'));
        H.Call('BIO.doio',[v1,v107]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          Builtin('INC',[v112]);
          H.Call('Lexicon.perror',[v11,H.Lookup('BIO.error'),v106,v4,Num(0),Num(0),TextValue(#102#111#114#109#97#116)]);
          p44([v11]);
          v113.V.Put(Bool(False));
          Exit;
        end;
        p114([]);
      end;
      function p117(const A: array of ICell): ICell; { read }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('BIO.seek',[v1,ArcBinary('*',ArcBinary('*',v108,v111),v5.V.Field('secsize')),Num(0)]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          p50([TextValue(#115#101#101#107)]);
          v113.V.Put(Bool(False));
          Exit;
        end;
        H.Call('BIO.get',[v1,v110,Builtin('BYTES',[v110])]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          H.Call('Lexicon.perror',[v11,H.Lookup('BIO.error'),v106,v4,ArcBinary('DIV',v108,v5.V.Field('heads')),ArcBinary('MOD',v108,v5.V.Field('heads')),TextValue(#114#101#97#100)]);
          p44([v11]);
        end;
      end;
      function p118(const A: array of ICell): ICell; { write }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('BIO.seek',[v1,ArcBinary('*',ArcBinary('*',v108,v111),v5.V.Field('secsize')),Num(0)]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          p50([TextValue(#115#101#101#107)]);
          v113.V.Put(Bool(False));
          Exit;
        end;
        H.Call('BIO.put',[v1,v110,Builtin('BYTES',[v110])]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          H.Call('Lexicon.perror',[v11,H.Lookup('BIO.error'),v106,v4,ArcBinary('DIV',v108,v5.V.Field('heads')),ArcBinary('MOD',v108,v5.V.Field('heads')),TextValue(#119#114#105#116#101)]);
          p44([v11]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v106:=TextValue(#34#37#115#34#32#116#37#48#52#100#46#104#37#48#50#100#32#37#124#54#115#32#101#114#114#111#114#58#32#37#37#115#92#110);
      v107:=H.NewValue('defRequest.REQUEST');
      v108:=Scalar('INTEGER');
      v109:=Scalar('STRING');
      v110:=Scalar('STRING');
      v111:=Scalar('INTEGER');
      v112:=Scalar('INTEGER');
      v113:=Scalar('BOOLEAN');
      p52([]);
      v112.V.Put(Num(0));
      H.Call('ttyWindows.era',[v20,Num(2)]);
      H.Call('ttyWindows.setpos',[v20,Num(0),Num(0)]);
      p74([]);
      p58([v1]);
      if v13.V.Truth then begin
        H.Call('Keyboard.read',[v12]);
        if ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth then begin
          Exit;
        end;
      end;
      H.Call('ttyWindows.era',[v18,Num(2)]);
      H.Call('ttyWindows.open',[v18]);
      H.Call('ttyWindows.ontop',[v18]);
      H.Call('ttyWindows.setpos',[v18,Num(0),Num(0)]);
      H.Call('Terminal.set_color',[ArcUnary('+',Num(1))]);
      H.Call('ttyWindows.print',[v18,TextValue(#92#110)]);
      if v6.V.Truth then begin
        H.Call('ttyWindows.print',[v18,TextValue(#83#79#70#84#32)]);
      end;
      H.Call('ttyWindows.print',[v18,TextValue(#70#79#82#77#65#84#32#34#37#115#34#59#32),v4]);
      H.Call('Terminal.set_color',[Num(0)]);
      if ArcUnary('NOT',p79([v18])).V.Truth then begin
        H.Call('ttyWindows.close',[v18]);
        Exit;
      end;
      v111.V.Put(ArcBinary('+',ArcBinary('-',v5.V.Field('maxsec'),v5.V.Field('minsec')),Num(1)));
      H.Call('ttyWindows.print',[v18,TextValue(#102#111#114#109#97#116#116#105#110#103#32#34#37#115#34#92#110),v4]);
      p115([]);
      if ArcUnary('NOT',v113).V.Truth then begin
        H.Call('Keyboard.read',[v12]);
        H.Call('ttyWindows.close',[v20]);
        Exit;
      end;
      if ArcBinary('>',v5.V.Field('ressec'),Num(0)).V.Truth then begin
        v81.V.Put(v5.V.Field('ressec'));
        v5.V.Field('ressec').V.Put(Num(0));
        p78([]);
      end;
      if ArcBinary('#',ArcBinary('*',v5.V.Field('dmode'),H.Lookup('defRequest.fmtunit')),Scalar('BITSET')).V.Truth then begin
        p116([]);
        Exit;
      end;
      if v6.V.Truth then begin
        H.Call('dsu.STORAGE.NEW.Heap.NEW',[v110,ArcBinary('*',v111,v5.V.Field('secsize'))]);
      end;
      H.Call('ttyWindows.cursor',[v18,Num(0)]);
      tmp119:=v5;
      v108.V.Put(Num(0));
      while ArcBinary('<',v108,ArcBinary('*',ArcField(H,[tmp119],'cyls','dsu.cyls'),ArcField(H,[tmp119],'heads','dsu.heads'))).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',ArcBinary('MOD',v108,ArcField(H,[tmp119],'heads','dsu.heads')),Num(0)).V.Truth then begin
          H.Call('ttyWindows.print',[v18,TextValue(#99#121#108#32#37#100#92#114),ArcBinary('DIV',v108,ArcField(H,[tmp119],'heads','dsu.heads'))]);
        end;
        if v6.V.Truth then begin
          p117([]);
          if ArcUnary('NOT',v113).V.Truth then begin
            H.Call('Keyboard.read',[v12]);
            H.Call('ttyWindows.close',[v20]);
            Exit;
          end;
        end;
        v107.V.Field('op').V.Put(H.Lookup('defRequest.FORMAT'));
        v107.V.Field('pos').V.Put(Num(0));
        v107.V.Field('len').V.Put(Builtin('BYTES',[v109]));
        v107.V.Field('ofs').V.Put(ArcBinary('*',v108,v111));
        v107.V.Field('buf').V.Put(Builtin('ADR',[v109]));
        H.Call('BIO.doio',[v1,v107]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          Builtin('INC',[v112]);
          H.Call('Lexicon.perror',[v11,H.Lookup('BIO.error'),v106,v4,ArcBinary('DIV',v108,ArcField(H,[tmp119],'heads','dsu.heads')),ArcBinary('MOD',v108,ArcField(H,[tmp119],'heads','dsu.heads')),TextValue(#102#111#114#109#97#116)]);
          p44([v11]);
        end;
        if v6.V.Truth then begin
          p118([]);
        end;
        Builtin('INC',[v108]);
      end;
      p114([]);
      if v13.V.Truth then begin
        H.Call('Keyboard.read',[v12]);
        if ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth then begin
          H.Call('ttyWindows.close',[v18]);
        end;
      end;
    end;
    function p120(const A: array of ICell): ICell; { power_off }
    var
      v122: ICell;
      v123: ICell;
      v124: ICell;
      function p121(const A: array of ICell): ICell; { idle }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('dsu.CODE.idle.6c2e7a988b',A);
      end;
      function p125(const A: array of ICell): ICell; { park_disk }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('BIO.fopen',[v3,v123,v4,TextValue(#120)]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('=',ArcBinary('*',H.Call('BIO.kind',[v123]),H.Lookup('BIO.is_disk')),Scalar('BITSET')).V.Truth then begin
          Exit;
        end;
        H.Call('BIO.doio',[v123,v122]);
        if H.Lookup('BIO.done').V.Truth then begin
          H.Call('ttyWindows.print',[v16,TextValue(#100#101#118#105#99#101#32#34#37#115#34#32#112#111#119#101#114#101#100#32#111#102#102#92#110),v4]);
        end
        else begin
          H.Call('Lexicon.perror',[v11,v122.V.Field('res'),TextValue(#34#37#115#34#32#37#115#32#112#111#119#101#114#32#111#102#102#58#32#37#37#115#92#110),v4,TextValue(#100#111#110#39#116)]);
          p44([v11]);
        end;
        H.Call('BIO.close',[v123]);
      end;
      function p126(const A: array of ICell): ICell; { park_other }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('BIO.fopen',[v3,v123,v4,TextValue(#120)]);
        if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          Exit;
        end;
        if ArcBinary('#',ArcBinary('*',H.Call('BIO.kind',[v123]),H.Lookup('BIO.is_disk')),Scalar('BITSET')).V.Truth then begin
          H.Call('BIO.doio',[v123,v122]);
        end;
        H.Call('BIO.close',[v123]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v122:=H.NewValue('defRequest.REQUEST');
      v123:=H.NewValue('BIO.FILE');
      v124:=Scalar('BITSET');
      H.Call('ttyWindows.era',[v16,Num(2)]);
      H.Call('ttyWindows.open',[v16]);
      H.Call('ttyWindows.ontop',[v16]);
      H.Call('Terminal.set_color',[ArcUnary('+',Num(1))]);
      H.Call('ttyWindows.print',[v16,TextValue(#92#110#80#65#82#75#32#65#76#76#32)]);
      H.Call('Terminal.set_color',[Num(0)]);
      if ArcUnary('NOT',p79([v16])).V.Truth then begin
        Exit;
      end;
      v122.V.Field('op').V.Put(H.Lookup('defRequest.POWER_OFF'));
      v122.V.Field('buf').V.Put(Scalar('ADDRESS'));
      v122.V.Field('ofs').V.Put(Num(0));
      v122.V.Field('len').V.Put(Num(0));
      H.Call('BIO.dir_walk',[H.Lookup('BIO.cd'),Num(0)]);
      while H.Call('BIO.get_entry',[H.Lookup('BIO.cd'),v4,v124]).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('#',ArcBinary('*',v124,H.Lookup('BIO.e_esc')),Scalar('BITSET')).V.Truth then begin
          p125([]);
        end;
      end;
      H.Call('BIO.end_walk',[H.Lookup('BIO.cd')]);
      H.Call('BIO.dir_walk',[v3,Num(0)]);
      while H.Call('BIO.get_entry',[v3,v4,v124]).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('#',ArcBinary('*',v124,H.Lookup('BIO.e_esc')),Scalar('BITSET')).V.Truth then begin
          p125([]);
        end;
      end;
      H.Call('BIO.end_walk',[v3]);
      H.Call('Time.delay',[Num(2),H.Lookup('Time.sec')]);
      H.Call('BIO.dir_walk',[H.Lookup('BIO.cd'),Num(0)]);
      while H.Call('BIO.get_entry',[H.Lookup('BIO.cd'),v4,v124]).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('#',ArcBinary('*',v124,H.Lookup('BIO.e_esc')),Scalar('BITSET')).V.Truth then begin
          p126([]);
        end;
      end;
      H.Call('BIO.end_walk',[H.Lookup('BIO.cd')]);
      H.Call('BIO.dir_walk',[v3,Num(0)]);
      while H.Call('BIO.get_entry',[v3,v4,v124]).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('#',ArcBinary('*',v124,H.Lookup('BIO.e_esc')),Scalar('BITSET')).V.Truth then begin
          p126([]);
        end;
      end;
      H.Call('BIO.end_walk',[v3]);
      p121([]);
    end;
    function p127(const A: array of ICell): ICell; { read_num }
    var
      v128: ICell;
      v129: ICell;
      v130: ICell;
      v131: ICell;
      v132: ICell;
      v133: ICell;
      v134: ICell;
      function p135(const A: array of ICell): ICell; { pr }
      var
        v136: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v136:=A[0].V.Clone;
        if v136.V.Truth then begin
          H.Call('ttyWindows.print',[v21,TextValue(#92#114)]);
        end;
        if ArcBinary('#',ArcBinary('*',H.Call('BIO.kind',[v1]),H.Lookup('BIO.is_disk')),Scalar('BITSET')).V.Truth then begin
          H.Call('ttyWindows.print',[v21,TextValue(#37#56#100),v132]);
        end
        else begin
          H.Call('ttyWindows.print',[v21,TextValue(#37#53#100),v132]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v128:=A[0].V.Clone;
      v129:=A[1].V.Clone;
      v130:=Scalar('INTEGER');
      v131:=Scalar('INTEGER');
      v132:=Scalar('INTEGER');
      v133:=Scalar('BOOLEAN');
      v134:=ArcVector(Num(0),Num(7),Scalar('CHAR'));
      v131.V.Put(Num(0));
      v130.V.Put(Num(0));
      v12.V.Put(TextValue(#32));
      H.Call('ttyWindows.cursor',[v21,Num(1)]);
      H.Call('ttyWindows.setpos',[v21,v128,Num(0)]);
      H.Call('ttyWindows.eraln',[v21,Num(0)]);
      repeat
        ExCheckpoint;
        H.Call('ttyWindows.writech',[v21,v12]);
        H.Call('Keyboard.read',[v12]);
        v134.V.Item(v130.V.N).V.Put(v12);
        Builtin('INC',[v130]);
      until Bool(Bool(Bool(ArcBinary('=',v130,Builtin('HIGH',[v134])).V.Truth or ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth).V.Truth or ArcBinary('=',v12,H.Lookup('ASCII.CR')).V.Truth).V.Truth or ArcBinary('=',v12,H.Lookup('ASCII.SPACE')).V.Truth).V.Truth;
      H.Call('ttyWindows.cursor',[v21,Num(0)]);
      if ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth then begin
        v132.V.Put(v129);
        p135([Bool(True)]);
        Exit(v129.V.Clone);
      end;
      v134.V.Item(v130.V.N).V.Put(Character(0));
      H.Call('Strings.iscan',[v132,v134,v131,v133]);
      if ArcUnary('NOT',v133).V.Truth then begin
        v132.V.Put(v129);
      end;
      H.Call('ttyWindows.setpos',[v21,v128,Num(0)]);
      H.Call('ttyWindows.eraln',[v21,Num(0)]);
      H.Call('ttyWindows.underline',[v21,Num(1)]);
      p135([Bool(False)]);
      H.Call('ttyWindows.underline',[v21,Num(0)]);
      Exit(v132.V.Clone);
    end;
    function p137(const A: array of ICell): ICell; { ask_disk }
    var
      v138: ICell;
      v139: ICell;
      tmp142: ICell;
      function p140(const A: array of ICell): ICell; { s_per_track }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('ttyWindows.setpos',[v21,Num(0),Num(0)]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100),ArcBinary('+',ArcBinary('-',v5.V.Field('maxsec'),v5.V.Field('minsec')),Num(1))]);
      end;
      function p141(const A: array of ICell): ICell; { ini_num }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('ttyWindows.ontop',[v21]);
        H.Call('ttyWindows.resize',[v21,Num(8),Num(10)]);
        H.Call('ttyWindows.era',[v21,Num(2)]);
        H.Call('ttyWindows.move',[v21,ArcBinary('+',v138,Num(2)),ArcBinary('+',v139,Num(36))]);
        H.Call('ttyWindows.open',[v21]);
        H.Call('ttyWindows.setpos',[v21,Num(0),Num(0)]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100#92#110),ArcBinary('+',ArcBinary('-',v5.V.Field('maxsec'),v5.V.Field('minsec')),Num(1))]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100#92#110),v5.V.Field('minsec')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100#92#110),v5.V.Field('maxsec')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100#92#110),v5.V.Field('cyls')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100#92#110),v5.V.Field('heads')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100#92#110),v5.V.Field('dsecs')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100#92#110),v5.V.Field('secsize')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100#92#110),v5.V.Field('ressec')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100#92#110),v5.V.Field('rate')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#56#100),v5.V.Field('precomp')]);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v138:=A[0].V.Clone;
      v139:=A[1].V.Clone;
      v14.V.Put(Bool(False));
      H.Call('ttyMenus.on_top',[v25]);
      H.Call('ttyMenus.open',[v25,v138,v139]);
      p141([]);
      while True do begin
        ExCheckpoint;
        H.Call('ttyMenus.select',[v25]);
        if ArcUnary('NOT',H.Lookup('ttyMenus.done')).V.Truth then begin
          H.Call('ttyMenus.close',[v25]);
          H.Call('ttyWindows.close',[v21]);
          Exit;
        end;
        tmp142 := H.Call('ttyMenus.alt',[v25]).V.Clone;
        if Matches(tmp142,Num(0),nil) then begin
          Break;
        end else
        if Matches(tmp142,Num(1),nil) then begin
          p140([]);
        end else
        if Matches(tmp142,Num(2),nil) then begin
          v5.V.Field('minsec').V.Put(p127([Num(1),v5.V.Field('minsec')]));
          p140([]);
        end else
        if Matches(tmp142,Num(3),nil) then begin
          v5.V.Field('maxsec').V.Put(p127([Num(2),v5.V.Field('maxsec')]));
          p140([]);
        end else
        if Matches(tmp142,Num(4),nil) then begin
          v5.V.Field('cyls').V.Put(p127([Num(3),v5.V.Field('cyls')]));
        end else
        if Matches(tmp142,Num(5),nil) then begin
          v5.V.Field('heads').V.Put(p127([Num(4),v5.V.Field('heads')]));
        end else
        if Matches(tmp142,Num(6),nil) then begin
          v5.V.Field('dsecs').V.Put(p127([Num(5),v5.V.Field('dsecs')]));
        end else
        if Matches(tmp142,Num(7),nil) then begin
          v5.V.Field('secsize').V.Put(p127([Num(6),v5.V.Field('secsize')]));
        end else
        if Matches(tmp142,Num(8),nil) then begin
          v5.V.Field('ressec').V.Put(p127([Num(7),v5.V.Field('ressec')]));
        end else
        if Matches(tmp142,Num(9),nil) then begin
          v5.V.Field('rate').V.Put(p127([Num(8),v5.V.Field('rate')]));
        end else
        if Matches(tmp142,Num(10),nil) then begin
          v5.V.Field('precomp').V.Put(p127([Num(9),v5.V.Field('precomp')]));
        end else
        begin
        end;
      end;
      H.Call('ttyMenus.close',[v25]);
      H.Call('ttyWindows.close',[v21]);
      v14.V.Put(Bool(True));
    end;
    function p143(const A: array of ICell): ICell; { ask_tty }
    var
      v144: ICell;
      v145: ICell;
      tmp159: ICell;
      function p146(const A: array of ICell): ICell; { read_char }
      var
        v147: ICell;
        v148: ICell;
        v149: ICell;
        v150: ICell;
        v151: ICell;
        v152: ICell;
        v153: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v147:=A[0].V.Clone;
        v148:=A[1].V.Clone;
        v149:=Scalar('INTEGER');
        v150:=Scalar('INTEGER');
        v151:=Scalar('BOOLEAN');
        v152:=Scalar('INTEGER');
        v153:=ArcVector(Num(0),Num(5),Scalar('CHAR'));
        v150.V.Put(Num(0));
        v149.V.Put(Num(0));
        v12.V.Put(Character(0));
        H.Call('ttyWindows.cursor',[v21,Num(1)]);
        H.Call('ttyWindows.setpos',[v21,v147,Num(0)]);
        H.Call('ttyWindows.eraln',[v21,Num(0)]);
        repeat
          ExCheckpoint;
          H.Call('ttyWindows.writech',[v21,v12]);
          H.Call('Keyboard.read',[v12]);
          v153.V.Item(v149.V.N).V.Put(v12);
          Builtin('INC',[v149]);
        until Bool(Bool(ArcBinary('=',v149,Builtin('HIGH',[v153])).V.Truth or ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth).V.Truth or ArcBinary('=',v12,H.Lookup('ASCII.CR')).V.Truth).V.Truth;
        H.Call('ttyWindows.cursor',[v21,Num(0)]);
        if ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth then begin
          H.Call('ttyWindows.print',[v21,TextValue(#92#114#32#37#48#51#98#99),v148]);
          Exit(v148.V.Clone);
        end;
        v153.V.Item(ArcBinary('-',v149,Num(1)).V.N).V.Put(Character(0));
        H.Call('Strings.iscan',[v152,v153,v150,v151]);
        if Bool(Bool(ArcUnary('NOT',v151).V.Truth or ArcBinary('<',v152,Num(0)).V.Truth).V.Truth or ArcBinary('>',v152,Num(255)).V.Truth).V.Truth then begin
          v12.V.Put(v148);
        end
        else begin
          v12.V.Put(CastTo(Scalar('CHAR'),v152));
        end;
        H.Call('ttyWindows.setpos',[v21,v147,Num(0)]);
        H.Call('ttyWindows.eraln',[v21,Num(0)]);
        H.Call('ttyWindows.underline',[v21,Num(1)]);
        H.Call('ttyWindows.print',[v21,TextValue(#32#37#48#51#98#99),v12]);
        H.Call('ttyWindows.underline',[v21,Num(0)]);
        Exit(v12.V.Clone);
      end;
      function p154(const A: array of ICell): ICell; { ini_num }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('ttyWindows.ontop',[v21]);
        H.Call('ttyWindows.resize',[v21,Num(8),Num(8)]);
        H.Call('ttyWindows.era',[v21,Num(2)]);
        H.Call('ttyWindows.move',[v21,ArcBinary('+',v144,Num(2)),ArcBinary('+',v145,Num(8))]);
        H.Call('ttyWindows.open',[v21]);
        H.Call('ttyWindows.setpos',[v21,Num(0),Num(0)]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#53#100#92#110),v5.V.Field('baud')]);
        H.Call('ttyWindows.print',[v21,TextValue(#32#37#48#51#98#99#92#110),v5.V.Field('xon')]);
        H.Call('ttyWindows.print',[v21,TextValue(#32#37#48#51#98#99#92#110),v5.V.Field('xoff')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#53#100#92#110),v5.V.Field('limxon')]);
        H.Call('ttyWindows.print',[v21,TextValue(#37#53#100#92#110),v5.V.Field('limxoff')]);
        if ArcBinary('#',ArcBinary('*',ArcBinary('+',ArcBinary('+',H.Lookup('defRequest.parNO'),H.Lookup('defRequest.parODD')),H.Lookup('defRequest.parEVEN')),v5.V.Field('smode')),Scalar('BITSET')).V.Truth then begin
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.parNO'),v5.V.Field('smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#110#111#92#110)]);
            v41.V.Put(Num(0));
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.parODD'),v5.V.Field('smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v21,TextValue(#32#32#111#100#100#92#110)]);
            v41.V.Put(Num(1));
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.parEVEN'),v5.V.Field('smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v21,TextValue(#32#101#118#101#110#92#110)]);
            v41.V.Put(Num(2));
          end;
        end
        else begin
          H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#63#92#110)]);
        end;
        if ArcBinary('#',ArcBinary('*',ArcBinary('+',ArcBinary('+',H.Lookup('defRequest.stops1'),H.Lookup('defRequest.stops2')),H.Lookup('defRequest.stops1_5')),v5.V.Field('smode')),Scalar('BITSET')).V.Truth then begin
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.stops0'),v5.V.Field('smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#32#48)]);
            v42.V.Put(Num(0));
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.stops1'),v5.V.Field('smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#32#49)]);
            v42.V.Put(Num(1));
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.stops2'),v5.V.Field('smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#32#50)]);
            v42.V.Put(Num(2));
          end;
          if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.stops1_5'),v5.V.Field('smode')),Scalar('BITSET')).V.Truth then begin
            H.Call('ttyWindows.print',[v21,TextValue(#32#32#49#46#53)]);
            v42.V.Put(Num(3));
          end;
        end
        else begin
          H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#63)]);
        end;
      end;
      function p155(const A: array of ICell): ICell; { par }
      var
        tmp156: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('ttyMenus.on_top',[v28]);
        H.Call('ttyMenus.popup',[v28,ArcBinary('+',v144,Num(8)),ArcBinary('+',v145,Num(8))]);
        if ArcUnary('NOT',H.Lookup('ttyMenus.done')).V.Truth then begin
          Exit;
        end;
        v5.V.Field('smode').V.Put(ArcBinary('-',ArcBinary('-',ArcBinary('-',v5.V.Field('smode'),H.Lookup('defRequest.parNO')),H.Lookup('defRequest.parODD')),H.Lookup('defRequest.parEVEN')));
        v41.V.Put(H.Call('ttyMenus.alt',[v28]));
        H.Call('ttyWindows.setpos',[v21,Num(5),Num(0)]);
        H.Call('ttyWindows.underline',[v21,Num(1)]);
        tmp156 := v41.V.Clone;
        if Matches(tmp156,Num(0),nil) then begin
          v5.V.Field('smode').V.Put(ArcBinary('+',v5.V.Field('smode'),H.Lookup('defRequest.parNO')));
          H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#110#111)]);
        end else
        if Matches(tmp156,Num(1),nil) then begin
          v5.V.Field('smode').V.Put(ArcBinary('+',v5.V.Field('smode'),H.Lookup('defRequest.parODD')));
          H.Call('ttyWindows.print',[v21,TextValue(#32#32#111#100#100)]);
        end else
        if Matches(tmp156,Num(2),nil) then begin
          v5.V.Field('smode').V.Put(ArcBinary('+',v5.V.Field('smode'),H.Lookup('defRequest.parEVEN')));
          H.Call('ttyWindows.print',[v21,TextValue(#32#101#118#101#110)]);
        end else
        raise EMxFault.Create('CASE range');
        H.Call('ttyWindows.underline',[v21,Num(0)]);
      end;
      function p157(const A: array of ICell): ICell; { stops }
      var
        tmp158: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('ttyMenus.on_top',[v29]);
        H.Call('ttyMenus.popup',[v29,ArcBinary('+',v144,Num(8)),ArcBinary('+',v145,Num(8))]);
        if ArcUnary('NOT',H.Lookup('ttyMenus.done')).V.Truth then begin
          Exit;
        end;
        v5.V.Field('smode').V.Put(ArcBinary('-',ArcBinary('-',ArcBinary('-',ArcBinary('-',v5.V.Field('smode'),H.Lookup('defRequest.stops0')),H.Lookup('defRequest.stops1')),H.Lookup('defRequest.stops1_5')),H.Lookup('defRequest.stops2')));
        v42.V.Put(H.Call('ttyMenus.alt',[v29]));
        H.Call('ttyWindows.setpos',[v21,Num(6),Num(0)]);
        H.Call('ttyWindows.underline',[v21,Num(1)]);
        tmp158 := v42.V.Clone;
        if Matches(tmp158,Num(0),nil) then begin
          v5.V.Field('smode').V.Put(ArcBinary('+',v5.V.Field('smode'),H.Lookup('defRequest.stops0')));
          H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#32#48)]);
        end else
        if Matches(tmp158,Num(1),nil) then begin
          v5.V.Field('smode').V.Put(ArcBinary('+',v5.V.Field('smode'),H.Lookup('defRequest.stops1')));
          H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#32#49)]);
        end else
        if Matches(tmp158,Num(2),nil) then begin
          v5.V.Field('smode').V.Put(ArcBinary('+',v5.V.Field('smode'),H.Lookup('defRequest.stops1_5')));
          H.Call('ttyWindows.print',[v21,TextValue(#32#32#49#46#53)]);
        end else
        if Matches(tmp158,Num(3),nil) then begin
          v5.V.Field('smode').V.Put(ArcBinary('+',v5.V.Field('smode'),H.Lookup('defRequest.stops2')));
          H.Call('ttyWindows.print',[v21,TextValue(#32#32#32#32#50)]);
        end else
        raise EMxFault.Create('CASE range');
        H.Call('ttyWindows.underline',[v21,Num(0)]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v144:=Scalar('INTEGER');
      v145:=Scalar('INTEGER');
      v14.V.Put(Bool(False));
      v144.V.Put(Num(2));
      v145.V.Put(Num(64));
      H.Call('ttyMenus.on_top',[v26]);
      H.Call('ttyMenus.open',[v26,v144,v145]);
      p154([]);
      while True do begin
        ExCheckpoint;
        H.Call('ttyMenus.select',[v26]);
        if ArcUnary('NOT',H.Lookup('ttyMenus.done')).V.Truth then begin
          H.Call('ttyMenus.close',[v26]);
          H.Call('ttyWindows.close',[v21]);
          Exit;
        end;
        tmp159 := H.Call('ttyMenus.alt',[v26]).V.Clone;
        if Matches(tmp159,Num(0),nil) then begin
          Break;
        end else
        if Matches(tmp159,Num(1),nil) then begin
          v5.V.Field('baud').V.Put(p127([Num(0),v5.V.Field('baud')]));
        end else
        if Matches(tmp159,Num(2),nil) then begin
          v5.V.Field('xon').V.Put(p146([Num(1),v5.V.Field('xon')]));
        end else
        if Matches(tmp159,Num(3),nil) then begin
          v5.V.Field('xoff').V.Put(p146([Num(2),v5.V.Field('xoff')]));
        end else
        if Matches(tmp159,Num(4),nil) then begin
          v5.V.Field('limxon').V.Put(p127([Num(3),v5.V.Field('limxon')]));
        end else
        if Matches(tmp159,Num(5),nil) then begin
          v5.V.Field('limxoff').V.Put(p127([Num(4),v5.V.Field('limxoff')]));
        end else
        if Matches(tmp159,Num(6),nil) then begin
          p155([]);
        end else
        if Matches(tmp159,Num(7),nil) then begin
          p157([]);
        end else
        begin
        end;
      end;
      H.Call('ttyMenus.close',[v26]);
      H.Call('ttyWindows.close',[v21]);
      v14.V.Put(Bool(True));
    end;
    function p160(const A: array of ICell): ICell; { flp_spec }
    var
      tmp161: ICell;
      tmp162: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v14.V.Put(Bool(False));
      H.Call('ttyMenus.on_top',[v27]);
      H.Call('ttyMenus.open',[v27,Num(2),Num(40)]);
      H.Call('ttyMenus.select',[v27]);
      if ArcUnary('NOT',H.Lookup('ttyMenus.done')).V.Truth then begin
        H.Call('ttyMenus.close',[v27]);
        Exit;
      end;
      tmp161:=v5;
      tmp162 := H.Call('ttyMenus.alt',[v27]).V.Clone;
      if Matches(tmp162,Num(0),nil) then begin
        ArcField(H,[tmp161],'cyls','dsu.cyls').V.Put(Num(80));
        ArcField(H,[tmp161],'secsize','dsu.secsize').V.Put(Num(1024));
        ArcField(H,[tmp161],'ressec','dsu.ressec').V.Put(Num(10));
        ArcField(H,[tmp161],'heads','dsu.heads').V.Put(Num(2));
        ArcField(H,[tmp161],'maxsec','dsu.maxsec').V.Put(ArcBinary('+',ArcField(H,[tmp161],'minsec','dsu.minsec'),Num(4)));
      end else
      if Matches(tmp162,Num(1),nil) then begin
        ArcField(H,[tmp161],'cyls','dsu.cyls').V.Put(Num(80));
        ArcField(H,[tmp161],'secsize','dsu.secsize').V.Put(Num(1024));
        ArcField(H,[tmp161],'ressec','dsu.ressec').V.Put(Num(0));
        ArcField(H,[tmp161],'maxsec','dsu.maxsec').V.Put(ArcBinary('+',ArcField(H,[tmp161],'minsec','dsu.minsec'),Num(4)));
      end else
      if Matches(tmp162,Num(2),nil) then begin
        ArcField(H,[tmp161],'cyls','dsu.cyls').V.Put(Num(40));
        ArcField(H,[tmp161],'secsize','dsu.secsize').V.Put(Num(1024));
        ArcField(H,[tmp161],'ressec','dsu.ressec').V.Put(Num(0));
        ArcField(H,[tmp161],'maxsec','dsu.maxsec').V.Put(ArcBinary('+',ArcField(H,[tmp161],'minsec','dsu.minsec'),Num(4)));
      end else
      if Matches(tmp162,Num(3),nil) then begin
        ArcField(H,[tmp161],'cyls','dsu.cyls').V.Put(Num(40));
        ArcField(H,[tmp161],'secsize','dsu.secsize').V.Put(Num(512));
        ArcField(H,[tmp161],'ressec','dsu.ressec').V.Put(Num(0));
        ArcField(H,[tmp161],'maxsec','dsu.maxsec').V.Put(ArcBinary('+',ArcField(H,[tmp161],'minsec','dsu.minsec'),Num(8)));
      end else
      if Matches(tmp162,Num(4),nil) then begin
        ArcField(H,[tmp161],'cyls','dsu.cyls').V.Put(Num(80));
        ArcField(H,[tmp161],'secsize','dsu.secsize').V.Put(Num(512));
        ArcField(H,[tmp161],'ressec','dsu.ressec').V.Put(Num(0));
        ArcField(H,[tmp161],'maxsec','dsu.maxsec').V.Put(ArcBinary('+',ArcField(H,[tmp161],'minsec','dsu.minsec'),Num(8)));
      end else
      if Matches(tmp162,Num(5),nil) then begin
        p137([Num(4),Num(32)]);
        H.Call('ttyMenus.close',[v27]);
        Exit;
      end else
      raise EMxFault.Create('CASE range');
      H.Call('ttyMenus.close',[v27]);
      v14.V.Put(Bool(True));
    end;
    function p163(const A: array of ICell): ICell; { ask_spec }
    begin
      Result:=nil;
      CheckCount(A,0);
      p74([]);
      if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
        Exit;
      end;
      H.Call('ttyWindows.era',[v16,Num(2)]);
      if H.Call('ttyWindows.closed',[v16]).V.Truth then begin
        H.Call('ttyWindows.open',[v16]);
      end;
      H.Call('ttyWindows.setpos',[v16,Num(2),Num(0)]);
      if ArcBinary('#',ArcBinary('*',H.Call('BIO.kind',[v1]),H.Lookup('BIO.is_disk')),Scalar('BITSET')).V.Truth then begin
        if ArcBinary('#',ArcBinary('*',H.Lookup('defRequest.floppy'),v5.V.Field('dmode')),Scalar('BITSET')).V.Truth then begin
          p160([]);
        end
        else begin
          p137([Num(2),Num(35)]);
        end;
      end
      else
      if ArcBinary('#',ArcBinary('*',H.Call('BIO.kind',[v1]),H.Lookup('BIO.is_tty')),Scalar('BITSET')).V.Truth then begin
        p143([]);
      end
      else begin
        p44([TextValue(#85#110#99#110#111#119#110#32#100#101#118#105#115#101#33)]);
        Exit;
      end;
      if v14.V.Truth then begin
        p78([]);
        p52([]);
        p58([v1]);
      end;
    end;
    function p164(const A: array of ICell): ICell; { dsk_spec }
      function p165(const A: array of ICell): ICell; { number }
      var
        v166: ICell;
        v167: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v166:=A[0].V.Clone;
        v167:=A[1];
        if H.Call('tskArgs.number',[v166,v167]).V.Truth then begin
          v40.V.Put(Bool(True));
        end
        else begin
          v167.V.Put(ArcUnary('-',Num(1)));
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v40.V.Put(Bool(False));
      p165([TextValue(#116),v30]);
      p165([TextValue(#115),v31]);
      p165([TextValue(#104),v33]);
      p165([TextValue(#118),v35]);
      p165([TextValue(#102#115),v38]);
      p165([TextValue(#108#115),v39]);
      p165([TextValue(#115#115),v32]);
      p165([TextValue(#114#115),v34]);
      p165([TextValue(#114#97#116#101),v36]);
      p165([TextValue(#112#114#101#99),v37]);
      if v40.V.Truth then begin
        if Bool(ArcBinary('>=',v39,Num(0)).V.Truth and ArcBinary('>=',v38,Num(0)).V.Truth).V.Truth then begin
          if Bool(Bool(ArcBinary('>=',v31,Num(0)).V.Truth and ArcBinary('#',v31,ArcBinary('+',ArcBinary('-',v39,v38),Num(1))).V.Truth).V.Truth or ArcBinary('<',v39,v38).V.Truth).V.Truth then begin
            H.Call('ttyWindows.print',[v16,TextValue(#105#108#108#101#103#97#108#32#115#101#99#116#111#114#115#32#115#112#101#99#105#102#105#99#97#116#105#111#110#92#110)]);
            Exit(Bool(True).V.Clone);
          end;
        end;
        p74([]);
        p52([]);
        p58([v1]);
        if ArcBinary('>',v30,Num(0)).V.Truth then begin
          v5.V.Field('cyls').V.Put(v30);
        end;
        if ArcBinary('>=',v38,Num(0)).V.Truth then begin
          v5.V.Field('minsec').V.Put(v38);
        end;
        if ArcBinary('>=',v39,Num(0)).V.Truth then begin
          v5.V.Field('maxsec').V.Put(v39);
        end;
        if ArcBinary('>',v31,Num(0)).V.Truth then begin
          v5.V.Field('maxsec').V.Put(ArcBinary('-',ArcBinary('+',v5.V.Field('minsec'),v31),Num(1)));
        end;
        if ArcBinary('>',v33,Num(0)).V.Truth then begin
          v5.V.Field('heads').V.Put(v33);
        end;
        if ArcBinary('>',v32,Num(0)).V.Truth then begin
          v5.V.Field('secsize').V.Put(v32);
        end;
        if ArcBinary('>=',v34,Num(0)).V.Truth then begin
          v5.V.Field('ressec').V.Put(v34);
        end;
        if ArcBinary('>=',v35,Num(0)).V.Truth then begin
          v5.V.Field('dsecs').V.Put(v35);
        end;
        if ArcBinary('>',v36,Num(0)).V.Truth then begin
          v5.V.Field('rate').V.Put(v36);
        end;
        if ArcBinary('>',v37,Num(0)).V.Truth then begin
          v5.V.Field('precomp').V.Put(v37);
        end;
        p78([]);
        p58([v1]);
      end;
      if Bool(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#102)]).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#70)]).V.Truth).V.Truth then begin
        p105([]);
      end;
      if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#109)]).V.Truth then begin
        p83([]);
      end;
      if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#118)]).V.Truth then begin
        p89([]);
      end;
      Exit(Bool(Bool(Bool(Bool(v40.V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#102)]).V.Truth).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#70)]).V.Truth).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#109)]).V.Truth).V.Truth or H.Call('tskArgs.flag',[TextValue(#45),TextValue(#118)]).V.Truth).V.Clone);
    end;
    function p168(const A: array of ICell): ICell; { pusage }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('ttyWindows.era',[v16,Num(2)]);
      H.Call('ttyWindows.open',[v16]);
      H.Call('ttyWindows.ontop',[v16]);
      H.Call('ttyWindows.setpos',[v16,Num(0),Num(0)]);
      H.Call('ttyWindows.print',[v16,TextValue(#32#32#34#100#115#117#34#32#32#100#101#118#105#99#101#32#115#101#116#117#112#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#40#99#41#32#75#82#79#78#79#83#92#110#92#110#32#32#115#101#116#117#112#32#100#101#118#105#99#101#32#97#116#116#114#105#98#117#116#101#115#32#97#116#32#34#46#34#32#38#32#34#47#100#101#118#34#32#100#105#114#101#99#116#111#114#105#101#115#92#110)]);
      H.Call('ttyWindows.print',[v16,TextValue(#117#115#97#103#101#58#92#110#32#32#32#100#115#117#32#91#110#97#109#101#93#32#91#45#104#108#116#118#112#102#70#115#93#32#123#99#104#97#110#103#101#95#115#112#101#99#95#101#113#117#97#116#105#111#110#125#92#110#87#65#82#78#73#78#71#58#32#66#101#32#115#117#114#101#44#32#116#104#97#116#32#110#111#32#111#116#104#101#114#32#116#97#115#107#115#32#97#114#101#32#111#112#101#114#97#116#105#110#103#32#111#110#32#100#101#118#105#99#101#32#110#111#119#33#92#110)]);
      H.Call('ttyWindows.print',[v16,TextValue(#92#110#32#32#45#108#32#32#32#100#101#118#105#99#101#32#32#32#108#105#115#116#32#32#32#32#32#45#102#32#32#32#102#111#114#109#97#116#32#97#110#100#32#109#97#114#107#92#110#32#32#45#118#32#32#32#118#101#114#105#102#121#32#32#32#100#105#115#107#32#32#32#32#32#45#115#102#32#32#115#97#118#101#32#32#32#32#32#102#111#114#109#97#116#92#110#32#32#45#116#32#32#32#102#115#32#115#116#97#116#105#115#116#105#99#115#32#32#32#32#32#45#70#32#32#32#102#111#114#109#97#116#32#32#32#32#32#100#105#115#107#92#110#32#32#45#112#32#32#32#112#111#119#101#114#32#32#32#32#32#111#102#102#32#32#32#32#32#45#109#32#32#32#109#97#114#107#32#32#32#32#32#32#32#100#105#115#107#92#110)]);
      H.Call('ttyWindows.print',[v16,TextValue(#32#32#115#61#115#101#99#116#111#114#115#32#32#32#32#32#34#115#101#99#116#111#114#115#32#112#101#114#32#116#114#97#99#107#34#92#110#32#32#102#115#61#115#101#99#116#111#114#95#110#111#32#32#34#110#117#109#98#101#114#32#111#102#32#102#105#114#115#116#32#115#101#99#116#111#114#34#92#110#32#32#108#115#61#115#101#99#116#111#114#95#110#111#32#32#34#110#117#109#98#101#114#32#111#102#32#108#97#115#116#32#32#115#101#99#116#111#114#34#92#110#32#32#116#61#116#114#97#99#107#115#32#32#32#32#32#32#34#116#114#97#99#107#115#32#32#111#110#32#32#100#105#115#107#34#92#110#32#32#104#61#104#101#97#100#115#32#32#32#32#32#32#32#34#104#101#97#100#115#34#92#110#32#32#118#61#118#111#108#115#105#122#101#32#32#32#32#32#34#110#117#109#98#101#114#32#111#102#32#115#101#99#116#111#114#115#32#111#110#32#118#111#108#117#109#101#34#92#110)]);
      H.Call('ttyWindows.print',[v16,TextValue(#32#32#115#115#61#115#101#99#115#105#122#101#32#32#32#32#34#115#101#99#116#111#114#32#32#115#105#122#101#32#40#98#121#116#101#115#41#34#92#110#32#32#114#115#61#114#101#115#115#101#99#115#32#32#32#32#34#110#117#109#98#101#114#32#111#102#32#114#101#115#101#114#118#101#100#32#115#101#99#116#111#114#115#34#92#110#32#32#114#97#116#101#61#114#97#116#101#32#32#32#32#32#34#104#101#97#100#115#32#115#116#101#112#112#105#110#103#32#114#97#116#101#34#92#110#32#32#112#114#101#99#61#116#114#97#99#107#95#110#111#32#34#116#114#97#99#107#32#116#111#32#115#116#97#114#116#32#112#114#101#99#111#109#112#101#110#115#97#116#105#111#110#34#92#110)]);
      H.Call('ttyWindows.print',[v16,TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#111#112#111#108#100#44#32#68#101#99#32#48#55#32#57#48#92#110)]);
      if v13.V.Truth then begin
        H.Call('Keyboard.read',[v12]);
        if ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth then begin
          H.Call('ttyWindows.close',[v16]);
        end;
      end;
    end;
    function p169(const A: array of ICell): ICell; { final }
    begin
      Result:=nil;
      CheckCount(A,0);
      p82([]);
    end;
    function p170(const A: array of ICell): ICell; { ini_windows }
    begin
      Result:=nil;
      CheckCount(A,0);
      v16.V.Put(H.Lookup('ttyWindows.full'));
      H.Call('ttyWindows.open',[v16]);
      H.Call('ttyWindows.new',[v21]);
      H.Call('ttyWindows.frame',[v21,Num(0)]);
      H.Call('ttyWindows.cursor',[v21,Num(0)]);
      H.Call('ttyWindows.new',[v20]);
      H.Call('ttyWindows.move',[v20,Num(8),Num(0)]);
      H.Call('ttyWindows.resize',[v20,Num(75),Num(13)]);
      H.Call('ttyWindows.frame',[v20,Num(1)]);
      H.Call('ttyWindows.cursor',[v20,Num(0)]);
      H.Call('ttyWindows.new',[v17]);
      H.Call('ttyWindows.move',[v17,Num(1),Num(30)]);
      H.Call('ttyWindows.resize',[v17,Num(40),Num(5)]);
      H.Call('ttyWindows.frame',[v17,Num(1)]);
      H.Call('ttyWindows.cursor',[v17,Num(0)]);
      H.Call('ttyWindows.new',[v18]);
      H.Call('ttyWindows.move',[v18,Num(1),Num(20)]);
      H.Call('ttyWindows.resize',[v18,Num(45),Num(5)]);
      H.Call('ttyWindows.frame',[v18,Num(1)]);
      H.Call('ttyWindows.cursor',[v18,Num(0)]);
      H.Call('ttyWindows.new',[v19]);
      H.Call('ttyWindows.move',[v19,Num(1),Num(10)]);
      H.Call('ttyWindows.resize',[v19,Num(30),Num(7)]);
      H.Call('ttyWindows.frame',[v19,Num(1)]);
      H.Call('ttyWindows.cursor',[v19,Num(0)]);
    end;
    function p171(const A: array of ICell): ICell; { ini_disk_menu }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('ttyMenus.set_alt',[v25,Num(0),TextValue(#120),Bool(True),TextValue(#91#120#93#32#115#32#97#32#118#32#101#32#32#38#32#32#101#32#88#32#105#32#116)]);
      H.Call('ttyMenus.set_alt',[v25,Num(1),TextValue(#112),Bool(True),TextValue(#91#112#93#32#115#101#99#116#111#114#115#32#80#101#114#32#116#114#97#99#107)]);
      H.Call('ttyMenus.set_alt',[v25,Num(2),TextValue(#102),Bool(True),TextValue(#91#102#93#32#110#117#109#98#101#114#32#111#102#32#70#105#114#115#116#32#115#101#99#116#111#114)]);
      H.Call('ttyMenus.set_alt',[v25,Num(3),TextValue(#108),Bool(True),TextValue(#91#108#93#32#110#117#109#98#101#114#32#111#102#32#76#97#115#116#32#32#115#101#99#116#111#114)]);
      H.Call('ttyMenus.set_alt',[v25,Num(4),TextValue(#100),Bool(True),TextValue(#91#100#93#32#116#114#97#99#107#115#32#32#111#110#32#32#68#105#115#107)]);
      H.Call('ttyMenus.set_alt',[v25,Num(5),TextValue(#104),Bool(True),TextValue(#91#104#93#32#72#101#97#100#115#32#32#32#32#32#32#32#32#32#32#32)]);
      H.Call('ttyMenus.set_alt',[v25,Num(6),TextValue(#118),Bool(True),TextValue(#91#118#93#32#110#117#109#98#101#114#32#111#102#32#115#101#99#116#111#114#115#32#111#110#32#86#111#108#117#109#101)]);
      H.Call('ttyMenus.set_alt',[v25,Num(7),TextValue(#115),Bool(True),TextValue(#91#115#93#32#115#101#99#116#111#114#32#32#83#105#122#101#32#40#98#121#116#101#115#41)]);
      H.Call('ttyMenus.set_alt',[v25,Num(8),TextValue(#114),Bool(True),TextValue(#91#114#93#32#110#117#109#98#101#114#32#111#102#32#82#101#115#101#114#118#101#100#32#115#101#99#116#111#114#115)]);
      H.Call('ttyMenus.set_alt',[v25,Num(9),TextValue(#101),Bool(True),TextValue(#91#101#93#32#104#69#97#100#115#32#115#116#101#112#112#105#110#103#32#114#97#116#101)]);
      H.Call('ttyMenus.set_alt',[v25,Num(10),TextValue(#116),Bool(True),TextValue(#91#116#93#32#84#114#97#99#107#32#116#111#32#115#116#97#114#116#32#112#114#101#99#111#109#112#101#110#115#97#116#105#111#110)]);
      H.Call('ttyMenus.selector',[v25,H.Lookup('Keyboard.left')]);
      H.Call('ttyMenus.selector',[v25,H.Lookup('Keyboard.right')]);
      H.Call('ttyMenus.selector',[v25,H.Lookup('ASCII.SPACE')]);
    end;
    function p172(const A: array of ICell): ICell; { ini_tty_menu }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('ttyMenus.set_alt',[v26,Num(0),TextValue(#118),Bool(True),TextValue(#115#97#86#101)]);
      H.Call('ttyMenus.set_alt',[v26,Num(1),TextValue(#98),Bool(True),TextValue(#66#97#117#100)]);
      H.Call('ttyMenus.set_alt',[v26,Num(2),TextValue(#102),Bool(True),TextValue(#120#111#110)]);
      H.Call('ttyMenus.set_alt',[v26,Num(3),TextValue(#108),Bool(True),TextValue(#120#111#102#102)]);
      H.Call('ttyMenus.set_alt',[v26,Num(4),TextValue(#100),Bool(True),TextValue(#111#110)]);
      H.Call('ttyMenus.set_alt',[v26,Num(5),TextValue(#104),Bool(True),TextValue(#111#102#102)]);
      H.Call('ttyMenus.set_alt',[v26,Num(6),TextValue(#112),Bool(True),TextValue(#80#97#114)]);
      H.Call('ttyMenus.set_alt',[v26,Num(7),TextValue(#115),Bool(True),TextValue(#83#116#111#112#115)]);
      H.Call('ttyMenus.selector',[v26,H.Lookup('Keyboard.left')]);
      H.Call('ttyMenus.selector',[v26,H.Lookup('Keyboard.right')]);
      H.Call('ttyMenus.selector',[v26,H.Lookup('ASCII.SPACE')]);
    end;
    function p173(const A: array of ICell): ICell; { ini_par }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('ttyMenus.set_alt',[v28,Num(0),TextValue(#110),Bool(True),TextValue(#78#111)]);
      H.Call('ttyMenus.set_alt',[v28,Num(1),TextValue(#111),Bool(True),TextValue(#79#100#100)]);
      H.Call('ttyMenus.set_alt',[v28,Num(2),TextValue(#101),Bool(True),TextValue(#69#118#101#110)]);
      H.Call('ttyMenus.selector',[v28,H.Lookup('ASCII.SPACE')]);
    end;
    function p174(const A: array of ICell): ICell; { ini_stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('ttyMenus.set_alt',[v29,Num(0),TextValue(#48),Bool(True),TextValue(#32#32#48)]);
      H.Call('ttyMenus.set_alt',[v29,Num(1),TextValue(#49),Bool(True),TextValue(#32#32#49)]);
      H.Call('ttyMenus.set_alt',[v29,Num(2),TextValue(#53),Bool(True),TextValue(#49#46#53)]);
      H.Call('ttyMenus.set_alt',[v29,Num(3),TextValue(#50),Bool(True),TextValue(#32#32#50)]);
      H.Call('ttyMenus.selector',[v29,H.Lookup('ASCII.SPACE')]);
    end;
    function p175(const A: array of ICell): ICell; { ini_dev }
    var
      v176: ICell;
      v177: ICell;
      v178: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v176:=H.NewValue('BIO.FILE');
      v177:=Scalar('INTEGER');
      v178:=Scalar('BITSET');
      v177.V.Put(Num(0));
      H.Call('ttyMenus.new',[v23,H.Lookup('ttyMenus.updown'),Num(4)]);
      H.Call('ttyMenus.frame',[v23,Num(1)]);
      H.Call('BIO.dir_walk',[v3,Num(0)]);
      while H.Call('BIO.get_entry',[v3,v2,v178]).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('#',ArcBinary('*',v178,H.Lookup('BIO.e_esc')),Scalar('BITSET')).V.Truth then begin
          H.Call('BIO.fopen',[v3,v176,v2,TextValue('')]);
          if Bool(H.Lookup('BIO.done').V.Truth and ArcBinary('#',ArcBinary('*',v43,H.Call('BIO.kind',[v176])),Scalar('BITSET')).V.Truth).V.Truth then begin
            H.Call('dsu.STORAGE.NEW.Heap.NEW',[v15.V.Item(v177.V.N),ArcBinary('+',H.Call('Strings.len',[v2]),Num(1))]);
            if H.Lookup('Heap.done').V.Truth then begin
              H.Call('ttyMenus.set_alt',[v23,v177,TextValue(#32),Bool(True),TextValue(#37#115),v2]);
              H.Call('Strings.copy',[v15.V.Item(v177.V.N),v2]);
              Builtin('INC',[v177]);
            end;
          end;
          H.Call('BIO.close',[v176]);
        end;
      end;
      H.Call('BIO.end_walk',[v3]);
    end;
    function p179(const A: array of ICell): ICell; { ini_flp }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('ttyMenus.set_alt',[v27,Num(0),TextValue(#48),Bool(True),TextValue(#76#97#98#116#97#109#32#45#32#51#48#48#48#32#102#111#114#109#97#116#32#53#46#50#53#34)]);
      H.Call('ttyMenus.set_alt',[v27,Num(1),TextValue(#48),Bool(True),TextValue(#87#111#114#107#83#116#97#116#105#111#110#32#87#83#50#46#54#32#40#56#48#32#116#114#97#99#107#115#41)]);
      H.Call('ttyMenus.set_alt',[v27,Num(2),TextValue(#48),Bool(True),TextValue(#87#111#114#107#83#116#97#116#105#111#110#32#87#83#50#46#54#32#40#52#48#32#116#114#97#99#107#115#41)]);
      H.Call('ttyMenus.set_alt',[v27,Num(3),TextValue(#48),Bool(True),TextValue(#73#66#77#45#80#67#32#51#54#48#32#75#66)]);
      H.Call('ttyMenus.set_alt',[v27,Num(4),TextValue(#48),Bool(True),TextValue(#73#66#77#45#80#67#32#55#50#48#32#75#66)]);
      H.Call('ttyMenus.set_alt',[v27,Num(5),TextValue(#79),Bool(True),TextValue(#79#116#104#101#114)]);
    end;
    function p180(const A: array of ICell): ICell; { ini_menus }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('ttyMenus.new',[v22,H.Lookup('ttyMenus.barline'),Num(7)]);
      H.Call('ttyMenus.frame',[v22,Num(0)]);
      H.Call('ttyMenus.set_alt',[v22,Num(0),TextValue(#104),Bool(True),TextValue(#32#72#101#108#112)]);
      H.Call('ttyMenus.set_alt',[v22,Num(1),TextValue(#102),Bool(True),TextValue(#32#70#111#114#109)]);
      H.Call('ttyMenus.set_alt',[v22,Num(2),TextValue(#116),Bool(True),TextValue(#32#115#84#97#116)]);
      H.Call('ttyMenus.set_alt',[v22,Num(3),TextValue(#115),Bool(True),TextValue(#32#83#97#118#101)]);
      H.Call('ttyMenus.set_alt',[v22,Num(4),TextValue(#108),Bool(True),TextValue(#32#76#105#115#116)]);
      H.Call('ttyMenus.set_alt',[v22,Num(5),TextValue(#112),Bool(True),TextValue(#32#80#111#119#101#114)]);
      H.Call('ttyMenus.set_alt',[v22,Num(6),TextValue(#118),Bool(True),TextValue(#32#86#101#114#105#102)]);
      H.Call('ttyMenus.set_alt',[v22,Num(7),TextValue(#109),Bool(True),TextValue(#32#77#97#114#107)]);
      H.Call('ttyMenus.set_alt',[v22,Num(8),TextValue(#101),Bool(True),TextValue(#32#115#112#69#99)]);
      H.Call('ttyMenus.set_alt',[v22,Num(9),TextValue(#100),Bool(True),TextValue(#32#32#68#101#118)]);
      H.Call('ttyMenus.selector',[v22,H.Lookup('Keyboard.dw')]);
      p175([]);
      H.Call('ttyMenus.new',[v24,H.Lookup('ttyMenus.barline'),Num(5)]);
      H.Call('ttyMenus.frame',[v24,Num(1)]);
      H.Call('ttyMenus.set_alt',[v24,Num(0),TextValue(#116),Bool(True),TextValue(#32#79#78)]);
      H.Call('ttyMenus.set_alt',[v24,Num(1),TextValue(#102),Bool(True),TextValue(#32#79#70#70)]);
      H.Call('ttyMenus.new',[v25,H.Lookup('ttyMenus.updown'),Num(34)]);
      H.Call('ttyMenus.frame',[v25,Num(1)]);
      p171([]);
      H.Call('ttyMenus.new',[v26,H.Lookup('ttyMenus.updown'),Num(5)]);
      H.Call('ttyMenus.frame',[v26,Num(1)]);
      p172([]);
      H.Call('ttyMenus.new',[v28,H.Lookup('ttyMenus.updown'),Num(4)]);
      H.Call('ttyMenus.frame',[v28,Num(1)]);
      p173([]);
      H.Call('ttyMenus.new',[v29,H.Lookup('ttyMenus.updown'),Num(3)]);
      H.Call('ttyMenus.frame',[v29,Num(1)]);
      p174([]);
      H.Call('ttyMenus.new',[v27,H.Lookup('ttyMenus.updown'),Num(30)]);
      H.Call('ttyMenus.frame',[v27,Num(1)]);
      p179([]);
    end;
    function p181(const A: array of ICell): ICell; { dev_select }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('ttyMenus.on_top',[v23]);
      H.Call('ttyMenus.popup',[v23,Num(1),Num(73)]);
      if H.Lookup('ttyMenus.done').V.Truth then begin
        p62([v15.V.Item(H.Call('ttyMenus.alt',[v23]).V.N)]);
        H.Call('ttyWindows.era',[v16,Num(2)]);
        H.Call('ttyWindows.setpos',[v16,Num(2),Num(0)]);
        H.Call('ttyWindows.open',[v16]);
        p52([]);
        p58([v1]);
        H.Call('Keyboard.read',[v12]);
        if ArcBinary('=',v12,H.Lookup('ASCII.ESC')).V.Truth then begin
          H.Call('ttyWindows.close',[v16]);
        end;
      end
      else begin
        v2.V.Put(TextValue(''));
      end;
    end;
    function p182(const A: array of ICell): ICell; { soft_select }
    var
      tmp183: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      if v6.V.Truth then begin
        H.Call('ttyMenus.set_select',[v24,Num(0)]);
      end
      else begin
        H.Call('ttyMenus.set_select',[v24,Num(1)]);
      end;
      H.Call('ttyMenus.on_top',[v24]);
      H.Call('ttyMenus.popup',[v24,Num(1),Num(20)]);
      if H.Lookup('ttyMenus.done').V.Truth then begin
        tmp183 := H.Call('ttyMenus.alt',[v24]).V.Clone;
        if Matches(tmp183,Num(0),nil) then begin
          v6.V.Put(Bool(True));
        end else
        if Matches(tmp183,Num(1),nil) then begin
          v6.V.Put(Bool(False));
        end else
        raise EMxFault.Create('CASE range');
      end;
    end;
    function p184(const A: array of ICell): ICell; { select }
    var
      tmp185: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('ttyMenus.open',[v22,Num(0),Num(0)]);
      while True do begin
        ExCheckpoint;
        H.Call('ttyMenus.on_top',[v22]);
        H.Call('ttyMenus.select',[v22]);
        if ArcUnary('NOT',H.Lookup('ttyMenus.done')).V.Truth then begin
          Break;
        end;
        tmp185 := H.Call('ttyMenus.alt',[v22]).V.Clone;
        if Matches(tmp185,Num(0),nil) then begin
          p168([]);
        end else
        if Matches(tmp185,Num(1),nil) then begin
          p105([]);
        end else
        if Matches(tmp185,Num(2),nil) then begin
          p46([]);
        end else
        if Matches(tmp185,Num(3),nil) then begin
          p182([]);
        end else
        if Matches(tmp185,Num(4),nil) then begin
          p65([]);
        end else
        if Matches(tmp185,Num(5),nil) then begin
          p120([]);
        end else
        if Matches(tmp185,Num(6),nil) then begin
          p89([]);
        end else
        if Matches(tmp185,Num(7),nil) then begin
          p83([]);
        end else
        if Matches(tmp185,Num(8),nil) then begin
          p163([]);
        end else
        if Matches(tmp185,Num(9),nil) then begin
          p181([]);
        end else
        raise EMxFault.Create('CASE range');
      end;
    end;
  begin
    Result:=nil;
    v1:=H.NewValue('BIO.FILE');
    v2:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
    v3:=H.NewValue('BIO.FILE');
    v4:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
    v5:=H.NewValue('defRequest.REQUEST');
    v6:=Scalar('BOOLEAN');
    v7:=Scalar('BOOLEAN');
    v8:=Scalar('BOOLEAN');
    v9:=Scalar('BOOLEAN');
    v10:=Scalar('BOOLEAN');
    v11:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v12:=Scalar('CHAR');
    v13:=Scalar('BOOLEAN');
    v14:=Scalar('BOOLEAN');
    v15:=ArcVector(Num(0),Num(255),Scalar('STRING'));
    v16:=H.NewValue('ttyWindows.WINDOW');
    v17:=H.NewValue('ttyWindows.WINDOW');
    v18:=H.NewValue('ttyWindows.WINDOW');
    v19:=H.NewValue('ttyWindows.WINDOW');
    v20:=H.NewValue('ttyWindows.WINDOW');
    v21:=H.NewValue('ttyWindows.WINDOW');
    v22:=H.NewValue('ttyMenus.MENU');
    v23:=H.NewValue('ttyMenus.MENU');
    v24:=H.NewValue('ttyMenus.MENU');
    v25:=H.NewValue('ttyMenus.MENU');
    v26:=H.NewValue('ttyMenus.MENU');
    v27:=H.NewValue('ttyMenus.MENU');
    v28:=H.NewValue('ttyMenus.MENU');
    v29:=H.NewValue('ttyMenus.MENU');
    v30:=Scalar('INTEGER');
    v31:=Scalar('INTEGER');
    v32:=Scalar('INTEGER');
    v33:=Scalar('INTEGER');
    v34:=Scalar('INTEGER');
    v35:=Scalar('INTEGER');
    v36:=Scalar('INTEGER');
    v37:=Scalar('INTEGER');
    v38:=Scalar('INTEGER');
    v39:=Scalar('INTEGER');
    v40:=Scalar('BOOLEAN');
    v41:=Scalar('INTEGER');
    v42:=Scalar('INTEGER');
    v43:=ArcBinary('+',H.Lookup('BIO.is_tty'),H.Lookup('BIO.is_disk'));
    v81:=Scalar('INTEGER');
    v13.V.Put(Bool(False));
    v1.V.Put(H.Lookup('BIO.null'));
    v81.V.Put(ArcUnary('-',Num(1)));
    H.Call('BIO.open',[v3,TextValue(#47#100#101#118),TextValue(#114#120)]);
    if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      v2.V.Put(TextValue(#47#100#101#118));
      p50([TextValue(#111#112#101#110)]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    p170([]);
    p180([]);
    H.Call('tskEnv.final',[Callback(@p169)]);
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth then begin
      p168([]);
      Builtin('HALT',[]);
    end;
    p52([]);
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#116)]).V.Truth then begin
      p46([]);
      Builtin('HALT',[]);
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#108)]).V.Truth then begin
      p65([]);
      Builtin('HALT',[]);
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#112)]).V.Truth then begin
      p120([]);
      Builtin('HALT',[]);
    end;
    if ArcBinary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      H.Call('ttyMenus.open',[v22,Num(0),Num(0)]);
      H.Call('ttyMenus.on_top',[v22]);
      p181([]);
    end
    else begin
      v2.V.Put(H.Lookup('tskArgs.words').V.Item(Num(0).V.N));
    end;
    p62([v2]);
    v6.V.Put(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#115)]));
    if p164([]).V.Truth then begin
      Builtin('HALT',[]);
    end;
    v13.V.Put(Bool(True));
    p184([]);
    if Entry='show_error' then Exit(p44(Args));
    if Entry='fs_stat' then Exit(p46(Args));
    if Entry='bio_error' then Exit(p50(Args));
    if Entry='false_h' then Exit(p52(Args));
    if Entry='show_head' then Exit(p53(Args));
    if Entry='show_dev' then Exit(p58(Args));
    if Entry='open' then Exit(p62(Args));
    if Entry='list' then Exit(p65(Args));
    if Entry='get_spec' then Exit(p74(Args));
    if Entry='lb' then Exit(p75(Args));
    if Entry='set_spec' then Exit(p78(Args));
    if Entry='sure' then Exit(p79(Args));
    if Entry='restore_res_sectors' then Exit(p82(Args));
    if Entry='mark' then Exit(p83(Args));
    if Entry='verify' then Exit(p89(Args));
    if Entry='format' then Exit(p105(Args));
    if Entry='power_off' then Exit(p120(Args));
    if Entry='read_num' then Exit(p127(Args));
    if Entry='ask_disk' then Exit(p137(Args));
    if Entry='ask_tty' then Exit(p143(Args));
    if Entry='flp_spec' then Exit(p160(Args));
    if Entry='ask_spec' then Exit(p163(Args));
    if Entry='dsk_spec' then Exit(p164(Args));
    if Entry='pusage' then Exit(p168(Args));
    if Entry='final' then Exit(p169(Args));
    if Entry='ini_windows' then Exit(p170(Args));
    if Entry='ini_disk_menu' then Exit(p171(Args));
    if Entry='ini_tty_menu' then Exit(p172(Args));
    if Entry='ini_par' then Exit(p173(Args));
    if Entry='ini_stop' then Exit(p174(Args));
    if Entry='ini_dev' then Exit(p175(Args));
    if Entry='ini_flp' then Exit(p179(Args));
    if Entry='ini_menus' then Exit(p180(Args));
    if Entry='dev_select' then Exit(p181(Args));
    if Entry='soft_select' then Exit(p182(Args));
    if Entry='select' then Exit(p184(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.BREAK']);
  H.Require(['ASCII.CR']);
  H.Require(['ASCII.ESC']);
  H.Require(['ASCII.SPACE']);
  H.Require(['BIO.FILE']);
  H.Require(['BIO.cd']);
  H.Require(['BIO.close']);
  H.Require(['BIO.dir_walk']);
  H.Require(['BIO.doio']);
  H.Require(['BIO.done']);
  H.Require(['BIO.e_esc']);
  H.Require(['BIO.end_walk']);
  H.Require(['BIO.eof']);
  H.Require(['BIO.error']);
  H.Require(['BIO.fopen']);
  H.Require(['BIO.get']);
  H.Require(['BIO.get_entry']);
  H.Require(['BIO.is_disk']);
  H.Require(['BIO.is_spec']);
  H.Require(['BIO.is_tty']);
  H.Require(['BIO.kind']);
  H.Require(['BIO.null']);
  H.Require(['BIO.open']);
  H.Require(['BIO.put']);
  H.Require(['BIO.seek']);
  H.Require(['Heap.done']);
  H.Require(['Keyboard.dw']);
  H.Require(['Keyboard.left']);
  H.Require(['Keyboard.read']);
  H.Require(['Keyboard.ready']);
  H.Require(['Keyboard.right']);
  H.Require(['Lexicon.perror']);
  H.Require(['Statistics.fs_chread']);
  H.Require(['Statistics.fs_chsize']);
  H.Require(['Statistics.fs_dkread']);
  H.Require(['Statistics.fs_dkwrite']);
  H.Require(['Statistics.get']);
  H.Require(['Strings.copy']);
  H.Require(['Strings.iscan']);
  H.Require(['Strings.len']);
  H.Require(['Strings.print']);
  H.Require(['Terminal.set_color']);
  H.Require(['Time.delay']);
  H.Require(['Time.sec']);
  H.Require(['Time.time']);
  H.Require(['defErrors.no_entry']);
  H.Require(['defErrors.not_enough']);
  H.Require(['defRequest.FORMAT']);
  H.Require(['defRequest.GET_SPEC']);
  H.Require(['defRequest.POWER_OFF']);
  H.Require(['defRequest.REQUEST']);
  H.Require(['defRequest.SET_SPEC']);
  H.Require(['defRequest.floppy']);
  H.Require(['defRequest.fmtsec']);
  H.Require(['defRequest.fmttrk']);
  H.Require(['defRequest.fmtunit']);
  H.Require(['defRequest.parEVEN']);
  H.Require(['defRequest.parNO']);
  H.Require(['defRequest.parODD']);
  H.Require(['defRequest.raw']);
  H.Require(['defRequest.ready']);
  H.Require(['defRequest.stops0']);
  H.Require(['defRequest.stops1']);
  H.Require(['defRequest.stops1_5']);
  H.Require(['defRequest.stops2']);
  H.Require(['defRequest.sync']);
  H.Require(['defRequest.wint']);
  H.Require(['defRequest.wpro']);
  H.Require(['dsu.CODE.idle.6c2e7a988b']);
  H.Require(['dsu.STORAGE.NEW.Heap.NEW']);
  H.Require(['lowLevel.move']);
  H.Require(['lowLevel.zero']);
  H.Require(['tskArgs.flag']);
  H.Require(['tskArgs.number']);
  H.Require(['tskArgs.words']);
  H.Require(['tskEnv.final']);
  H.Require(['ttyMenus.MENU']);
  H.Require(['ttyMenus.alt']);
  H.Require(['ttyMenus.barline']);
  H.Require(['ttyMenus.close']);
  H.Require(['ttyMenus.done']);
  H.Require(['ttyMenus.frame']);
  H.Require(['ttyMenus.new']);
  H.Require(['ttyMenus.on_top']);
  H.Require(['ttyMenus.open']);
  H.Require(['ttyMenus.popup']);
  H.Require(['ttyMenus.select']);
  H.Require(['ttyMenus.selector']);
  H.Require(['ttyMenus.set_alt']);
  H.Require(['ttyMenus.set_select']);
  H.Require(['ttyMenus.updown']);
  H.Require(['ttyWindows.WINDOW']);
  H.Require(['ttyWindows.close']);
  H.Require(['ttyWindows.closed']);
  H.Require(['ttyWindows.cursor']);
  H.Require(['ttyWindows.era']);
  H.Require(['ttyWindows.eraln']);
  H.Require(['ttyWindows.frame']);
  H.Require(['ttyWindows.frameprint']);
  H.Require(['ttyWindows.full']);
  H.Require(['ttyWindows.move']);
  H.Require(['ttyWindows.new']);
  H.Require(['ttyWindows.ontop']);
  H.Require(['ttyWindows.open']);
  H.Require(['ttyWindows.print']);
  H.Require(['ttyWindows.resize']);
  H.Require(['ttyWindows.setpos']);
  H.Require(['ttyWindows.top']);
  H.Require(['ttyWindows.underline']);
  H.Require(['ttyWindows.writech']);
  Result:=Main([]);
end;
end.

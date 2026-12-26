unit Music;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Music }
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
    function p22(const A: array of ICell): ICell; { miscellanios }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      function p28(const A: array of ICell): ICell; { Chk }
      var
        v29: ICell;
        v30: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v29:=A[0].V.Clone;
        v30:=ArcVector(Num(0),Num(80),Scalar('CHAR'));
        if ArcBinary('<',v29,Num(0)).V.Truth then begin
          H.Call('StdIO.Why?',[v29,v30]);
          H.Call('StdIO.Show',[v30]);
          Builtin('HALT',[]);
        end
        else begin
          Exit(v29.V.Clone);
        end;
      end;
      function p31(const A: array of ICell): ICell; { priv }
      var
        v32: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v32:=A[0].V.Clone;
        H.Call('StdIO.print',[TextValue(#27#63#37#115#84),v32]);
      end;
      function p33(const A: array of ICell): ICell; { SetDou }
      var
        v34: ICell;
        v35: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v34:=A[0].V.Clone;
        v35:=ArcVector(Num(0),Num(10),Scalar('CHAR'));
        H.Call('Strings.Str0',[v35]);
        H.Call('Image.image',[v35,TextValue(#52#50#59#37#100),ArcBinary('DIV',v34,Num(20))]);
        p31([v35]);
        v24.V.Put(v34);
      end;
      function p36(const A: array of ICell): ICell; { SetHei }
      var
        v37: ICell;
        v38: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v37:=A[0].V.Clone;
        v38:=ArcVector(Num(0),Num(10),Scalar('CHAR'));
        H.Call('Strings.Str0',[v38]);
        H.Call('Image.image',[v38,TextValue(#52#49#59#37#100),v37]);
        p31([v38]);
        v25.V.Put(v37);
      end;
      function p39(const A: array of ICell): ICell; { FreeSound }
      begin
        Result:=nil;
        CheckCount(A,0);
        if ArcBinary('=',v27,v23).V.Truth then begin
          H.Call('StdIO.Show',[TextValue(#240#197#210#197#208#207#204#206#197#206#201#197#32#208#213#204#193#32#206#207#212#46)]);
          Builtin('HALT',[]);
        end;
        Builtin('INC',[v27]);
        Exit(Builtin('ADR',[v26.V.Item(ArcBinary('-',v27,Num(1)).V.N)]).V.Clone);
      end;
      function p40(const A: array of ICell): ICell; { ClearMem }
      begin
        Result:=nil;
        CheckCount(A,0);
        v27.V.Put(Num(0));
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v23:=Num(100);
      v24:=Scalar('INTEGER');
      v25:=Scalar('INTEGER');
      v26:=ArcVector(Num(0),ArcBinary('-',v23,Num(1)),ArcRecord(['note','next'],[ArcRecord(['dou','hei'],[Scalar('INTEGER'),Scalar('INTEGER')]),Scalar('ADDRESS')]));
      v27:=Scalar('INTEGER');
    end;
    function p41(const A: array of ICell): ICell; { SimplePlays }
      function p42(const A: array of ICell): ICell; { PlaySound }
      var
        v43: ICell;
        v44: ICell;
        v45: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v43:=A[0].V.Clone;
        v44:=Scalar('INTEGER');
        v45:=Scalar('INTEGER');
        H.Call('miscellanios.SetHei',[v43.V.Field('hei')]);
        if ArcUnary('NOT',v20).V.Truth then begin
          H.Call('miscellanios.SetDou',[v43.V.Field('dou')]);
          if ArcBinary('#',v43.V.Field('hei'),ArcBinary('+',CastTo(Scalar('INTEGER'),Builtin('MAX',[H.Lookup('Music.Notes')])),Num(1))).V.Truth then begin
            H.Call('StdIO.Bell',[]);
          end;
        end;
        v45.V.Put(H.Call('Scheduler.Ticker',[]));
        v44.V.Put(ArcBinary('+',v45,ArcBinary('DIV',v43.V.Field('dou'),Num(20))));
        repeat
          ExCheckpoint;
        until ArcBinary('>=',H.Call('Scheduler.Ticker',[]),v44).V.Truth;
      end;
      function p46(const A: array of ICell): ICell; { PlayAccord }
      var
        v47: ICell;
        v48: ICell;
        v49: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v47:=A[0].V.Clone;
        v48:=Scalar('ADDRESS');
        v49:=Scalar('INTEGER');
        H.Call('miscellanios.SetDou',[Num(0)]);
        H.Call('StdIO.Bell',[]);
        v49.V.Put(ArcBinary('+',H.Call('Scheduler.Ticker',[]),ArcBinary('DIV',v47.V.Field('dou'),Num(20))));
        repeat
          ExCheckpoint;
          v48.V.Put(v47.V.Field('list'));
          Builtin('ASSERT',[ArcBinary('#',v48,Scalar('ADDRESS'))]);
          while ArcBinary('#',v48.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth do begin
            ExCheckpoint;
            H.Call('miscellanios.SetHei',[v48.V.Deref.V.Field('note').V.Field('hei')]);
            H.Call('StdIO.Bell',[]);
            v48.V.Put(v48.V.Deref.V.Field('next'));
          end;
        until ArcBinary('>',H.Call('Scheduler.Ticker',[]),v49).V.Truth;
        H.Call('miscellanios.SetDou',[Num(20)]);
        H.Call('StdIO.Bell',[]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p50(const A: array of ICell): ICell; { Convertions }
      function p51(const A: array of ICell): ICell; { MakeSound }
      var
        v52: ICell;
        v53: ICell;
        v54: ICell;
        v55: ICell;
        v56: ICell;
        v57: ICell;
        v58: ICell;
        v59: ICell;
        v71: ICell;
        function p60(const A: array of ICell): ICell; { Infl }
        begin
          Result:=nil;
          CheckCount(A,0);
          if ArcBinary('#',v53.V.Item(v58.V.N),Character(0)).V.Truth then begin
            Builtin('INC',[v58]);
            Exit(v53.V.Item(ArcBinary('-',v58,Num(1)).V.N).V.Clone);
          end
          else begin
            Exit(v17.V.Item(v55.V.N).V.Clone);
          end;
        end;
        function p61(const A: array of ICell): ICell; { TakeHei }
        var
          v62: ICell;
          v63: ICell;
          v64: ICell;
        begin
          Result:=nil;
          CheckCount(A,3);
          v62:=A[0].V.Clone;
          v63:=A[1].V.Clone;
          v64:=A[2].V.Clone;
          if ArcBinary('=',v64,v1).V.Truth then begin
            Builtin('INC',[v62]);
          end
          else
          if ArcBinary('=',v64,v2).V.Truth then begin
            Builtin('DEC',[v62]);
          end;
          if ArcBinary('<',ArcBinary('+',v63,v18),Num(0)).V.Truth then begin
            Exit(H.Call('KRONOS.SHL',[v15.V.Item(v62.V.N),ArcUnary('-',ArcBinary('+',v63,v18))]).V.Clone);
          end
          else begin
            Exit(H.Call('KRONOS.SHR',[v15.V.Item(v62.V.N),ArcBinary('+',v63,v18)]).V.Clone);
          end;
        end;
        function p65(const A: array of ICell): ICell; { Div }
        var
          v66: ICell;
          v67: ICell;
        begin
          Result:=nil;
          CheckCount(A,2);
          v66:=A[0].V.Clone;
          v67:=A[1].V.Clone;
          if ArcBinary('<',v66,Num(0)).V.Truth then begin
            Exit(ArcBinary('-',ArcBinary('DIV',v66,v67),Num(1)).V.Clone);
          end
          else begin
            Exit(ArcBinary('DIV',v66,v67).V.Clone);
          end;
        end;
        function p68(const A: array of ICell): ICell; { Mod }
        var
          v69: ICell;
          v70: ICell;
        begin
          Result:=nil;
          CheckCount(A,2);
          v69:=A[0].V.Clone;
          v70:=A[1].V.Clone;
          if ArcBinary('<',v69,Num(0)).V.Truth then begin
            Exit(ArcBinary('+',ArcBinary('MOD',v69,v70),v70).V.Clone);
          end
          else begin
            Exit(ArcBinary('MOD',v69,v70).V.Clone);
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,2);
        v52:=A[0];
        v53:=A[1].V.Clone;
        v54:=Scalar('INTEGER');
        v55:=Scalar('INTEGER');
        v56:=Scalar('INTEGER');
        v57:=Scalar('INTEGER');
        v58:=Scalar('INTEGER');
        v59:=Scalar('CHAR');
        v71:=Scalar('INTEGER');
        v58.V.Put(Num(0));
        if ArcBinary('=',v53.V.Item(v58.V.N),v4).V.Truth then begin
          v52.V.Field('hei').V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),Builtin('MAX',[H.Lookup('Music.Notes')])),Num(1)));
          v52.V.Field('dou').V.Put(ArcBinary('DIV',v21,v19));
          Exit;
        end;
        v71.V.Put(H.Call('Image.PeekNum',[v53,v58,v55]));
        if ArcBinary('<',v71,Num(0)).V.Truth then begin
          H.Call('StdIO.Show',[v53]);
          H.Call('StdIO.Show',[TextValue(#239#214#201#196#193#204#211#209#32#35#32#204#201#206#197#202#203#201#46)]);
          Builtin('HALT',[Num(1)]);
        end
        else begin
          v58.V.Put(v71);
        end;
        if ArcBinary('<',v55,Num(0)).V.Truth then begin
          Builtin('INC',[v55]);
        end;
        v55.V.Put(ArcBinary('*',v55,Num(2)));
        if ArcBinary('=',v53.V.Item(v58.V.N),v6).V.Truth then begin
          Builtin('INC',[v55]);
          Builtin('INC',[v58]);
        end;
        v56.V.Put(v16.V.Item(p68([v55,Num(7)]).V.N));
        v56.V.Put(ArcBinary('+',v56,ArcBinary('*',Num(12),p65([v55,Num(7)]))));
        v57.V.Put(p65([v56,Num(12)]));
        v54.V.Put(p68([v56,Num(12)]));
        v59.V.Put(p60([]));
        v52.V.Field('hei').V.Put(p61([v54,v57,v59]));
        v52.V.Field('dou').V.Put(ArcBinary('DIV',v21,v19));
        Builtin('ASSERT',[ArcBinary('=',v53.V.Item(v58.V.N),Character(0))]);
      end;
      function p72(const A: array of ICell): ICell; { NoteSound }
      var
        v73: ICell;
        v74: ICell;
        v75: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v73:=A[0].V.Clone;
        v74:=A[1];
        v75:=Scalar('INTEGER');
        v74.V.Field('dou').V.Put(v73.V.Field('dou'));
        v75.V.Put(v15.V.Item(CastTo(Scalar('INTEGER'),v73.V.Field('note')).V.N));
        if ArcBinary('<',v73.V.Field('oct'),Num(0)).V.Truth then begin
          v74.V.Field('hei').V.Put(H.Call('KRONOS.SHL',[v75,ArcUnary('-',v73.V.Field('oct'))]));
        end
        else begin
          v74.V.Field('hei').V.Put(H.Call('KRONOS.SHR',[v75,v73.V.Field('oct')]));
        end;
      end;
      function p76(const A: array of ICell): ICell; { PackNote }
      var
        v77: ICell;
        v78: ICell;
        v79: ICell;
        v80: ICell;
      begin
        Result:=nil;
        CheckCount(A,4);
        v77:=A[0];
        v78:=A[1].V.Clone;
        v79:=A[2].V.Clone;
        v80:=A[3].V.Clone;
        v77.V.Field('dou').V.Put(v80);
        v77.V.Field('note').V.Put(v78);
        v77.V.Field('oct').V.Put(v79);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p81(const A: array of ICell): ICell; { Scan }
    var
      v82: ICell;
      v83: ICell;
      v92: ICell;
      function p84(const A: array of ICell): ICell; { Errors }
        function p85(const A: array of ICell): ICell; { ShowErr }
        var
          v86: ICell;
        begin
          Result:=nil;
          CheckCount(A,0);
          v86:=Scalar('INTEGER');
          H.Call('StdIO.WriteLn',[]);
          H.Call('StdIO.Show',[v82]);
          v86.V.Put(v83);
          while ArcBinary('>',v86,Num(0)).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v86]);
            H.Call('StdIO.Write',[TextValue(#95)]);
          end;
          H.Call('StdIO.Show',[TextValue(#94)]);
        end;
        function p87(const A: array of ICell): ICell; { Err }
        var
          v88: ICell;
          tmp89: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v88:=A[0].V.Clone;
          p85([]);
          tmp89 := v88.V.Clone;
          if Matches(tmp89,Num(0),nil) then begin
            H.Call('StdIO.Show',[TextValue(#207#214#201#196#193#204#211#209#32#206#207#205#197#210#32#207#203#212#193#215#217)]);
          end else
          if Matches(tmp89,Num(1),nil) then begin
            H.Call('StdIO.Show',[TextValue(#196#207#204#214#206#193#32#194#217#212#216#32#196#204#201#212#197#204#216#206#207#211#212#216#32#195#197#204#207#202#32#206#207#212#217)]);
          end else
          if Matches(tmp89,Num(2),nil) then begin
            H.Call('StdIO.Show',[TextValue(#207#214#201#196#193#204#211#209#32#206#207#205#197#210#32#207#203#212#193#215#217)]);
          end else
          if Matches(tmp89,Num(3),nil) then begin
            H.Call('StdIO.Show',[TextValue(#207#214#201#196#193#204#193#211#216#32#196#204#201#212#197#204#216#206#207#211#212#216)]);
          end else
          if Matches(tmp89,Num(5),nil) then begin
            H.Call('StdIO.Show',[TextValue(#211#204#201#221#203#207#205#32#196#204#201#206#206#193#209#32#211#212#210#207#203#193)]);
          end else
          begin
            H.Call('StdIO.print',[TextValue(#207#219#201#194#203#193#32#206#207#205#197#210#32#37#100#92#110),v88]);
            Builtin('HALT',[Num(1)]);
          end;
          Builtin('HALT',[]);
        end;
        function p90(const A: array of ICell): ICell; { Expc }
        var
          v91: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v91:=A[0].V.Clone;
          if ArcBinary('#',v82.V.Item(v83.V.N),v91).V.Truth then begin
            p85([]);
            H.Call('StdIO.print',[TextValue(#207#214#201#196#193#204#211#209#32#211#201#205#215#207#204#32#37#99#92#110),v91]);
            Builtin('HALT',[]);
          end
          else begin
            Builtin('INC',[v83]);
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,0);
      end;
      function p93(const A: array of ICell): ICell; { NewString }
      var
        v94: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v94:=A[0];
        if ArcBinary('>',Builtin('HIGH',[v94]),Builtin('HIGH',[v82])).V.Truth then begin
          H.Call('Music.Err',[Num(5)]);
        end
        else begin
          v82.V.Put(v94);
          v83.V.Put(Num(0));
        end;
      end;
      function p95(const A: array of ICell): ICell; { Skip }
      var
        v96: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v96:=Scalar('CHAR');
        v96.V.Put(v82.V.Item(v83.V.N));
        while Bool(Bool(Bool(ArcBinary('=',v96,TextValue(#32)).V.Truth or ArcBinary('=',v96,v10).V.Truth).V.Truth or ArcBinary('=',v96,v11).V.Truth).V.Truth or ArcBinary('=',v96,v12).V.Truth).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('=',v96,v10).V.Truth then begin
            if ArcUnary('NOT',v20).V.Truth then begin
              H.Call('Music.SetDou',[Num(0)]);
              H.Call('StdIO.Bell',[]);
              v20.V.Put(Bool(True));
            end;
          end
          else
          if ArcBinary('=',v96,v11).V.Truth then begin
            if ArcUnary('NOT',v20).V.Truth then begin
              H.Call('Music.SetDou',[Num(0)]);
              H.Call('StdIO.Bell',[]);
              v20.V.Put(Bool(True));
              v92.V.Put(Bool(True));
            end;
          end
          else
          if ArcBinary('=',v96,v12).V.Truth then begin
            if v20.V.Truth then begin
              H.Call('Music.SetDou',[Num(20)]);
              H.Call('StdIO.Bell',[]);
              v20.V.Put(Bool(False));
              v92.V.Put(Bool(False));
            end;
          end;
          Builtin('INC',[v83]);
          v96.V.Put(v82.V.Item(v83.V.N));
        end;
        if ArcUnary('NOT',v92).V.Truth then begin
          if v20.V.Truth then begin
            H.Call('Music.SetDou',[Num(20)]);
            H.Call('StdIO.Bell',[]);
          end;
        end;
      end;
      function p97(const A: array of ICell): ICell; { ChangeOct }
      var
        v98: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v98:=Scalar('INTEGER');
        H.Call('Music.Expc',[v8]);
        v98.V.Put(H.Call('Image.PeekNum',[v82,v83,v18]));
        if ArcBinary('<',v98,Num(0)).V.Truth then begin
          H.Call('Music.Err',[Num(0)]);
        end
        else begin
          v83.V.Put(v98);
        end;
        H.Call('Music.Expc',[v9]);
      end;
      function p99(const A: array of ICell): ICell; { SetUnit }
      var
        v100: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v100:=Scalar('INTEGER');
        if ArcBinary('#',v82.V.Item(v83.V.N),TextValue(#47)).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end
        else begin
          Builtin('INC',[v83]);
        end;
        v100.V.Put(H.Call('Image.PeekNum',[v82,v83,v21]));
        if ArcBinary('<',v100,Num(0)).V.Truth then begin
          H.Call('Music.Err',[Num(1)]);
        end
        else begin
          v83.V.Put(v100);
        end;
        H.Call('Music.Expc',[TextValue(#47)]);
        Exit(Bool(True).V.Clone);
      end;
      function p101(const A: array of ICell): ICell; { SetFixed }
      var
        v102: ICell;
        v103: ICell;
        v104: ICell;
        v105: ICell;
        v106: ICell;
        v107: ICell;
        tmp108: Integer;
        tmp109: Integer;
        tmp110: Integer;
        tmp111: Integer;
        tmp112: Integer;
        tmp113: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v102:=Scalar('CHAR');
        v103:=Scalar('INTEGER');
        v104:=Scalar('INTEGER');
        v105:=Scalar('INTEGER');
        v106:=Scalar('INTEGER');
        v107:=Scalar('INTEGER');
        if ArcBinary('#',v82.V.Item(v83.V.N),v3).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end
        else begin
          Builtin('INC',[v83]);
        end;
        v102.V.Put(v82.V.Item(v83.V.N));
        Builtin('INC',[v83]);
        v103.V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),v82.V.Item(v83.V.N)),CastTo(Scalar('INTEGER'),TextValue(#48))));
        Builtin('INC',[v83]);
        if Bool(Bool(Bool(ArcBinary('#',v102,v1).V.Truth and ArcBinary('#',v102,v2).V.Truth).V.Truth or ArcUnary('NOT',ArcBinary('IN',v103,AddRange(Scalar('BITSET'),Num(0),Num(7)))).V.Truth).V.Truth or ArcBinary('#',v82.V.Item(v83.V.N),v3).V.Truth).V.Truth then begin
          Builtin('ASSERT',[Bool(False)]);
        end;
        v106.V.Put(v13);
        tmp108 := v14.V.N;
        tmp109 := Num(1).V.N;
        while InLoop(v106,tmp108,tmp109) do begin
          ExCheckpoint;
          v17.V.Item(v106.V.N).V.Put(v7);
          Advance(v106,tmp109);
        end;
        if ArcBinary('=',v102,v1).V.Truth then begin
          v105.V.Put(Num(4));
          v104.V.Put(ArcBinary('-',Num(3),ArcBinary('*',ArcBinary('DIV',ArcBinary('-',Num(3),v13),Num(7)),Num(7))));
        end
        else begin
          v105.V.Put(Num(3));
          v104.V.Put(ArcBinary('-',Num(6),ArcBinary('*',ArcBinary('DIV',ArcBinary('-',Num(6),v13),Num(7)),Num(7))));
        end;
        v106.V.Put(Num(0));
        tmp110 := ArcBinary('-',v103,Num(1)).V.N;
        tmp111 := Num(1).V.N;
        while InLoop(v106,tmp110,tmp111) do begin
          ExCheckpoint;
          v107.V.Put(ArcBinary('+',v104,ArcBinary('MOD',ArcBinary('*',v105,v106),Num(7))));
          tmp112 := v14.V.N;
          tmp113 := Num(7).V.N;
          while InLoop(v107,tmp112,tmp113) do begin
            ExCheckpoint;
            v17.V.Item(v107.V.N).V.Put(v102);
            Advance(v107,tmp113);
          end;
          Advance(v106,tmp111);
        end;
        Exit(Bool(True).V.Clone);
      end;
      function p114(const A: array of ICell): ICell; { GetSound }
      var
        v115: ICell;
        v116: ICell;
        v117: ICell;
        v118: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v115:=A[0];
        v116:=ArcVector(Num(0),Num(80),Scalar('CHAR'));
        v117:=Scalar('INTEGER');
        v118:=Scalar('CHAR');
        v117.V.Put(Num(0));
        v118.V.Put(v82.V.Item(v83.V.N));
        while Bool(Bool(Bool(ArcBinary('#',v118,TextValue(#32)).V.Truth and ArcBinary('#',v118,TextValue(#41)).V.Truth).V.Truth and ArcBinary('#',v118,TextValue(#93)).V.Truth).V.Truth and ArcBinary('#',v118,TextValue(#95)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v116.V.Item(v117.V.N).V.Put(v118);
          Builtin('INC',[v117]);
          Builtin('INC',[v83]);
          v118.V.Put(v82.V.Item(v83.V.N));
        end;
        v116.V.Item(v117.V.N).V.Put(Character(0));
        H.Call('Music.MakeSound',[v115,v116]);
      end;
      function p119(const A: array of ICell): ICell; { MakeAccord }
      var
        v120: ICell;
        v121: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v120:=A[0];
        v121:=Scalar('ADDRESS');
        H.Call('Music.Expc',[TextValue(#91)]);
        v120.V.Field('dou').V.Put(ArcBinary('DIV',v21,v19));
        v120.V.Field('list').V.Put(Scalar('ADDRESS'));
        p95([]);
        while ArcBinary('#',v82.V.Item(v83.V.N),TextValue(#93)).V.Truth do begin
          ExCheckpoint;
          v121.V.Put(H.Call('Music.FreeSound',[]));
          p114([v121.V.Deref.V.Field('note')]);
          StoreValue(v121.V.Deref.V.Field('next'),v120.V.Field('list'));
          v120.V.Field('list').V.Put(v121);
          p95([]);
        end;
        Builtin('INC',[v83]);
      end;
      function p122(const A: array of ICell): ICell; { PlayString }
      var
        v123: ICell;
        v124: ICell;
        v125: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v123:=Scalar('INTEGER');
        v124:=ArcRecord(['dou','list'],[Scalar('INTEGER'),Scalar('ADDRESS')]);
        v125:=ArcRecord(['dou','hei'],[Scalar('INTEGER'),Scalar('INTEGER')]);
        p95([]);
        if Bool(p99([]).V.Truth or p101([]).V.Truth).V.Truth then begin
          Exit;
        end;
        while ArcBinary('#',v82.V.Item(v83.V.N),Character(0)).V.Truth do begin
          ExCheckpoint;
          p95([]);
          if ArcBinary('=',v82.V.Item(v83.V.N),v8).V.Truth then begin
            p97([]);
            p95([]);
          end;
          if ArcBinary('=',v82.V.Item(v83.V.N),Character(0)).V.Truth then begin
            Exit;
          end;
          v123.V.Put(H.Call('Image.PeekNum',[v82,v83,v19]));
          if ArcBinary('<',v123,Num(0)).V.Truth then begin
            H.Call('Music.Err',[Num(3)]);
          end
          else begin
            v83.V.Put(v123);
          end;
          H.Call('Music.Expc',[TextValue(#40)]);
          p95([]);
          while ArcBinary('#',v82.V.Item(v83.V.N),TextValue(#41)).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('=',v82.V.Item(v83.V.N),v8).V.Truth then begin
              p97([]);
              p95([]);
            end;
            if ArcBinary('=',v82.V.Item(v83.V.N),TextValue(#91)).V.Truth then begin
              p119([v124]);
              H.Call('Music.PlayAccord',[v124]);
              H.Call('Music.ClearMem',[]);
            end
            else begin
              p114([v125]);
              H.Call('Music.PlaySound',[v125]);
            end;
            p95([]);
          end;
          Builtin('INC',[v83]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v82:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v83:=Scalar('INTEGER');
      p84([]);
      v92:=Scalar('BOOLEAN');
    end;
    function p126(const A: array of ICell): ICell; { PlayNote }
    var
      v127: ICell;
      v128: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v127:=A[0].V.Clone;
      v128:=ArcRecord(['dou','hei'],[Scalar('INTEGER'),Scalar('INTEGER')]);
      if ArcBinary('=',v127.V.Field('note'),H.Lookup('Music.none')).V.Truth then begin
        Exit;
      end;
      H.Call('Music.NoteSound',[v127,v128]);
      H.Call('Music.PlaySound',[v128]);
    end;
    function p129(const A: array of ICell): ICell; { PlayString }
    var
      v130: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v130:=A[0];
      Callback(@p81).V.Field('NewString').V.Invoke([v130]).V.Invoke([]);
      Callback(@p81).V.Field('PlayString').V.Invoke([]);
    end;
    function p131(const A: array of ICell): ICell; { PlayFile }
    var
      v132: ICell;
      v133: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v132:=A[0].V.Clone;
      v133:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      while ArcBinary('>',H.Call('StdIO.GetS',[v132,v133]),Num(0)).V.Truth do begin
        ExCheckpoint;
        p129([v133]);
      end;
      if v20.V.Truth then begin
        H.Call('Music.SetDou',[Num(20)]);
        H.Call('StdIO.Write',[Character(7)]);
      end;
    end;
    function p134(const A: array of ICell): ICell; { InitPiano }
    var
      v135: ICell;
      tmp136: Integer;
      tmp137: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v135:=Scalar('INTEGER');
      H.Lookup('Music.CurrDou').V.Put(Scalar('ADDRESS'));
      H.Lookup('Music.CurrHei').V.Put(Scalar('ADDRESS'));
      v135.V.Put(v13);
      tmp136 := v14.V.N;
      tmp137 := Num(1).V.N;
      while InLoop(v135,tmp136,tmp137) do begin
        ExCheckpoint;
        v17.V.Item(v135.V.N).V.Put(v7);
        Advance(v135,tmp137);
      end;
      v18.V.Put(Num(0));
      v21.V.Put(Num(1000));
      H.Call('Music.ClearMem',[]);
      v20.V.Put(Bool(False));
      v15.V.Item(ArcUnary('-',Num(1)).V.N).V.Put(Num(8098));
      v15.V.Item(Num(0).V.N).V.Put(Num(7643));
      v15.V.Item(Num(1).V.N).V.Put(Num(7214));
      v15.V.Item(Num(2).V.N).V.Put(Num(6809));
      v15.V.Item(Num(3).V.N).V.Put(Num(6427));
      v15.V.Item(Num(4).V.N).V.Put(Num(6066));
      v15.V.Item(Num(5).V.N).V.Put(Num(5726));
      v15.V.Item(Num(6).V.N).V.Put(Num(5404));
      v15.V.Item(Num(7).V.N).V.Put(Num(5101));
      v15.V.Item(Num(8).V.N).V.Put(Num(4815));
      v15.V.Item(Num(9).V.N).V.Put(Num(4545));
      v15.V.Item(Num(10).V.N).V.Put(Num(4289));
      v15.V.Item(Num(11).V.N).V.Put(Num(4049));
      v15.V.Item(Num(12).V.N).V.Put(Num(3822));
      v16.V.Item(Num(0).V.N).V.Put(Num(0));
      v16.V.Item(Num(1).V.N).V.Put(Num(2));
      v16.V.Item(Num(2).V.N).V.Put(Num(4));
      v16.V.Item(Num(3).V.N).V.Put(Num(5));
      v16.V.Item(Num(4).V.N).V.Put(Num(7));
      v16.V.Item(Num(5).V.N).V.Put(Num(9));
      v16.V.Item(Num(6).V.N).V.Put(Num(11));
    end;
  begin
    Result:=nil;
    v1:=TextValue(#35);
    v2:=TextValue(#98);
    v3:=TextValue(#64);
    v4:=TextValue(#80);
    v5:=TextValue(#124);
    v6:=TextValue(#39);
    v7:=TextValue(#37);
    v8:=TextValue(#123);
    v9:=TextValue(#125);
    v10:=TextValue(#95);
    v11:=TextValue(#60);
    v12:=TextValue(#62);
    v13:=ArcUnary('-',Num(20));
    v14:=Num(40);
    v15:=ArcVector(ArcUnary('-',Num(1)),Num(12),Scalar('INTEGER'));
    v16:=ArcVector(Num(0),Num(6),Scalar('INTEGER'));
    v17:=ArcVector(v13,v14,Scalar('CHAR'));
    v18:=Scalar('INTEGER');
    v19:=Scalar('INTEGER');
    v20:=Scalar('BOOLEAN');
    v21:=Scalar('INTEGER');
    p22([]);
    p41([]);
    p50([]);
    p81([]);
    p134([]);
    if Entry='miscellanios' then Exit(p22(Args));
    if Entry='SimplePlays' then Exit(p41(Args));
    if Entry='Convertions' then Exit(p50(Args));
    if Entry='Scan' then Exit(p81(Args));
    if Entry='PlayNote' then Exit(p126(Args));
    if Entry='PlayString' then Exit(p129(Args));
    if Entry='PlayFile' then Exit(p131(Args));
    if Entry='InitPiano' then Exit(p134(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Image.PeekNum']);
  H.Require(['Image.image']);
  H.Require(['KRONOS.SHL']);
  H.Require(['KRONOS.SHR']);
  H.Require(['Music.ClearMem']);
  H.Require(['Music.CurrDou']);
  H.Require(['Music.CurrHei']);
  H.Require(['Music.Err']);
  H.Require(['Music.Expc']);
  H.Require(['Music.FreeSound']);
  H.Require(['Music.ListRec']);
  H.Require(['Music.MakeSound']);
  H.Require(['Music.Note']);
  H.Require(['Music.NoteSound']);
  H.Require(['Music.Notes']);
  H.Require(['Music.PlayAccord']);
  H.Require(['Music.PlaySound']);
  H.Require(['Music.SetDou']);
  H.Require(['Music.none']);
  H.Require(['Scheduler.Ticker']);
  H.Require(['StdIO.Bell']);
  H.Require(['StdIO.GetS']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.Why?']);
  H.Require(['StdIO.Write']);
  H.Require(['StdIO.WriteLn']);
  H.Require(['StdIO.print']);
  H.Require(['Strings.Str0']);
  H.Require(['miscellanios.SetDou']);
  H.Require(['miscellanios.SetHei']);
  Result:=Main([]);
end;
end.

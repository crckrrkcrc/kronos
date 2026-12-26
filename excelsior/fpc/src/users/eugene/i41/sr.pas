unit sr;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { sr }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    v53: ICell;
    v72: ICell;
    function p9(const A: array of ICell): ICell; { out }
    var
      v10: ICell;
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v10:=A[0].V.Clone;
      v11:=A[1].V.Clone;
      Result:=H.Call('sr.CODE.out.3bb4221452',A);
    end;
    function p12(const A: array of ICell): ICell; { inp }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
      Result:=H.Call('sr.CODE.inp.c9a459984f',A);
    end;
    function p14(const A: array of ICell): ICell; { TRANSFER }
    var
      v15: ICell;
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v15:=A[0];
      v16:=A[1];
      Result:=H.Call('sr.CODE.TRANSFER.44a41caa8b',A);
    end;
    function p17(const A: array of ICell): ICell; { SETM }
    var
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v18:=A[0].V.Clone;
      Result:=H.Call('sr.CODE.SETM.f6f1f148ad',A);
    end;
    function p19(const A: array of ICell): ICell; { GETM }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('sr.CODE.GETM.30891d1675',A);
    end;
    function p20(const A: array of ICell): ICell; { TR }
    var
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0];
      Result:=H.Call('sr.CODE.TR.74aaf5abcb',A);
    end;
    function p22(const A: array of ICell): ICell; { set_rate }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      tmp27: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v23:=A[0].V.Clone;
      v24:=A[1].V.Clone;
      v25:=Scalar('INTEGER');
      v26:=Scalar('INTEGER');
      if ArcBinary('=',v24,Num(19200)).V.Truth then begin
        v26.V.Put(Num(64));
      end
      else
      if ArcBinary('=',v24,Num(9600)).V.Truth then begin
        v26.V.Put(Num(8));
      end
      else
      if ArcBinary('=',v24,Num(4800)).V.Truth then begin
        v26.V.Put(Num(16));
      end
      else
      if ArcBinary('=',v24,Num(2400)).V.Truth then begin
        v26.V.Put(Num(32));
      end
      else
      if ArcBinary('=',v24,Num(1200)).V.Truth then begin
        v26.V.Put(Num(64));
      end
      else
      if ArcBinary('=',v24,Num(600)).V.Truth then begin
        v26.V.Put(Num(128));
      end
      else
      if ArcBinary('=',v24,Num(300)).V.Truth then begin
        v26.V.Put(Num(64));
      end
      else
      if ArcBinary('=',v24,Num(150)).V.Truth then begin
        v26.V.Put(Num(128));
      end
      else begin
        Exit;
      end;
      tmp27 := v23.V.Clone;
      if Matches(tmp27,Num(0),nil) then begin
        p9([ArcBinary('<<',Num(251),Num(30)),AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil),Num(4),nil),Num(5),nil)]);
        p9([ArcBinary('<<',Num(248),Num(30)),v26]);
        p9([ArcBinary('<<',Num(248),Num(30)),Num(0)]);
      end else
      if Matches(tmp27,Num(1),nil) then begin
        p9([ArcBinary('<<',Num(251),Num(30)),AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil),Num(4),nil),Num(5),nil),Num(6),nil)]);
        p9([ArcBinary('<<',Num(249),Num(30)),v26]);
        p9([ArcBinary('<<',Num(249),Num(30)),Num(0)]);
      end else
      if Matches(tmp27,Num(2),nil) then begin
        p9([ArcBinary('<<',Num(251),Num(30)),AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil),Num(4),nil),Num(5),nil),Num(7),nil)]);
        p9([ArcBinary('<<',Num(250),Num(30)),v26]);
        p9([ArcBinary('<<',Num(250),Num(30)),Num(0)]);
      end else
      if Matches(tmp27,Num(3),nil) then begin
        p9([ArcBinary('<<',Num(255),Num(30)),AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil),Num(4),nil),Num(5),nil),Num(7),nil)]);
        p9([ArcBinary('<<',Num(254),Num(30)),v26]);
        p9([ArcBinary('<<',Num(254),Num(30)),Num(0)]);
      end else
      begin
        Exit;
      end;
      v25.V.Put(ArcBinary('+',v2,ArcBinary('*',v23,Num(2))));
      p9([ArcBinary('<<',v25,Num(30)),Scalar('BITSET')]);
      p9([ArcBinary('<<',v25,Num(30)),Scalar('BITSET')]);
      p9([ArcBinary('<<',v25,Num(30)),Scalar('BITSET')]);
      p9([ArcBinary('<<',v25,Num(30)),Scalar('BITSET')]);
      p9([ArcBinary('<<',v25,Num(30)),AddRange(Scalar('BITSET'),Num(6),nil)]);
      if ArcBinary('>',v24,Num(9600)).V.Truth then begin
        p9([ArcBinary('<<',v25,Num(30)),AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil),Num(3),nil),Num(4),nil),Num(6),nil),Num(7),nil)]);
      end
      else
      if ArcBinary('>=',v24,Num(600)).V.Truth then begin
        p9([ArcBinary('<<',v25,Num(30)),AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil),Num(3),nil),Num(4),nil),Num(6),nil),Num(7),nil)]);
      end
      else begin
        p9([ArcBinary('<<',v25,Num(30)),AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),Num(2),nil),Num(3),nil),Num(4),nil),Num(6),nil),Num(7),nil)]);
      end;
      p9([ArcBinary('<<',v25,Num(30)),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil)]);
    end;
    function p28(const A: array of ICell): ICell; { stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      p9([ArcBinary('<<',Num(253),Num(30)),AddRange(Scalar('BITSET'),Num(0),Num(7))]);
      p9([ArcBinary('<<',v2,Num(30)),AddRange(Scalar('BITSET'),Num(6),nil)]);
      p9([ArcBinary('<<',ArcBinary('+',v2,Num(2)),Num(30)),AddRange(Scalar('BITSET'),Num(6),nil)]);
      p9([ArcBinary('<<',ArcBinary('+',v2,Num(4)),Num(30)),AddRange(Scalar('BITSET'),Num(6),nil)]);
      p9([ArcBinary('<<',ArcBinary('+',v2,Num(6)),Num(30)),AddRange(Scalar('BITSET'),Num(6),nil)]);
      if H.Call('FsDrv.RemDriver',[TextValue(#108#112)]).V.Truth then begin
      end;
    end;
    function p29(const A: array of ICell): ICell; { ipt_proc }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      tmp34: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v30:=Scalar('BITSET');
      v31:=Scalar('INTEGER');
      v32:=Scalar('INTEGER');
      v33:=Scalar('CHAR');
      while True do begin
        ExCheckpoint;
        p9([ArcBinary('<<',Num(252),Num(30)),AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil)]);
        v30.V.Put(CastTo(Scalar('BITSET'),p12([ArcBinary('<<',Num(252),Num(30))])));
        if ArcBinary('IN',Num(7),v30).V.Truth then begin
          v31.V.Put(ArcBinary('>>',CastTo(Scalar('INTEGER'),ArcBinary('*',v30,AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil))),Num(1)));
          tmp34:=v8.V.Item(v31.V.N);
          if ArcBinary('IN',Num(0),v30).V.Truth then begin
            if ArcBinary('#',ArcField(H,[tmp34],'o_sinp','sr.o_sinp'),ArcField(H,[tmp34],'o_sout','sr.o_sout')).V.Truth then begin
              p9([ArcBinary('<<',ArcBinary('+',v3,ArcBinary('*',v31,Num(2))),Num(30)),ArcField(H,[tmp34],'o_seq','sr.o_seq').V.Item(ArcField(H,[tmp34],'o_sout','sr.o_sout').V.N)]);
              ArcField(H,[tmp34],'o_sout','sr.o_sout').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp34],'o_sout','sr.o_sout'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp34],'o_seq','sr.o_seq')]),Num(1))));
            end
            else
            if Bool(ArcUnary('NOT',ArcField(H,[tmp34],'tx_off','sr.tx_off')).V.Truth and ArcBinary('#',ArcField(H,[tmp34],'o_out','sr.o_out'),ArcField(H,[tmp34],'o_inp','sr.o_inp')).V.Truth).V.Truth then begin
              v33.V.Put(ArcField(H,[tmp34],'o_buf','sr.o_buf').V.Item(ArcField(H,[tmp34],'o_out','sr.o_out').V.N));
              p9([ArcBinary('<<',ArcBinary('+',v3,ArcBinary('*',v31,Num(2))),Num(30)),v33]);
              ArcField(H,[tmp34],'o_out','sr.o_out').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp34],'o_out','sr.o_out'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp34],'o_buf','sr.o_buf')]),Num(1))));
              if ArcBinary('#',ArcField(H,[tmp34],'o_sig','sr.o_sig'),v4).V.Truth then begin
                H.Call('Scheduler.Send',[ArcField(H,[tmp34],'o_sig','sr.o_sig')]);
              end;
              if Bool(ArcBinary('=',v33,Character(17)).V.Truth and ArcField(H,[tmp34],'rx_off','sr.rx_off').V.Truth).V.Truth then begin
                ArcField(H,[tmp34],'o_seq','sr.o_seq').V.Item(ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.N).V.Put(Character(17));
                ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp34],'o_sinp','sr.o_sinp'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp34],'o_seq','sr.o_seq')]),Num(1))));
                ArcField(H,[tmp34],'o_seq','sr.o_seq').V.Item(ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.N).V.Put(Character(19));
                ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp34],'o_sinp','sr.o_sinp'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp34],'o_seq','sr.o_seq')]),Num(1))));
              end
              else
              if Bool(ArcBinary('=',v33,Character(19)).V.Truth and ArcUnary('NOT',ArcField(H,[tmp34],'rx_off','sr.rx_off')).V.Truth).V.Truth then begin
                ArcField(H,[tmp34],'o_seq','sr.o_seq').V.Item(ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.N).V.Put(Character(19));
                ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp34],'o_sinp','sr.o_sinp'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp34],'o_seq','sr.o_seq')]),Num(1))));
                ArcField(H,[tmp34],'o_seq','sr.o_seq').V.Item(ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.N).V.Put(Character(17));
                ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp34],'o_sinp','sr.o_sinp'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp34],'o_seq','sr.o_seq')]),Num(1))));
              end;
            end
            else begin
              ArcField(H,[tmp34],'tx_empty','sr.tx_empty').V.Put(Bool(True));
              p9([ArcBinary('<<',ArcBinary('+',v2,ArcBinary('*',v31,Num(2))),Num(30)),AddRange(Scalar('BITSET'),Num(2),nil)]);
            end;
          end
          else begin
            v33.V.Put(p12([ArcBinary('<<',ArcBinary('+',v3,ArcBinary('*',v31,Num(2))),Num(30))]));
            if Bool(ArcBinary('=',v33,Character(19)).V.Truth and ArcUnary('NOT',ArcField(H,[tmp34],'tx_off','sr.tx_off')).V.Truth).V.Truth then begin
              ArcField(H,[tmp34],'tx_off','sr.tx_off').V.Put(Bool(True));
            end
            else
            if Bool(ArcBinary('=',v33,Character(17)).V.Truth and ArcField(H,[tmp34],'tx_off','sr.tx_off').V.Truth).V.Truth then begin
              ArcField(H,[tmp34],'tx_off','sr.tx_off').V.Put(Bool(False));
              if p20([ArcField(H,[tmp34],'tx_empty','sr.tx_empty')]).V.Truth then begin
                p9([ArcBinary('<<',ArcBinary('+',v2,ArcBinary('*',v31,Num(2))),Num(30)),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil)]);
              end;
            end
            else begin
              v32.V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp34],'i_inp','sr.i_inp'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp34],'i_buf','sr.i_buf')]),Num(1))));
              if ArcBinary('#',v32,ArcField(H,[tmp34],'i_out','sr.i_out')).V.Truth then begin
                ArcField(H,[tmp34],'i_buf','sr.i_buf').V.Item(ArcField(H,[tmp34],'i_inp','sr.i_inp').V.N).V.Put(v33);
                ArcField(H,[tmp34],'i_inp','sr.i_inp').V.Put(v32);
                Builtin('INC',[ArcField(H,[tmp34],'i_cnt','sr.i_cnt')]);
              end;
              if ArcBinary('#',ArcField(H,[tmp34],'i_sig','sr.i_sig'),v4).V.Truth then begin
                H.Call('Scheduler.Send',[ArcField(H,[tmp34],'i_sig','sr.i_sig')]);
              end;
              if Bool(ArcBinary('>',ArcField(H,[tmp34],'i_cnt','sr.i_cnt'),ArcBinary('-',Builtin('HIGH',[ArcField(H,[tmp34],'i_buf','sr.i_buf')]),Num(32))).V.Truth and ArcUnary('NOT',ArcField(H,[tmp34],'rx_off','sr.rx_off')).V.Truth).V.Truth then begin
                ArcField(H,[tmp34],'rx_off','sr.rx_off').V.Put(Bool(True));
                ArcField(H,[tmp34],'o_seq','sr.o_seq').V.Item(ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.N).V.Put(Character(19));
                ArcField(H,[tmp34],'o_sinp','sr.o_sinp').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp34],'o_sinp','sr.o_sinp'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp34],'o_seq','sr.o_seq')]),Num(1))));
                if p20([ArcField(H,[tmp34],'tx_empty','sr.tx_empty')]).V.Truth then begin
                  p9([ArcBinary('<<',ArcBinary('+',v2,ArcBinary('*',v31,Num(2))),Num(30)),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil)]);
                end;
              end;
            end;
          end;
          p9([ArcBinary('<<',Num(252),Num(30)),AddRange(Scalar('BITSET'),Num(5),nil)]);
        end
        else begin
        end;
        p14([v5,v6]);
      end;
    end;
    function p35(const A: array of ICell): ICell; { init }
    var
      v36: ICell;
      v37: ICell;
      v38: ICell;
      tmp39: Integer;
      tmp40: Integer;
      tmp41: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v36:=Scalar('BITSET');
      v37:=Scalar('INTEGER');
      v38:=Scalar('ADDRESS');
      v36.V.Put(p19([]));
      p17([ArcBinary('-',v36,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      H.Call('Resource.Final',[Callback(@p28)]);
      p9([ArcBinary('<<',Num(252),Num(30)),AddRange(Scalar('BITSET'),Num(4),nil)]);
      p9([ArcBinary('<<',Num(253),Num(30)),Scalar('BITSET')]);
      p9([ArcBinary('<<',Num(253),Num(30)),Scalar('BITSET')]);
      p9([ArcBinary('<<',Num(253),Num(30)),Scalar('BITSET')]);
      H.Call('Scheduler.new_process',[Callback(@p29),Builtin('ADR',[v7]),Builtin('SIZE',[v7]),v5]);
      v38.V.Put(ArcBinary('*',v1,Num(2)));
      StoreValue(v38.V.Deref,v5);
      v38.V.Put(ArcBinary('+',v38,Num(1)));
      StoreValue(v38.V.Deref,Builtin('ADR',[v6]));
      v37.V.Put(Num(0));
      tmp39 := Builtin('HIGH',[v8]).V.N;
      tmp40 := Num(1).V.N;
      while InLoop(v37,tmp39,tmp40) do begin
        ExCheckpoint;
        tmp41:=v8.V.Item(v37.V.N);
        H.Call('Scheduler.InitSignal',[ArcField(H,[tmp41],'i_sig','sr.i_sig')]);
        H.Call('Scheduler.InitSignal',[ArcField(H,[tmp41],'o_sig','sr.o_sig')]);
        ArcField(H,[tmp41],'i_inp','sr.i_inp').V.Put(Num(0));
        ArcField(H,[tmp41],'i_out','sr.i_out').V.Put(Num(0));
        ArcField(H,[tmp41],'o_inp','sr.o_inp').V.Put(Num(0));
        ArcField(H,[tmp41],'o_out','sr.o_out').V.Put(Num(0));
        ArcField(H,[tmp41],'o_sinp','sr.o_sinp').V.Put(Num(0));
        ArcField(H,[tmp41],'o_sout','sr.o_sout').V.Put(Num(0));
        ArcField(H,[tmp41],'tx_empty','sr.tx_empty').V.Put(Bool(False));
        ArcField(H,[tmp41],'tx_off','sr.tx_off').V.Put(Bool(False));
        ArcField(H,[tmp41],'rx_off','sr.rx_off').V.Put(Bool(False));
        ArcField(H,[tmp41],'i_cnt','sr.i_cnt').V.Put(Num(0));
        p22([v37,Num(9600)]);
        Advance(v37,tmp40);
      end;
      p17([v36]);
    end;
    function p42(const A: array of ICell): ICell; { put }
    var
      v43: ICell;
      v44: ICell;
      v45: ICell;
      v46: ICell;
      tmp47: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v43:=A[0].V.Clone;
      v44:=A[1].V.Clone;
      v45:=Scalar('BITSET');
      v46:=Scalar('INTEGER');
      tmp47:=v8.V.Item(v43.V.N);
      v45.V.Put(p19([]));
      p17([ArcBinary('-',v45,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      v46.V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp47],'o_inp','sr.o_inp'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp47],'o_buf','sr.o_buf')]),Num(1))));
      while ArcBinary('=',v46,ArcField(H,[tmp47],'o_out','sr.o_out')).V.Truth do begin
        ExCheckpoint;
        H.Call('Scheduler.Wait',[ArcField(H,[tmp47],'o_sig','sr.o_sig')]);
      end;
      ArcField(H,[tmp47],'o_buf','sr.o_buf').V.Item(ArcField(H,[tmp47],'o_inp','sr.o_inp').V.N).V.Put(v44);
      ArcField(H,[tmp47],'o_inp','sr.o_inp').V.Put(v46);
      if p20([ArcField(H,[tmp47],'tx_empty','sr.tx_empty')]).V.Truth then begin
        p9([ArcBinary('<<',ArcBinary('+',v2,ArcBinary('*',v43,Num(2))),Num(30)),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil)]);
      end;
      p17([v45]);
    end;
    function p48(const A: array of ICell): ICell; { get }
    var
      v49: ICell;
      v50: ICell;
      v51: ICell;
      tmp52: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v49:=A[0].V.Clone;
      v50:=Scalar('BITSET');
      v51:=Scalar('CHAR');
      tmp52:=v8.V.Item(v49.V.N);
      v50.V.Put(p19([]));
      p17([ArcBinary('-',v50,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      while ArcBinary('=',ArcField(H,[tmp52],'i_inp','sr.i_inp'),ArcField(H,[tmp52],'i_out','sr.i_out')).V.Truth do begin
        ExCheckpoint;
        H.Call('Scheduler.Wait',[ArcField(H,[tmp52],'i_sig','sr.i_sig')]);
      end;
      v51.V.Put(ArcField(H,[tmp52],'i_buf','sr.i_buf').V.Item(ArcField(H,[tmp52],'i_out','sr.i_out').V.N));
      Builtin('DEC',[ArcField(H,[tmp52],'i_cnt','sr.i_cnt')]);
      ArcField(H,[tmp52],'i_out','sr.i_out').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp52],'i_out','sr.i_out'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp52],'i_buf','sr.i_buf')]),Num(1))));
      if Bool(ArcBinary('<',ArcField(H,[tmp52],'i_cnt','sr.i_cnt'),Num(32)).V.Truth and p20([ArcField(H,[tmp52],'rx_off','sr.rx_off')]).V.Truth).V.Truth then begin
        ArcField(H,[tmp52],'o_seq','sr.o_seq').V.Item(ArcField(H,[tmp52],'o_sinp','sr.o_sinp').V.N).V.Put(Character(17));
        ArcField(H,[tmp52],'o_sinp','sr.o_sinp').V.Put(ArcBinary('MOD',ArcBinary('+',ArcField(H,[tmp52],'o_sinp','sr.o_sinp'),Num(1)),ArcBinary('+',Builtin('HIGH',[ArcField(H,[tmp52],'o_seq','sr.o_seq')]),Num(1))));
        if p20([ArcField(H,[tmp52],'tx_empty','sr.tx_empty')]).V.Truth then begin
          p9([ArcBinary('<<',ArcBinary('+',v2,ArcBinary('*',v49,Num(2))),Num(30)),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil)]);
        end;
      end;
      p17([v50]);
      Exit(v51.V.Clone);
    end;
    function p54(const A: array of ICell): ICell; { wr }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      tmp60: Integer;
      tmp61: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v55:=A[0].V.Clone;
      v56:=A[1].V.Clone;
      v57:=A[2].V.Clone;
      v58:=A[3].V.Clone;
      v59:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v53]);
      v59.V.Put(Num(0));
      tmp60 := ArcBinary('-',v58,Num(1)).V.N;
      tmp61 := Num(1).V.N;
      while InLoop(v59,tmp60,tmp61) do begin
        ExCheckpoint;
        p42([Num(1),v57.V.Deref.V.Item(v59.V.N)]);
        Advance(v59,tmp61);
      end;
      H.Call('Scheduler.ExitGate',[v53]);
      Exit(Bool(False).V.Clone);
    end;
    function p62(const A: array of ICell): ICell; { rd }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v63:=A[0].V.Clone;
      v64:=A[1].V.Clone;
      v65:=A[2].V.Clone;
      v66:=A[3].V.Clone;
      Exit(Bool(True).V.Clone);
    end;
    function p67(const A: array of ICell): ICell; { CFE }
    var
      v68: ICell;
      v69: ICell;
      v70: ICell;
      tmp71: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v68:=A[0].V.Clone;
      v69:=A[1].V.Clone;
      v70:=A[2].V.Clone;
      tmp71 := v69.V.Clone;
      if Matches(tmp71,Num(0),nil) then begin
        StoreValue(v70.V.Deref,Num(0));
      end else
      if Matches(tmp71,Num(4),nil) then begin
      end else
      if Matches(tmp71,Num(10),nil) then begin
      end else
      if Matches(tmp71,Num(21),nil) then begin
      end else
      if Matches(tmp71,Num(22),nil) then begin
      end else
      begin
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(24);
    v2:=Num(241);
    v3:=Num(240);
    v4:=H.Call('Scheduler.Signal',[Scalar('ADDRESS')]);
    v5:=H.NewValue('Scheduler.PROCESS');
    v6:=H.NewValue('Scheduler.PROCESS');
    v7:=ArcVector(Num(0),Num(499),Scalar('INTEGER'));
    v8:=ArcVector(Num(0),Num(3),ArcRecord(['rate','i_sig','i_inp','i_out','i_cnt','rx_off','o_sig','o_inp','o_out','o_sinp','o_sout','tx_empty','tx_off','i_buf','o_buf','o_seq'],[Scalar('INTEGER'),H.NewValue('Scheduler.Signal'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BOOLEAN'),H.NewValue('Scheduler.Signal'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BOOLEAN'),Scalar('BOOLEAN'),ArcVector(Num(0),Num(255),Scalar('CHAR')),ArcVector(Num(0),Num(255),Scalar('CHAR')),ArcVector(Num(0),Num(15),Scalar('CHAR'))]));
    v53:=H.NewValue('Scheduler.Gate');
    v72:=H.NewValue('Scheduler.Signal');
    p35([]);
    H.Call('Scheduler.InitGate',[v53]);
    if H.Call('FsDrv.IamDriver',[TextValue(#108#112),AddRange(Scalar('BITSET'),Num(0),nil),H.Lookup('FsDrv.serial'),Callback(@p62),Callback(@p54),Callback(@p67)]).V.Truth then begin
      Builtin('HALT',[Num(1)]);
    end;
    H.Call('Scheduler.InitSignal',[v72]);
    H.Call('Scheduler.Wait',[v72]);
    if Entry='out' then Exit(p9(Args));
    if Entry='inp' then Exit(p12(Args));
    if Entry='TRANSFER' then Exit(p14(Args));
    if Entry='SETM' then Exit(p17(Args));
    if Entry='GETM' then Exit(p19(Args));
    if Entry='TR' then Exit(p20(Args));
    if Entry='set_rate' then Exit(p22(Args));
    if Entry='stop' then Exit(p28(Args));
    if Entry='ipt_proc' then Exit(p29(Args));
    if Entry='init' then Exit(p35(Args));
    if Entry='put' then Exit(p42(Args));
    if Entry='get' then Exit(p48(Args));
    if Entry='wr' then Exit(p54(Args));
    if Entry='rd' then Exit(p62(Args));
    if Entry='CFE' then Exit(p67(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['FsDrv.IamDriver']);
  H.Require(['FsDrv.RemDriver']);
  H.Require(['FsDrv.serial']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.PROCESS']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Scheduler.new_process']);
  H.Require(['sr.CODE.GETM.30891d1675']);
  H.Require(['sr.CODE.SETM.f6f1f148ad']);
  H.Require(['sr.CODE.TR.74aaf5abcb']);
  H.Require(['sr.CODE.TRANSFER.44a41caa8b']);
  H.Require(['sr.CODE.inp.c9a459984f']);
  H.Require(['sr.CODE.out.3bb4221452']);
  Result:=Main([]);
end;
end.

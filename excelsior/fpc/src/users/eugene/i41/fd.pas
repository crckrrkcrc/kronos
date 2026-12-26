unit fd;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fd }
  var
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
    v44: ICell;
    v148: ICell;
    v188: ICell;
    v189: ICell;
    v190: ICell;
    v191: ICell;
    function p1(const A: array of ICell): ICell; { SETM }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      Result:=H.Call('fd.CODE.SETM.f6f1f148ad',A);
    end;
    function p3(const A: array of ICell): ICell; { GETM }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('fd.CODE.GETM.30891d1675',A);
    end;
    function p4(const A: array of ICell): ICell; { MOVE }
    var
      v5: ICell;
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v5:=A[0].V.Clone;
      v6:=A[1].V.Clone;
      v7:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p8(const A: array of ICell): ICell; { TRANSFER }
    var
      v9: ICell;
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v9:=A[0];
      v10:=A[1];
      Result:=H.Call('fd.CODE.TRANSFER.44a41caa8b',A);
    end;
    function p45(const A: array of ICell): ICell; { out0 }
    var
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v46:=A[0].V.Clone;
      v47:=A[1].V.Clone;
      Result:=H.Call('fd.CODE.out0.3bb4221452',A);
    end;
    function p48(const A: array of ICell): ICell; { inp0 }
    var
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v49:=A[0].V.Clone;
      Result:=H.Call('fd.CODE.inp0.c9a459984f',A);
    end;
    function p50(const A: array of ICell): ICell; { out }
    var
      v51: ICell;
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v51:=A[0].V.Clone;
      v52:=A[1].V.Clone;
      if ArcBinary('IN',Num(30),CastTo(Scalar('BITSET'),v51)).V.Truth then begin
        p45([v51,ArcBinary('<<',v52,Num(8))]);
      end
      else begin
        p45([v51,v52]);
      end;
    end;
    function p53(const A: array of ICell): ICell; { inp }
    var
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v54:=A[0].V.Clone;
      if ArcBinary('IN',Num(30),CastTo(Scalar('BITSET'),v54)).V.Truth then begin
        Exit(ArcBinary('>>',p48([v54]),Num(8)).V.Clone);
      end
      else begin
        Exit(p48([v54]).V.Clone);
      end;
    end;
    function p55(const A: array of ICell): ICell; { int }
    begin
      Result:=nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        p50([v27,v44]);
        if ArcBinary('>',v38,Num(0)).V.Truth then begin
          if ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),p53([v14])),AddRange(Scalar('BITSET'),Num(0),Num(7))),Scalar('BITSET')).V.Truth then begin
            if ArcBinary('IN',Num(5),v39).V.Truth then begin
              v38.V.Put(Num(1));
            end;
            while ArcBinary('>',v38,Num(0)).V.Truth do begin
              ExCheckpoint;
              H.Call('Scheduler.Send',[v34]);
              Builtin('DEC',[v38]);
            end;
            v35.V.Put(Num(0));
          end
          else begin
            Builtin('DEC',[v38]);
            p50([v16,ArcBinary('+',CastTo(Scalar('INTEGER'),p53([v16])),Num(1))]);
            if ArcBinary('=',v38,Num(0)).V.Truth then begin
              v35.V.Put(Num(0));
              H.Call('Scheduler.Send',[v34]);
            end
            else begin
              p50([v14,v39]);
              p50([v27,ArcBinary('+',v44,AddRange(Scalar('BITSET'),Num(7),nil))]);
              if ArcUnary('NOT',ArcBinary('IN',Num(5),v39)).V.Truth then begin
                H.Call('Scheduler.Send',[v34]);
              end;
            end;
          end;
        end
        else begin
          v35.V.Put(Num(0));
          H.Call('Scheduler.Send',[v34]);
        end;
        p8([v33,v32]);
      end;
    end;
    function p56(const A: array of ICell): ICell; { argus }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>',v35,Num(0)).V.Truth then begin
        Builtin('DEC',[v35]);
        if Bool(Bool(ArcUnary('NOT',v12).V.Truth and ArcUnary('NOT',ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14])))).V.Truth).V.Truth and ArcUnary('NOT',ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14])))).V.Truth).V.Truth then begin
          if ArcBinary('>',v38,Num(0)).V.Truth then begin
            if ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),p53([v14])),AddRange(Scalar('BITSET'),Num(0),Num(7))),Scalar('BITSET')).V.Truth then begin
              if ArcBinary('IN',Num(5),v39).V.Truth then begin
                v38.V.Put(Num(1));
              end;
              while ArcBinary('>',v38,Num(0)).V.Truth do begin
                ExCheckpoint;
                H.Call('Scheduler.Send',[v34]);
                Builtin('DEC',[v38]);
              end;
              v35.V.Put(Num(0));
            end
            else begin
              Builtin('DEC',[v38]);
              p50([v16,ArcBinary('+',CastTo(Scalar('INTEGER'),p53([v16])),Num(1))]);
              if ArcBinary('=',v38,Num(0)).V.Truth then begin
                v35.V.Put(Num(0));
                H.Call('Scheduler.Send',[v34]);
              end
              else begin
                v35.V.Put(Num(200));
                p50([v14,v39]);
                if ArcUnary('NOT',ArcBinary('IN',Num(5),v39)).V.Truth then begin
                  H.Call('Scheduler.Send',[v34]);
                end;
              end;
            end;
          end
          else begin
            v35.V.Put(Num(0));
            H.Call('Scheduler.Send',[v34]);
          end;
        end
        else
        if ArcBinary('=',v35,Num(0)).V.Truth then begin
          if Bool(ArcBinary('=',v38,Num(0)).V.Truth or ArcBinary('IN',Num(5),v39).V.Truth).V.Truth then begin
            v38.V.Put(Num(1));
          end;
          while ArcBinary('>',v38,Num(0)).V.Truth do begin
            ExCheckpoint;
            H.Call('Scheduler.Send',[v34]);
            Builtin('DEC',[v38]);
          end;
          v43.V.Put(Bool(True));
          p50([v27,v44]);
        end;
      end
      else
      if ArcBinary('>',v36,Num(0)).V.Truth then begin
        Builtin('DEC',[v36]);
        if ArcBinary('=',v36,Num(0)).V.Truth then begin
          v31.V.Put(ArcUnary('-',Num(1)));
          p50([v28,AddRange(Scalar('BITSET'),Num(2),nil)]);
        end;
      end;
    end;
    function p57(const A: array of ICell): ICell; { exec }
    var
      v58: ICell;
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v58:=A[0].V.Clone;
      v59:=A[1].V.Clone;
      v34.V.Put(H.Call('Scheduler.Signal',[Scalar('ADDRESS')]));
      v35.V.Put(v59);
      v43.V.Put(Bool(False));
      p50([v14,v58]);
      if v12.V.Truth then begin
        p50([v27,ArcBinary('+',v44,AddRange(Scalar('BITSET'),Num(7),nil))]);
      end
      else begin
        p50([v27,v44]);
      end;
      H.Call('Scheduler.Wait',[v34]);
    end;
    function p60(const A: array of ICell): ICell; { select }
    var
      v61: ICell;
      v62: ICell;
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v61:=A[0].V.Clone;
      v62:=Scalar('BITSET');
      v63:=Scalar('BITSET');
      v62.V.Put(p3([]));
      p1([ArcBinary('-',v62,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      v36.V.Put(Num(0));
      if ArcBinary('=',p53([v27]),Num(0)).V.Truth then begin
      end;
      if ArcBinary('=',v31,v61).V.Truth then begin
        p1([v62]);
        Exit;
      end;
      v63.V.Put(AddRange(Scalar('BITSET'),Num(2),nil));
      p50([v28,v63]);
      v31.V.Put(v61);
      v63.V.Put(ArcBinary('+',ArcBinary('+',v63,CastTo(Scalar('BITSET'),ArcBinary('+',v61,Num(2)))),AddRange(Scalar('BITSET'),ArcBinary('+',v61,Num(6)),nil)));
      p50([v28,v63]);
      v34.V.Put(H.Call('Scheduler.Signal',[Scalar('ADDRESS')]));
      v35.V.Put(Num(50));
      H.Call('Scheduler.Wait',[v34]);
      if ArcBinary('>=',v30.V.Item(v61.V.N),Num(0)).V.Truth then begin
        p50([v15,v30.V.Item(v61.V.N)]);
      end;
      if ArcBinary('=',p53([v27]),Num(0)).V.Truth then begin
      end;
      p1([v62]);
    end;
    function p64(const A: array of ICell): ICell; { seek00 }
    var
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v65:=A[0].V.Clone;
      p60([v65]);
      p57([AddRange(AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(1),nil),Num(0),nil),Num(150)]);
      if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
        Exit(H.Lookup('FsPublic.NoVolume').V.Clone);
      end;
      if ArcUnary('NOT',ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),p53([v14])))).V.Truth then begin
        Exit(H.Lookup('FsPublic.NotFoundTrack0').V.Clone);
      end;
      v30.V.Item(v31.V.N).V.Put(Num(0));
      p50([v15,Num(0)]);
      Exit(Bool(False).V.Clone);
    end;
    function p66(const A: array of ICell): ICell; { step }
    var
      v67: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v67:=A[0].V.Clone;
      p60([v67]);
      p57([AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(6),nil),Num(4),nil),Num(3),nil),Num(1),nil),Num(0),nil),Num(50)]);
      if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
        Exit(H.Lookup('FsPublic.NoVolume').V.Clone);
      end;
      Builtin('INC',[v30.V.Item(v31.V.N)]);
      if ArcBinary('#',v30.V.Item(v31.V.N),p53([v15])).V.Truth then begin
        Exit(H.Lookup('FsPublic.SeekError').V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p68(const A: array of ICell): ICell; { move_head }
    var
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v69:=A[0].V.Clone;
      v70:=A[1].V.Clone;
      v71:=Scalar('INTEGER');
      v72:=Scalar('BOOLEAN');
      p60([v69]);
      if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      if ArcBinary('#',v70,v30.V.Item(v31.V.N)).V.Truth then begin
        if ArcBinary('<',v30.V.Item(v31.V.N),Num(0)).V.Truth then begin
          v72.V.Put(p64([v69]));
          if v72.V.Truth then begin
            Exit(v72.V.Clone);
          end;
        end;
        p50([v15,v30.V.Item(v31.V.N)]);
        p50([v17,v70]);
        p57([AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(3),nil),Num(2),nil),Num(200)]);
        v30.V.Item(v31.V.N).V.Put(ArcUnary('-',Num(1)));
        if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
          Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
        end;
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
          Exit(H.Lookup('FsPublic.NoVolume').V.Clone);
        end;
        if ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
          Exit(H.Lookup('FsPublic.NotFoundSID').V.Clone);
        end;
        if Bool(ArcBinary('=',v70,Num(0)).V.Truth and ArcUnary('NOT',ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),p53([v14])))).V.Truth).V.Truth then begin
          Exit(H.Lookup('FsPublic.NotFoundTrack0').V.Clone);
        end;
        v30.V.Item(v31.V.N).V.Put(v70);
        p50([v15,v70]);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p73(const A: array of ICell): ICell; { buf_fd }
    begin
      Result:=nil;
      CheckCount(A,0);
      p50([v26,Num(0)]);
      p50([v22,v11]);
      p50([v22,ArcBinary('>>',v11,Num(8))]);
      p50([v23,Num(0)]);
      p50([v23,Num(148)]);
      p50([v27,v44]);
      p50([v26,Num(4)]);
    end;
    function p74(const A: array of ICell): ICell; { buf_fd2 }
    begin
      Result:=nil;
      CheckCount(A,0);
      p50([v26,Num(0)]);
      p50([v22,v11]);
      p50([v22,ArcBinary('>>',v11,Num(8))]);
      p50([v23,Num(0)]);
      p50([v23,Num(176)]);
      p50([v27,v44]);
      p50([v26,Num(4)]);
    end;
    function p75(const A: array of ICell): ICell; { fd_buf }
    begin
      Result:=nil;
      CheckCount(A,0);
      p50([v26,Num(0)]);
      p50([v22,v11]);
      p50([v22,ArcBinary('>>',v11,Num(8))]);
      p50([v23,Num(0)]);
      p50([v23,Num(84)]);
      p50([v27,v44]);
      p50([v26,Num(4)]);
    end;
    function p76(const A: array of ICell): ICell; { read }
    var
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
      v88: ICell;
      tmp89: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v77:=A[0].V.Clone;
      v78:=A[1].V.Clone;
      v79:=A[2].V.Clone;
      v80:=A[3].V.Clone;
      v81:=Scalar('INTEGER');
      v82:=Scalar('INTEGER');
      v83:=Scalar('INTEGER');
      v84:=Scalar('INTEGER');
      v85:=Scalar('INTEGER');
      v86:=Scalar('BOOLEAN');
      v87:=Scalar('ADDRESS');
      v88:=Scalar('ADDRESS');
      if Bool(ArcBinary('<',v77,Num(0)).V.Truth or ArcBinary('>',v77,Builtin('HIGH',[v37])).V.Truth).V.Truth then begin
        Exit(H.Lookup('FsPublic.NoSuchDrive').V.Clone);
      end;
      tmp89:=v37.V.Item(v77.V.N);
      v83.V.Put(ArcBinary('*',v78,ArcBinary('DIV',Num(4096),ArcField(H,[tmp89],'secsize','fd.secsize'))));
      v81.V.Put(ArcBinary('DIV',v83,ArcField(H,[tmp89],'secno','fd.secno')));
      v82.V.Put(ArcBinary('MOD',v81,ArcField(H,[tmp89],'heads','fd.heads')));
      v81.V.Put(ArcBinary('+',ArcBinary('DIV',v81,ArcField(H,[tmp89],'heads','fd.heads')),ArcField(H,[tmp89],'restrk','fd.restrk')));
      v83.V.Put(ArcBinary('MOD',v83,ArcField(H,[tmp89],'secno','fd.secno')));
      while True do begin
        ExCheckpoint;
        v86.V.Put(p68([v77,v81]));
        if v86.V.Truth then begin
          Exit(v86.V.Clone);
        end;
        if ArcBinary('>',v82,Num(0)).V.Truth then begin
          Builtin('INCL',[v44,Num(6)]);
        end
        else begin
          Builtin('EXCL',[v44,Num(6)]);
        end;
        p75([]);
        v84.V.Put(ArcBinary('DIV',ArcBinary('-',ArcBinary('+',v80,ArcField(H,[tmp89],'secsize','fd.secsize')),Num(1)),ArcField(H,[tmp89],'secsize','fd.secsize')));
        if ArcBinary('>',v84,ArcBinary('-',ArcField(H,[tmp89],'secno','fd.secno'),v83)).V.Truth then begin
          v84.V.Put(ArcBinary('-',ArcField(H,[tmp89],'secno','fd.secno'),v83));
        end;
        v38.V.Put(v84);
        p50([v16,ArcBinary('+',v83,Num(1))]);
        if ArcBinary('=',v82,Num(0)).V.Truth then begin
          v39.V.Put(AddRange(Scalar('BITSET'),Num(7),nil));
        end
        else begin
          v39.V.Put(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(3),nil));
        end;
        v34.V.Put(H.Call('Scheduler.Signal',[Scalar('ADDRESS')]));
        v35.V.Put(Num(200));
        v43.V.Put(Bool(False));
        p50([v14,v39]);
        if v12.V.Truth then begin
          p50([v27,ArcBinary('+',v44,AddRange(Scalar('BITSET'),Num(7),nil))]);
        end
        else begin
          p50([v27,v44]);
        end;
        v88.V.Put(v79);
        v85.V.Put(Num(0));
        repeat
          ExCheckpoint;
          H.Call('Scheduler.Wait',[v34]);
          if ArcBinary('>=',v80,ArcField(H,[tmp89],'secsize','fd.secsize')).V.Truth then begin
            p4([v79,ArcBinary('+',Builtin('ADR',[v29.V.Deref]),ArcBinary('DIV',v85,Num(4))),ArcBinary('DIV',ArcField(H,[tmp89],'secsize','fd.secsize'),Num(4))]);
            v79.V.Put(ArcBinary('+',v79,ArcBinary('DIV',ArcField(H,[tmp89],'secsize','fd.secsize'),Num(4))));
            Builtin('INC',[v85,ArcField(H,[tmp89],'secsize','fd.secsize')]);
            Builtin('DEC',[v80,ArcField(H,[tmp89],'secsize','fd.secsize')]);
          end
          else begin
            repeat
              ExCheckpoint;
              StoreValue(v88.V.Deref.V.Item(v85.V.N),v29.V.Deref.V.Item(v85.V.N));
              Builtin('INC',[v85]);
              Builtin('DEC',[v80]);
            until ArcBinary('=',v80,Num(0)).V.Truth;
          end;
          Builtin('DEC',[v84]);
          Builtin('INC',[v83]);
        until ArcBinary('=',v84,Num(0)).V.Truth;
        if v43.V.Truth then begin
          Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
        end;
        if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
          Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
        end;
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
          Exit(H.Lookup('FsPublic.NoVolume').V.Clone);
        end;
        if ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),p53([v14])),AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil)),Scalar('BITSET')).V.Truth then begin
          Exit(H.Lookup('FsPublic.IllegalDMA').V.Clone);
        end;
        if Bool(ArcBinary('#',p53([v16]),ArcBinary('+',v83,Num(1))).V.Truth or ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),p53([v14])),AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil),Num(3),nil)),Scalar('BITSET')).V.Truth).V.Truth then begin
          Exit(H.Lookup('FsPublic.ReadError').V.Clone);
        end;
        if ArcBinary('=',v80,Num(0)).V.Truth then begin
          Break;
        end;
        v83.V.Put(Num(0));
        Builtin('INC',[v82]);
        if ArcBinary('=',v82,ArcField(H,[tmp89],'heads','fd.heads')).V.Truth then begin
          v82.V.Put(Num(0));
          Builtin('INC',[v81]);
        end;
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p90(const A: array of ICell): ICell; { write }
    var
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
      v101: ICell;
      tmp102: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v91:=A[0].V.Clone;
      v92:=A[1].V.Clone;
      v93:=A[2].V.Clone;
      v94:=A[3].V.Clone;
      v95:=Scalar('INTEGER');
      v96:=Scalar('INTEGER');
      v97:=Scalar('INTEGER');
      v98:=Scalar('INTEGER');
      v99:=Scalar('INTEGER');
      v100:=Scalar('BOOLEAN');
      v101:=Scalar('ADDRESS');
      if Bool(ArcBinary('<',v91,Num(0)).V.Truth or ArcBinary('>',v91,Builtin('HIGH',[v37])).V.Truth).V.Truth then begin
        Exit(H.Lookup('FsPublic.NoSuchDrive').V.Clone);
      end;
      tmp102:=v37.V.Item(v91.V.N);
      v97.V.Put(ArcBinary('*',v92,ArcBinary('DIV',Num(4096),ArcField(H,[tmp102],'secsize','fd.secsize'))));
      v95.V.Put(ArcBinary('DIV',v97,ArcField(H,[tmp102],'secno','fd.secno')));
      v96.V.Put(ArcBinary('MOD',v95,ArcField(H,[tmp102],'heads','fd.heads')));
      v95.V.Put(ArcBinary('+',ArcBinary('DIV',v95,ArcField(H,[tmp102],'heads','fd.heads')),ArcField(H,[tmp102],'restrk','fd.restrk')));
      v97.V.Put(ArcBinary('MOD',v97,ArcField(H,[tmp102],'secno','fd.secno')));
      while True do begin
        ExCheckpoint;
        v100.V.Put(p68([v91,v95]));
        if v100.V.Truth then begin
          Exit(v100.V.Clone);
        end;
        if ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
          Exit(H.Lookup('FsPublic.WriteProtect').V.Clone);
        end;
        if ArcBinary('<',v94,ArcField(H,[tmp102],'secsize','fd.secsize')).V.Truth then begin
          if ArcBinary('>',v96,Num(0)).V.Truth then begin
            Builtin('INCL',[v44,Num(6)]);
          end
          else begin
            Builtin('EXCL',[v44,Num(6)]);
          end;
          p75([]);
          p50([v16,ArcBinary('+',v97,Num(1))]);
          if ArcBinary('=',v96,Num(0)).V.Truth then begin
            p57([AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(2),nil),Num(1),nil),Num(200)]);
          end
          else begin
            p57([AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(3),nil),Num(2),nil),Num(1),nil),Num(200)]);
          end;
          if v43.V.Truth then begin
            Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
          end;
          if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
            Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
          end;
          if ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),p53([v14])),AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil)),Scalar('BITSET')).V.Truth then begin
            Exit(H.Lookup('FsPublic.IllegalDMA').V.Clone);
          end;
          if ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),p53([v14])),AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil),Num(3),nil),Num(7),nil)),Scalar('BITSET')).V.Truth then begin
            Exit(H.Lookup('FsPublic.ReadError').V.Clone);
          end;
          v101.V.Put(v93);
          v99.V.Put(Num(0));
          repeat
            ExCheckpoint;
            StoreValue(v29.V.Deref.V.Item(v99.V.N),v101.V.Deref.V.Item(v99.V.N));
            Builtin('INC',[v99]);
          until ArcBinary('=',v99,v94).V.Truth;
          v94.V.Put(Num(0));
          v38.V.Put(Num(1));
        end
        else begin
          v38.V.Put(ArcBinary('DIV',v94,ArcField(H,[tmp102],'secsize','fd.secsize')));
          if ArcBinary('>',v38,ArcBinary('-',ArcField(H,[tmp102],'secno','fd.secno'),v97)).V.Truth then begin
            v38.V.Put(ArcBinary('-',ArcField(H,[tmp102],'secno','fd.secno'),v97));
          end;
          v98.V.Put(ArcBinary('*',v38,ArcField(H,[tmp102],'secsize','fd.secsize')));
          v101.V.Put(v93);
          v99.V.Put(Num(0));
          repeat
            ExCheckpoint;
            StoreValue(v29.V.Deref.V.Item(v99.V.N),v101.V.Deref.V.Item(v99.V.N));
            Builtin('INC',[v99]);
          until ArcBinary('=',v99,v98).V.Truth;
          Builtin('DEC',[v94,v98]);
          Builtin('INC',[v93,ArcBinary('DIV',v98,Num(4))]);
        end;
        if ArcBinary('>',v96,Num(0)).V.Truth then begin
          Builtin('INCL',[v44,Num(6)]);
        end
        else begin
          Builtin('EXCL',[v44,Num(6)]);
        end;
        p73([]);
        if ArcBinary('=',v96,Num(0)).V.Truth then begin
          v39.V.Put(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(5),nil));
        end
        else begin
          v39.V.Put(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(5),nil),Num(3),nil));
        end;
        p50([v16,ArcBinary('+',v97,Num(1))]);
        v98.V.Put(v38);
        p57([ArcBinary('+',v39,AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil)),Num(200)]);
        if v43.V.Truth then begin
          Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
        end;
        if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
          Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
        end;
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
          Exit(H.Lookup('FsPublic.NoVolume').V.Clone);
        end;
        if ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),p53([v14])),AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil)),Scalar('BITSET')).V.Truth then begin
          Exit(H.Lookup('FsPublic.IllegalDMA').V.Clone);
        end;
        if Bool(ArcBinary('#',p53([v16]),ArcBinary('+',ArcBinary('+',v97,v98),Num(1))).V.Truth or ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),p53([v14])),AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil),Num(3),nil),Num(6),nil)),Scalar('BITSET')).V.Truth).V.Truth then begin
          Exit(H.Lookup('FsPublic.WriteError').V.Clone);
        end;
        if ArcBinary('=',v94,Num(0)).V.Truth then begin
          Break;
        end;
        Builtin('INC',[v97,v98]);
        if ArcBinary('>=',v97,ArcField(H,[tmp102],'secno','fd.secno')).V.Truth then begin
          Builtin('DEC',[v97,ArcField(H,[tmp102],'secno','fd.secno')]);
          Builtin('INC',[v96]);
          if ArcBinary('=',v96,ArcField(H,[tmp102],'heads','fd.heads')).V.Truth then begin
            v96.V.Put(Num(0));
            Builtin('INC',[v95]);
          end;
        end;
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p103(const A: array of ICell): ICell; { format }
    var
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v135: ICell;
      v136: ICell;
      v137: ICell;
      v138: ICell;
      tmp139: Integer;
      tmp140: Integer;
      tmp141: Integer;
      tmp142: Integer;
      tmp143: Integer;
      tmp144: Integer;
      tmp145: Integer;
      tmp146: Integer;
      function p110(const A: array of ICell): ICell; { put }
      var
        v111: ICell;
        v112: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v111:=A[0].V.Clone;
        v112:=A[1].V.Clone;
        while ArcBinary('>',v112,Num(0)).V.Truth do begin
          ExCheckpoint;
          v106.V.Item(v107.V.N).V.Put(CastTo(Scalar('CHAR'),v111));
          Builtin('INC',[v107]);
          Builtin('DEC',[v112]);
        end;
      end;
      function p113(const A: array of ICell): ICell; { pre_trk }
      var
        v114: ICell;
        v115: ICell;
        v116: ICell;
        v117: ICell;
        v118: ICell;
        v119: ICell;
        v120: ICell;
        v121: ICell;
        v122: ICell;
        tmp123: ICell;
        tmp124: Integer;
        tmp125: Integer;
        tmp126: Integer;
        tmp127: Integer;
        tmp128: ICell;
        tmp129: ICell;
        tmp130: ICell;
        tmp131: Integer;
        tmp132: Integer;
        tmp133: Integer;
        tmp134: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v114:=Scalar('INTEGER');
        v115:=Scalar('INTEGER');
        v116:=Scalar('INTEGER');
        v117:=Scalar('INTEGER');
        v118:=Scalar('INTEGER');
        v119:=Scalar('BOOLEAN');
        v120:=Num(1);
        v121:=Num(1);
        v122:=ArcVector(Num(0),Num(31),Scalar('INTEGER'));
        v107.V.Put(Num(0));
        tmp123:=v37.V.Item(v104.V.N);
        v117.V.Put(Num(1));
        tmp124 := ArcField(H,[tmp123],'secno','fd.secno').V.N;
        tmp125 := Num(1).V.N;
        while InLoop(v117,tmp124,tmp125) do begin
          ExCheckpoint;
          v122.V.Item(v117.V.N).V.Put(ArcUnary('-',Num(1)));
          Advance(v117,tmp125);
        end;
        v118.V.Put(Num(1));
        v117.V.Put(Num(1));
        tmp126 := ArcField(H,[tmp123],'secno','fd.secno').V.N;
        tmp127 := Num(1).V.N;
        while InLoop(v117,tmp126,tmp127) do begin
          ExCheckpoint;
          while ArcBinary('#',v122.V.Item(v118.V.N),ArcUnary('-',Num(1))).V.Truth do begin
            ExCheckpoint;
            Builtin('INC',[v118]);
            if ArcBinary('>',v118,ArcField(H,[tmp123],'secno','fd.secno')).V.Truth then begin
              Builtin('DEC',[v118,ArcField(H,[tmp123],'secno','fd.secno')]);
            end;
          end;
          v122.V.Item(v118.V.N).V.Put(v117);
          Builtin('INC',[v118,v121]);
          if ArcBinary('>',v118,ArcField(H,[tmp123],'secno','fd.secno')).V.Truth then begin
            Builtin('DEC',[v118,ArcField(H,[tmp123],'secno','fd.secno')]);
          end;
          Advance(v117,tmp127);
        end;
        if ArcBinary('=',ArcField(H,[tmp123],'secsize','fd.secsize'),Num(128)).V.Truth then begin
          v116.V.Put(Num(0));
        end
        else
        if ArcBinary('=',ArcField(H,[tmp123],'secsize','fd.secsize'),Num(256)).V.Truth then begin
          v116.V.Put(Num(1));
        end
        else
        if ArcBinary('=',ArcField(H,[tmp123],'secsize','fd.secsize'),Num(512)).V.Truth then begin
          v116.V.Put(Num(2));
        end
        else begin
          v116.V.Put(Num(3));
        end;
        v119.V.Put(Bool(True));
        if v119.V.Truth then begin
          tmp128 := v116.V.Clone;
          if Matches(tmp128,Num(0),nil) then begin
            v114.V.Put(Num(32));
            v115.V.Put(Num(32));
          end else
          if Matches(tmp128,Num(1),nil) then begin
            v114.V.Put(Num(32));
            v115.V.Put(Num(32));
          end else
          if Matches(tmp128,Num(2),nil) then begin
            tmp129 := ArcField(H,[tmp123],'secno','fd.secno').V.Clone;
            if Matches(tmp129,Num(8),nil) then begin
              v114.V.Put(Num(60));
              v115.V.Put(Num(32));
            end else
            if Matches(tmp129,Num(9),nil) then begin
              v114.V.Put(Num(32));
              v115.V.Put(Num(32));
            end else
            if Matches(tmp129,Num(10),nil) then begin
              v114.V.Put(Num(32));
              v115.V.Put(Num(30));
            end else
            raise EMxFault.Create('CASE range');
          end else
          if Matches(tmp128,Num(3),nil) then begin
            v114.V.Put(Num(48));
            v115.V.Put(Num(40));
          end else
          raise EMxFault.Create('CASE range');
        end
        else begin
          tmp130 := v116.V.Clone;
          if Matches(tmp130,Num(0),nil) then begin
            v114.V.Put(Num(40));
            v115.V.Put(Num(10));
          end else
          if Matches(tmp130,Num(1),nil) then begin
            v114.V.Put(Num(40));
            v115.V.Put(Num(10));
          end else
          if Matches(tmp130,Num(2),nil) then begin
            v114.V.Put(Num(20));
            v115.V.Put(Num(10));
          end else
          if Matches(tmp130,Num(3),nil) then begin
            v114.V.Put(Num(20));
            v115.V.Put(Num(10));
          end else
          raise EMxFault.Create('CASE range');
        end;
        if v119.V.Truth then begin
          p110([Num(78),v114]);
          v117.V.Put(v120);
          tmp131 := ArcBinary('-',ArcBinary('+',v120,ArcField(H,[tmp123],'secno','fd.secno')),Num(1)).V.N;
          tmp132 := Num(1).V.N;
          while InLoop(v117,tmp131,tmp132) do begin
            ExCheckpoint;
            p110([Num(0),Num(10)]);
            p110([Num(245),Num(3)]);
            p110([Num(254),Num(1)]);
            v108.V.Item(v122.V.Item(v117.V.N).V.N).V.Put(v107);
            p110([Num(0),Num(2)]);
            p110([v122.V.Item(v117.V.N),Num(1)]);
            p110([v116,Num(1)]);
            p110([Num(247),Num(1)]);
            p110([Num(78),Num(22)]);
            p110([Num(0),Num(12)]);
            p110([Num(245),Num(3)]);
            p110([Num(251),Num(1)]);
            v109.V.Item(v122.V.Item(v117.V.N).V.N).V.Put(v107);
            p110([Num(229),ArcField(H,[tmp123],'secsize','fd.secsize')]);
            p110([Num(247),Num(1)]);
            p110([Num(78),v115]);
            Advance(v117,tmp132);
          end;
          p110([Num(78),ArcBinary('-',ArcBinary('+',Builtin('HIGH',[v106]),Num(1)),v107)]);
        end
        else begin
          p110([Num(255),v114]);
          v117.V.Put(v120);
          tmp133 := ArcBinary('-',ArcBinary('+',v120,ArcField(H,[tmp123],'secno','fd.secno')),Num(1)).V.N;
          tmp134 := Num(1).V.N;
          while InLoop(v117,tmp133,tmp134) do begin
            ExCheckpoint;
            p110([Num(0),Num(6)]);
            p110([Num(254),Num(1)]);
            v108.V.Item(v117.V.N).V.Put(v107);
            p110([Num(0),Num(2)]);
            p110([v117,Num(1)]);
            p110([v116,Num(1)]);
            p110([Num(247),Num(1)]);
            p110([Num(255),Num(11)]);
            p110([Num(0),Num(6)]);
            p110([Num(251),Num(1)]);
            v109.V.Item(v117.V.N).V.Put(v107);
            p110([Num(229),ArcField(H,[tmp123],'secsize','fd.secsize')]);
            p110([Num(247),Num(1)]);
            p110([Num(255),v115]);
            Advance(v117,tmp134);
          end;
          p110([Num(255),ArcBinary('-',ArcBinary('+',Builtin('HIGH',[v106]),Num(1)),v107)]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v104:=A[0].V.Clone;
      v105:=A[1].V.Clone;
      v106:=ArcVector(Num(0),Builtin('HIGH',[v29.V.Deref]),Scalar('CHAR'));
      v107:=Scalar('INTEGER');
      v108:=ArcVector(Num(0),Num(31),Scalar('INTEGER'));
      v109:=ArcVector(Num(0),Num(31),Scalar('INTEGER'));
      v135:=Scalar('INTEGER');
      v136:=Scalar('INTEGER');
      v137:=Scalar('INTEGER');
      v138:=Scalar('BOOLEAN');
      if ArcBinary('#',v105,Num(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      p113([]);
      v107.V.Put(Num(0));
      tmp139 := Builtin('HIGH',[v106]).V.N;
      tmp140 := Num(1).V.N;
      while InLoop(v107,tmp139,tmp140) do begin
        ExCheckpoint;
        StoreValue(v29.V.Deref.V.Item(v107.V.N),v106.V.Item(v107.V.N));
        Advance(v107,tmp140);
      end;
      v135.V.Put(Num(0));
      tmp141 := ArcBinary('-',v37.V.Item(v104.V.N).V.Field('tracks'),Num(1)).V.N;
      tmp142 := Num(1).V.N;
      while InLoop(v135,tmp141,tmp142) do begin
        ExCheckpoint;
        if ArcBinary('=',v135,Num(0)).V.Truth then begin
          v138.V.Put(p64([v104]));
        end
        else begin
          v138.V.Put(p66([v104]));
        end;
        if v138.V.Truth then begin
          Exit(v138.V.Clone);
        end;
        if ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
          Exit(H.Lookup('FsPublic.WriteProtect').V.Clone);
        end;
        v136.V.Put(Num(0));
        tmp143 := ArcBinary('-',v37.V.Item(v104.V.N).V.Field('heads'),Num(1)).V.N;
        tmp144 := Num(1).V.N;
        while InLoop(v136,tmp143,tmp144) do begin
          ExCheckpoint;
          H.Call('Terminal.print',[TextValue(#37#36#50#100#58#37#100#92#114),v135,v136]);
          v137.V.Put(Num(1));
          tmp145 := v37.V.Item(v104.V.N).V.Field('secno').V.N;
          tmp146 := Num(1).V.N;
          while InLoop(v137,tmp145,tmp146) do begin
            ExCheckpoint;
            StoreValue(v29.V.Deref.V.Item(v108.V.Item(v137.V.N).V.N),CastTo(Scalar('CHAR'),v135));
            StoreValue(v29.V.Deref.V.Item(ArcBinary('+',v108.V.Item(v137.V.N),Num(1)).V.N),CastTo(Scalar('CHAR'),v136));
            Advance(v137,tmp146);
          end;
          if ArcBinary('>',v136,Num(0)).V.Truth then begin
            Builtin('INCL',[v44,Num(6)]);
          end
          else begin
            Builtin('EXCL',[v44,Num(6)]);
          end;
          p74([]);
          p57([AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(6),nil),Num(5),nil),Num(4),nil),Num(2),nil),Num(300)]);
          if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
            Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
          end;
          if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
            Exit(H.Lookup('FsPublic.NoVolume').V.Clone);
          end;
          if ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth then begin
            Exit(H.Lookup('FsPublic.IllegalDMA').V.Clone);
          end;
          Advance(v136,tmp144);
        end;
        Advance(v135,tmp142);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p147(const A: array of ICell): ICell; { stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      p50([v14,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(6),nil),Num(4),nil)]);
      p50([v28,Num(0)]);
      p50([v27,Num(0)]);
      v31.V.Put(ArcUnary('-',Num(1)));
      H.Call('Scheduler.RemoveAction',[Callback(@p56)]);
      if H.Call('FsDrv.RemDriver',[v40]).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#67#97#110#32#110#111#116#32#114#101#109#111#118#101#32#100#114#105#118#101#114#46#92#110)]);
      end;
    end;
    function p149(const A: array of ICell): ICell; { init_driver }
    var
      v150: ICell;
      v151: ICell;
      v152: ICell;
      v153: ICell;
      tmp154: Integer;
      tmp155: Integer;
      tmp156: Integer;
      tmp157: Integer;
      tmp158: Integer;
      tmp159: Integer;
      tmp160: Integer;
      tmp161: Integer;
      tmp162: Integer;
      tmp163: Integer;
      tmp164: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v150:=Scalar('ADDRESS');
      v151:=Scalar('BITSET');
      v152:=Scalar('INTEGER');
      v153:=Scalar('INTEGER');
      if ArcBinary('#',ArcBinary('MOD',v11,ArcBinary('*',Num(1024),Num(8))),Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#225#196#210#197#211#32#194#213#198#197#210#193#32#206#193#32#233#52#49#32#196#207#204#214#197#206#32#194#217#212#216#32#203#210#193#212#197#206#32#56#235#32#194#193#202#212#46#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
      p50([v28,Num(0)]);
      p50([v28,AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(6),nil)]);
      p50([v28,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(6),nil),Num(2),nil)]);
      v44.V.Put(CastTo(Scalar('BITSET'),ArcBinary('DIV',v11,ArcBinary('*',Num(1024),Num(64)))));
      p50([v27,v44]);
      v29.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v11,Num(4)))));
      v152.V.Put(Num(0));
      tmp154 := Builtin('HIGH',[v29.V.Deref]).V.N;
      tmp155 := Num(1).V.N;
      while InLoop(v152,tmp154,tmp155) do begin
        ExCheckpoint;
        StoreValue(v29.V.Deref.V.Item(v152.V.N),Character(0));
        Advance(v152,tmp155);
      end;
      while ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p53([v14]))).V.Truth do begin
        ExCheckpoint;
      end;
      p50([v28,AddRange(Scalar('BITSET'),Num(2),nil)]);
      v152.V.Put(Num(0));
      tmp156 := Num(255).V.N;
      tmp157 := Num(1).V.N;
      while InLoop(v152,tmp156,tmp157) do begin
        ExCheckpoint;
        p50([v15,v152]);
        v153.V.Put(p53([v15]));
        if ArcBinary('#',v152,v153).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#99#121#108#32#37#36#50#104#32#37#36#56#104#44#32#99#111#110#116#114#111#108#108#101#114#32#117#110#97#118#97#105#108#97#98#108#101#46#92#110),v152,v153]);
          Builtin('HALT',[Num(1)]);
        end;
        Advance(v152,tmp157);
      end;
      v152.V.Put(Num(0));
      tmp158 := Num(255).V.N;
      tmp159 := Num(1).V.N;
      while InLoop(v152,tmp158,tmp159) do begin
        ExCheckpoint;
        p50([v16,v152]);
        if ArcBinary('#',v152,p53([v16])).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#114#115#99#32#37#36#50#104#32#37#36#50#104#44#32#99#111#110#116#114#111#108#108#101#114#32#117#110#97#118#97#105#108#97#98#108#101#46#92#110),v152,p53([v16])]);
          Builtin('HALT',[Num(1)]);
        end;
        Advance(v152,tmp159);
      end;
      v31.V.Put(ArcUnary('-',Num(1)));
      v35.V.Put(Num(0));
      v36.V.Put(Num(0));
      v38.V.Put(Num(0));
      H.Call('Scheduler.InitSignal',[v34]);
      if H.Call('Scheduler.InsertAction',[Callback(@p56)]).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
      v152.V.Put(Num(0));
      tmp160 := Builtin('HIGH',[v30]).V.N;
      tmp161 := Num(1).V.N;
      while InLoop(v152,tmp160,tmp161) do begin
        ExCheckpoint;
        v30.V.Item(v152.V.N).V.Put(ArcUnary('-',Num(1)));
        Advance(v152,tmp161);
      end;
      p50([v28,AddRange(Scalar('BITSET'),Num(2),nil)]);
      p50([v14,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(6),nil),Num(4),nil)]);
      v151.V.Put(p3([]));
      p1([ArcBinary('-',v151,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      if v12.V.Truth then begin
        H.Call('Scheduler.new_process',[Callback(@p55),Builtin('ADR',[v148]),Builtin('SIZE',[v148]),v33]);
        v150.V.Put(ArcBinary('*',v13,Num(2)));
        StoreValue(v150.V.Deref,v33);
        v150.V.Put(ArcBinary('+',v150,Num(1)));
        StoreValue(v150.V.Deref,Builtin('ADR',[v32]));
      end;
      v152.V.Put(Num(0));
      tmp162 := Builtin('HIGH',[v37]).V.N;
      tmp163 := Num(1).V.N;
      while InLoop(v152,tmp162,tmp163) do begin
        ExCheckpoint;
        tmp164:=v37.V.Item(v152.V.N);
        ArcField(H,[tmp164],'tracks','fd.tracks').V.Put(Num(40));
        ArcField(H,[tmp164],'heads','fd.heads').V.Put(Num(1));
        ArcField(H,[tmp164],'secno','fd.secno').V.Put(Num(5));
        ArcField(H,[tmp164],'secsize','fd.secsize').V.Put(Num(1024));
        ArcField(H,[tmp164],'restrk','fd.restrk').V.Put(Num(0));
        ArcField(H,[tmp164],'status','fd.status').V.Put(Scalar('BITSET'));
        Advance(v152,tmp163);
      end;
      H.Call('Resource.Final',[Callback(@p147)]);
      p1([v151]);
    end;
    function p165(const A: array of ICell): ICell; { fdRead }
    var
      v166: ICell;
      v167: ICell;
      v168: ICell;
      v169: ICell;
      v170: ICell;
      v171: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v166:=A[0].V.Clone;
      v167:=A[1].V.Clone;
      v168:=A[2].V.Clone;
      v169:=A[3].V.Clone;
      v170:=Scalar('BOOLEAN');
      v171:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v41]);
      H.Call('Scheduler.?1',[]);
      v171.V.Put(v42);
      repeat
        ExCheckpoint;
        v170.V.Put(p76([v166,v167,v168,v169]));
        Builtin('DEC',[v171]);
        if Bool(v170.V.Truth and ArcBinary('#',v170,H.Lookup('FsPublic.IllegalDMA')).V.Truth).V.Truth then begin
          v30.V.Item(v166.V.N).V.Put(ArcUnary('-',Num(1)));
        end;
      until Bool(Bool(ArcUnary('NOT',v170).V.Truth or ArcBinary('=',v170,H.Lookup('FsPublic.NoVolume')).V.Truth).V.Truth or ArcBinary('=',v171,Num(0)).V.Truth).V.Truth;
      v36.V.Put(Num(200));
      H.Call('Scheduler.ExitGate',[v41]);
      H.Call('Scheduler.?0',[]);
      Exit(v170.V.Clone);
    end;
    function p172(const A: array of ICell): ICell; { fdWrite }
    var
      v173: ICell;
      v174: ICell;
      v175: ICell;
      v176: ICell;
      v177: ICell;
      v178: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v173:=A[0].V.Clone;
      v174:=A[1].V.Clone;
      v175:=A[2].V.Clone;
      v176:=A[3].V.Clone;
      v177:=Scalar('BOOLEAN');
      v178:=Scalar('INTEGER');
      H.Call('Scheduler.EnterGate',[v41]);
      H.Call('Scheduler.?1',[]);
      v178.V.Put(v42);
      repeat
        ExCheckpoint;
        v177.V.Put(p90([v173,v174,v175,v176]));
        Builtin('DEC',[v178]);
        if v177.V.Truth then begin
          v30.V.Item(v31.V.N).V.Put(ArcUnary('-',Num(1)));
        end;
      until Bool(Bool(ArcUnary('NOT',v177).V.Truth or ArcBinary('=',v177,H.Lookup('FsPublic.NoVolume')).V.Truth).V.Truth or ArcBinary('=',v178,Num(0)).V.Truth).V.Truth;
      v36.V.Put(Num(200));
      H.Call('Scheduler.ExitGate',[v41]);
      H.Call('Scheduler.?0',[]);
      Exit(v177.V.Clone);
    end;
    function p179(const A: array of ICell): ICell; { fdCFE }
    var
      v180: ICell;
      v181: ICell;
      v182: ICell;
      v183: ICell;
      v184: ICell;
      v185: ICell;
      tmp186: ICell;
      tmp187: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v180:=A[0].V.Clone;
      v181:=A[1].V.Clone;
      v182:=A[2].V.Clone;
      v183:=Scalar('BOOLEAN');
      v184:=Scalar('ADDRESS');
      v185:=Scalar('ADDRESS');
      H.Call('Scheduler.EnterGate',[v41]);
      H.Call('Scheduler.?1',[]);
      v183.V.Put(Bool(False));
      tmp186 := v181.V.Clone;
      if Matches(tmp186,Num(0),nil) then begin
        StoreValue(v182.V.Deref,ArcBinary('DIV',ArcBinary('*',ArcBinary('*',ArcBinary('*',ArcBinary('-',v37.V.Item(v180.V.N).V.Field('tracks'),v37.V.Item(v180.V.N).V.Field('restrk')),v37.V.Item(v180.V.N).V.Field('heads')),v37.V.Item(v180.V.N).V.Field('secno')),v37.V.Item(v180.V.N).V.Field('secsize')),Num(4096)));
      end else
      if Matches(tmp186,Num(1),nil) then begin
        v184.V.Put(v182);
        StoreValue(v184.V.Deref,TextValue(#75#114#111#110#111#115#32#70#68#67));
      end else
      if Matches(tmp186,Num(2),nil) then begin
      end else
      if Matches(tmp186,Num(3),nil) then begin
        v42.V.Put(v182.V.Deref);
        if ArcBinary('<',v42,Num(0)).V.Truth then begin
          v42.V.Put(Num(0));
        end;
        if ArcBinary('>',v42,Num(8)).V.Truth then begin
          v42.V.Put(Num(8));
        end;
      end else
      if Matches(tmp186,Num(4),nil) then begin
        v183.V.Put(Bool(False));
      end else
      if Matches(tmp186,Num(5),nil) then begin
        v183.V.Put(p103([v180,v182.V.Deref]));
        v36.V.Put(Num(200));
      end else
      if Matches(tmp186,Num(6),nil) then begin
        v185.V.Put(v182);
        if ArcBinary('#',v185,Scalar('ADDRESS')).V.Truth then begin
          tmp187:=v37.V.Item(v180.V.N);
          if ArcBinary('>',v185.V.Deref.V.Field('t'),Num(0)).V.Truth then begin
            ArcField(H,[tmp187],'tracks','fd.tracks').V.Put(v185.V.Deref.V.Field('t'));
          end;
          if ArcBinary('>',v185.V.Deref.V.Field('h'),Num(0)).V.Truth then begin
            ArcField(H,[tmp187],'heads','fd.heads').V.Put(v185.V.Deref.V.Field('h'));
          end;
          if ArcBinary('>',v185.V.Deref.V.Field('s'),Num(0)).V.Truth then begin
            ArcField(H,[tmp187],'secno','fd.secno').V.Put(v185.V.Deref.V.Field('s'));
          end;
          if ArcBinary('>',v185.V.Deref.V.Field('z'),Num(0)).V.Truth then begin
            ArcField(H,[tmp187],'secsize','fd.secsize').V.Put(v185.V.Deref.V.Field('z'));
          end;
          H.Call('Terminal.print',[TextValue(#77#105#110#105#102#108#111#112#112#121#32#37#100#58#32#104#101#97#100#115#61#37#100#32#116#114#97#99#107#115#61#37#100#32#115#101#99#110#111#61#37#100#32#115#101#99#115#105#122#101#61#37#100#92#110),v180,ArcField(H,[tmp187],'heads','fd.heads'),ArcField(H,[tmp187],'tracks','fd.tracks'),ArcField(H,[tmp187],'secno','fd.secno'),ArcField(H,[tmp187],'secsize','fd.secsize')]);
        end
        else begin
          v183.V.Put(H.Lookup('FsPublic.NoSuchCFE'));
        end;
      end else
      begin
        v183.V.Put(H.Lookup('FsPublic.NoSuchCFE'));
      end;
      H.Call('Scheduler.ExitGate',[v41]);
      H.Call('Scheduler.?0',[]);
      Exit(v183.V.Clone);
    end;
  begin
    Result:=nil;
    v11:=Num(1007616);
    v12:=Bool(False);
    v13:=Num(24);
    v14:=ArcBinary('<<',Num(92),Num(30));
    v15:=ArcBinary('<<',Num(89),Num(30));
    v16:=ArcBinary('<<',Num(90),Num(30));
    v17:=ArcBinary('<<',Num(91),Num(30));
    v18:=ArcBinary('<<',Num(80),Num(30));
    v19:=ArcBinary('<<',Num(81),Num(30));
    v20:=ArcBinary('<<',Num(82),Num(30));
    v21:=ArcBinary('<<',Num(83),Num(30));
    v22:=ArcBinary('<<',Num(84),Num(30));
    v23:=ArcBinary('<<',Num(85),Num(30));
    v24:=ArcBinary('<<',Num(86),Num(30));
    v25:=ArcBinary('<<',Num(87),Num(30));
    v26:=ArcBinary('<<',Num(88),Num(30));
    v27:=ArcBinary('<<',Num(94),Num(30));
    v28:=ArcBinary('<<',Num(95),Num(30));
    v29:=Scalar('ADDRESS');
    v30:=ArcVector(Num(0),Num(1),Scalar('INTEGER'));
    v31:=Scalar('INTEGER');
    v32:=Scalar('ADDRESS');
    v33:=Scalar('ADDRESS');
    v34:=H.NewValue('Scheduler.Signal');
    v35:=Scalar('INTEGER');
    v36:=Scalar('INTEGER');
    v37:=ArcVector(Num(0),Builtin('HIGH',[v30]),ArcRecord(['tracks','secno','secsize','heads','restrk','status'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')]));
    v38:=Scalar('INTEGER');
    v39:=Scalar('BITSET');
    v40:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
    v41:=H.NewValue('Scheduler.Gate');
    v42:=Scalar('INTEGER');
    v43:=Scalar('BOOLEAN');
    v44:=Scalar('BITSET');
    v148:=ArcVector(Num(0),Num(149),Scalar('INTEGER'));
    v188:=H.NewValue('Scheduler.Signal');
    v189:=Scalar('BOOLEAN');
    v190:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
    v191:=H.NewValue('Scheduler.ProcessId');
    p149([]);
    v42.V.Put(Num(8));
    H.Call('Scheduler.InitGate',[v41]);
    v191.V.Put(H.Call('Scheduler.MyTask',[]));
    p4([Builtin('ADR',[v40]),v191.V.Deref.V.Field('ParmLink'),Num(1)]);
    v40.V.Item(Num(2).V.N).V.Put(Character(0));
    if ArcBinary('=',v40,TextValue('')).V.Truth then begin
      v40.V.Put(TextValue(#109#102));
    end;
    v189.V.Put(H.Call('FsDrv.IamDriver',[v40,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),H.Lookup('FsDrv.blocked'),Callback(@p165),Callback(@p172),Callback(@p179)]));
    if v189.V.Truth then begin
      H.Call('FsPublic.VisFSerr',[v189,v190]);
      H.Call('Terminal.print',[v190]);
      Builtin('HALT',[Num(1)]);
    end;
    H.Call('Scheduler.InitSignal',[v188]);
    H.Call('Scheduler.Wait',[v188]);
    if Entry='SETM' then Exit(p1(Args));
    if Entry='GETM' then Exit(p3(Args));
    if Entry='MOVE' then Exit(p4(Args));
    if Entry='TRANSFER' then Exit(p8(Args));
    if Entry='out0' then Exit(p45(Args));
    if Entry='inp0' then Exit(p48(Args));
    if Entry='out' then Exit(p50(Args));
    if Entry='inp' then Exit(p53(Args));
    if Entry='int' then Exit(p55(Args));
    if Entry='argus' then Exit(p56(Args));
    if Entry='exec' then Exit(p57(Args));
    if Entry='select' then Exit(p60(Args));
    if Entry='seek00' then Exit(p64(Args));
    if Entry='step' then Exit(p66(Args));
    if Entry='move_head' then Exit(p68(Args));
    if Entry='buf_fd' then Exit(p73(Args));
    if Entry='buf_fd2' then Exit(p74(Args));
    if Entry='fd_buf' then Exit(p75(Args));
    if Entry='read' then Exit(p76(Args));
    if Entry='write' then Exit(p90(Args));
    if Entry='format' then Exit(p103(Args));
    if Entry='stop' then Exit(p147(Args));
    if Entry='init_driver' then Exit(p149(Args));
    if Entry='fdRead' then Exit(p165(Args));
    if Entry='fdWrite' then Exit(p172(Args));
    if Entry='fdCFE' then Exit(p179(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['FsDrv.IamDriver']);
  H.Require(['FsDrv.RemDriver']);
  H.Require(['FsDrv.blocked']);
  H.Require(['FsPublic.IllegalDMA']);
  H.Require(['FsPublic.NoSuchCFE']);
  H.Require(['FsPublic.NoSuchDrive']);
  H.Require(['FsPublic.NoVolume']);
  H.Require(['FsPublic.NotFoundSID']);
  H.Require(['FsPublic.NotFoundTrack0']);
  H.Require(['FsPublic.ReadError']);
  H.Require(['FsPublic.SeekError']);
  H.Require(['FsPublic.TimeOut']);
  H.Require(['FsPublic.VisFSerr']);
  H.Require(['FsPublic.WriteError']);
  H.Require(['FsPublic.WriteProtect']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.?0']);
  H.Require(['Scheduler.?1']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.InsertAction']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.RemoveAction']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Scheduler.new_process']);
  H.Require(['Terminal.print']);
  H.Require(['fd.CODE.GETM.30891d1675']);
  H.Require(['fd.CODE.SETM.f6f1f148ad']);
  H.Require(['fd.CODE.TRANSFER.44a41caa8b']);
  H.Require(['fd.CODE.inp0.c9a459984f']);
  H.Require(['fd.CODE.out0.3bb4221452']);
  Result:=Main([]);
end;
end.

unit abcVoc;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { abcVoc }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v10: ICell;
    v11: ICell;
    v12: ICell;
    v13: ICell;
    function p5(const A: array of ICell): ICell; { InitCoder }
    var
      v6: ICell;
      v7: ICell;
      tmp8: Integer;
      tmp9: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v6:=Scalar('CHAR');
      v7:=Scalar('CHAR');
      v7.V.Put(Character(0));
      v6.V.Put(Character(0));
      tmp8 := Character(255).V.N;
      tmp9 := Num(1).V.N;
      while InLoop(v6,tmp8,tmp9) do begin
        ExCheckpoint;
        if H.Call('Misc.Letter?',[v6]).V.Truth then begin
          v1.V.Item(v6.V.N).V.Put(v7);
          Builtin('INC',[v7]);
        end
        else begin
          v1.V.Item(v6.V.N).V.Put(CastTo(Scalar('CHAR'),v3));
        end;
        Advance(v6,tmp9);
      end;
    end;
    function p14(const A: array of ICell): ICell; { InitMap }
    var
      v15: ICell;
      tmp16: Integer;
      tmp17: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v15:=Scalar('INTEGER');
      v15.V.Put(Num(0));
      tmp16 := Builtin('HIGH',[v10]).V.N;
      tmp17 := Num(1).V.N;
      while InLoop(v15,tmp16,tmp17) do begin
        ExCheckpoint;
        v10.V.Item(v15.V.N).V.Put(Num(0));
        Advance(v15,tmp17);
      end;
    end;
    function p18(const A: array of ICell): ICell; { map? }
    var
      v19: ICell;
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v19:=A[0].V.Clone;
      v20:=Scalar('CHAR');
      v20.V.Put(v1.V.Item(v19.V.N));
      if ArcBinary('#',v20,CastTo(Scalar('CHAR'),v3)).V.Truth then begin
        Exit(v10.V.Item(CastTo(Scalar('INTEGER'),v20).V.N).V.Clone);
      end
      else begin
        Exit(Num(0).V.Clone);
      end;
    end;
    function p21(const A: array of ICell): ICell; { map! }
    var
      v22: ICell;
      v23: ICell;
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v22:=A[0].V.Clone;
      v23:=A[1].V.Clone;
      v24:=Scalar('CHAR');
      v24.V.Put(v1.V.Item(v22.V.N));
      if ArcBinary('#',v24,CastTo(Scalar('CHAR'),v3)).V.Truth then begin
        v10.V.Item(CastTo(Scalar('INTEGER'),v24).V.N).V.Put(v23);
      end;
    end;
    function p25(const A: array of ICell): ICell; { ReadWrd }
    var
      v26: ICell;
      v27: ICell;
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v26:=A[0].V.Clone;
      v27:=A[1];
      v28:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('>=',v26,ArcBinary('*',v3,Num(4))),Num(74)]);
      if ArcBinary('#',v26,Num(0)).V.Truth then begin
        v28.V.Put(H.Call('Streams.Seek',[v11,v26,Num(0)]));
        if ArcBinary('<',v28,Num(0)).V.Truth then begin
          Exit(v28.V.Clone);
        end;
        v28.V.Put(H.Call('Streams.Read',[v11,Builtin('ADR',[v27]),Builtin('BYTES',[v27])]));
      end
      else begin
        v28.V.Put(ArcUnary('-',Num(1)));
      end;
      Exit(v28.V.Clone);
    end;
    function p29(const A: array of ICell): ICell; { WriteWrd }
    var
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v30:=A[0].V.Clone;
      v31:=A[1];
      Builtin('ASSERT',[ArcBinary('>=',v30,ArcBinary('*',v3,Num(4)))]);
      v30.V.Put(H.Call('Streams.Seek',[v11,v30,Num(0)]));
      if ArcBinary('<',v30,Num(0)).V.Truth then begin
        Exit(v30.V.Clone);
      end;
      Exit(H.Call('Streams.Write',[v11,Builtin('ADR',[v31]),Builtin('BYTES',[v31])]).V.Clone);
    end;
    function p32(const A: array of ICell): ICell; { ReadS }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v33:=A[0].V.Clone;
      v34:=A[1].V.Clone;
      v35:=A[2];
      v36:=Scalar('INTEGER');
      if ArcBinary('>=',v34,Num(0)).V.Truth then begin
        v36.V.Put(H.Call('Streams.Seek',[v33,v34,Num(0)]));
        if ArcBinary('<',v36,Num(0)).V.Truth then begin
          Exit(v36.V.Clone);
        end;
        Exit(H.Call('Streams.GetS',[v33,v35]).V.Clone);
      end
      else begin
        Exit(v34.V.Clone);
      end;
    end;
    function p37(const A: array of ICell): ICell; { OpenVoc }
    var
      v38: ICell;
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v38:=A[0].V.Clone;
      v39:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v40:=Scalar('INTEGER');
      H.Call('Strings.Str1',[v39,v38]);
      H.Call('FileNames.ChangeExt',[v39,TextValue(#120)]);
      v11.V.Put(H.Call('Streams.LookUp',[v39]));
      if ArcBinary('>=',v11,Num(0)).V.Truth then begin
        H.Call('FileNames.ChangeExt',[v39,TextValue(#114)]);
        v12.V.Put(H.Call('Streams.LookUp',[v39]));
        if ArcBinary('>=',v12,Num(0)).V.Truth then begin
          H.Call('FileNames.ChangeExt',[v39,TextValue(#116)]);
          v13.V.Put(H.Call('Streams.LookUp',[v39]));
          if ArcBinary('>=',v13,Num(0)).V.Truth then begin
            v40.V.Put(H.Call('Streams.Read',[v11,Builtin('ADR',[v10]),Builtin('BYTES',[v10])]));
            if ArcBinary('>=',v40,Num(0)).V.Truth then begin
              v2.V.Put(Bool(True));
              Exit(Num(0).V.Clone);
            end
            else begin
              v40.V.Put(ArcUnary('-',Num(1)));
            end;
          end
          else begin
            v40.V.Put(v13);
          end;
        end
        else begin
          v40.V.Put(v12);
        end;
      end
      else begin
        v40.V.Put(v11);
      end;
      Exit(v40.V.Clone);
    end;
    function p41(const A: array of ICell): ICell; { CreateVoc }
    var
      v42: ICell;
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v42:=A[0].V.Clone;
      v43:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v44:=Scalar('INTEGER');
      if v2.V.Truth then begin
        Exit(H.Lookup('abcDefs.ExistOpened').V.Clone);
      end;
      H.Call('Strings.Str1',[v43,v42]);
      H.Call('FileNames.ChangeExt',[v43,TextValue(#120)]);
      v11.V.Put(H.Call('Streams.Create',[v43]));
      if ArcBinary('>=',v11,Num(0)).V.Truth then begin
        H.Call('FileNames.ChangeExt',[v43,TextValue(#114)]);
        v12.V.Put(H.Call('Streams.Create',[v43]));
        if ArcBinary('>=',v12,Num(0)).V.Truth then begin
          H.Call('FileNames.ChangeExt',[v43,TextValue(#116)]);
          v13.V.Put(H.Call('Streams.Create',[v43]));
          if ArcBinary('>=',v13,Num(0)).V.Truth then begin
            p14([]);
            v44.V.Put(H.Call('Streams.Write',[v11,Builtin('ADR',[v10]),Builtin('BYTES',[v10])]));
            if ArcBinary('>=',v44,Num(0)).V.Truth then begin
              v2.V.Put(Bool(True));
              Exit(Num(0).V.Clone);
            end;
          end
          else begin
            v44.V.Put(v13);
          end;
        end
        else begin
          v44.V.Put(v12);
        end;
      end
      else begin
        v44.V.Put(v11);
      end;
      Exit(v44.V.Clone);
    end;
    function p45(const A: array of ICell): ICell; { CloseVoc }
    var
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v46:=Scalar('INTEGER');
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(H.Lookup('abcDefs.NotOpened').V.Clone);
      end;
      v46.V.Put(H.Call('Streams.Seek',[v11,Num(0),Num(0)]));
      if ArcBinary('>=',v46,Num(0)).V.Truth then begin
        v46.V.Put(H.Call('Streams.Write',[v11,Builtin('ADR',[v10]),Builtin('BYTES',[v10])]));
        if ArcBinary('>=',v46,Num(0)).V.Truth then begin
          v46.V.Put(H.Call('Streams.Close',[v11]));
          if ArcBinary('>=',v46,Num(0)).V.Truth then begin
            v46.V.Put(H.Call('Streams.Close',[v12]));
            if ArcBinary('>=',v46,Num(0)).V.Truth then begin
              v46.V.Put(H.Call('Streams.Close',[v13]));
            end;
          end;
        end;
      end;
      v2.V.Put(Bool(False));
      Exit(v46.V.Clone);
    end;
    function p47(const A: array of ICell): ICell; { FindWrd }
    var
      v48: ICell;
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v48:=A[0].V.Clone;
      v49:=A[1].V.Clone;
      v50:=A[2];
      v51:=A[3];
      v52:=Scalar('INTEGER');
      if ArcBinary('=',v49,Num(0)).V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      v52.V.Put(p25([v49,v50]));
      if ArcBinary('>=',v52,Num(0)).V.Truth then begin
        v52.V.Put(p32([v12,v50.V.Item(Num(2).V.N),v51]));
        if ArcBinary('>=',v52,Num(0)).V.Truth then begin
          if ArcBinary('=',v51,v48).V.Truth then begin
            Exit(Num(1).V.Clone);
          end
          else
          if ArcBinary('<',v48,v51).V.Truth then begin
            Exit(p47([v48,v50.V.Item(Num(0).V.N),v50,v51]).V.Clone);
          end
          else begin
            Exit(p47([v48,v50.V.Item(Num(1).V.N),v50,v51]).V.Clone);
          end;
        end;
      end;
      Exit(v52.V.Clone);
    end;
    function p53(const A: array of ICell): ICell; { FindWord }
    var
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v54:=A[0].V.Clone;
      v55:=A[1];
      v56:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v57:=Scalar('INTEGER');
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(H.Lookup('abcDefs.NotOpened').V.Clone);
      end;
      v57.V.Put(p18([v54.V.Item(Num(0).V.N)]));
      if ArcBinary('#',v57,Num(0)).V.Truth then begin
        v57.V.Put(p47([v54,v57,v56,v55.V.Field('org')]));
        if ArcBinary('>',v57,Num(0)).V.Truth then begin
          v57.V.Put(p32([v13,v56.V.Item(Num(3).V.N),v55.V.Field('trn')]));
          if ArcBinary('>=',v57,Num(0)).V.Truth then begin
            v57.V.Put(Num(1));
          end;
        end;
      end;
      Exit(v57.V.Clone);
    end;
    function p58(const A: array of ICell): ICell; { FindPlace }
    var
      v59: ICell;
      v60: ICell;
      v61: ICell;
      v62: ICell;
      v63: ICell;
      v64: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v59:=A[0].V.Clone;
      v60:=A[1].V.Clone;
      v61:=A[2];
      v62:=Scalar('INTEGER');
      v63:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v64:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      if ArcBinary('=',v60,Num(0)).V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      v62.V.Put(p25([v60,v63]));
      if ArcBinary('>=',v62,Num(0)).V.Truth then begin
        v62.V.Put(p32([v12,v63.V.Item(Num(2).V.N),v64]));
        if ArcBinary('>=',v62,Num(0)).V.Truth then begin
          if ArcBinary('=',v64,v59).V.Truth then begin
            Exit(Num(0).V.Clone);
          end
          else
          if ArcBinary('<',v59,v64).V.Truth then begin
            v61.V.Put(Num(0));
            v62.V.Put(p58([v59,v63.V.Item(Num(0).V.N),v61]));
          end
          else begin
            v61.V.Put(Num(1));
            v62.V.Put(p58([v59,v63.V.Item(Num(1).V.N),v61]));
          end;
          if ArcBinary('=',v62,Num(0)).V.Truth then begin
            Exit(v60.V.Clone);
          end
          else begin
            Exit(v62.V.Clone);
          end;
        end;
      end;
      Exit(v62.V.Clone);
    end;
    function p65(const A: array of ICell): ICell; { PutWord }
    var
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v66:=A[0].V.Clone;
      v67:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v68:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=H.NewValue('abcVoc.Word');
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(H.Lookup('abcDefs.NotOpened').V.Clone);
      end;
      if ArcBinary('>',p53([v66.V.Field('org'),v72]),Num(0)).V.Truth then begin
        Exit(Num(1).V.Clone);
      end;
      v67.V.Item(Num(2).V.N).V.Put(H.Call('Streams.Seek',[v12,Num(0),Num(2)]));
      if ArcBinary('>=',v67.V.Item(Num(2).V.N),Num(0)).V.Truth then begin
        v67.V.Item(Num(3).V.N).V.Put(H.Call('Streams.Seek',[v13,Num(0),Num(2)]));
        if ArcBinary('>=',v67.V.Item(Num(3).V.N),Num(0)).V.Truth then begin
          H.Call('Streams.PutS',[v12,v66.V.Field('org')]);
          H.Call('Streams.PutC',[v12,H.Lookup('ASCII.NL')]);
          H.Call('Streams.PutS',[v13,v66.V.Field('trn')]);
          H.Call('Streams.PutC',[v13,H.Lookup('ASCII.NL')]);
          v67.V.Item(Num(0).V.N).V.Put(Num(0));
          v67.V.Item(Num(1).V.N).V.Put(Num(0));
          v69.V.Put(H.Call('Streams.Seek',[v11,Num(0),Num(2)]));
          if ArcBinary('>=',v69,Num(0)).V.Truth then begin
            v70.V.Put(H.Call('Streams.Write',[v11,Builtin('ADR',[v67]),Builtin('BYTES',[v67])]));
            if ArcBinary('>',v70,Num(0)).V.Truth then begin
              v70.V.Put(p18([v66.V.Field('org').V.Item(Num(0).V.N)]));
              if ArcBinary('#',v70,Num(0)).V.Truth then begin
                v70.V.Put(p58([v66.V.Field('org'),v70,v71]));
                if ArcBinary('>',v70,Num(0)).V.Truth then begin
                  v70.V.Put(p25([v70,v67]));
                  if ArcBinary('>=',v70,Num(0)).V.Truth then begin
                    v67.V.Item(v71.V.N).V.Put(v69);
                    v70.V.Put(H.Call('Streams.Seek',[v11,ArcUnary('-',Builtin('BYTES',[v67])),Num(1)]));
                    if ArcBinary('>=',v70,Num(0)).V.Truth then begin
                      v70.V.Put(H.Call('Streams.Write',[v11,Builtin('ADR',[v67]),Builtin('BYTES',[v67])]));
                    end;
                  end;
                end;
              end
              else begin
                p21([v66.V.Field('org').V.Item(Num(0).V.N),v69]);
                v70.V.Put(Num(0));
              end;
            end;
          end
          else begin
            v70.V.Put(v69);
          end;
        end
        else begin
          v70.V.Put(v67.V.Item(Num(3).V.N));
        end;
      end
      else begin
        v70.V.Put(v67.V.Item(Num(2).V.N));
      end;
      Exit(v70.V.Clone);
    end;
    function p73(const A: array of ICell): ICell; { IterTree }
    var
      v74: ICell;
      v75: ICell;
      v76: ICell;
      v77: ICell;
      v78: ICell;
      function p79(const A: array of ICell): ICell; { IterOne }
      var
        v80: ICell;
        v81: ICell;
        v82: ICell;
        v83: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v80:=A[0].V.Clone;
        v81:=Scalar('INTEGER');
        v82:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
        v83:=Scalar('BOOLEAN');
        if ArcBinary('>',v80,Num(0)).V.Truth then begin
          v81.V.Put(p25([v80,v82]));
          if ArcBinary('>=',v81,Num(0)).V.Truth then begin
            v81.V.Put(p79([v82.V.Item(Num(0).V.N)]));
            if ArcBinary('>=',v81,Num(0)).V.Truth then begin
              v81.V.Put(p32([v12,v82.V.Item(Num(2).V.N),v76.V.Field('org')]));
              if Bool(ArcBinary('>=',v81,Num(0)).V.Truth and H.Call('Pattern.Match',[v74,v76.V.Field('org')]).V.Truth).V.Truth then begin
                v81.V.Put(p32([v13,v82.V.Item(Num(3).V.N),v76.V.Field('trn')]));
                if ArcBinary('>=',v81,Num(0)).V.Truth then begin
                  v83.V.Put(v75.V.Invoke([v76]));
                  if v83.V.Truth then begin
                    Exit(H.Lookup('abcDefs.NoSuchWord').V.Clone);
                  end;
                end;
              end;
            end;
          end;
          if ArcBinary('>=',v81,Num(0)).V.Truth then begin
            v81.V.Put(p79([v82.V.Item(Num(1).V.N)]));
          end;
        end
        else begin
          v81.V.Put(Num(0));
        end;
        Exit(v81.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v74:=A[0].V.Clone;
      v75:=A[1].V.Clone;
      v76:=H.NewValue('abcVoc.Word');
      v77:=Scalar('INTEGER');
      v78:=Scalar('INTEGER');
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(H.Lookup('abcDefs.NotOpened').V.Clone);
      end;
      if ArcBinary('=',v74.V.Item(Num(0).V.N),TextValue(#42)).V.Truth then begin
        v77.V.Put(Num(0));
        repeat
          ExCheckpoint;
          v78.V.Put(p79([p18([CastTo(Scalar('CHAR'),v77)])]));
          Builtin('INC',[v77]);
        until Bool(ArcBinary('<',v78,Num(0)).V.Truth or ArcBinary('>',v77,Num(255)).V.Truth).V.Truth;
        if ArcBinary('=',v78,H.Lookup('abcDefs.NoSuchWord')).V.Truth then begin
          v78.V.Put(Num(0));
        end;
      end
      else begin
        v78.V.Put(p79([p18([v74.V.Item(Num(0).V.N)])]));
        if ArcBinary('=',v78,H.Lookup('abcDefs.NoSuchWord')).V.Truth then begin
          v78.V.Put(Num(0));
        end;
      end;
      Exit(v78.V.Clone);
    end;
    function p84(const A: array of ICell): ICell; { FindDel }
    var
      v85: ICell;
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v85:=A[0].V.Clone;
      v86:=A[1];
      v87:=A[2].V.Clone;
      v88:=A[3];
      v89:=Scalar('INTEGER');
      v90:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      if ArcBinary('>',v87,Num(0)).V.Truth then begin
        v89.V.Put(p25([v87,v88]));
        if ArcBinary('>=',v89,Num(0)).V.Truth then begin
          v89.V.Put(p32([v12,v88.V.Item(Num(2).V.N),v90]));
          if ArcBinary('>=',v89,Num(0)).V.Truth then begin
            if ArcBinary('=',v90,v85).V.Truth then begin
              Exit(Num(1).V.Clone);
            end
            else
            if ArcBinary('<',v90,v85).V.Truth then begin
              v86.V.Put(Num(1));
            end
            else begin
              v86.V.Put(Num(0));
            end;
            v89.V.Put(p84([v85,v86,v88.V.Item(v86.V.N),v88]));
            if ArcBinary('=',v89,Num(1)).V.Truth then begin
              Exit(v87.V.Clone);
            end
            else begin
              Exit(v89.V.Clone);
            end;
          end;
        end;
      end
      else begin
        v89.V.Put(Num(0));
      end;
      Exit(v89.V.Clone);
    end;
    function p91(const A: array of ICell): ICell; { Connect }
    var
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
      v97: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v92:=A[0].V.Clone;
      v93:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v94:=Scalar('INTEGER');
      v95:=Scalar('INTEGER');
      v96:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v97:=Scalar('INTEGER');
      if ArcBinary('=',v92,Num(0)).V.Truth then begin
        Exit(Num(1).V.Clone);
      end;
      v95.V.Put(p25([v92,v93]));
      if ArcBinary('<',v95,Num(0)).V.Truth then begin
        Exit(v95.V.Clone);
      end;
      v95.V.Put(p32([v12,v93.V.Item(Num(2).V.N),v96]));
      if ArcBinary('<',v95,Num(0)).V.Truth then begin
        Exit(v95.V.Clone);
      end;
      v95.V.Put(p18([v96.V.Item(Num(0).V.N)]));
      Builtin('ASSERT',[ArcBinary('>',v95,Num(0)),Num(75)]);
      v94.V.Put(p58([v96,v95,v97]));
      if ArcBinary('<',v94,Num(0)).V.Truth then begin
        Exit(v94.V.Clone);
      end;
      v95.V.Put(p25([v94,v93]));
      if ArcBinary('<',v95,Num(0)).V.Truth then begin
        Exit(v95.V.Clone);
      end;
      v93.V.Item(v97.V.N).V.Put(v92);
      Exit(p29([v94,v93]).V.Clone);
    end;
    function p98(const A: array of ICell): ICell; { GetWord }
    var
      v99: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v99:=A[0].V.Clone;
      v100:=A[1];
      v101:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v102:=Scalar('INTEGER');
      v103:=Scalar('INTEGER');
      v104:=Scalar('INTEGER');
      v105:=Scalar('INTEGER');
      v106:=Scalar('INTEGER');
      v107:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(H.Lookup('abcDefs.NotOpened').V.Clone);
      end;
      v103.V.Put(p18([v99.V.Item(Num(0).V.N)]));
      if ArcBinary('>',v103,Num(0)).V.Truth then begin
        v102.V.Put(p84([v99,v106,v103,v101]));
        if ArcBinary('>',v102,Num(0)).V.Truth then begin
          v104.V.Put(v101.V.Item(Num(0).V.N));
          v105.V.Put(v101.V.Item(Num(1).V.N));
          v103.V.Put(p32([v12,v101.V.Item(Num(2).V.N),v100.V.Field('org')]));
          if ArcBinary('>=',v103,Num(0)).V.Truth then begin
            v103.V.Put(p32([v13,v101.V.Item(Num(3).V.N),v100.V.Field('trn')]));
            if ArcBinary('>=',v103,Num(0)).V.Truth then begin
              if ArcBinary('#',v102,Num(1)).V.Truth then begin
                v103.V.Put(p25([v102,v101]));
                if ArcBinary('>=',v103,Num(0)).V.Truth then begin
                  v101.V.Item(v106.V.N).V.Put(Num(0));
                  v103.V.Put(p29([v102,v101]));
                  if ArcBinary('<',v103,Num(0)).V.Truth then begin
                    Exit(v103.V.Clone);
                  end;
                end;
              end
              else begin
                if ArcBinary('>',v105,Num(0)).V.Truth then begin
                  p21([v99.V.Item(Num(0).V.N),v105]);
                  v105.V.Put(Num(0));
                end
                else
                if ArcBinary('>',v104,Num(0)).V.Truth then begin
                  p21([v99.V.Item(Num(0).V.N),v104]);
                  Exit(Num(1).V.Clone);
                end
                else begin
                  p21([v99.V.Item(Num(0).V.N),Num(0)]);
                  Exit(Num(1).V.Clone);
                end;
              end;
              v103.V.Put(p91([v105]));
              if ArcBinary('>=',v103,Num(0)).V.Truth then begin
                v103.V.Put(p91([v104]));
              end;
            end;
          end;
        end;
      end;
      Exit(v103.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v2:=Scalar('BOOLEAN');
    v3:=Num(116);
    v4:=TextValue(#118#118#118);
    v10:=ArcVector(Num(0),v3,Scalar('INTEGER'));
    v11:=H.NewValue('Streams.Stream');
    v12:=H.NewValue('Streams.Stream');
    v13:=H.NewValue('Streams.Stream');
    p5([]);
    v2.V.Put(Bool(False));
    if Entry='InitCoder' then Exit(p5(Args));
    if Entry='InitMap' then Exit(p14(Args));
    if Entry='map?' then Exit(p18(Args));
    if Entry='map!' then Exit(p21(Args));
    if Entry='ReadWrd' then Exit(p25(Args));
    if Entry='WriteWrd' then Exit(p29(Args));
    if Entry='ReadS' then Exit(p32(Args));
    if Entry='OpenVoc' then Exit(p37(Args));
    if Entry='CreateVoc' then Exit(p41(Args));
    if Entry='CloseVoc' then Exit(p45(Args));
    if Entry='FindWrd' then Exit(p47(Args));
    if Entry='FindWord' then Exit(p53(Args));
    if Entry='FindPlace' then Exit(p58(Args));
    if Entry='PutWord' then Exit(p65(Args));
    if Entry='IterTree' then Exit(p73(Args));
    if Entry='FindDel' then Exit(p84(Args));
    if Entry='Connect' then Exit(p91(Args));
    if Entry='GetWord' then Exit(p98(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.NL']);
  H.Require(['FileNames.ChangeExt']);
  H.Require(['Misc.Letter?']);
  H.Require(['Pattern.Match']);
  H.Require(['Streams.Close']);
  H.Require(['Streams.Create']);
  H.Require(['Streams.GetS']);
  H.Require(['Streams.LookUp']);
  H.Require(['Streams.PutC']);
  H.Require(['Streams.PutS']);
  H.Require(['Streams.Read']);
  H.Require(['Streams.Seek']);
  H.Require(['Streams.Stream']);
  H.Require(['Streams.Write']);
  H.Require(['Strings.Str1']);
  H.Require(['abcDefs.ExistOpened']);
  H.Require(['abcDefs.NoSuchWord']);
  H.Require(['abcDefs.NotOpened']);
  H.Require(['abcVoc.HIGH.Ptrs']);
  H.Require(['abcVoc.IterProc']);
  H.Require(['abcVoc.Word']);
  Result:=Main([]);
end;
end.

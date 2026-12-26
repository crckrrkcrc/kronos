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
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v27: ICell;
    v28: ICell;
    v29: ICell;
    v30: ICell;
    function p8(const A:array of ICell):ICell; forward;
    function p9(const A: array of ICell): ICell; { Letter? }
    var
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v10:=A[0].V.Clone;
      v10.V.Put(p8([v10]));
      Exit(Bool(ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v10]),Builtin('ORD',[TextValue(#65)])),AddRange(Scalar('BITSET'),Num(0),Num(25))).V.Truth or ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v10]),Builtin('ORD',[TextValue(#224)])),AddRange(Scalar('BITSET'),Num(0),Num(31))).V.Truth).V.Clone);
    end;
    function p11(const A: array of ICell): ICell; { Latin? }
    var
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0].V.Clone;
      Exit(Bool(ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v12]),Builtin('ORD',[TextValue(#65)])),AddRange(Scalar('BITSET'),Num(0),Num(25))).V.Truth or ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v12]),Builtin('ORD',[TextValue(#97)])),AddRange(Scalar('BITSET'),Num(0),Num(25))).V.Truth).V.Clone);
    end;
    function p13(const A: array of ICell): ICell; { Kiril? }
    var
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0].V.Clone;
      Exit(Bool(ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v14]),Builtin('ORD',[TextValue(#224)])),AddRange(Scalar('BITSET'),Num(0),Num(31))).V.Truth or ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v14]),Builtin('ORD',[TextValue(#192)])),AddRange(Scalar('BITSET'),Num(0),Num(31))).V.Truth).V.Clone);
    end;
    function p15(const A:array of ICell):ICell; forward;
    function p8(const A: array of ICell): ICell; { Capital }
    var
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v16:=A[0].V.Clone;
      if p15([v16]).V.Truth then begin
        if p13([v16]).V.Truth then begin
          Builtin('INC',[v16,Num(32)]);
        end
        else begin
          Builtin('DEC',[v16,Num(32)]);
        end;
      end;
      Exit(v16.V.Clone);
    end;
    function p17(const A:array of ICell):ICell; forward;
    function p18(const A: array of ICell): ICell; { Bold }
    var
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v19:=A[0].V.Clone;
      if p17([v19]).V.Truth then begin
        if p13([v19]).V.Truth then begin
          Builtin('DEC',[v19,Num(32)]);
        end
        else begin
          Builtin('INC',[v19,Num(32)]);
        end;
      end;
      Exit(v19.V.Clone);
    end;
    function p17(const A: array of ICell): ICell; { Capital? }
    var
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0].V.Clone;
      Exit(Bool(ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v20]),Builtin('ORD',[TextValue(#224)])),AddRange(Scalar('BITSET'),Num(0),Num(31))).V.Truth or ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v20]),Builtin('ORD',[TextValue(#65)])),AddRange(Scalar('BITSET'),Num(0),Num(26))).V.Truth).V.Clone);
    end;
    function p15(const A: array of ICell): ICell; { Bold? }
    var
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0].V.Clone;
      Exit(Bool(ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v21]),Builtin('ORD',[TextValue(#192)])),AddRange(Scalar('BITSET'),Num(0),Num(31))).V.Truth or ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v21]),Builtin('ORD',[TextValue(#97)])),AddRange(Scalar('BITSET'),Num(0),Num(26))).V.Truth).V.Clone);
    end;
    function p22(const A: array of ICell): ICell; { InitCoder }
    var
      v23: ICell;
      v24: ICell;
      tmp25: Integer;
      tmp26: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v23:=Scalar('CHAR');
      v24:=Scalar('CHAR');
      v24.V.Put(Character(0));
      v23.V.Put(Character(0));
      tmp25 := Character(255).V.N;
      tmp26 := Num(1).V.N;
      while InLoop(v23,tmp25,tmp26) do begin
        ExCheckpoint;
        if p9([v23]).V.Truth then begin
          v1.V.Item(v23.V.N).V.Put(v24);
          Builtin('INC',[v24]);
        end
        else begin
          v1.V.Item(v23.V.N).V.Put(CastTo(Scalar('CHAR'),v3));
        end;
        Advance(v23,tmp26);
      end;
    end;
    function p31(const A: array of ICell): ICell; { InitMap }
    var
      v32: ICell;
      tmp33: Integer;
      tmp34: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v32:=Scalar('INTEGER');
      v32.V.Put(Num(0));
      tmp33 := Builtin('HIGH',[v27]).V.N;
      tmp34 := Num(1).V.N;
      while InLoop(v32,tmp33,tmp34) do begin
        ExCheckpoint;
        v27.V.Item(v32.V.N).V.Put(Num(0));
        Advance(v32,tmp34);
      end;
    end;
    function p35(const A: array of ICell): ICell; { map? }
    var
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v36:=A[0].V.Clone;
      v37:=Scalar('CHAR');
      v37.V.Put(v1.V.Item(v36.V.N));
      if ArcBinary('#',v37,CastTo(Scalar('CHAR'),v3)).V.Truth then begin
        Exit(v27.V.Item(CastTo(Scalar('INTEGER'),v37).V.N).V.Clone);
      end
      else begin
        Exit(Num(0).V.Clone);
      end;
    end;
    function p38(const A: array of ICell): ICell; { map! }
    var
      v39: ICell;
      v40: ICell;
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v39:=A[0].V.Clone;
      v40:=A[1].V.Clone;
      v41:=Scalar('CHAR');
      v41.V.Put(v1.V.Item(v39.V.N));
      if ArcBinary('#',v41,CastTo(Scalar('CHAR'),v3)).V.Truth then begin
        v27.V.Item(CastTo(Scalar('INTEGER'),v41).V.N).V.Put(v40);
      end;
    end;
    function p42(const A: array of ICell): ICell; { ReadWrd }
    var
      v43: ICell;
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v43:=A[0].V.Clone;
      v44:=A[1];
      v45:=Scalar('INTEGER');
      Builtin('ASSERT',[ArcBinary('>=',v43,ArcBinary('*',v3,Num(4))),Num(74)]);
      if ArcBinary('#',v43,Num(0)).V.Truth then begin
        v45.V.Put(H.Call('Streams.Seek',[v28,v43,Num(0)]));
        if ArcBinary('<',v45,Num(0)).V.Truth then begin
          Exit(v45.V.Clone);
        end;
        v45.V.Put(H.Call('Streams.Read',[v28,Builtin('ADR',[v44]),Builtin('BYTES',[v44])]));
      end
      else begin
        v45.V.Put(ArcUnary('-',Num(1)));
      end;
      Exit(v45.V.Clone);
    end;
    function p46(const A: array of ICell): ICell; { WriteWrd }
    var
      v47: ICell;
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v47:=A[0].V.Clone;
      v48:=A[1];
      Builtin('ASSERT',[ArcBinary('>=',v47,ArcBinary('*',v3,Num(4)))]);
      v47.V.Put(H.Call('Streams.Seek',[v28,v47,Num(0)]));
      if ArcBinary('<',v47,Num(0)).V.Truth then begin
        Exit(v47.V.Clone);
      end;
      Exit(H.Call('Streams.Write',[v28,Builtin('ADR',[v48]),Builtin('BYTES',[v48])]).V.Clone);
    end;
    function p49(const A: array of ICell): ICell; { ReadS }
    var
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v50:=A[0].V.Clone;
      v51:=A[1].V.Clone;
      v52:=A[2];
      v53:=Scalar('INTEGER');
      if ArcBinary('>=',v51,Num(0)).V.Truth then begin
        v53.V.Put(H.Call('Streams.Seek',[v50,v51,Num(0)]));
        if ArcBinary('<',v53,Num(0)).V.Truth then begin
          Exit(v53.V.Clone);
        end;
        Exit(H.Call('Streams.GetS',[v50,v52]).V.Clone);
      end
      else begin
        Exit(v51.V.Clone);
      end;
    end;
    function p54(const A: array of ICell): ICell; { OpenVoc }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v55:=A[0].V.Clone;
      v56:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v57:=Scalar('INTEGER');
      H.Call('Strings.Str1',[v56,v55]);
      H.Call('FileNames.ChangeExt',[v56,TextValue(#120)]);
      v28.V.Put(H.Call('Streams.LookUp',[v56]));
      if ArcBinary('>=',v28,Num(0)).V.Truth then begin
        H.Call('FileNames.ChangeExt',[v56,TextValue(#114)]);
        v29.V.Put(H.Call('Streams.LookUp',[v56]));
        if ArcBinary('>=',v29,Num(0)).V.Truth then begin
          H.Call('FileNames.ChangeExt',[v56,TextValue(#116)]);
          v30.V.Put(H.Call('Streams.LookUp',[v56]));
          if ArcBinary('>=',v30,Num(0)).V.Truth then begin
            v57.V.Put(H.Call('Streams.Read',[v28,Builtin('ADR',[v27]),Builtin('BYTES',[v27])]));
            if ArcBinary('>=',v57,Num(0)).V.Truth then begin
              v2.V.Put(Bool(True));
              Exit(Num(0).V.Clone);
            end
            else begin
              v57.V.Put(ArcUnary('-',Num(1)));
            end;
          end
          else begin
            v57.V.Put(v30);
          end;
        end
        else begin
          v57.V.Put(v29);
        end;
      end
      else begin
        v57.V.Put(v28);
      end;
      Exit(v57.V.Clone);
    end;
    function p58(const A: array of ICell): ICell; { CreateVoc }
    var
      v59: ICell;
      v60: ICell;
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      v60:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v61:=Scalar('INTEGER');
      if v2.V.Truth then begin
        Exit(v5.V.Clone);
      end;
      H.Call('Strings.Str1',[v60,v59]);
      H.Call('FileNames.ChangeExt',[v60,TextValue(#120)]);
      v28.V.Put(H.Call('Streams.Create',[v60]));
      if ArcBinary('>=',v28,Num(0)).V.Truth then begin
        H.Call('FileNames.ChangeExt',[v60,TextValue(#114)]);
        v29.V.Put(H.Call('Streams.Create',[v60]));
        if ArcBinary('>=',v29,Num(0)).V.Truth then begin
          H.Call('FileNames.ChangeExt',[v60,TextValue(#116)]);
          v30.V.Put(H.Call('Streams.Create',[v60]));
          if ArcBinary('>=',v30,Num(0)).V.Truth then begin
            p31([]);
            v61.V.Put(H.Call('Streams.Write',[v28,Builtin('ADR',[v27]),Builtin('BYTES',[v27])]));
            if ArcBinary('>=',v61,Num(0)).V.Truth then begin
              v2.V.Put(Bool(True));
              Exit(Num(0).V.Clone);
            end;
          end
          else begin
            v61.V.Put(v30);
          end;
        end
        else begin
          v61.V.Put(v29);
        end;
      end
      else begin
        v61.V.Put(v28);
      end;
      Exit(v61.V.Clone);
    end;
    function p62(const A: array of ICell): ICell; { CloseVoc }
    var
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v63:=Scalar('INTEGER');
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(v6.V.Clone);
      end;
      v63.V.Put(H.Call('Streams.Seek',[v28,Num(0),Num(0)]));
      if ArcBinary('>=',v63,Num(0)).V.Truth then begin
        v63.V.Put(H.Call('Streams.Write',[v28,Builtin('ADR',[v27]),Builtin('BYTES',[v27])]));
        if ArcBinary('>=',v63,Num(0)).V.Truth then begin
          v63.V.Put(H.Call('Streams.Close',[v28]));
          if ArcBinary('>=',v63,Num(0)).V.Truth then begin
            v63.V.Put(H.Call('Streams.Close',[v29]));
            if ArcBinary('>=',v63,Num(0)).V.Truth then begin
              v63.V.Put(H.Call('Streams.Close',[v30]));
            end;
          end;
        end;
      end;
      v2.V.Put(Bool(False));
      Exit(v63.V.Clone);
    end;
    function p64(const A: array of ICell): ICell; { FindWrd }
    var
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v65:=A[0].V.Clone;
      v66:=A[1].V.Clone;
      v67:=A[2];
      v68:=A[3];
      v69:=Scalar('INTEGER');
      if ArcBinary('=',v66,Num(0)).V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      v69.V.Put(p42([v66,v67]));
      if ArcBinary('>=',v69,Num(0)).V.Truth then begin
        v69.V.Put(p49([v29,v67.V.Item(Num(2).V.N),v68]));
        if ArcBinary('>=',v69,Num(0)).V.Truth then begin
          if ArcBinary('=',v68,v65).V.Truth then begin
            Exit(Num(1).V.Clone);
          end
          else
          if ArcBinary('<',v65,v68).V.Truth then begin
            Exit(p64([v65,v67.V.Item(Num(0).V.N),v67,v68]).V.Clone);
          end
          else begin
            Exit(p64([v65,v67.V.Item(Num(1).V.N),v67,v68]).V.Clone);
          end;
        end;
      end;
      Exit(v69.V.Clone);
    end;
    function p70(const A: array of ICell): ICell; { FindWord }
    var
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v71:=A[0].V.Clone;
      v72:=A[1];
      v73:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v74:=Scalar('INTEGER');
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(v6.V.Clone);
      end;
      v74.V.Put(p35([v71.V.Item(Num(0).V.N)]));
      if ArcBinary('#',v74,Num(0)).V.Truth then begin
        v74.V.Put(p64([v71,v74,v73,v72.V.Field('org')]));
        if ArcBinary('>',v74,Num(0)).V.Truth then begin
          v74.V.Put(p49([v30,v73.V.Item(Num(3).V.N),v72.V.Field('trn')]));
          if ArcBinary('>=',v74,Num(0)).V.Truth then begin
            v74.V.Put(Num(1));
          end;
        end;
      end;
      Exit(v74.V.Clone);
    end;
    function p75(const A: array of ICell): ICell; { FindPlace }
    var
      v76: ICell;
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v76:=A[0].V.Clone;
      v77:=A[1].V.Clone;
      v78:=A[2];
      v79:=Scalar('INTEGER');
      v80:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v81:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      if ArcBinary('=',v77,Num(0)).V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      v79.V.Put(p42([v77,v80]));
      if ArcBinary('>=',v79,Num(0)).V.Truth then begin
        v79.V.Put(p49([v29,v80.V.Item(Num(2).V.N),v81]));
        if ArcBinary('>=',v79,Num(0)).V.Truth then begin
          if ArcBinary('=',v81,v76).V.Truth then begin
            Exit(ArcUnary('-',Num(512)).V.Clone);
          end
          else
          if ArcBinary('<',v76,v81).V.Truth then begin
            v78.V.Put(Num(0));
            v79.V.Put(p75([v76,v80.V.Item(Num(0).V.N),v78]));
          end
          else begin
            v78.V.Put(Num(1));
            v79.V.Put(p75([v76,v80.V.Item(Num(1).V.N),v78]));
          end;
          if ArcBinary('=',v79,Num(0)).V.Truth then begin
            Exit(v77.V.Clone);
          end
          else begin
            Exit(v79.V.Clone);
          end;
        end;
      end;
      Exit(v79.V.Clone);
    end;
    function p82(const A: array of ICell): ICell; { PutWord }
    var
      v83: ICell;
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v83:=A[0].V.Clone;
      v84:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v85:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v86:=Scalar('INTEGER');
      v87:=Scalar('INTEGER');
      v88:=Scalar('INTEGER');
      v89:=Scalar('INTEGER');
      v90:=H.NewValue('abcVoc.Word');
      v88.V.Put(Num(5));
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(v6.V.Clone);
      end;
      v84.V.Item(Num(2).V.N).V.Put(H.Call('Streams.Seek',[v29,Num(0),Num(2)]));
      if ArcBinary('>=',v84.V.Item(Num(2).V.N),Num(0)).V.Truth then begin
        v84.V.Item(Num(3).V.N).V.Put(H.Call('Streams.Seek',[v30,Num(0),Num(2)]));
        if ArcBinary('>=',v84.V.Item(Num(3).V.N),Num(0)).V.Truth then begin
          v84.V.Item(Num(0).V.N).V.Put(Num(0));
          v84.V.Item(Num(1).V.N).V.Put(Num(0));
          if ArcBinary('>',v88,Num(0)).V.Truth then begin
            v88.V.Put(p35([v83.V.Field('org').V.Item(Num(0).V.N)]));
            if ArcBinary('#',v88,Num(0)).V.Truth then begin
              v88.V.Put(p75([v83.V.Field('org'),v88,v89]));
              if ArcBinary('>',v88,Num(0)).V.Truth then begin
                v87.V.Put(H.Call('Streams.Seek',[v28,Num(0),Num(2)]));
                Builtin('ASSERT',[ArcBinary('#',v87,Num(0)),Num(74)]);
                if ArcBinary('>=',v87,Num(0)).V.Truth then begin
                  v86.V.Put(H.Call('Streams.Write',[v28,Builtin('ADR',[v84]),Builtin('BYTES',[v84])]));
                  if ArcBinary('>',v86,Num(0)).V.Truth then begin
                    v88.V.Put(p42([v88,v84]));
                    if ArcBinary('>=',v88,Num(0)).V.Truth then begin
                      v84.V.Item(v89.V.N).V.Put(v87);
                      v88.V.Put(H.Call('Streams.Seek',[v28,ArcUnary('-',Builtin('BYTES',[v84])),Num(1)]));
                      if ArcBinary('>=',v88,Num(0)).V.Truth then begin
                        v88.V.Put(H.Call('Streams.Write',[v28,Builtin('ADR',[v84]),Builtin('BYTES',[v84])]));
                        if ArcBinary('>=',v88,Num(0)).V.Truth then begin
                          v88.V.Put(H.Call('Streams.Seek',[v29,Num(0),Num(2)]));
                          if ArcBinary('>=',v88,Num(0)).V.Truth then begin
                            H.Call('Streams.PutS',[v29,v83.V.Field('org')]);
                            H.Call('Streams.PutC',[v29,H.Lookup('ASCII.NL')]);
                            v88.V.Put(H.Call('Streams.Seek',[v30,Num(0),Num(2)]));
                            if ArcBinary('>=',v88,Num(0)).V.Truth then begin
                              H.Call('Streams.PutS',[v30,v83.V.Field('trn')]);
                              H.Call('Streams.PutC',[v30,H.Lookup('ASCII.NL')]);
                            end;
                          end;
                        end;
                      end;
                    end;
                  end
                  else begin
                    v88.V.Put(v86);
                  end;
                end
                else begin
                  v88.V.Put(v87);
                end;
              end
              else
              if ArcBinary('=',v88,ArcUnary('-',Num(512))).V.Truth then begin
                v88.V.Put(Num(0));
              end;
            end
            else begin
              v87.V.Put(H.Call('Streams.Seek',[v28,Num(0),Num(2)]));
              Builtin('ASSERT',[ArcBinary('#',v87,Num(0)),Num(74)]);
              if ArcBinary('>=',v87,Num(0)).V.Truth then begin
                v88.V.Put(H.Call('Streams.Write',[v28,Builtin('ADR',[v84]),Builtin('BYTES',[v84])]));
                if ArcBinary('>=',v88,Num(0)).V.Truth then begin
                  p38([v83.V.Field('org').V.Item(Num(0).V.N),v87]);
                  v88.V.Put(Num(0));
                end;
              end
              else begin
                v88.V.Put(v87);
              end;
            end;
          end;
        end
        else begin
          v88.V.Put(v84.V.Item(Num(3).V.N));
        end;
      end
      else begin
        v88.V.Put(v84.V.Item(Num(2).V.N));
      end;
      Exit(v88.V.Clone);
    end;
    function p91(const A: array of ICell): ICell; { IterTree }
    var
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
      function p97(const A: array of ICell): ICell; { IterOne }
      var
        v98: ICell;
        v99: ICell;
        v100: ICell;
        v101: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v98:=A[0].V.Clone;
        v99:=Scalar('INTEGER');
        v100:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
        v101:=Scalar('BOOLEAN');
        if ArcBinary('>',v98,Num(0)).V.Truth then begin
          v99.V.Put(p42([v98,v100]));
          if ArcBinary('>=',v99,Num(0)).V.Truth then begin
            v99.V.Put(p97([v100.V.Item(Num(0).V.N)]));
            if ArcBinary('>=',v99,Num(0)).V.Truth then begin
              v99.V.Put(p49([v29,v100.V.Item(Num(2).V.N),v94.V.Field('org')]));
              if Bool(ArcBinary('>=',v99,Num(0)).V.Truth and H.Call('Pattern.Match',[v92,v94.V.Field('org')]).V.Truth).V.Truth then begin
                v99.V.Put(p49([v30,v100.V.Item(Num(3).V.N),v94.V.Field('trn')]));
                if ArcBinary('>=',v99,Num(0)).V.Truth then begin
                  v101.V.Put(v93.V.Invoke([v94]));
                  if v101.V.Truth then begin
                    Exit(v7.V.Clone);
                  end;
                end;
              end;
            end;
          end;
          if ArcBinary('>=',v99,Num(0)).V.Truth then begin
            v99.V.Put(p97([v100.V.Item(Num(1).V.N)]));
          end;
        end
        else begin
          v99.V.Put(Num(0));
        end;
        Exit(v99.V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v92:=A[0].V.Clone;
      v93:=A[1].V.Clone;
      v94:=H.NewValue('abcVoc.Word');
      v95:=Scalar('INTEGER');
      v96:=Scalar('INTEGER');
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(v6.V.Clone);
      end;
      if ArcBinary('=',v92.V.Item(Num(0).V.N),TextValue(#42)).V.Truth then begin
        v95.V.Put(Num(0));
        repeat
          ExCheckpoint;
          v96.V.Put(p97([p35([CastTo(Scalar('CHAR'),v95)])]));
          Builtin('INC',[v95]);
        until Bool(ArcBinary('<',v96,Num(0)).V.Truth or ArcBinary('>',v95,Num(255)).V.Truth).V.Truth;
        if ArcBinary('=',v96,v7).V.Truth then begin
          v96.V.Put(Num(0));
        end;
      end
      else begin
        v96.V.Put(p97([p35([v92.V.Item(Num(0).V.N)])]));
        if ArcBinary('=',v96,v7).V.Truth then begin
          v96.V.Put(Num(0));
        end;
      end;
      Exit(v96.V.Clone);
    end;
    function p102(const A: array of ICell): ICell; { FindDel }
    var
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
      v108: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v103:=A[0].V.Clone;
      v104:=A[1];
      v105:=A[2].V.Clone;
      v106:=A[3];
      v107:=Scalar('INTEGER');
      v108:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      if ArcBinary('>',v105,Num(0)).V.Truth then begin
        v107.V.Put(p42([v105,v106]));
        if ArcBinary('>=',v107,Num(0)).V.Truth then begin
          v107.V.Put(p49([v29,v106.V.Item(Num(2).V.N),v108]));
          if ArcBinary('>=',v107,Num(0)).V.Truth then begin
            if ArcBinary('=',v108,v103).V.Truth then begin
              Exit(Num(1).V.Clone);
            end
            else
            if ArcBinary('<',v108,v103).V.Truth then begin
              v104.V.Put(Num(1));
            end
            else begin
              v104.V.Put(Num(0));
            end;
            v107.V.Put(p102([v103,v104,v106.V.Item(v104.V.N),v106]));
            if ArcBinary('=',v107,Num(1)).V.Truth then begin
              Exit(v105.V.Clone);
            end
            else begin
              Exit(v107.V.Clone);
            end;
          end;
        end;
      end
      else begin
        v107.V.Put(Num(0));
      end;
      Exit(v107.V.Clone);
    end;
    function p109(const A: array of ICell): ICell; { Connect }
    var
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      v114: ICell;
      v115: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v110:=A[0].V.Clone;
      v111:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v112:=Scalar('INTEGER');
      v113:=Scalar('INTEGER');
      v114:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v115:=Scalar('INTEGER');
      if ArcBinary('=',v110,Num(0)).V.Truth then begin
        Exit(Num(1).V.Clone);
      end;
      v113.V.Put(p42([v110,v111]));
      if ArcBinary('<',v113,Num(0)).V.Truth then begin
        Exit(v113.V.Clone);
      end;
      v113.V.Put(p49([v29,v111.V.Item(Num(2).V.N),v114]));
      if ArcBinary('<',v113,Num(0)).V.Truth then begin
        Exit(v113.V.Clone);
      end;
      v113.V.Put(p35([v114.V.Item(Num(0).V.N)]));
      Builtin('ASSERT',[ArcBinary('>',v113,Num(0)),Num(75)]);
      v112.V.Put(p75([v114,v113,v115]));
      if ArcBinary('<',v112,Num(0)).V.Truth then begin
        Exit(v112.V.Clone);
      end;
      v113.V.Put(p42([v112,v111]));
      if ArcBinary('<',v113,Num(0)).V.Truth then begin
        Exit(v113.V.Clone);
      end;
      v111.V.Item(v115.V.N).V.Put(v110);
      Exit(p46([v112,v111]).V.Clone);
    end;
    function p116(const A: array of ICell): ICell; { GetWord }
    var
      v117: ICell;
      v118: ICell;
      v119: ICell;
      v120: ICell;
      v121: ICell;
      v122: ICell;
      v123: ICell;
      v124: ICell;
      v125: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v117:=A[0].V.Clone;
      v118:=A[1];
      v119:=ArcVector(Num(0),H.Lookup('abcVoc.HIGH.Ptrs'),Scalar('INTEGER'));
      v120:=Scalar('INTEGER');
      v121:=Scalar('INTEGER');
      v122:=Scalar('INTEGER');
      v123:=Scalar('INTEGER');
      v124:=Scalar('INTEGER');
      v125:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      if ArcUnary('NOT',v2).V.Truth then begin
        Exit(v6.V.Clone);
      end;
      v121.V.Put(p35([v117.V.Item(Num(0).V.N)]));
      if ArcBinary('>',v121,Num(0)).V.Truth then begin
        v120.V.Put(p102([v117,v124,v121,v119]));
        if ArcBinary('>',v120,Num(0)).V.Truth then begin
          v122.V.Put(v119.V.Item(Num(0).V.N));
          v123.V.Put(v119.V.Item(Num(1).V.N));
          v121.V.Put(p49([v29,v119.V.Item(Num(2).V.N),v118.V.Field('org')]));
          if ArcBinary('>=',v121,Num(0)).V.Truth then begin
            v121.V.Put(p49([v30,v119.V.Item(Num(3).V.N),v118.V.Field('trn')]));
            if ArcBinary('>=',v121,Num(0)).V.Truth then begin
              if ArcBinary('#',v120,Num(1)).V.Truth then begin
                v121.V.Put(p42([v120,v119]));
                if ArcBinary('>=',v121,Num(0)).V.Truth then begin
                  v119.V.Item(v124.V.N).V.Put(Num(0));
                  v121.V.Put(p46([v120,v119]));
                  if ArcBinary('<',v121,Num(0)).V.Truth then begin
                    Exit(v121.V.Clone);
                  end;
                end;
              end
              else begin
                if ArcBinary('>',v123,Num(0)).V.Truth then begin
                  p38([v117.V.Item(Num(0).V.N),v123]);
                  v123.V.Put(Num(0));
                end
                else
                if ArcBinary('>',v122,Num(0)).V.Truth then begin
                  p38([v117.V.Item(Num(0).V.N),v122]);
                  Exit(Num(1).V.Clone);
                end
                else begin
                  p38([v117.V.Item(Num(0).V.N),Num(0)]);
                  Exit(Num(1).V.Clone);
                end;
              end;
              v121.V.Put(p109([v123]));
              if ArcBinary('>=',v121,Num(0)).V.Truth then begin
                v121.V.Put(p109([v122]));
              end;
            end;
          end;
        end;
      end;
      Exit(v121.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v2:=Scalar('BOOLEAN');
    v3:=Num(116);
    v4:=TextValue(#118#118#118);
    v5:=ArcUnary('-',Num(256));
    v6:=ArcUnary('-',Num(257));
    v7:=ArcUnary('-',Num(258));
    v27:=ArcVector(Num(0),v3,Scalar('INTEGER'));
    v28:=H.NewValue('Streams.Stream');
    v29:=H.NewValue('Streams.Stream');
    v30:=H.NewValue('Streams.Stream');
    p22([]);
    v2.V.Put(Bool(False));
    if Entry='Capital' then Exit(p8(Args));
    if Entry='Letter?' then Exit(p9(Args));
    if Entry='Latin?' then Exit(p11(Args));
    if Entry='Kiril?' then Exit(p13(Args));
    if Entry='Bold?' then Exit(p15(Args));
    if Entry='Capital?' then Exit(p17(Args));
    if Entry='Bold' then Exit(p18(Args));
    if Entry='InitCoder' then Exit(p22(Args));
    if Entry='InitMap' then Exit(p31(Args));
    if Entry='map?' then Exit(p35(Args));
    if Entry='map!' then Exit(p38(Args));
    if Entry='ReadWrd' then Exit(p42(Args));
    if Entry='WriteWrd' then Exit(p46(Args));
    if Entry='ReadS' then Exit(p49(Args));
    if Entry='OpenVoc' then Exit(p54(Args));
    if Entry='CreateVoc' then Exit(p58(Args));
    if Entry='CloseVoc' then Exit(p62(Args));
    if Entry='FindWrd' then Exit(p64(Args));
    if Entry='FindWord' then Exit(p70(Args));
    if Entry='FindPlace' then Exit(p75(Args));
    if Entry='PutWord' then Exit(p82(Args));
    if Entry='IterTree' then Exit(p91(Args));
    if Entry='FindDel' then Exit(p102(Args));
    if Entry='Connect' then Exit(p109(Args));
    if Entry='GetWord' then Exit(p116(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.NL']);
  H.Require(['FileNames.ChangeExt']);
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
  H.Require(['abcVoc.HIGH.Ptrs']);
  H.Require(['abcVoc.IterProc']);
  H.Require(['abcVoc.Word']);
  Result:=Main([]);
end;
end.

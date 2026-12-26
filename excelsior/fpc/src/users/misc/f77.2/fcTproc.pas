unit fcTproc;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fcTproc }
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
    v50: ICell;
    v51: ICell;
    v52: ICell;
    v53: ICell;
    v54: ICell;
    v55: ICell;
    v56: ICell;
    v57: ICell;
    v58: ICell;
    v59: ICell;
    v60: ICell;
    v61: ICell;
    v62: ICell;
    v63: ICell;
    v64: ICell;
    v65: ICell;
    v66: ICell;
    function p14(const A: array of ICell): ICell; { MOVE }
    var
      v15: ICell;
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v15:=A[0].V.Clone;
      v16:=A[1].V.Clone;
      v17:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p18(const A: array of ICell): ICell; { FreeTemp }
    var
      v19: ICell;
      v20: ICell;
      v21: ICell;
      tmp22: Integer;
      tmp23: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v19:=A[0].V.Clone;
      v20:=A[1].V.Clone;
      v21:=Scalar('INTEGER');
      v21.V.Put(v19);
      tmp22 := ArcBinary('-',ArcBinary('+',v19,v20),Num(1)).V.N;
      tmp23 := Num(1).V.N;
      while InLoop(v21,tmp22,tmp23) do begin
        ExCheckpoint;
        v9.V.Item(v21.V.N).V.Put(Character(0));
        Advance(v21,tmp23);
      end;
    end;
    function p24(const A: array of ICell): ICell; { AllocTemp }
    var
      v25: ICell;
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      tmp31: Integer;
      tmp32: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v25:=A[0];
      v26:=A[1].V.Clone;
      v27:=Scalar('INTEGER');
      v28:=Scalar('INTEGER');
      v29:=Scalar('INTEGER');
      v30:=Scalar('BOOLEAN');
      v27.V.Put(v10);
      v28.V.Put(v26);
      v30.V.Put(Bool(False));
      repeat
        ExCheckpoint;
        v29.V.Put(CastTo(Scalar('INTEGER'),v9.V.Item(v27.V.N)));
        if ArcBinary('=',v29,Num(0)).V.Truth then begin
          if ArcUnary('NOT',v30).V.Truth then begin
            v30.V.Put(Bool(True));
            v25.V.Put(v27);
            v28.V.Put(v26);
          end;
          Builtin('DEC',[v28]);
        end
        else begin
          v30.V.Put(Bool(False));
        end;
        Builtin('INC',[v27]);
      until Bool(ArcBinary('=',v28,Num(0)).V.Truth or ArcBinary('>',v27,Builtin('HIGH',[v9])).V.Truth).V.Truth;
      if ArcBinary('=',v28,Num(0)).V.Truth then begin
        v29.V.Put(ArcBinary('-',ArcBinary('+',v25,v26),Num(1)));
        v27.V.Put(v25);
        tmp31 := v29.V.N;
        tmp32 := Num(1).V.N;
        while InLoop(v27,tmp31,tmp32) do begin
          ExCheckpoint;
          v9.V.Item(v27.V.N).V.Put(Character(1));
          Advance(v27,tmp32);
        end;
        if ArcBinary('>=',v29,H.Lookup('fcDcl.Toffs')).V.Truth then begin
          H.Lookup('fcDcl.Toffs').V.Put(ArcBinary('+',v29,Num(1)));
        end;
      end
      else begin
        H.Call('fcScan.Error',[Num(68)]);
        v25.V.Put(Num(255));
      end;
    end;
    function p33(const A: array of ICell): ICell; { AllocDesc }
    var
      v34: ICell;
      v35: ICell;
      v36: ICell;
      tmp37: Integer;
      tmp38: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v34:=A[0];
      v35:=Scalar('INTEGER');
      v36:=Scalar('INTEGER');
      v36.V.Put(Num(0));
      tmp37 := ArcBinary('-',v13,Num(1)).V.N;
      tmp38 := Num(1).V.N;
      while InLoop(v36,tmp37,tmp38) do begin
        ExCheckpoint;
        v35.V.Put(CastTo(Scalar('INTEGER'),v12.V.Item(v36.V.N)));
        if ArcBinary('=',v35,Num(0)).V.Truth then begin
          p24([v34,Num(3)]);
          v12.V.Item(v36.V.N).V.Put(CastTo(Scalar('CHAR'),v34));
          Exit;
        end;
        Advance(v36,tmp38);
      end;
      p24([v34,Num(3)]);
      v12.V.Item(v13.V.N).V.Put(CastTo(Scalar('CHAR'),v34));
      Builtin('INC',[v13]);
    end;
    function p39(const A: array of ICell): ICell; { FreeDesc }
    var
      v40: ICell;
      v41: ICell;
      v42: ICell;
      tmp43: Integer;
      tmp44: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v40:=A[0].V.Clone;
      v41:=Scalar('INTEGER');
      v42:=Scalar('INTEGER');
      v42.V.Put(Num(0));
      tmp43 := ArcBinary('-',v13,Num(1)).V.N;
      tmp44 := Num(1).V.N;
      while InLoop(v42,tmp43,tmp44) do begin
        ExCheckpoint;
        v41.V.Put(CastTo(Scalar('INTEGER'),v12.V.Item(v42.V.N)));
        if ArcBinary('=',v41,v40).V.Truth then begin
          p18([v41,Num(3)]);
          v12.V.Item(v42.V.N).V.Put(Character(0));
          Exit;
        end;
        Advance(v42,tmp44);
      end;
    end;
    function p45(const A: array of ICell): ICell; { FreeDescs }
    var
      v46: ICell;
      v47: ICell;
      tmp48: Integer;
      tmp49: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v46:=Scalar('INTEGER');
      v47:=Scalar('INTEGER');
      v47.V.Put(Num(0));
      tmp48 := ArcBinary('-',v13,Num(1)).V.N;
      tmp49 := Num(1).V.N;
      while InLoop(v47,tmp48,tmp49) do begin
        ExCheckpoint;
        v46.V.Put(CastTo(Scalar('INTEGER'),v12.V.Item(v47.V.N)));
        if ArcBinary('>',v46,Num(0)).V.Truth then begin
          p18([v46,Num(3)]);
        end;
        Advance(v47,tmp49);
      end;
      v13.V.Put(Num(0));
    end;
    function p67(const A: array of ICell): ICell; { ldata }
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
      if v66.V.Truth then begin
        H.Call('fcGen.llw',[v68]);
        if ArcBinary('<=',v69,Num(255)).V.Truth then begin
          H.Call('fcGen.li',[v70]);
          H.Call('fcGen.ssw',[v69]);
        end
        else begin
          H.Call('fcGen.li',[v69]);
          H.Call('fcGen.li',[v70]);
          H.Call('fcGen.c',[v50]);
          H.Call('fcGen.epop',[]);
          H.Call('fcGen.epop',[]);
          H.Call('fcGen.epop',[]);
        end;
      end
      else begin
        H.Call('fcGen.lgw',[H.Lookup('fcDcl.ProcNo')]);
        if ArcBinary('<=',v68,Num(255)).V.Truth then begin
          H.Call('fcGen.li',[v70]);
          H.Call('fcGen.ssw',[v68]);
        end
        else
        if ArcBinary('<=',v69,Num(255)).V.Truth then begin
          H.Call('fcGen.lsw',[Num(0)]);
          H.Call('fcGen.li',[v70]);
          H.Call('fcGen.ssw',[v69]);
        end
        else begin
          H.Call('fcGen.li',[v68]);
          H.Call('fcGen.li',[v70]);
          H.Call('fcGen.c',[v50]);
          H.Call('fcGen.epop',[]);
          H.Call('fcGen.epop',[]);
          H.Call('fcGen.epop',[]);
        end;
      end;
    end;
    function p71(const A: array of ICell): ICell; { laddress }
    var
      v72: ICell;
      v73: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v72:=A[0].V.Clone;
      v73:=A[1].V.Clone;
      if v66.V.Truth then begin
        H.Call('fcGen.llw',[v72]);
        if ArcBinary('<=',v73,Num(255)).V.Truth then begin
          H.Call('fcGen.lsa',[v73]);
        end
        else begin
          H.Call('fcGen.li',[v73]);
          H.Call('fcGen.c',[v52]);
          H.Call('fcGen.epop',[]);
        end;
      end
      else begin
        H.Call('fcGen.lgw',[H.Lookup('fcDcl.ProcNo')]);
        if ArcBinary('<=',v72,Num(255)).V.Truth then begin
          H.Call('fcGen.lsa',[v72]);
        end
        else
        if ArcBinary('<=',v73,Num(255)).V.Truth then begin
          H.Call('fcGen.lsw',[Num(0)]);
          H.Call('fcGen.lsa',[v73]);
        end
        else begin
          H.Call('fcGen.li',[v72]);
          H.Call('fcGen.c',[v52]);
          H.Call('fcGen.epop',[]);
        end;
      end;
    end;
    function p74(const A: array of ICell): ICell; { ProcData }
    var
      v75: ICell;
      v76: ICell;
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
      v89: ICell;
      tmp90: ICell;
      tmp91: ICell;
      tmp92: ICell;
      tmp93: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v75:=Scalar('INTEGER');
      v76:=Scalar('INTEGER');
      v77:=Scalar('INTEGER');
      v78:=Scalar('INTEGER');
      v79:=Scalar('INTEGER');
      v80:=Scalar('INTEGER');
      v81:=Scalar('INTEGER');
      v82:=H.NewValue('fcDcl.PDataStr');
      v83:=H.NewValue('fcDcl.PDataNames');
      v84:=H.NewValue('fcDcl.PDataConst');
      v85:=H.NewValue('fcDcl.DataNames');
      v86:=H.NewValue('fcDcl.DataConst');
      v87:=H.NewValue('fcObj.Info');
      v88:=H.NewValue('fcExpr.Dexpr');
      v89:=H.NewValue('fcExpr.Dexpr');
      v82.V.Put(H.Lookup('fcDcl.DataList'));
      while ArcBinary('#',v82,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v83.V.Put(v82.V.Deref.V.Field('names'));
        v84.V.Put(v82.V.Deref.V.Field('consts'));
        v80.V.Put(Num(0));
        while ArcBinary('#',v83,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v85.V.Put(v83.V.Deref);
          v79.V.Put(v85.V.Field('nel'));
          v87.V.Field('name').V.Put(v85.V.Field('idno'));
          H.Call('fcObj.Unpack',[v87]);
          v88.V.Field('name').V.Put(v87.V.Field('name'));
          v88.V.Field('emd').V.Put(H.Lookup('fcTproc.var'));
          v88.V.Field('tp').V.Put(H.Call('fcObj.GetType',[v87.V.Field('name')]));
          v77.V.Put(ArcBinary('+',v87.V.Field('offset'),v85.V.Field('offset')));
          if v66.V.Truth then begin
            v76.V.Put(v87.V.Field('darea'));
            if Bool(ArcBinary('=',H.Call('fcObj.GetMode',[v87.V.Field('name')]),H.Lookup('fcTproc.Array')).V.Truth and ArcBinary('#',v88.V.Field('tp'),H.Lookup('fcTproc.Char')).V.Truth).V.Truth then begin
              v77.V.Put(v85.V.Field('offset'));
            end;
            if ArcBinary('#',v87.V.Field('cl'),H.Lookup('fcTproc.Global')).V.Truth then begin
              H.Lookup('fcObj.idno').V.Put(v87.V.Field('name'));
              H.Call('fcScan.ErrorId',[Num(15)]);
            end;
          end
          else begin
            v76.V.Put(ArcBinary('+',H.Lookup('fcDcl.Maplength'),v77));
            if ArcBinary('#',v87.V.Field('cl'),H.Lookup('fcTproc.Local')).V.Truth then begin
              H.Lookup('fcObj.idno').V.Put(v87.V.Field('name'));
              H.Call('fcScan.ErrorId',[Num(15)]);
            end;
          end;
          if ArcBinary('=',v88.V.Field('tp'),H.Lookup('fcTproc.Char')).V.Truth then begin
            v75.V.Put(Num(3));
          end
          else
          if ArcBinary('=',v88.V.Field('tp'),H.Lookup('fcTproc.Complex')).V.Truth then begin
            v75.V.Put(Num(2));
          end
          else begin
            v75.V.Put(Num(1));
          end;
          if ArcBinary('=',v79,Num(1)).V.Truth then begin
            if ArcBinary('=',v80,Num(0)).V.Truth then begin
              if ArcBinary('=',v84,Scalar('ADDRESS')).V.Truth then begin
                H.Call('fcScan.Error',[Num(54)]);
                Exit;
              end
              else begin
                v86.V.Put(v84.V.Deref);
                v84.V.Put(v86.V.Field('next'));
              end;
              v80.V.Put(v86.V.Field('nrep'));
            end;
            v89.V.Field('emd').V.Put(H.Lookup('fcTproc.cexpr'));
            v89.V.Field('tp').V.Put(v86.V.Field('tp'));
            v89.V.Field('name').V.Put(v86.V.Field('val'));
            v89.V.Field('wd').V.Put(v86.V.Field('val1'));
            if H.Call('fcStm.AssTypeConv',[v88,v89]).V.Truth then begin
            end;
            tmp90 := v75.V.Clone;
            if Matches(tmp90,Num(1),nil) then begin
              if ArcBinary('=',v89.V.Field('tp'),H.Lookup('fcTproc.Holl')).V.Truth then begin
                p71([v76,v77]);
                H.Call('fcGen.lsta',[v89.V.Field('wd')]);
                H.Call('fcGen.li',[Num(1)]);
                H.Call('fcGen.c',[v59]);
                H.Call('fcGen.epop',[]);
                H.Call('fcGen.epop',[]);
                H.Call('fcGen.epop',[]);
              end
              else begin
                p67([v76,v77,v89.V.Field('name')]);
              end;
            end else
            if Matches(tmp90,Num(2),nil) then begin
              p71([v76,v77]);
              if ArcBinary('=',v89.V.Field('tp'),H.Lookup('fcTproc.Holl')).V.Truth then begin
                H.Call('fcGen.lsta',[v89.V.Field('wd')]);
                if ArcBinary('<=',v89.V.Field('name'),Num(4)).V.Truth then begin
                  H.Call('fcGen.lsw',[Num(0)]);
                  H.Call('fcGen.slw',[Num(4)]);
                  H.Call('fcGen.li',[Num(538976288)]);
                  H.Call('fcGen.slw',[Num(5)]);
                  H.Call('fcGen.lla',[Num(4)]);
                end;
              end
              else begin
                H.Call('fcGen.li',[v89.V.Field('name')]);
                H.Call('fcGen.slw',[Num(4)]);
                H.Call('fcGen.li',[v89.V.Field('wd')]);
                H.Call('fcGen.slw',[Num(5)]);
                H.Call('fcGen.lla',[Num(4)]);
              end;
              H.Call('fcGen.li',[Num(2)]);
              H.Call('fcGen.c',[v59]);
              H.Call('fcGen.epop',[]);
              H.Call('fcGen.epop',[]);
              H.Call('fcGen.epop',[]);
            end else
            if Matches(tmp90,Num(3),nil) then begin
              if v66.V.Truth then begin
                H.Call('fcGen.llw',[v76]);
              end
              else begin
                H.Call('fcGen.lgw',[H.Lookup('fcDcl.ProcNo')]);
                H.Call('fcGen.lsw',[Num(0)]);
              end;
              H.Call('fcGen.slw',[Num(4)]);
              H.Call('fcGen.li',[v77]);
              H.Call('fcGen.slw',[Num(5)]);
              H.Call('fcGen.li',[v87.V.Field('lenel')]);
              H.Call('fcGen.slw',[Num(6)]);
              H.Call('fcGen.lsta',[v89.V.Field('wd')]);
              H.Call('fcGen.slw',[Num(7)]);
              H.Call('fcGen.li',[Num(0)]);
              H.Call('fcGen.slw',[Num(8)]);
              H.Call('fcGen.li',[v89.V.Field('name')]);
              H.Call('fcGen.slw',[Num(9)]);
              H.Call('fcGen.lla',[Num(4)]);
              H.Call('fcGen.lla',[Num(7)]);
              H.Call('fcGen.CallExt',[v63,v65]);
              H.Call('fcGen.epop',[]);
              H.Call('fcGen.epop',[]);
            end else
            begin
            end;
            Builtin('DEC',[v80]);
          end
          else begin
            if ArcBinary('=',v75,Num(3)).V.Truth then begin
              if v66.V.Truth then begin
                H.Call('fcGen.llw',[v76]);
              end
              else begin
                H.Call('fcGen.lgw',[H.Lookup('fcDcl.ProcNo')]);
                H.Call('fcGen.lsw',[Num(0)]);
              end;
              H.Call('fcGen.slw',[Num(4)]);
              H.Call('fcGen.li',[v77]);
              H.Call('fcGen.slw',[Num(5)]);
              H.Call('fcGen.li',[v87.V.Field('lenel')]);
              H.Call('fcGen.slw',[Num(6)]);
              H.Call('fcGen.li',[Num(0)]);
              H.Call('fcGen.slw',[Num(8)]);
            end
            else begin
              p71([v76,v77]);
              H.Call('fcGen.slw',[Num(4)]);
            end;
            while ArcBinary('>',v79,Num(0)).V.Truth do begin
              ExCheckpoint;
              if ArcBinary('=',v80,Num(0)).V.Truth then begin
                if ArcBinary('=',v84,Scalar('ADDRESS')).V.Truth then begin
                  H.Call('fcScan.Error',[Num(54)]);
                end
                else begin
                  v86.V.Put(v84.V.Deref);
                  v84.V.Put(v86.V.Field('next'));
                end;
                v80.V.Put(v86.V.Field('nrep'));
              end;
              v89.V.Field('emd').V.Put(H.Lookup('fcTproc.cexpr'));
              v89.V.Field('tp').V.Put(v86.V.Field('tp'));
              v89.V.Field('name').V.Put(v86.V.Field('val'));
              v89.V.Field('wd').V.Put(v86.V.Field('val1'));
              if H.Call('fcStm.AssTypeConv',[v88,v89]).V.Truth then begin
              end;
              tmp91 := v75.V.Clone;
              if Matches(tmp91,Num(1),nil) then begin
                if ArcBinary('=',v89.V.Field('tp'),H.Lookup('fcTproc.Holl')).V.Truth then begin
                  H.Call('fcGen.lsta',[v89.V.Field('wd')]);
                  H.Call('fcGen.lsw',[Num(0)]);
                end
                else begin
                  H.Call('fcGen.li',[v89.V.Field('name')]);
                end;
                H.Call('fcGen.slw',[Num(6)]);
              end else
              if Matches(tmp91,Num(2),nil) then begin
                if ArcBinary('=',v89.V.Field('tp'),H.Lookup('fcTproc.Holl')).V.Truth then begin
                  if ArcBinary('<=',v89.V.Field('name'),Num(4)).V.Truth then begin
                    H.Call('fcGen.lsta',[v89.V.Field('wd')]);
                    H.Call('fcGen.lsw',[Num(0)]);
                    H.Call('fcGen.slw',[Num(6)]);
                    H.Call('fcGen.li',[Num(538976288)]);
                    H.Call('fcGen.slw',[Num(7)]);
                  end
                  else begin
                    H.Call('fcGen.lla',[Num(6)]);
                    H.Call('fcGen.lsta',[v89.V.Field('wd')]);
                    H.Call('fcGen.li',[Num(2)]);
                    H.Call('fcGen.c',[v59]);
                    H.Call('fcGen.epop',[]);
                    H.Call('fcGen.epop',[]);
                    H.Call('fcGen.epop',[]);
                  end;
                end
                else begin
                  H.Call('fcGen.li',[v89.V.Field('name')]);
                  H.Call('fcGen.slw',[Num(6)]);
                  H.Call('fcGen.li',[v89.V.Field('wd')]);
                  H.Call('fcGen.slw',[Num(7)]);
                end;
              end else
              if Matches(tmp91,Num(3),nil) then begin
                H.Call('fcGen.lsta',[v89.V.Field('wd')]);
                H.Call('fcGen.slw',[Num(7)]);
                H.Call('fcGen.li',[v89.V.Field('name')]);
                H.Call('fcGen.slw',[Num(9)]);
              end else
              begin
              end;
              if Bool(ArcBinary('>',v79,Num(1)).V.Truth and ArcBinary('>',v80,Num(1)).V.Truth).V.Truth then begin
                v78.V.Put(H.Call('Misc.Min',[v79,v80]));
                tmp92 := v75.V.Clone;
                if Matches(tmp92,Num(1),nil) then begin
                  H.Call('fcGen.li',[v78]);
                  H.Call('fcGen.slw',[Num(5)]);
                  H.Call('fcGen.llw',[Num(5)]);
                  H.Call('fcGen.c1',[v57,Num(11)]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.llw',[Num(4)]);
                  H.Call('fcGen.llw',[Num(6)]);
                  H.Call('fcGen.ssw',[Num(0)]);
                  H.Call('fcGen.lla',[Num(4)]);
                  H.Call('fcGen.c',[v60]);
                  H.Call('fcGen.lla',[Num(5)]);
                  H.Call('fcGen.c',[v61]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.c1',[v58,Num(14)]);
                end else
                if Matches(tmp92,Num(2),nil) then begin
                  H.Call('fcGen.li',[v78]);
                  H.Call('fcGen.slw',[Num(5)]);
                  H.Call('fcGen.llw',[Num(5)]);
                  H.Call('fcGen.c1',[v57,Num(14)]);
                  H.Call('fcGen.llw',[Num(4)]);
                  H.Call('fcGen.lla',[Num(6)]);
                  H.Call('fcGen.li',[Num(2)]);
                  H.Call('fcGen.c',[v59]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.lla',[Num(4)]);
                  H.Call('fcGen.li',[Num(2)]);
                  H.Call('fcGen.c',[v62]);
                  H.Call('fcGen.lla',[Num(5)]);
                  H.Call('fcGen.c',[v61]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.c1',[v58,Num(17)]);
                end else
                if Matches(tmp92,Num(3),nil) then begin
                  H.Call('fcGen.li',[v78]);
                  H.Call('fcGen.slw',[Num(10)]);
                  if ArcBinary('<=',v87.V.Field('lenel'),Num(15)).V.Truth then begin
                    v81.V.Put(Num(16));
                  end
                  else
                  if ArcBinary('<=',v87.V.Field('lenel'),Num(255)).V.Truth then begin
                    v81.V.Put(Num(17));
                  end
                  else
                  if ArcBinary('<=',v87.V.Field('lenel'),Num(65535)).V.Truth then begin
                    v81.V.Put(Num(18));
                  end;
                  H.Call('fcGen.llw',[Num(10)]);
                  H.Call('fcGen.c1',[v57,v81]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.lla',[Num(4)]);
                  H.Call('fcGen.lla',[Num(7)]);
                  H.Call('fcGen.CallExt',[v63,v65]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.lla',[Num(5)]);
                  H.Call('fcGen.li',[v87.V.Field('lenel')]);
                  H.Call('fcGen.c',[v62]);
                  H.Call('fcGen.lla',[Num(10)]);
                  H.Call('fcGen.c',[v61]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.c1',[v58,ArcBinary('+',v81,Num(3))]);
                end else
                begin
                end;
                Builtin('DEC',[v79,v78]);
                Builtin('DEC',[v80,v78]);
              end
              else begin
                tmp93 := v75.V.Clone;
                if Matches(tmp93,Num(1),nil) then begin
                  H.Call('fcGen.llw',[Num(4)]);
                  H.Call('fcGen.llw',[Num(6)]);
                  H.Call('fcGen.ssw',[Num(0)]);
                  if ArcBinary('>',v79,Num(1)).V.Truth then begin
                    H.Call('fcGen.lla',[Num(4)]);
                    H.Call('fcGen.c',[v60]);
                    H.Call('fcGen.epop',[]);
                  end;
                end else
                if Matches(tmp93,Num(2),nil) then begin
                  H.Call('fcGen.llw',[Num(4)]);
                  H.Call('fcGen.lla',[Num(6)]);
                  H.Call('fcGen.li',[Num(2)]);
                  H.Call('fcGen.c',[v59]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.epop',[]);
                  if ArcBinary('>',v79,Num(1)).V.Truth then begin
                    H.Call('fcGen.lla',[Num(4)]);
                    H.Call('fcGen.li',[Num(2)]);
                    H.Call('fcGen.c',[v62]);
                    H.Call('fcGen.epop',[]);
                    H.Call('fcGen.epop',[]);
                  end;
                end else
                if Matches(tmp93,Num(3),nil) then begin
                  H.Call('fcGen.lla',[Num(4)]);
                  H.Call('fcGen.lla',[Num(7)]);
                  H.Call('fcGen.CallExt',[v63,v65]);
                  H.Call('fcGen.epop',[]);
                  H.Call('fcGen.epop',[]);
                  if ArcBinary('>',v79,Num(1)).V.Truth then begin
                    H.Call('fcGen.lla',[Num(5)]);
                    H.Call('fcGen.li',[v87.V.Field('lenel')]);
                    H.Call('fcGen.c',[v62]);
                    H.Call('fcGen.epop',[]);
                    H.Call('fcGen.epop',[]);
                  end;
                end else
                begin
                end;
                Builtin('DEC',[v79]);
                Builtin('DEC',[v80]);
              end;
            end;
          end;
          v83.V.Put(v85.V.Field('next'));
        end;
        if v66.V.Truth then begin
          H.Call('fcGen.moveCode',[]);
        end
        else begin
          H.Call('fcGen.DataCode',[]);
        end;
        if ArcBinary('#',v84,Scalar('ADDRESS')).V.Truth then begin
          H.Call('fcScan.Error',[Num(54)]);
        end;
        v82.V.Put(v82.V.Deref.V.Field('next'));
      end;
      if ArcBinary('#',H.Lookup('fcScan.NoStmErr'),Num(0)).V.Truth then begin
        H.Call('fcScan.ShowErrors',[]);
      end;
    end;
    function p94(const A: array of ICell): ICell; { DataProc }
    begin
      Result:=nil;
      CheckCount(A,0);
      v66.V.Put(ArcBinary('=',H.Lookup('fcDcl.self'),H.Lookup('fcTproc.blockdata')));
      p74([]);
    end;
    function p95(const A: array of ICell): ICell; { loadc }
    var
      v96: ICell;
      v97: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v96:=A[0].V.Clone;
      v97:=A[1].V.Clone;
      H.Call('fcGen.llw',[H.Lookup('fcDcl.Mapoffs')]);
      if ArcBinary('<=',v96,Num(255)).V.Truth then begin
        H.Call('fcGen.li',[v97]);
        H.Call('fcGen.ssw',[v96]);
      end
      else begin
        H.Call('fcGen.li',[v96]);
        H.Call('fcGen.li',[v97]);
        H.Call('fcGen.c',[v50]);
        H.Call('fcGen.epop',[]);
        H.Call('fcGen.epop',[]);
        H.Call('fcGen.epop',[]);
      end;
    end;
    function p98(const A: array of ICell): ICell; { loade }
    var
      v99: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      tmp104: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v99:=A[0].V.Clone;
      v100:=A[1].V.Clone;
      v101:=Scalar('ADDRESS');
      v102:=H.NewValue('fcObj.Info');
      v103:=Scalar('INTEGER');
      v101.V.Put(v100);
      v103.V.Put(Num(0));
      H.Call('fcGen.llw',[H.Lookup('fcDcl.Mapoffs')]);
      H.Call('fcGen.li',[v99]);
      while True do begin
        ExCheckpoint;
        tmp104 := v101.V.Deref.V.Item(v103.V.N).V.Clone;
        if Matches(tmp104,Num(0),nil) then begin
          Break;
        end else
        if Matches(tmp104,Num(1),nil) then begin
          Builtin('INC',[v103]);
          H.Call('fcGen.li',[v101.V.Deref.V.Item(v103.V.N)]);
        end else
        if Matches(tmp104,Num(2),nil) then begin
          Builtin('INC',[v103]);
          v102.V.Field('name').V.Put(v101.V.Deref.V.Item(v103.V.N));
          H.Call('fcObj.Unpack',[v102]);
          if ArcBinary('#',H.Call('fcObj.GetType',[v102.V.Field('name')]),H.Lookup('fcTproc.Int')).V.Truth then begin
            H.Lookup('fcObj.idno').V.Put(v102.V.Field('name'));
            H.Call('fcScan.ErrorId',[Num(13)]);
          end;
          if Bool(ArcBinary('#',v102.V.Field('cl'),H.Lookup('fcTproc.Param')).V.Truth and ArcBinary('#',v102.V.Field('cl'),H.Lookup('fcTproc.Global')).V.Truth).V.Truth then begin
            H.Lookup('fcObj.idno').V.Put(v102.V.Field('name'));
            H.Call('fcScan.ErrorId',[Num(14)]);
          end;
          H.Call('fcInd.LoadVal',[v102]);
        end else
        if Matches(tmp104,Num(3),nil) then begin
          H.Call('fcGen.c',[v51]);
        end else
        if Matches(tmp104,Num(4),nil) then begin
          H.Call('fcGen.c',[v52]);
          H.Call('fcGen.epop',[]);
        end else
        if Matches(tmp104,Num(5),nil) then begin
          H.Call('fcGen.c',[v53]);
          H.Call('fcGen.epop',[]);
        end else
        if Matches(tmp104,Num(6),nil) then begin
          H.Call('fcGen.c',[v54]);
          H.Call('fcGen.epop',[]);
        end else
        if Matches(tmp104,Num(7),nil) then begin
          H.Call('fcGen.c',[v55]);
          H.Call('fcGen.epop',[]);
        end else
        begin
        end;
        Builtin('INC',[v103]);
      end;
      H.Call('fcGen.c',[v50]);
      H.Call('fcGen.epop',[]);
      H.Call('fcGen.epop',[]);
      H.Call('fcGen.epop',[]);
    end;
    function p105(const A: array of ICell): ICell; { formDesc }
    var
      v106: ICell;
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      tmp113: Integer;
      tmp114: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v106:=A[0];
      v107:=H.NewValue('fcDcl.ALHD');
      v108:=Scalar('ADDRESS');
      v109:=Scalar('INTEGER');
      v110:=Scalar('INTEGER');
      v111:=Scalar('INTEGER');
      v112:=Scalar('INTEGER');
      v108.V.Put(v106.V.Field('desc'));
      v109.V.Put(v108.V.Deref);
      Builtin('INC',[v108]);
      v110.V.Put(v109);
      p14([Builtin('ADR',[v107]),v108,ArcBinary('*',v106.V.Field('dim'),Num(3))]);
      v111.V.Put(Num(0));
      tmp113 := ArcBinary('-',v106.V.Field('dim'),Num(1)).V.N;
      tmp114 := Num(1).V.N;
      while InLoop(v111,tmp113,tmp114) do begin
        ExCheckpoint;
        v112.V.Put(v107.V.Item(v111.V.N).V.Field('d'));
        Builtin('INC',[v109]);
        if ArcBinary('>',v112,Num(0)).V.Truth then begin
          p95([v109,v107.V.Item(v111.V.N).V.Field('lo')]);
          Builtin('INC',[v109]);
          p95([v109,v107.V.Item(v111.V.N).V.Field('hi')]);
          Builtin('INC',[v109]);
        end
        else
        if ArcBinary('=',v112,Num(0)).V.Truth then begin
          p95([v109,v107.V.Item(v111.V.N).V.Field('lo')]);
          Builtin('INC',[v109]);
          p95([v109,ArcBinary('-',v107.V.Item(v111.V.N).V.Field('lo'),Num(1))]);
          Builtin('INC',[v109]);
        end
        else
        if ArcBinary('=',v112,ArcUnary('-',Num(1))).V.Truth then begin
          p98([v109,CastTo(Scalar('ADDRESS'),v107.V.Item(v111.V.N).V.Field('lo'))]);
          Builtin('INC',[v109]);
          H.Call('fcGen.llw',[H.Lookup('fcDcl.Mapoffs')]);
          H.Call('fcGen.li',[ArcBinary('-',v109,Num(1))]);
          H.Call('fcGen.c',[v52]);
          H.Call('fcGen.c',[v56]);
          H.Call('fcGen.lsw',[Num(0)]);
          H.Call('fcGen.li',[Num(1)]);
          H.Call('fcGen.c',[v53]);
          H.Call('fcGen.epop',[]);
          H.Call('fcGen.ssw',[Num(1)]);
          Builtin('INC',[v109]);
        end
        else
        if ArcBinary('=',v112,ArcUnary('-',Num(2))).V.Truth then begin
          p95([v109,v107.V.Item(v111.V.N).V.Field('lo')]);
          Builtin('INC',[v109]);
          p98([v109,CastTo(Scalar('ADDRESS'),v107.V.Item(v111.V.N).V.Field('hi'))]);
          Builtin('INC',[v109]);
        end
        else
        if ArcBinary('=',v112,ArcUnary('-',Num(3))).V.Truth then begin
          p98([v109,CastTo(Scalar('ADDRESS'),v107.V.Item(v111.V.N).V.Field('lo'))]);
          Builtin('INC',[v109]);
          p95([v109,v107.V.Item(v111.V.N).V.Field('hi')]);
          Builtin('INC',[v109]);
        end
        else
        if ArcBinary('=',v112,ArcUnary('-',Num(4))).V.Truth then begin
          p98([v109,CastTo(Scalar('ADDRESS'),v107.V.Item(v111.V.N).V.Field('lo'))]);
          Builtin('INC',[v109]);
          p98([v109,CastTo(Scalar('ADDRESS'),v107.V.Item(v111.V.N).V.Field('hi'))]);
          Builtin('INC',[v109]);
        end;
        Advance(v111,tmp114);
      end;
      H.Call('fcGen.llw',[H.Lookup('fcDcl.Mapoffs')]);
      H.Call('fcGen.li',[v110]);
      H.Call('fcGen.c',[v52]);
      H.Call('fcGen.epop',[]);
      H.Call('fcGen.li',[ArcBinary('*',v106.V.Field('dim'),Num(3))]);
      H.Call('fcGen.CallExt',[v63,v64]);
      H.Call('fcGen.Setdepth',[Num(0)]);
      H.Call('fcGen.moveCode',[]);
      if ArcBinary('#',H.Lookup('fcScan.NoStmErr'),Num(0)).V.Truth then begin
        H.Call('fcScan.ShowErrors',[]);
      end;
    end;
    function p115(const A: array of ICell): ICell; { CreateMap }
    var
      v116: ICell;
      v117: ICell;
      v118: ICell;
      v119: ICell;
      tmp120: Integer;
      tmp121: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v116:=Scalar('INTEGER');
      v117:=Scalar('INTEGER');
      v118:=Scalar('INTEGER');
      v119:=H.NewValue('fcObj.Mode');
      v118.V.Put(Num(0));
      tmp120 := Builtin('HIGH',[H.Lookup('fcObj.Id')]).V.N;
      tmp121 := Num(1).V.N;
      while InLoop(v118,tmp120,tmp121) do begin
        ExCheckpoint;
        if ArcBinary('#',H.Lookup('fcObj.Id').V.Item(v118.V.N),Scalar('ADDRESS')).V.Truth then begin
          v3.V.Field('name').V.Put(v118);
          v119.V.Put(H.Call('fcObj.GetMode',[v118]));
          if ArcBinary('#',v119,H.Lookup('fcTproc.Empty')).V.Truth then begin
            H.Call('fcObj.Unpack',[v3]);
          end;
          if ArcBinary('=',v119,H.Lookup('fcTproc.Array')).V.Truth then begin
            if ArcBinary('#',v3.V.Field('cl'),H.Lookup('fcTproc.Param')).V.Truth then begin
              if ArcBinary('#',H.Call('fcObj.GetType',[v118]),H.Lookup('fcTproc.Char')).V.Truth then begin
                v116.V.Put(ArcBinary('-',v3.V.Field('darea'),H.Lookup('fcDcl.Mapoffs')));
                v117.V.Put(v3.V.Field('offset'));
                v3.V.Field('darea').V.Put(ArcBinary('+',H.Lookup('fcDcl.Mapoffs'),H.Lookup('fcDcl.Maplength')));
                H.Call('objFile.pArray',[v116,H.Lookup('fcDcl.Maplength'),v117]);
                Builtin('INC',[H.Lookup('fcDcl.Maplength')]);
                H.Call('fcObj.Pack',[v3]);
              end;
            end
            else begin
              if v3.V.Field('farray').V.Truth then begin
                v117.V.Put(ArcBinary('+',ArcBinary('*',v3.V.Field('dim'),Num(3)),Num(1)));
                StoreValue(v3.V.Field('desc').V.Deref,H.Lookup('fcDcl.Loffs'));
                Builtin('INC',[H.Lookup('fcDcl.Loffs'),v117]);
                p105([v3]);
              end;
            end;
          end;
        end;
        Advance(v118,tmp121);
      end;
    end;
    function p122(const A: array of ICell): ICell; { ExtProc }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p123(const A: array of ICell): ICell; { check }
    var
      v124: ICell;
      v125: ICell;
      v126: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v124:=A[0].V.Clone;
      v125:=A[1].V.Clone;
      v126:=H.NewValue('fcObj.Types');
      v126.V.Put(H.Call('fcObj.GetType',[v124]));
      if v125.V.Truth then begin
        if ArcBinary('#',v126,H.Lookup('fcTproc.Char')).V.Truth then begin
          H.Call('fcScan.Error',[Num(55)]);
        end;
      end
      else begin
        if ArcBinary('=',v126,H.Lookup('fcTproc.Char')).V.Truth then begin
          H.Call('fcScan.Error',[Num(55)]);
        end;
      end;
    end;
    function p127(const A: array of ICell): ICell; { LocalProc }
    var
      v128: ICell;
      v129: ICell;
      v130: ICell;
      v131: ICell;
      v132: ICell;
      tmp133: Integer;
      tmp134: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v128:=Scalar('INTEGER');
      v129:=Scalar('INTEGER');
      v130:=Scalar('INTEGER');
      v131:=H.NewValue('fcObj.Mode');
      v132:=Scalar('BOOLEAN');
      v128.V.Put(H.Lookup('fcDcl.Mapoffs'));
      H.Lookup('fcDcl.Loffs').V.Put(Num(0));
      v130.V.Put(Num(0));
      tmp133 := Builtin('HIGH',[H.Lookup('fcObj.Id')]).V.N;
      tmp134 := Num(1).V.N;
      while InLoop(v130,tmp133,tmp134) do begin
        ExCheckpoint;
        if ArcBinary('#',H.Lookup('fcObj.Id').V.Item(v130.V.N),Scalar('ADDRESS')).V.Truth then begin
          v3.V.Field('name').V.Put(v130);
          v131.V.Put(H.Call('fcObj.GetMode',[v130]));
          if ArcBinary('#',v131,H.Lookup('fcTproc.Empty')).V.Truth then begin
            H.Call('fcObj.Unpack',[v3]);
          end;
          if Bool(ArcBinary('=',v131,H.Lookup('fcTproc.Var')).V.Truth or ArcBinary('=',v131,H.Lookup('fcTproc.Array')).V.Truth).V.Truth then begin
            if ArcBinary('=',v3.V.Field('cl'),H.Lookup('fcTproc.Param')).V.Truth then begin
              v3.V.Field('darea').V.Put(Num(1));
              v3.V.Field('offset').V.Put(ArcBinary('-',ArcBinary('-',H.Lookup('fcDcl.Mapoffs'),v3.V.Field('offset')),Num(1)));
              H.Call('fcObj.Pack',[v3]);
            end;
            if ArcBinary('=',v3.V.Field('darea'),Num(0)).V.Truth then begin
              v132.V.Put(ArcBinary('=',H.Call('fcObj.GetType',[v130]),H.Lookup('fcTproc.Char')));
              if ArcBinary('=',v3.V.Field('equiP'),Num(0)).V.Truth then begin
                v6.V.Put(H.Call('fcDcl.size',[v3]));
                v3.V.Field('darea').V.Put(v128);
                if v132.V.Truth then begin
                  v3.V.Field('offset').V.Put(ArcBinary('*',H.Lookup('fcDcl.Loffs'),Num(4)));
                  v6.V.Put(ArcBinary('DIV',ArcBinary('+',v6,Num(3)),Num(4)));
                end
                else begin
                  v3.V.Field('offset').V.Put(H.Lookup('fcDcl.Loffs'));
                end;
                H.Call('fcObj.Pack',[v3]);
                Builtin('INC',[H.Lookup('fcDcl.Loffs'),v6]);
              end
              else begin
                v129.V.Put(v3.V.Field('offset'));
                v2.V.Put(v3.V.Field('equiP'));
                while ArcBinary('#',v2,v130).V.Truth do begin
                  ExCheckpoint;
                  v4.V.Field('name').V.Put(v2);
                  H.Call('fcObj.Unpack',[v4]);
                  v129.V.Put(H.Call('Misc.Min',[v129,v4.V.Field('offset')]));
                  v2.V.Put(v4.V.Field('equiP'));
                end;
                if v132.V.Truth then begin
                  v129.V.Put(ArcBinary('-',ArcBinary('*',H.Lookup('fcDcl.Loffs'),Num(4)),v129));
                end
                else begin
                  v129.V.Put(ArcBinary('-',H.Lookup('fcDcl.Loffs'),v129));
                end;
                repeat
                  ExCheckpoint;
                  v4.V.Field('name').V.Put(v2);
                  H.Call('fcObj.Unpack',[v4]);
                  v4.V.Field('darea').V.Put(v128);
                  v4.V.Field('offset').V.Put(ArcBinary('+',v4.V.Field('offset'),v129));
                  v6.V.Put(ArcBinary('+',v4.V.Field('offset'),H.Call('fcDcl.size',[v4])));
                  if v132.V.Truth then begin
                    v6.V.Put(ArcBinary('DIV',ArcBinary('+',v6,Num(3)),Num(4)));
                  end;
                  H.Lookup('fcDcl.Loffs').V.Put(H.Call('Misc.Max',[H.Lookup('fcDcl.Loffs'),v6]));
                  v2.V.Put(v4.V.Field('equiP'));
                  H.Call('fcObj.Pack',[v4]);
                until ArcBinary('=',v2,v130).V.Truth;
              end;
            end;
          end
          else
          if ArcBinary('=',v131,H.Lookup('fcTproc.Proc')).V.Truth then begin
            if ArcBinary('=',v3.V.Field('cl'),H.Lookup('fcTproc.Ext')).V.Truth then begin
              H.Call('fcObj.IdStr',[v130,H.Lookup('fcObj.Ident')]);
              H.Call('objFile.pExternal',[H.Lookup('fcObj.Ident')]);
              v3.V.Field('darea').V.Put(H.Lookup('fcDcl.Mapoffs'));
            end
            else
            if ArcBinary('=',v3.V.Field('cl'),H.Lookup('fcTproc.Param')).V.Truth then begin
              v3.V.Field('darea').V.Put(Num(1));
              v3.V.Field('offset').V.Put(ArcBinary('-',ArcBinary('-',H.Lookup('fcDcl.Mapoffs'),v3.V.Field('offset')),Num(1)));
            end;
            if ArcBinary('=',H.Call('fcObj.GetType',[v3.V.Field('name')]),H.Lookup('fcTproc.Char')).V.Truth then begin
              if ArcBinary('=',v3.V.Field('lenel'),Num(0)).V.Truth then begin
                H.Call('fcScan.Error',[Num(5)]);
              end;
            end;
            H.Call('fcObj.Pack',[v3]);
          end
          else
          if ArcBinary('=',v131,H.Lookup('fcTproc.xVar')).V.Truth then begin
            if ArcBinary('=',v3.V.Field('cl'),H.Lookup('fcTproc.Param')).V.Truth then begin
              v3.V.Field('darea').V.Put(Num(1));
              v3.V.Field('offset').V.Put(ArcBinary('-',ArcBinary('-',H.Lookup('fcDcl.Mapoffs'),v3.V.Field('offset')),Num(1)));
            end;
            H.Call('fcObj.Pack',[v3]);
          end;
        end;
        Advance(v130,tmp134);
      end;
      if ArcBinary('#',H.Lookup('fcScan.NoStmErr'),Num(0)).V.Truth then begin
        H.Call('fcScan.ShowErrors',[]);
      end;
    end;
    function p135(const A: array of ICell): ICell; { SetCBaddr }
    var
      v136: ICell;
      v137: ICell;
      v138: ICell;
      v139: ICell;
      v140: ICell;
      v141: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v136:=A[0];
      v137:=A[1].V.Clone;
      v138:=Scalar('INTEGER');
      v139:=Scalar('INTEGER');
      v140:=Scalar('INTEGER');
      v141:=Scalar('BOOLEAN');
      v1.V.Put(v136.V.Deref.V.Field('FP'));
      if ArcBinary('=',v1,ArcUnary('-',Num(1))).V.Truth then begin
        Exit;
      end;
      v138.V.Put(v1);
      v5.V.Put(Num(0));
      StoreValue(v136.V.Deref.V.Field('da'),v137);
      StoreValue(v136.V.Deref.V.Field('len'),Num(0));
      v141.V.Put(ArcBinary('=',H.Call('fcObj.GetType',[v1]),H.Lookup('fcTproc.Char')));
      repeat
        ExCheckpoint;
        p123([v1,v141]);
        v3.V.Field('name').V.Put(v1);
        H.Call('fcObj.Unpack',[v3]);
        v6.V.Put(H.Call('fcDcl.size',[v3]));
        if ArcBinary('=',v3.V.Field('darea'),Num(0)).V.Truth then begin
          if ArcBinary('=',v3.V.Field('equiP'),Num(0)).V.Truth then begin
            v3.V.Field('darea').V.Put(v137);
            v3.V.Field('offset').V.Put(v5);
            H.Call('fcObj.Pack',[v3]);
          end
          else begin
            v140.V.Put(ArcBinary('-',v5,v3.V.Field('offset')));
            v2.V.Put(v1);
            repeat
              ExCheckpoint;
              p123([v2,v141]);
              v4.V.Field('name').V.Put(v2);
              H.Call('fcObj.Unpack',[v4]);
              v4.V.Field('cl').V.Put(H.Lookup('fcTproc.Global'));
              v4.V.Field('offset').V.Put(ArcBinary('+',v4.V.Field('offset'),v140));
              v4.V.Field('darea').V.Put(v137);
              if ArcBinary('<',v4.V.Field('offset'),Num(0)).V.Truth then begin
                H.Call('fcScan.Error',[Num(50)]);
              end;
              v139.V.Put(H.Call('fcDcl.size',[v4]));
              StoreValue(v136.V.Deref.V.Field('len'),H.Call('Misc.Max',[v136.V.Deref.V.Field('len'),ArcBinary('+',v4.V.Field('offset'),v139)]));
              v2.V.Put(v4.V.Field('equiP'));
              H.Call('fcObj.Pack',[v4]);
            until ArcBinary('=',v2,v1).V.Truth;
          end;
        end
        else begin
          if Bool(ArcBinary('#',v3.V.Field('darea'),v137).V.Truth or ArcBinary('#',v3.V.Field('offset'),v5).V.Truth).V.Truth then begin
            H.Call('fcScan.Error',[Num(37)]);
          end;
        end;
        v5.V.Put(ArcBinary('+',v5,v6));
        v1.V.Put(v3.V.Field('commP'));
      until ArcBinary('=',v1,v138).V.Truth;
      StoreValue(v136.V.Deref.V.Field('len'),H.Call('Misc.Max',[v136.V.Deref.V.Field('len'),v5]));
      if v141.V.Truth then begin
        StoreValue(v136.V.Deref.V.Field('len'),ArcBinary('DIV',ArcBinary('+',v136.V.Deref.V.Field('len'),Num(3)),Num(4)));
      end;
      H.Call('objFile.pCommon',[v136.V.Deref.V.Field('name'),ArcBinary('-',v137,H.Lookup('fcDcl.Mapoffs')),v136.V.Deref.V.Field('len')]);
      if ArcBinary('#',H.Lookup('fcScan.NoStmErr'),Num(0)).V.Truth then begin
        H.Call('fcScan.ShowErrors',[]);
      end;
    end;
    function p142(const A: array of ICell): ICell; { CommProc }
    var
      v143: ICell;
      v144: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v143:=H.NewValue('fcDcl.PBlock');
      v144:=Scalar('INTEGER');
      v143.V.Put(H.Lookup('fcDcl.PlBlock'));
      v144.V.Put(H.Lookup('fcDcl.Mapoffs'));
      while ArcBinary('#',v143,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v144]);
        p135([v143,v144]);
        Builtin('INC',[H.Lookup('fcDcl.Maplength')]);
        v143.V.Put(v143.V.Deref.V.Field('next'));
      end;
    end;
    function p145(const A: array of ICell): ICell; { EquiProc }
    var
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
      v161: ICell;
      v162: ICell;
      tmp163: Integer;
      tmp164: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v146:=Scalar('INTEGER');
      v147:=Scalar('INTEGER');
      v148:=Scalar('INTEGER');
      v149:=Scalar('INTEGER');
      v150:=H.NewValue('fcObj.Info');
      v151:=H.NewValue('fcObj.Info');
      v152:=H.NewValue('fcObj.Mode');
      v153:=H.NewValue('fcDcl.PEquiStr');
      v154:=H.NewValue('fcDcl.PEquiObj');
      v155:=Scalar('INTEGER');
      v156:=Scalar('INTEGER');
      v157:=Scalar('INTEGER');
      v158:=Scalar('INTEGER');
      v159:=Scalar('INTEGER');
      v160:=Scalar('INTEGER');
      v161:=Scalar('ADDRESS');
      v162:=Scalar('ADDRESS');
      v160.V.Put(Num(0));
      v153.V.Put(H.Lookup('fcDcl.PEquiv'));
      while ArcBinary('#',v153,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        v146.V.Put(ArcUnary('-',Num(1)));
        v155.V.Put(Num(0));
        v154.V.Put(v153.V.Deref.V.Field('list'));
        while ArcBinary('#',v154,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v147.V.Put(v154.V.Deref.V.Field('name'));
          v150.V.Field('name').V.Put(v147);
          H.Call('fcObj.Unpack',[v150]);
          v152.V.Put(H.Call('fcObj.GetMode',[v147]));
          if ArcBinary('=',v154.V.Deref.V.Field('dim'),Num(0)).V.Truth then begin
            v156.V.Put(v155);
            if ArcBinary('#',v154.V.Deref.V.Field('pos'),Num(0)).V.Truth then begin
              v156.V.Put(ArcBinary('+',ArcBinary('-',v156,v154.V.Deref.V.Field('pos')),Num(1)));
            end;
          end
          else begin
            if ArcBinary('#',v152,H.Lookup('fcTproc.Array')).V.Truth then begin
              Builtin('INC',[v160]);
              v156.V.Put(v155);
            end
            else begin
              v162.V.Put(v150.V.Field('desc'));
              v161.V.Put(v154.V.Deref.V.Field('index'));
              v156.V.Put(Num(0));
              v158.V.Put(Num(1));
              v159.V.Put(Num(1));
              tmp163 := v154.V.Deref.V.Field('dim').V.N;
              tmp164 := Num(1).V.N;
              while InLoop(v159,tmp163,tmp164) do begin
                ExCheckpoint;
                v156.V.Put(ArcBinary('+',v156,ArcBinary('*',v161.V.Deref.V.Item(v159.V.N),v158)));
                v158.V.Put(v162.V.Deref.V.Item(ArcBinary('*',v159,Num(3)).V.N));
                Advance(v159,tmp164);
              end;
              v156.V.Put(ArcBinary('+',v155,ArcBinary('*',ArcBinary('-',v162.V.Deref.V.Item(Num(0).V.N),v156),v150.V.Field('lenel'))));
              if ArcBinary('#',v154.V.Deref.V.Field('pos'),Num(0)).V.Truth then begin
                v156.V.Put(ArcBinary('+',ArcBinary('-',v156,v154.V.Deref.V.Field('pos')),Num(1)));
              end;
            end;
          end;
          if ArcBinary('=',v150.V.Field('equiP'),Num(0)).V.Truth then begin
            if ArcBinary('=',v146,ArcUnary('-',Num(1))).V.Truth then begin
              v146.V.Put(v147);
              v150.V.Field('equiP').V.Put(v147);
              v150.V.Field('offset').V.Put(v156);
              H.Call('fcObj.Pack',[v150]);
            end
            else begin
              v151.V.Field('name').V.Put(v146);
              H.Call('fcObj.Unpack',[v151]);
              v150.V.Field('equiP').V.Put(v151.V.Field('equiP'));
              v151.V.Field('equiP').V.Put(v147);
              v150.V.Field('offset').V.Put(v156);
              H.Call('fcObj.Pack',[v150]);
              H.Call('fcObj.Pack',[v151]);
            end;
          end
          else begin
            v157.V.Put(ArcBinary('-',v156,v150.V.Field('offset')));
            v155.V.Put(ArcBinary('-',v155,v157));
            v148.V.Put(v146);
            if ArcBinary('=',v146,ArcUnary('-',Num(1))).V.Truth then begin
              v146.V.Put(v147);
            end
            else begin
              while True do begin
                ExCheckpoint;
                repeat
                  ExCheckpoint;
                  if ArcBinary('=',v148,v147).V.Truth then begin
                    if ArcBinary('#',v157,Num(0)).V.Truth then begin
                      Builtin('INC',[v160]);
                    end;
                    Break;
                  end;
                  v151.V.Field('name').V.Put(v148);
                  H.Call('fcObj.Unpack',[v151]);
                  v151.V.Field('offset').V.Put(ArcBinary('-',v151.V.Field('offset'),v157));
                  v149.V.Put(v148);
                  v148.V.Put(v151.V.Field('equiP'));
                  H.Call('fcObj.Pack',[v151]);
                until ArcBinary('=',v148,v146).V.Truth;
                v151.V.Field('name').V.Put(v149);
                H.Call('fcObj.Unpack',[v151]);
                v151.V.Field('equiP').V.Put(v150.V.Field('equiP'));
                v150.V.Field('equiP').V.Put(v146);
                H.Call('fcObj.Pack',[v150]);
                H.Call('fcObj.Pack',[v151]);
                Break;
              end;
            end;
          end;
          v154.V.Put(v154.V.Deref.V.Field('next'));
        end;
        v153.V.Put(v153.V.Deref.V.Field('next'));
      end;
      if ArcBinary('#',v160,Num(0)).V.Truth then begin
        H.Call('fcScan.Error',[Num(50)]);
        H.Call('fcScan.ShowErrors',[]);
      end;
    end;
    function p165(const A: array of ICell): ICell; { TableProc }
    var
      v166: ICell;
      tmp167: Integer;
      tmp168: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v166:=Scalar('INTEGER');
      H.Call('fcScan.ShowLine',[Bool(False)]);
      H.Lookup('fcDcl.Mapoffs').V.Put(Num(4));
      if ArcBinary('>',H.Lookup('fcDcl.ParNo'),Num(0)).V.Truth then begin
        H.Lookup('fcDcl.Mapoffs').V.Put(ArcBinary('+',ArcBinary('+',H.Lookup('fcDcl.Mapoffs'),H.Lookup('fcDcl.ParNo')),Num(1)));
      end;
      H.Lookup('fcDcl.Maplength').V.Put(Num(1));
      p145([]);
      p142([]);
      p127([]);
      p115([]);
      p94([]);
      H.Lookup('fcDcl.Toffs').V.Put(ArcBinary('+',H.Lookup('fcDcl.Mapoffs'),H.Lookup('fcDcl.Maplength')));
      v10.V.Put(H.Lookup('fcDcl.Toffs'));
      v11.V.Put(v10);
      v13.V.Put(Num(0));
      v166.V.Put(v10);
      tmp167 := Builtin('HIGH',[v9]).V.N;
      tmp168 := Num(1).V.N;
      while InLoop(v166,tmp167,tmp168) do begin
        ExCheckpoint;
        v9.V.Item(v166.V.N).V.Put(Character(0));
        Advance(v166,tmp168);
      end;
      H.Call('fcScan.ShowLine',[Bool(True)]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=H.NewValue('fcObj.Info');
    v4:=H.NewValue('fcObj.Info');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v12:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v13:=Scalar('INTEGER');
    v50:=Num(81);
    v51:=Num(167);
    v52:=Num(136);
    v53:=Num(137);
    v54:=Num(138);
    v55:=Num(139);
    v56:=Num(181);
    v57:=Num(26);
    v58:=Num(31);
    v59:=Num(192);
    v60:=Num(228);
    v61:=Num(229);
    v62:=Num(230);
    v63:=Num(2);
    v64:=Num(4);
    v65:=Num(10);
    v66:=Scalar('BOOLEAN');
    if Entry='MOVE' then Exit(p14(Args));
    if Entry='FreeTemp' then Exit(p18(Args));
    if Entry='AllocTemp' then Exit(p24(Args));
    if Entry='AllocDesc' then Exit(p33(Args));
    if Entry='FreeDesc' then Exit(p39(Args));
    if Entry='FreeDescs' then Exit(p45(Args));
    if Entry='ldata' then Exit(p67(Args));
    if Entry='laddress' then Exit(p71(Args));
    if Entry='ProcData' then Exit(p74(Args));
    if Entry='DataProc' then Exit(p94(Args));
    if Entry='loadc' then Exit(p95(Args));
    if Entry='loade' then Exit(p98(Args));
    if Entry='formDesc' then Exit(p105(Args));
    if Entry='CreateMap' then Exit(p115(Args));
    if Entry='ExtProc' then Exit(p122(Args));
    if Entry='check' then Exit(p123(Args));
    if Entry='LocalProc' then Exit(p127(Args));
    if Entry='SetCBaddr' then Exit(p135(Args));
    if Entry='CommProc' then Exit(p142(Args));
    if Entry='EquiProc' then Exit(p145(Args));
    if Entry='TableProc' then Exit(p165(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Misc.Max']);
  H.Require(['Misc.Min']);
  H.Require(['fcDcl.ALHD']);
  H.Require(['fcDcl.DataConst']);
  H.Require(['fcDcl.DataList']);
  H.Require(['fcDcl.DataNames']);
  H.Require(['fcDcl.Loffs']);
  H.Require(['fcDcl.Maplength']);
  H.Require(['fcDcl.Mapoffs']);
  H.Require(['fcDcl.PBlock']);
  H.Require(['fcDcl.PDataConst']);
  H.Require(['fcDcl.PDataNames']);
  H.Require(['fcDcl.PDataStr']);
  H.Require(['fcDcl.PEquiObj']);
  H.Require(['fcDcl.PEquiStr']);
  H.Require(['fcDcl.PEquiv']);
  H.Require(['fcDcl.ParNo']);
  H.Require(['fcDcl.PlBlock']);
  H.Require(['fcDcl.ProcNo']);
  H.Require(['fcDcl.Toffs']);
  H.Require(['fcDcl.self']);
  H.Require(['fcDcl.size']);
  H.Require(['fcExpr.Dexpr']);
  H.Require(['fcGen.CallExt']);
  H.Require(['fcGen.DataCode']);
  H.Require(['fcGen.Setdepth']);
  H.Require(['fcGen.c']);
  H.Require(['fcGen.c1']);
  H.Require(['fcGen.epop']);
  H.Require(['fcGen.lgw']);
  H.Require(['fcGen.li']);
  H.Require(['fcGen.lla']);
  H.Require(['fcGen.llw']);
  H.Require(['fcGen.lsa']);
  H.Require(['fcGen.lsta']);
  H.Require(['fcGen.lsw']);
  H.Require(['fcGen.moveCode']);
  H.Require(['fcGen.slw']);
  H.Require(['fcGen.ssw']);
  H.Require(['fcInd.LoadVal']);
  H.Require(['fcObj.GetMode']);
  H.Require(['fcObj.GetType']);
  H.Require(['fcObj.Id']);
  H.Require(['fcObj.IdStr']);
  H.Require(['fcObj.Ident']);
  H.Require(['fcObj.Info']);
  H.Require(['fcObj.Mode']);
  H.Require(['fcObj.Pack']);
  H.Require(['fcObj.Types']);
  H.Require(['fcObj.Unpack']);
  H.Require(['fcObj.idno']);
  H.Require(['fcScan.Error']);
  H.Require(['fcScan.ErrorId']);
  H.Require(['fcScan.NoStmErr']);
  H.Require(['fcScan.ShowErrors']);
  H.Require(['fcScan.ShowLine']);
  H.Require(['fcStm.AssTypeConv']);
  H.Require(['fcTproc.Array']);
  H.Require(['fcTproc.Char']);
  H.Require(['fcTproc.Complex']);
  H.Require(['fcTproc.Empty']);
  H.Require(['fcTproc.Ext']);
  H.Require(['fcTproc.Global']);
  H.Require(['fcTproc.Holl']);
  H.Require(['fcTproc.Int']);
  H.Require(['fcTproc.Local']);
  H.Require(['fcTproc.Param']);
  H.Require(['fcTproc.Proc']);
  H.Require(['fcTproc.Var']);
  H.Require(['fcTproc.blockdata']);
  H.Require(['fcTproc.cexpr']);
  H.Require(['fcTproc.var']);
  H.Require(['fcTproc.xVar']);
  H.Require(['objFile.pArray']);
  H.Require(['objFile.pCommon']);
  H.Require(['objFile.pExternal']);
  Result:=Main([]);
end;
end.

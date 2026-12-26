unit pedCU;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { pedCU }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v100: ICell;
    v101: ICell;
    v102: ICell;
    v103: ICell;
    v104: ICell;
    v105: ICell;
    v110: ICell;
    v111: ICell;
    v175: ICell;
    v176: ICell;
    v177: ICell;
    v178: ICell;
    v194: ICell;
    v195: ICell;
    v196: ICell;
    v197: ICell;
    v198: ICell;
    v199: ICell;
    v200: ICell;
    function p4(const A: array of ICell): ICell; { unpack }
    var
      v5: ICell;
      v6: ICell;
      v7: ICell;
      tmp8: ICell;
      tmp9: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v5:=A[0].V.Clone;
      v6:=A[1].V.Clone;
      v7:=A[2];
      tmp8:=v7;
      if Bool(ArcBinary('<',v6,Num(0)).V.Truth or ArcBinary('>=',v6,v5.V.Deref.V.Field('cno')).V.Truth).V.Truth then begin
        ArcField(H,[tmp8],'size','pedCU.size').V.Put(Num(0));
        Exit;
      end;
      tmp9:=v5.V.Deref.V.Field('cu').V.Deref.V.Item(v6.V.N);
      if ArcBinary('=',ArcField(H,[tmp8,tmp9],'c','pedCU.c'),Num(0)).V.Truth then begin
        ArcField(H,[tmp8,tmp9],'size','pedCU.size').V.Put(Num(0));
        Exit;
      end;
      ArcField(H,[tmp8,tmp9],'size','pedCU.size').V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<<',ArcField(H,[tmp8,tmp9],'c','pedCU.c'),Num(12))),AddRange(Scalar('BITSET'),Num(0),Num(11)))));
      if ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),ArcField(H,[tmp8,tmp9],'c','pedCU.c'))).V.Truth then begin
        ArcField(H,[tmp8,tmp9],'x1','pedCU.x1').V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp8,tmp9],'a','pedCU.a')),v3)),ArcField(H,[tmp8,tmp9],'size','pedCU.size')));
        ArcField(H,[tmp8,tmp9],'y1','pedCU.y1').V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp8,tmp9],'a','pedCU.a'),Num(16))),v3)),ArcField(H,[tmp8,tmp9],'size','pedCU.size')));
        ArcField(H,[tmp8,tmp9],'x2','pedCU.x2').V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp8,tmp9],'b','pedCU.b')),v3)),ArcField(H,[tmp8,tmp9],'size','pedCU.size')));
        ArcField(H,[tmp8,tmp9],'y2','pedCU.y2').V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp8,tmp9],'b','pedCU.b'),Num(16))),v3)),ArcField(H,[tmp8,tmp9],'size','pedCU.size')));
      end
      else begin
        ArcField(H,[tmp8,tmp9],'x1','pedCU.x1').V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp8,tmp9],'a','pedCU.a')),v3)),ArcField(H,[tmp8,tmp9],'size','pedCU.size')));
        ArcField(H,[tmp8,tmp9],'y2','pedCU.y2').V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp8,tmp9],'a','pedCU.a'),Num(16))),v3)),ArcField(H,[tmp8,tmp9],'size','pedCU.size')));
        ArcField(H,[tmp8,tmp9],'x2','pedCU.x2').V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcField(H,[tmp8,tmp9],'b','pedCU.b')),v3)),ArcField(H,[tmp8,tmp9],'size','pedCU.size')));
        ArcField(H,[tmp8,tmp9],'y1','pedCU.y1').V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp8,tmp9],'b','pedCU.b'),Num(16))),v3)),ArcField(H,[tmp8,tmp9],'size','pedCU.size')));
      end;
      ArcField(H,[tmp8,tmp9],'lays','pedCU.lays').V.Put(ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp8,tmp9],'c','pedCU.c'),Num(12))),AddRange(Scalar('BITSET'),Num(0),Num(7))));
      ArcField(H,[tmp8,tmp9],'pipe','pedCU.pipe').V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcField(H,[tmp8,tmp9],'c','pedCU.c'),Num(4))),AddRange(Scalar('BITSET'),Num(0),Num(7)))));
      ArcField(H,[tmp8,tmp9],'fix','pedCU.fix').V.Put(ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),ArcField(H,[tmp8,tmp9],'c','pedCU.c'))));
    end;
    function p10(const A: array of ICell): ICell; { pack }
    var
      v11: ICell;
      v12: ICell;
      v13: ICell;
      v14: ICell;
      v15: ICell;
      v16: ICell;
      tmp17: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v11:=A[0].V.Clone;
      v12:=A[1];
      v13:=Scalar('INTEGER');
      v14:=Scalar('INTEGER');
      v15:=Scalar('INTEGER');
      v16:=Scalar('INTEGER');
      tmp17:=v12;
      ArcField(H,[tmp17],'c','pedCU.c').V.Put(Num(0));
      if ArcBinary('>',v11.V.Field('x1'),v11.V.Field('x2')).V.Truth then begin
        v13.V.Put(ArcBinary('-',v11.V.Field('x2'),v11.V.Field('size')));
        v14.V.Put(ArcBinary('+',v11.V.Field('x1'),v11.V.Field('size')));
        if ArcBinary('>',v11.V.Field('y1'),v11.V.Field('y2')).V.Truth then begin
          v15.V.Put(ArcBinary('-',v11.V.Field('y2'),v11.V.Field('size')));
          v16.V.Put(ArcBinary('+',v11.V.Field('y1'),v11.V.Field('size')));
          Builtin('INCL',[CastTo(Scalar('BITSET'),ArcField(H,[tmp17],'c','pedCU.c')),Num(1)]);
        end
        else begin
          v15.V.Put(ArcBinary('-',v11.V.Field('y1'),v11.V.Field('size')));
          v16.V.Put(ArcBinary('+',v11.V.Field('y2'),v11.V.Field('size')));
        end;
      end
      else begin
        v13.V.Put(ArcBinary('-',v11.V.Field('x1'),v11.V.Field('size')));
        v14.V.Put(ArcBinary('+',v11.V.Field('x2'),v11.V.Field('size')));
        if ArcBinary('>',v11.V.Field('y1'),v11.V.Field('y2')).V.Truth then begin
          v15.V.Put(ArcBinary('-',v11.V.Field('y2'),v11.V.Field('size')));
          v16.V.Put(ArcBinary('+',v11.V.Field('y1'),v11.V.Field('size')));
        end
        else begin
          v15.V.Put(ArcBinary('-',v11.V.Field('y1'),v11.V.Field('size')));
          v16.V.Put(ArcBinary('+',v11.V.Field('y2'),v11.V.Field('size')));
          Builtin('INCL',[CastTo(Scalar('BITSET'),ArcField(H,[tmp17],'c','pedCU.c')),Num(1)]);
        end;
      end;
      if ArcBinary('<',v13,Num(0)).V.Truth then begin
        v13.V.Put(Num(0));
      end;
      if ArcBinary('<',v14,Num(0)).V.Truth then begin
        v14.V.Put(Num(0));
      end;
      if ArcBinary('<',v15,Num(0)).V.Truth then begin
        v15.V.Put(Num(0));
      end;
      if ArcBinary('<',v16,Num(0)).V.Truth then begin
        v16.V.Put(Num(0));
      end;
      if ArcBinary('>',v13,Num(65535)).V.Truth then begin
        v13.V.Put(Num(65535));
      end;
      if ArcBinary('>',v14,Num(65535)).V.Truth then begin
        v14.V.Put(Num(65535));
      end;
      if ArcBinary('>',v15,Num(65535)).V.Truth then begin
        v15.V.Put(Num(65535));
      end;
      if ArcBinary('>',v16,Num(65535)).V.Truth then begin
        v16.V.Put(Num(65535));
      end;
      if v11.V.Field('fix').V.Truth then begin
        Builtin('INCL',[CastTo(Scalar('BITSET'),ArcField(H,[tmp17],'c','pedCU.c')),Num(0)]);
      end;
      Builtin('INC',[ArcField(H,[tmp17],'c','pedCU.c'),ArcBinary('+',ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('>>',v11.V.Field('size'),Num(12))),CastTo(Scalar('INTEGER'),ArcBinary('<<',v11.V.Field('lays'),Num(12)))),CastTo(Scalar('INTEGER'),ArcBinary('<<',v11.V.Field('pipe'),Num(4))))]);
      ArcField(H,[tmp17],'a','pedCU.a').V.Put(ArcBinary('+',v13,CastTo(Scalar('INTEGER'),ArcBinary('<<',v15,Num(16)))));
      ArcField(H,[tmp17],'b','pedCU.b').V.Put(ArcBinary('+',v14,CastTo(Scalar('INTEGER'),ArcBinary('<<',v16,Num(16)))));
    end;
    function p18(const A: array of ICell): ICell; { app }
    var
      v19: ICell;
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
      tmp25: Integer;
      tmp26: Integer;
      tmp27: Integer;
      tmp28: Integer;
      tmp29: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v19:=A[0].V.Clone;
      v20:=A[1].V.Clone;
      v21:=Scalar('INTEGER');
      v22:=Scalar('INTEGER');
      v23:=H.NewValue('pedModel.seg_arr');
      v24:=Num(4);
      if ArcBinary('=',v19.V.Deref.V.Field('cno'),Num(0)).V.Truth then begin
        H.Call('cdsHeap.Allocate',[v19.V.Deref.V.Field('cu'),ArcBinary('*',Builtin('SIZE',[H.Lookup('pedModel.seg_rec')]),v24)]);
        StoreValue(v19.V.Deref.V.Field('cno'),v24);
        v21.V.Put(Num(0));
        tmp25 := ArcBinary('-',v24,Num(1)).V.N;
        tmp26 := Num(1).V.N;
        while InLoop(v21,tmp25,tmp26) do begin
          ExCheckpoint;
          StoreValue(v19.V.Deref.V.Field('cu').V.Deref.V.Item(v21.V.N).V.Field('c'),Num(0));
          Advance(v21,tmp26);
        end;
        v22.V.Put(Num(0));
      end
      else begin
        v22.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          if ArcBinary('=',v19.V.Deref.V.Field('cu').V.Deref.V.Item(v22.V.N).V.Field('c'),Num(0)).V.Truth then begin
            Break;
          end;
          Builtin('INC',[v22]);
          if ArcBinary('=',v22,v19.V.Deref.V.Field('cno')).V.Truth then begin
            H.Call('cdsHeap.Allocate',[v23,ArcBinary('*',Builtin('SIZE',[H.Lookup('pedModel.seg_rec')]),ArcBinary('+',v19.V.Deref.V.Field('cno'),v24))]);
            H.Call('KRONOS.MOVE',[v23,v19.V.Deref.V.Field('cu'),ArcBinary('*',Builtin('SIZE',[H.Lookup('pedModel.seg_rec')]),v19.V.Deref.V.Field('cno'))]);
            v21.V.Put(v19.V.Deref.V.Field('cno'));
            tmp27 := ArcBinary('-',ArcBinary('+',v19.V.Deref.V.Field('cno'),v24),Num(1)).V.N;
            tmp28 := Num(1).V.N;
            while InLoop(v21,tmp27,tmp28) do begin
              ExCheckpoint;
              StoreValue(v23.V.Deref.V.Item(v21.V.N).V.Field('c'),Num(0));
              Advance(v21,tmp28);
            end;
            H.Call('cdsHeap.Deallocate',[v19.V.Deref.V.Field('cu'),ArcBinary('*',Builtin('SIZE',[H.Lookup('pedModel.seg_rec')]),v19.V.Deref.V.Field('cno'))]);
            StoreValue(v19.V.Deref.V.Field('cu'),v23);
            Builtin('INC',[v19.V.Deref.V.Field('cno'),v24]);
            Break;
          end;
        end;
      end;
      tmp29:=v20;
      H.Call('pedScreen.Drow',[ArcField(H,[tmp29],'x1','pedCU.x1'),ArcField(H,[tmp29],'y1','pedCU.y1'),ArcField(H,[tmp29],'x2','pedCU.x2'),ArcField(H,[tmp29],'y2','pedCU.y2'),ArcField(H,[tmp29],'size','pedCU.size'),ArcField(H,[tmp29],'lays','pedCU.lays')]);
      p10([v20,v19.V.Deref.V.Field('cu').V.Deref.V.Item(v22.V.N)]);
    end;
    function p30(const A: array of ICell): ICell; { del }
    var
      v31: ICell;
      v32: ICell;
      v33: ICell;
      tmp34: ICell;
      tmp35: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v31:=A[0].V.Clone;
      v32:=A[1].V.Clone;
      v33:=H.NewValue('pedCU.segment');
      p4([v31,v32,v33]);
      if ArcBinary('=',v33.V.Field('size'),Num(0)).V.Truth then begin
        Exit;
      end;
      tmp34:=v33;
      H.Call('pedScreen.Delete',[ArcField(H,[tmp34],'x1','pedCU.x1'),ArcField(H,[tmp34],'y1','pedCU.y1'),ArcField(H,[tmp34],'x2','pedCU.x2'),ArcField(H,[tmp34],'y2','pedCU.y2'),ArcField(H,[tmp34],'size','pedCU.size'),ArcField(H,[tmp34],'lays','pedCU.lays')]);
      tmp35:=v31.V.Deref.V.Field('cu').V.Deref.V.Item(v32.V.N);
      ArcField(H,[tmp35],'a','pedCU.a').V.Put(Num(0));
      ArcField(H,[tmp35],'b','pedCU.b').V.Put(Num(0));
      ArcField(H,[tmp35],'c','pedCU.c').V.Put(Num(0));
    end;
    function p36(const A: array of ICell): ICell; { extend }
    var
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      tmp41: Integer;
      tmp42: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v37:=A[0].V.Clone;
      v38:=A[1].V.Clone;
      v39:=Scalar('INTEGER');
      v40:=H.NewValue('pedModel.seg_arr');
      if ArcBinary('>=',v37.V.Deref.V.Field('cno'),v38).V.Truth then begin
        Exit;
      end;
      H.Call('cdsHeap.Allocate',[v40,ArcBinary('*',Builtin('SIZE',[H.Lookup('pedModel.seg_rec')]),v38)]);
      H.Call('KRONOS.MOVE',[v40,v37.V.Deref.V.Field('cu'),ArcBinary('*',v37.V.Deref.V.Field('cno'),Builtin('SIZE',[H.Lookup('pedModel.seg_rec')]))]);
      v39.V.Put(v37.V.Deref.V.Field('cno'));
      tmp41 := ArcBinary('-',v38,Num(1)).V.N;
      tmp42 := Num(1).V.N;
      while InLoop(v39,tmp41,tmp42) do begin
        ExCheckpoint;
        StoreValue(v40.V.Deref.V.Item(v39.V.N).V.Field('c'),Num(0));
        Advance(v39,tmp42);
      end;
      H.Call('cdsHeap.Deallocate',[v37.V.Deref.V.Field('cu'),ArcBinary('*',v37.V.Deref.V.Field('cno'),Builtin('SIZE',[H.Lookup('pedModel.seg_rec')]))]);
      StoreValue(v37.V.Deref.V.Field('cno'),v38);
      StoreValue(v37.V.Deref.V.Field('cu'),v40);
    end;
    function p43(const A: array of ICell): ICell; { truncate }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      tmp49: Integer;
      tmp50: Integer;
      tmp51: Integer;
      tmp52: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v44:=A[0].V.Clone;
      v45:=Scalar('INTEGER');
      v46:=Scalar('INTEGER');
      v47:=Scalar('INTEGER');
      v48:=H.NewValue('pedModel.seg_arr');
      v45.V.Put(Num(0));
      tmp49 := ArcBinary('-',v44.V.Deref.V.Field('cno'),Num(1)).V.N;
      tmp50 := Num(1).V.N;
      while InLoop(v45,tmp49,tmp50) do begin
        ExCheckpoint;
        if ArcBinary('#',v44.V.Deref.V.Field('cu').V.Deref.V.Item(v45.V.N).V.Field('c'),Num(0)).V.Truth then begin
          Builtin('INC',[v46]);
        end;
        Advance(v45,tmp50);
      end;
      H.Call('cdsHeap.Allocate',[v48,ArcBinary('*',v46,Builtin('SIZE',[H.Lookup('pedModel.seg_rec')]))]);
      v47.V.Put(Num(0));
      v45.V.Put(Num(0));
      tmp51 := ArcBinary('-',v44.V.Deref.V.Field('cno'),Num(1)).V.N;
      tmp52 := Num(1).V.N;
      while InLoop(v45,tmp51,tmp52) do begin
        ExCheckpoint;
        if ArcBinary('#',v44.V.Deref.V.Field('cu').V.Deref.V.Item(v45.V.N).V.Field('c'),Num(0)).V.Truth then begin
          StoreValue(v48.V.Deref.V.Item(v47.V.N),v44.V.Deref.V.Field('cu').V.Deref.V.Item(v45.V.N));
          Builtin('INC',[v47]);
        end;
        Advance(v45,tmp52);
      end;
      Builtin('ASSERT',[ArcBinary('=',v47,v46)]);
      H.Call('cdsHeap.Deallocate',[v44.V.Deref.V.Field('cu'),ArcBinary('*',v44.V.Deref.V.Field('cno'),Builtin('SIZE',[H.Lookup('pedModel.seg_rec')]))]);
      StoreValue(v44.V.Deref.V.Field('cno'),v46);
      StoreValue(v44.V.Deref.V.Field('cu'),v48);
    end;
    function p53(const A: array of ICell): ICell; { OnLine }
    var
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v54:=A[0].V.Clone;
      v55:=A[1].V.Clone;
      v56:=A[2].V.Clone;
      v57:=A[3].V.Clone;
      v58:=A[4].V.Clone;
      v59:=Scalar('INTEGER');
      v60:=Scalar('INTEGER');
      v59.V.Put(ArcBinary('-',v54.V.Field('x2'),v54.V.Field('x1')));
      v60.V.Put(ArcBinary('-',v54.V.Field('y2'),v54.V.Field('y1')));
      Exit(Bool(ArcBinary('=',ArcBinary('*',ArcBinary('-',v55,v54.V.Field('x1')),v60),ArcBinary('*',ArcBinary('-',v56,v54.V.Field('y1')),v59)).V.Truth and ArcBinary('=',ArcBinary('*',ArcBinary('-',v57,v54.V.Field('x1')),v60),ArcBinary('*',ArcBinary('-',v58,v54.V.Field('y1')),v59)).V.Truth).V.Clone);
    end;
    function p61(const A: array of ICell): ICell; { Side }
    var
      v62: ICell;
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v62:=A[0].V.Clone;
      v63:=A[1].V.Clone;
      v64:=A[2].V.Clone;
      v65:=A[3].V.Clone;
      v66:=A[4].V.Clone;
      v67:=A[5].V.Clone;
      v68:=Scalar('INTEGER');
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v68.V.Put(ArcBinary('-',v64,v62));
      v69.V.Put(ArcBinary('-',v65,v63));
      if Bool(ArcBinary('=',v68,Num(0)).V.Truth and ArcBinary('=',v69,Num(0)).V.Truth).V.Truth then begin
        if Bool(ArcBinary('=',v66,v62).V.Truth and ArcBinary('=',v67,v63).V.Truth).V.Truth then begin
          Exit(Num(0).V.Clone);
        end
        else begin
          Exit(Num(1).V.Clone);
        end;
      end;
      v72.V.Put(ArcBinary('+',ArcBinary('*',v66,v68),ArcBinary('*',v67,v69)));
      v70.V.Put(ArcBinary('-',ArcBinary('-',v72,ArcBinary('*',v62,v68)),ArcBinary('*',v63,v69)));
      v71.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v64,v68),ArcBinary('*',v65,v69)),v72));
      if Bool(ArcBinary('>=',v70,Num(0)).V.Truth and ArcBinary('>=',v71,Num(0)).V.Truth).V.Truth then begin
        Exit(Num(0).V.Clone);
      end
      else
      if ArcBinary('<',v70,Num(0)).V.Truth then begin
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end
      else begin
        Exit(Num(1).V.Clone);
      end;
    end;
    function p73(const A: array of ICell): ICell; { StrongSide }
    var
      v74: ICell;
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
    begin
      Result:=nil;
      CheckCount(A,6);
      v74:=A[0].V.Clone;
      v75:=A[1].V.Clone;
      v76:=A[2].V.Clone;
      v77:=A[3].V.Clone;
      v78:=A[4].V.Clone;
      v79:=A[5].V.Clone;
      v80:=Scalar('INTEGER');
      v81:=Scalar('INTEGER');
      v82:=Scalar('INTEGER');
      v83:=Scalar('INTEGER');
      v84:=Scalar('INTEGER');
      v80.V.Put(ArcBinary('-',v76,v74));
      v81.V.Put(ArcBinary('-',v77,v75));
      if Bool(ArcBinary('=',v80,Num(0)).V.Truth and ArcBinary('=',v81,Num(0)).V.Truth).V.Truth then begin
        Exit(Num(1).V.Clone);
      end;
      v84.V.Put(ArcBinary('+',ArcBinary('*',v78,v80),ArcBinary('*',v79,v81)));
      v82.V.Put(ArcBinary('-',ArcBinary('-',v84,ArcBinary('*',v74,v80)),ArcBinary('*',v75,v81)));
      v83.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v76,v80),ArcBinary('*',v77,v81)),v84));
      if Bool(ArcBinary('>',v82,Num(0)).V.Truth and ArcBinary('>',v83,Num(0)).V.Truth).V.Truth then begin
        Exit(Num(0).V.Clone);
      end
      else
      if ArcBinary('<=',v82,Num(0)).V.Truth then begin
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end
      else begin
        Exit(Num(1).V.Clone);
      end;
    end;
    function p85(const A: array of ICell): ICell; { SQ }
    var
      v86: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v86:=A[0].V.Clone;
      Result:=ArcBinary('*',A[0],A[0]);
    end;
    function p87(const A: array of ICell): ICell; { ISQ }
    var
      v88: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v88:=A[0].V.Clone;
      Result:=ArcBinary('*',A[0],A[0]);
    end;
    function p89(const A: array of ICell): ICell; { Len }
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
    begin
      Result:=nil;
      CheckCount(A,6);
      v90:=A[0].V.Clone;
      v91:=A[1].V.Clone;
      v92:=A[2].V.Clone;
      v93:=A[3].V.Clone;
      v94:=A[4].V.Clone;
      v95:=A[5].V.Clone;
      v96:=Scalar('INTEGER');
      v97:=Scalar('INTEGER');
      v98:=Scalar('INTEGER');
      v99:=Scalar('INTEGER');
      v98.V.Put(ArcBinary('-',v92,v90));
      v97.V.Put(ArcBinary('-',v91,v93));
      if ArcUnary('NOT',CastTo(Scalar('BOOLEAN'),ArcBinary('+',CastTo(Scalar('BITSET'),v97),CastTo(Scalar('BITSET'),v98)))).V.Truth then begin
        Exit(ArcBinary('+',p87([ArcBinary('-',v90,v94)]),p87([ArcBinary('-',v91,v95)])).V.Clone);
      end;
      v96.V.Put(p61([v90,v91,v92,v93,v94,v95]));
      if ArcBinary('<',v96,Num(0)).V.Truth then begin
        Exit(ArcBinary('+',p87([ArcBinary('-',v90,v94)]),p87([ArcBinary('-',v91,v95)])).V.Clone);
      end;
      if ArcBinary('>',v96,Num(0)).V.Truth then begin
        Exit(ArcBinary('+',p87([ArcBinary('-',v92,v94)]),p87([ArcBinary('-',v93,v95)])).V.Clone);
      end;
      v99.V.Put(ArcBinary('-',ArcBinary('*',ArcUnary('-',v90),v97),ArcBinary('*',v91,v98)));
      Exit(H.Call('pedCU.TRUNC',[ArcBinary('/',p85([H.Call('pedCU.FLOAT',[ArcBinary('+',ArcBinary('+',ArcBinary('*',v97,v94),ArcBinary('*',v98,v95)),v99)])]),H.Call('pedCU.FLOAT',[ArcBinary('+',p87([v97]),p87([v98]))]))]).V.Clone);
    end;
    function p106(const A: array of ICell): ICell; { Check }
    var
      v107: ICell;
      v108: ICell;
      v109: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v107:=Scalar('INTEGER');
      v108:=Scalar('INTEGER');
      v109:=Scalar('INTEGER');
      if Bool(ArcBinary('#',H.Lookup('pedCU.Signal'),H.Lookup('pedCU.CurSignal')).V.Truth and ArcBinary('#',ArcBinary('*',H.Lookup('pedCU.Layer'),H.Lookup('pedCU.CurLayer')),Scalar('BITSET')).V.Truth).V.Truth then begin
        if Bool(ArcBinary('IN',H.Lookup('pedCU.fantom'),H.Lookup('pedCU.Signal').V.Deref.V.Field('type')).V.Truth or ArcBinary('IN',H.Lookup('pedCU.fantom'),H.Lookup('pedCU.CurSignal').V.Deref.V.Field('type')).V.Truth).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        v107.V.Put(p87([ArcBinary('+',ArcBinary('+',v1,H.Lookup('pedCU.Size')),H.Lookup('pedCU.CurSize'))]));
        v108.V.Put(ArcBinary('-',H.Lookup('pedCU.X2'),H.Lookup('pedCU.X1')));
        v109.V.Put(ArcBinary('-',H.Lookup('pedCU.Y2'),H.Lookup('pedCU.Y1')));
        if Bool(Bool(Bool(Bool(Bool(ArcBinary('#',ArcBinary('>=',ArcBinary('-',ArcBinary('*',v100,ArcBinary('-',H.Lookup('pedCU.Y1'),v104)),ArcBinary('*',v101,ArcBinary('-',H.Lookup('pedCU.X1'),v102))),Num(0)),ArcBinary('>=',ArcBinary('-',ArcBinary('*',v100,ArcBinary('-',H.Lookup('pedCU.Y2'),v104)),ArcBinary('*',v101,ArcBinary('-',H.Lookup('pedCU.X2'),v102))),Num(0))).V.Truth and ArcBinary('#',ArcBinary('>=',ArcBinary('-',ArcBinary('*',v108,ArcBinary('-',v104,H.Lookup('pedCU.Y1'))),ArcBinary('*',v109,ArcBinary('-',v102,H.Lookup('pedCU.X1')))),Num(0)),ArcBinary('>=',ArcBinary('-',ArcBinary('*',v108,ArcBinary('-',v105,H.Lookup('pedCU.Y1'))),ArcBinary('*',v109,ArcBinary('-',v103,H.Lookup('pedCU.X1')))),Num(0))).V.Truth).V.Truth or ArcBinary('<',p89([v102,v104,v103,v105,H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1')]),v107).V.Truth).V.Truth or ArcBinary('<',p89([v102,v104,v103,v105,H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2')]),v107).V.Truth).V.Truth or ArcBinary('<',p89([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2'),v102,v104]),v107).V.Truth).V.Truth or ArcBinary('<',p89([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2'),v103,v105]),v107).V.Truth).V.Truth then begin
          H.Lookup('pedCU.Shoted').V.Put(Bool(True));
          H.Lookup('pedCU.ShotedSignal').V.Put(H.Lookup('pedCU.Signal'));
          H.Lookup('pedCU.ShotedIdent').V.Put(H.Lookup('pedCU.Ident'));
          Exit(Bool(True).V.Clone);
        end;
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p112(const A: array of ICell): ICell; { SeekInBox0 }
    var
      v113: ICell;
      v114: ICell;
      v115: ICell;
      v116: ICell;
      v117: ICell;
      v118: ICell;
      v119: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v113:=A[0].V.Clone;
      v114:=Scalar('INTEGER');
      v115:=Scalar('INTEGER');
      v116:=H.NewValue('pedModel.seg_arr');
      v117:=Scalar('ADDRESS');
      v118:=Scalar('ADDRESS');
      v119:=Scalar('ADDRESS');
      if ArcBinary('=',v113.V.Deref.V.Field('cno'),Num(0)).V.Truth then begin
        Exit;
      end;
      v116.V.Put(v113.V.Deref.V.Field('cu'));
      v119.V.Put(Builtin('ADR',[v116.V.Deref.V.Item(Num(0).V.N)]));
      v117.V.Put(v119);
      v118.V.Put(Builtin('ADR',[v116.V.Deref.V.Item(ArcBinary('-',v113.V.Deref.V.Field('cno'),Num(1)).V.N)]));
      while True do begin
        ExCheckpoint;
        if CastTo(Scalar('BOOLEAN'),v117.V.Deref.V.Field('c')).V.Truth then begin
          if CastTo(Scalar('BOOLEAN'),ArcBinary('*',ArcBinary('*',ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v117.V.Deref.V.Field('a')),v3)),H.Lookup('pedCU.LineXe'))),CastTo(Scalar('BITSET'),ArcBinary('<=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v117.V.Deref.V.Field('a'),Num(16))),v3)),H.Lookup('pedCU.LineYe')))),CastTo(Scalar('BITSET'),ArcBinary('>=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v117.V.Deref.V.Field('b')),v3)),H.Lookup('pedCU.LineXs')))),CastTo(Scalar('BITSET'),ArcBinary('>=',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v117.V.Deref.V.Field('b'),Num(16))),v3)),H.Lookup('pedCU.LineYs'))))).V.Truth then begin
            H.Lookup('pedCU.Signal').V.Put(v113);
            H.Lookup('pedCU.Chain').V.Put(v113.V.Deref.V.Field('cu'));
            H.Lookup('pedCU.Empty').V.Put(Bool(False));
            H.Lookup('pedCU.Ident').V.Put(ArcBinary('DIV',ArcBinary('-',CastTo(Scalar('INTEGER'),v117),CastTo(Scalar('INTEGER'),v119)),Builtin('SIZE',[H.Lookup('pedModel.seg_rec')])));
            H.Call('pedCU.UnPackSeg',[H.Lookup('pedCU.Chain').V.Deref.V.Item(H.Lookup('pedCU.Ident').V.N)]);
            v111.V.Put(v110.V.Invoke([]));
            if v111.V.Truth then begin
              Exit;
            end;
          end;
        end;
        if ArcBinary('=',v117,v118).V.Truth then begin
          Exit;
        end;
        Builtin('INC',[CastTo(Scalar('INTEGER'),v117),Builtin('SIZE',[H.Lookup('pedModel.seg_rec')])]);
      end;
    end;
    function p120(const A: array of ICell): ICell; { SeekInBox }
    var
      v121: ICell;
      v122: ICell;
      v123: ICell;
      tmp124: Integer;
      tmp125: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v121:=A[0].V.Clone;
      v122:=A[1].V.Clone;
      v123:=Scalar('INTEGER');
      if ArcBinary('>',H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineXe')).V.Truth then begin
        v123.V.Put(H.Lookup('pedCU.LineXs'));
        H.Lookup('pedCU.LineXs').V.Put(H.Lookup('pedCU.LineXe'));
        H.Lookup('pedCU.LineXe').V.Put(v123);
      end;
      if ArcBinary('>',H.Lookup('pedCU.LineYs'),H.Lookup('pedCU.LineYe')).V.Truth then begin
        v123.V.Put(H.Lookup('pedCU.LineYs'));
        H.Lookup('pedCU.LineYs').V.Put(H.Lookup('pedCU.LineYe'));
        H.Lookup('pedCU.LineYe').V.Put(v123);
      end;
      v111.V.Put(Bool(False));
      v110.V.Put(v122);
      v123.V.Put(Num(0));
      tmp124 := ArcBinary('-',v121.V.Deref.V.Field('sno'),Num(1)).V.N;
      tmp125 := Num(1).V.N;
      while InLoop(v123,tmp124,tmp125) do begin
        ExCheckpoint;
        p112([v121.V.Deref.V.Field('sigs').V.Deref.V.Item(v123.V.N)]);
        Advance(v123,tmp125);
      end;
    end;
    function p126(const A: array of ICell): ICell; { Shoted? }
    var
      v127: ICell;
      v128: ICell;
      v129: ICell;
      v130: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v127:=A[0].V.Clone;
      v128:=A[1].V.Clone;
      v129:=A[2].V.Clone;
      v130:=A[3].V.Clone;
      H.Lookup('pedCU.Shoted').V.Put(Bool(False));
      H.Lookup('pedCU.CurSignal').V.Put(v130);
      H.Lookup('pedCU.CurLayer').V.Put(Scalar('BITSET'));
      Builtin('INCL',[H.Lookup('pedCU.CurLayer'),v128]);
      H.Lookup('pedCU.CurSize').V.Put(v127);
      Builtin('INC',[v127,v1]);
      v102.V.Put(H.Lookup('pedCU.LineXs'));
      v103.V.Put(H.Lookup('pedCU.LineXe'));
      v104.V.Put(H.Lookup('pedCU.LineYs'));
      v105.V.Put(H.Lookup('pedCU.LineYe'));
      v100.V.Put(ArcBinary('-',v103,v102));
      v101.V.Put(ArcBinary('-',v105,v104));
      if ArcBinary('>',v102,v103).V.Truth then begin
        H.Lookup('pedCU.LineXs').V.Put(v103);
        H.Lookup('pedCU.LineXe').V.Put(v102);
      end;
      if ArcBinary('>',v104,v105).V.Truth then begin
        H.Lookup('pedCU.LineYs').V.Put(v105);
        H.Lookup('pedCU.LineYe').V.Put(v104);
      end;
      Builtin('DEC',[H.Lookup('pedCU.LineXs'),v127]);
      Builtin('DEC',[H.Lookup('pedCU.LineYs'),v127]);
      Builtin('INC',[H.Lookup('pedCU.LineXe'),v127]);
      Builtin('INC',[H.Lookup('pedCU.LineYe'),v127]);
      p120([v129,Callback(@p106)]);
      H.Lookup('pedCU.LineXs').V.Put(v102);
      H.Lookup('pedCU.LineXe').V.Put(v103);
      H.Lookup('pedCU.LineYs').V.Put(v104);
      H.Lookup('pedCU.LineYe').V.Put(v105);
      Exit(H.Lookup('pedCU.Shoted').V.Clone);
    end;
    function p131(const A: array of ICell): ICell; { Change }
    var
      v132: ICell;
      v133: ICell;
      v134: ICell;
      v135: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v132:=A[0].V.Clone;
      v133:=A[1].V.Clone;
      v134:=A[2].V.Clone;
      v135:=A[3].V.Clone;
      H.Call('pedCU.Del',[]);
      H.Lookup('pedCU.X1').V.Put(v132);
      H.Lookup('pedCU.Y1').V.Put(v133);
      H.Lookup('pedCU.X2').V.Put(v134);
      H.Lookup('pedCU.Y2').V.Put(v135);
      H.Call('pedCU.App',[]);
    end;
    function p136(const A: array of ICell): ICell; { InsertRange }
    var
      v137: ICell;
      v138: ICell;
      v139: ICell;
      v140: ICell;
      v141: ICell;
      v142: ICell;
      v143: ICell;
      v144: ICell;
      v145: ICell;
      v146: ICell;
      v147: ICell;
      tmp150: Integer;
      tmp151: Integer;
      function p148(const A: array of ICell): ICell; { Mark }
      begin
        Result:=nil;
        CheckCount(A,0);
        Builtin('INCL',[v145.V.Item(ArcBinary('DIV',H.Lookup('pedCU.Ident'),Num(32)).V.N),ArcBinary('MOD',H.Lookup('pedCU.Ident'),Num(32))]);
      end;
      function p149(const A: array of ICell): ICell; { Mark? }
      begin
        Result:=nil;
        CheckCount(A,0);
        Exit(ArcBinary('IN',ArcBinary('MOD',H.Lookup('pedCU.Ident'),Num(32)),v145.V.Item(ArcBinary('DIV',H.Lookup('pedCU.Ident'),Num(32)).V.N)).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,5);
      v137:=A[0].V.Clone;
      v138:=A[1].V.Clone;
      v139:=A[2].V.Clone;
      v140:=A[3].V.Clone;
      v141:=A[4].V.Clone;
      v142:=Scalar('INTEGER');
      v143:=Scalar('INTEGER');
      v144:=Scalar('INTEGER');
      v145:=ArcVector(Num(0),Num(499),Scalar('BITSET'));
      v146:=Scalar('BOOLEAN');
      v147:=Scalar('BITSET');
      if Bool(ArcBinary('=',H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineXe')).V.Truth and ArcBinary('=',H.Lookup('pedCU.LineYs'),H.Lookup('pedCU.LineYe')).V.Truth).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v144.V.Put(Num(0));
      tmp150 := Builtin('HIGH',[v145]).V.N;
      tmp151 := Num(1).V.N;
      while InLoop(v144,tmp150,tmp151) do begin
        ExCheckpoint;
        v145.V.Item(v144.V.N).V.Put(Scalar('BITSET'));
        Advance(v144,tmp151);
      end;
      v147.V.Put(Scalar('BITSET'));
      Builtin('INCL',[v147,v138]);
      H.Call('pedCU.StartConductor',[v141]);
      while ArcUnary('NOT',H.Lookup('pedCU.Empty')).V.Truth do begin
        ExCheckpoint;
        v146.V.Put(Bool(False));
        if Bool(Bool(Bool(Bool(ArcBinary('=',H.Lookup('pedCU.Layer'),v147).V.Truth and ArcBinary('=',H.Lookup('pedCU.ViasSize'),Num(0)).V.Truth).V.Truth and ArcBinary('=',v139,H.Lookup('pedCU.Fixed')).V.Truth).V.Truth and ArcUnary('NOT',p149([])).V.Truth).V.Truth and p53([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2')]).V.Truth).V.Truth then begin
          v142.V.Put(p61([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2'),H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineYs')]));
          v143.V.Put(p61([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2'),H.Lookup('pedCU.LineXe'),H.Lookup('pedCU.LineYe')]));
          if Bool(ArcBinary('=',v143,Num(0)).V.Truth and ArcBinary('=',v142,Num(0)).V.Truth).V.Truth then begin
            if ArcBinary('>=',H.Lookup('pedCU.Size'),v137).V.Truth then begin
              Exit(Bool(False).V.Clone);
            end;
          end
          else
          if ArcBinary('=',v142,Num(0)).V.Truth then begin
            if ArcBinary('=',H.Lookup('pedCU.Size'),v137).V.Truth then begin
              if ArcBinary('>',v143,Num(0)).V.Truth then begin
                H.Lookup('pedCU.LineXs').V.Put(H.Lookup('pedCU.X1'));
                H.Lookup('pedCU.LineYs').V.Put(H.Lookup('pedCU.Y1'));
                v146.V.Put(Bool(True));
              end
              else begin
                H.Lookup('pedCU.LineXs').V.Put(H.Lookup('pedCU.X2'));
                H.Lookup('pedCU.LineYs').V.Put(H.Lookup('pedCU.Y2'));
                v146.V.Put(Bool(True));
              end;
            end;
          end
          else
          if ArcBinary('=',v143,Num(0)).V.Truth then begin
            if ArcBinary('=',H.Lookup('pedCU.Size'),v137).V.Truth then begin
              if ArcBinary('>',v142,Num(0)).V.Truth then begin
                H.Lookup('pedCU.LineXe').V.Put(H.Lookup('pedCU.X1'));
                H.Lookup('pedCU.LineYe').V.Put(H.Lookup('pedCU.Y1'));
                v146.V.Put(Bool(True));
              end
              else begin
                H.Lookup('pedCU.LineXe').V.Put(H.Lookup('pedCU.X2'));
                H.Lookup('pedCU.LineYe').V.Put(H.Lookup('pedCU.Y2'));
                v146.V.Put(Bool(True));
              end;
            end;
          end
          else
          if ArcBinary('#',ArcBinary('<',v142,Num(0)),ArcBinary('<',v143,Num(0))).V.Truth then begin
            if ArcBinary('<=',H.Lookup('pedCU.Size'),v137).V.Truth then begin
              v146.V.Put(Bool(True));
            end;
          end;
        end;
        if v146.V.Truth then begin
          p148([]);
          H.Call('pedCU.StartConductor',[v141]);
        end
        else begin
          H.Call('pedCU.NextConductor',[]);
        end;
      end;
      if p126([v137,v138,v140,v141]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      H.Call('pedCU.StartConductor',[v141]);
      while ArcUnary('NOT',H.Lookup('pedCU.Empty')).V.Truth do begin
        ExCheckpoint;
        if p149([]).V.Truth then begin
          H.Call('pedCU.Del',[]);
        end;
        H.Call('pedCU.NextConductor',[]);
      end;
      H.Call('pedCU.StartConductor',[v141]);
      H.Lookup('pedCU.X1').V.Put(H.Lookup('pedCU.LineXs'));
      H.Lookup('pedCU.Y1').V.Put(H.Lookup('pedCU.LineYs'));
      H.Lookup('pedCU.X2').V.Put(H.Lookup('pedCU.LineXe'));
      H.Lookup('pedCU.Y2').V.Put(H.Lookup('pedCU.LineYe'));
      H.Lookup('pedCU.Layer').V.Put(v147);
      H.Lookup('pedCU.Size').V.Put(v137);
      H.Lookup('pedCU.ViasSize').V.Put(Num(0));
      H.Lookup('pedCU.Fixed').V.Put(v139);
      H.Call('pedCU.App',[]);
      Exit(Bool(False).V.Clone);
    end;
    function p152(const A: array of ICell): ICell; { DeleteRange }
    var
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
      CheckCount(A,2);
      v153:=A[0].V.Clone;
      v154:=A[1].V.Clone;
      v155:=Scalar('INTEGER');
      v156:=Scalar('INTEGER');
      v157:=Scalar('INTEGER');
      v158:=Scalar('INTEGER');
      v159:=Scalar('INTEGER');
      v160:=Scalar('INTEGER');
      if Bool(ArcBinary('=',H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineXe')).V.Truth and ArcBinary('=',H.Lookup('pedCU.LineYs'),H.Lookup('pedCU.LineYe')).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('pedCU.StartConductor',[v154]);
      while ArcUnary('NOT',H.Lookup('pedCU.Empty')).V.Truth do begin
        ExCheckpoint;
        if Bool(ArcBinary('IN',v153,H.Lookup('pedCU.Layer')).V.Truth and p53([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2')]).V.Truth).V.Truth then begin
          v159.V.Put(p73([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2'),H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineYs')]));
          v160.V.Put(p73([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2'),H.Lookup('pedCU.LineXe'),H.Lookup('pedCU.LineYe')]));
          if Bool(ArcBinary('=',v159,Num(0)).V.Truth and ArcBinary('=',v160,Num(0)).V.Truth).V.Truth then begin
            v155.V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('-',H.Lookup('pedCU.X1'),H.Lookup('pedCU.LineXs')),ArcBinary('-',H.Lookup('pedCU.X1'),H.Lookup('pedCU.LineXs'))),ArcBinary('*',ArcBinary('-',H.Lookup('pedCU.Y1'),H.Lookup('pedCU.LineYs')),ArcBinary('-',H.Lookup('pedCU.Y1'),H.Lookup('pedCU.LineYs')))));
            v156.V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('-',H.Lookup('pedCU.X1'),H.Lookup('pedCU.LineXe')),ArcBinary('-',H.Lookup('pedCU.X1'),H.Lookup('pedCU.LineXe'))),ArcBinary('*',ArcBinary('-',H.Lookup('pedCU.Y1'),H.Lookup('pedCU.LineYe')),ArcBinary('-',H.Lookup('pedCU.Y1'),H.Lookup('pedCU.LineYe')))));
            if ArcBinary('<',v155,v156).V.Truth then begin
              v157.V.Put(H.Lookup('pedCU.X2'));
              v158.V.Put(H.Lookup('pedCU.Y2'));
              p131([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineYs')]);
              H.Lookup('pedCU.X1').V.Put(H.Lookup('pedCU.LineXe'));
              H.Lookup('pedCU.Y1').V.Put(H.Lookup('pedCU.LineYe'));
              H.Lookup('pedCU.X2').V.Put(v157);
              H.Lookup('pedCU.Y2').V.Put(v158);
              H.Call('pedCU.App',[]);
            end
            else begin
              v157.V.Put(H.Lookup('pedCU.X2'));
              v158.V.Put(H.Lookup('pedCU.Y2'));
              p131([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.LineXe'),H.Lookup('pedCU.LineYe')]);
              H.Lookup('pedCU.X1').V.Put(H.Lookup('pedCU.LineXs'));
              H.Lookup('pedCU.Y1').V.Put(H.Lookup('pedCU.LineYs'));
              H.Lookup('pedCU.X2').V.Put(v157);
              H.Lookup('pedCU.Y2').V.Put(v158);
              H.Call('pedCU.App',[]);
            end;
          end
          else
          if ArcBinary('=',v159,Num(0)).V.Truth then begin
            if ArcBinary('>',v160,Num(0)).V.Truth then begin
              p131([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineYs')]);
            end
            else begin
              p131([H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineYs'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2')]);
            end;
          end
          else
          if ArcBinary('=',v160,Num(0)).V.Truth then begin
            if ArcBinary('>',v159,Num(0)).V.Truth then begin
              p131([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.LineXe'),H.Lookup('pedCU.LineYe')]);
            end
            else begin
              p131([H.Lookup('pedCU.LineXe'),H.Lookup('pedCU.LineYe'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2')]);
            end;
          end
          else
          if ArcBinary('#',ArcBinary('<',v159,Num(0)),ArcBinary('<',v160,Num(0))).V.Truth then begin
            if ArcUnary('NOT',Bool(ArcBinary('=',H.Lookup('pedCU.X1'),H.Lookup('pedCU.X2')).V.Truth and ArcBinary('=',H.Lookup('pedCU.Y1'),H.Lookup('pedCU.Y2')).V.Truth)).V.Truth then begin
              H.Call('pedCU.Del',[]);
            end;
          end;
        end;
        H.Call('pedCU.NextConductor',[]);
      end;
    end;
    function p161(const A: array of ICell): ICell; { InsertVias }
    var
      v162: ICell;
      v163: ICell;
      v164: ICell;
      v165: ICell;
      v166: ICell;
      v167: ICell;
      v168: ICell;
      tmp171: Integer;
      tmp172: Integer;
      function p169(const A: array of ICell): ICell; { Mark }
      begin
        Result:=nil;
        CheckCount(A,0);
        Builtin('INCL',[v168.V.Item(ArcBinary('DIV',H.Lookup('pedCU.Ident'),Num(32)).V.N),ArcBinary('MOD',H.Lookup('pedCU.Ident'),Num(32))]);
      end;
      function p170(const A: array of ICell): ICell; { Mark? }
      begin
        Result:=nil;
        CheckCount(A,0);
        Exit(ArcBinary('IN',ArcBinary('MOD',H.Lookup('pedCU.Ident'),Num(32)),v168.V.Item(ArcBinary('DIV',H.Lookup('pedCU.Ident'),Num(32)).V.N)).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,5);
      v162:=A[0].V.Clone;
      v163:=A[1].V.Clone;
      v164:=A[2].V.Clone;
      v165:=A[3].V.Clone;
      v166:=A[4].V.Clone;
      v167:=Scalar('INTEGER');
      v168:=ArcVector(Num(0),Num(499),Scalar('BITSET'));
      Builtin('ASSERT',[Bool(ArcBinary('=',H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineXe')).V.Truth and ArcBinary('=',H.Lookup('pedCU.LineYs'),H.Lookup('pedCU.LineYe')).V.Truth)]);
      v167.V.Put(Num(0));
      tmp171 := Builtin('HIGH',[v168]).V.N;
      tmp172 := Num(1).V.N;
      while InLoop(v167,tmp171,tmp172) do begin
        ExCheckpoint;
        v168.V.Item(v167.V.N).V.Put(Scalar('BITSET'));
        Advance(v167,tmp172);
      end;
      H.Call('pedCU.StartConductor',[v166]);
      while ArcUnary('NOT',H.Lookup('pedCU.Empty')).V.Truth do begin
        ExCheckpoint;
        if Bool(Bool(Bool(Bool(Bool(ArcBinary('=',H.Lookup('pedCU.Fixed'),v164).V.Truth and ArcUnary('NOT',p170([])).V.Truth).V.Truth and ArcBinary('=',H.Lookup('pedCU.X1'),H.Lookup('pedCU.X2')).V.Truth).V.Truth and ArcBinary('=',H.Lookup('pedCU.Y1'),H.Lookup('pedCU.Y2')).V.Truth).V.Truth and ArcBinary('=',H.Lookup('pedCU.X1'),H.Lookup('pedCU.LineXs')).V.Truth).V.Truth and ArcBinary('=',H.Lookup('pedCU.Y1'),H.Lookup('pedCU.LineYs')).V.Truth).V.Truth then begin
          if ArcBinary('>',H.Lookup('pedCU.Size'),v162).V.Truth then begin
            v162.V.Put(H.Lookup('pedCU.Size'));
          end;
          if Bool(Bool(ArcBinary('=',H.Lookup('pedCU.Layer'),AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil)).V.Truth and ArcBinary('=',H.Lookup('pedCU.Size'),v162).V.Truth).V.Truth and ArcBinary('=',H.Lookup('pedCU.ViasSize'),v163).V.Truth).V.Truth then begin
            Exit(Bool(False).V.Clone);
          end;
          p169([]);
          H.Call('pedCU.StartConductor',[v166]);
        end
        else begin
          H.Call('pedCU.NextConductor',[]);
        end;
      end;
      if p126([v162,Num(0),v165,v166]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      if p126([v162,Num(1),v165,v166]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      H.Call('pedCU.StartConductor',[v166]);
      while ArcUnary('NOT',H.Lookup('pedCU.Empty')).V.Truth do begin
        ExCheckpoint;
        if p170([]).V.Truth then begin
          H.Call('pedCU.Del',[]);
        end;
        H.Call('pedCU.NextConductor',[]);
      end;
      H.Call('pedCU.StartConductor',[v166]);
      H.Lookup('pedCU.X1').V.Put(H.Lookup('pedCU.LineXs'));
      H.Lookup('pedCU.Y1').V.Put(H.Lookup('pedCU.LineYs'));
      H.Lookup('pedCU.X2').V.Put(H.Lookup('pedCU.LineXe'));
      H.Lookup('pedCU.Y2').V.Put(H.Lookup('pedCU.LineYe'));
      H.Lookup('pedCU.Layer').V.Put(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil));
      H.Lookup('pedCU.Size').V.Put(v162);
      H.Lookup('pedCU.ViasSize').V.Put(v163);
      H.Lookup('pedCU.Fixed').V.Put(v164);
      H.Call('pedCU.App',[]);
      Exit(Bool(False).V.Clone);
    end;
    function p173(const A: array of ICell): ICell; { DeleteVias }
    var
      v174: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v174:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('=',H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.LineXe')).V.Truth and ArcBinary('=',H.Lookup('pedCU.LineYs'),H.Lookup('pedCU.LineYe')).V.Truth)]);
      H.Call('pedCU.StartConductor',[v174]);
      while ArcUnary('NOT',H.Lookup('pedCU.Empty')).V.Truth do begin
        ExCheckpoint;
        if Bool(Bool(Bool(ArcBinary('=',H.Lookup('pedCU.X1'),H.Lookup('pedCU.X2')).V.Truth and ArcBinary('=',H.Lookup('pedCU.Y1'),H.Lookup('pedCU.Y2')).V.Truth).V.Truth and ArcBinary('=',H.Lookup('pedCU.LineXs'),H.Lookup('pedCU.X1')).V.Truth).V.Truth and ArcBinary('=',H.Lookup('pedCU.LineYs'),H.Lookup('pedCU.Y1')).V.Truth).V.Truth then begin
          H.Call('pedCU.Del',[]);
        end;
        H.Call('pedCU.NextConductor',[]);
      end;
    end;
    function p179(const A: array of ICell): ICell; { FindSg }
    var
      v180: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v180:=Scalar('INTEGER');
      v180.V.Put(ArcBinary('+',H.Lookup('pedCU.Size'),v175));
      if Bool(Bool(ArcBinary('#',ArcBinary('*',H.Lookup('pedCU.Layer'),H.Lookup('pedCU.CurLayer')),Scalar('BITSET')).V.Truth and ArcBinary('<=',p89([H.Lookup('pedCU.X1'),H.Lookup('pedCU.Y1'),H.Lookup('pedCU.X2'),H.Lookup('pedCU.Y2'),v176,v177]),ArcBinary('*',v180,v180)).V.Truth).V.Truth and ArcBinary('#',H.Lookup('pedCU.Signal'),v178).V.Truth).V.Truth then begin
        H.Lookup('pedCU.ShotedSignal').V.Put(H.Lookup('pedCU.Signal'));
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p181(const A: array of ICell): ICell; { FindSignal }
    var
      v182: ICell;
      v183: ICell;
      v184: ICell;
      v185: ICell;
      v186: ICell;
      v187: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v182:=A[0].V.Clone;
      v183:=A[1].V.Clone;
      v184:=A[2].V.Clone;
      v185:=A[3].V.Clone;
      v186:=A[4].V.Clone;
      v187:=A[5].V.Clone;
      H.Lookup('pedCU.LineXs').V.Put(ArcBinary('-',v182,v185));
      H.Lookup('pedCU.LineXe').V.Put(ArcBinary('+',v182,v185));
      H.Lookup('pedCU.LineYs').V.Put(ArcBinary('-',v183,v185));
      H.Lookup('pedCU.LineYe').V.Put(ArcBinary('+',v183,v185));
      v175.V.Put(v185);
      v176.V.Put(v182);
      v177.V.Put(v183);
      v178.V.Put(v187);
      H.Lookup('pedCU.CurLayer').V.Put(Scalar('BITSET'));
      Builtin('INCL',[H.Lookup('pedCU.CurLayer'),v184]);
      H.Lookup('pedCU.ShotedSignal').V.Put(Scalar('ADDRESS'));
      H.Lookup('pedCU.Signal').V.Put(Scalar('ADDRESS'));
      p120([v186,Callback(@p179)]);
      if ArcBinary('=',H.Lookup('pedCU.ShotedSignal'),Scalar('ADDRESS')).V.Truth then begin
        H.Lookup('pedCU.Signal').V.Put(Scalar('ADDRESS'));
      end;
    end;
    function p188(const A: array of ICell): ICell; { Min }
    var
      v189: ICell;
      v190: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v189:=A[0].V.Clone;
      v190:=A[1].V.Clone;
      if ArcBinary('<',v189,v190).V.Truth then begin
        Exit(v189.V.Clone);
      end
      else begin
        Exit(v190.V.Clone);
      end;
    end;
    function p191(const A: array of ICell): ICell; { Max }
    var
      v192: ICell;
      v193: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v192:=A[0].V.Clone;
      v193:=A[1].V.Clone;
      if ArcBinary('>',v192,v193).V.Truth then begin
        Exit(v192.V.Clone);
      end
      else begin
        Exit(v193.V.Clone);
      end;
    end;
    function p201(const A: array of ICell): ICell; { Connect }
    var
      v202: ICell;
      v203: ICell;
      v204: ICell;
      v205: ICell;
      v206: ICell;
      v207: ICell;
      v208: ICell;
      v209: ICell;
      v210: ICell;
      v211: ICell;
      v212: ICell;
      v213: ICell;
      v214: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v202:=A[0].V.Clone;
      v203:=A[1].V.Clone;
      v204:=A[2].V.Clone;
      v205:=A[3].V.Clone;
      v206:=A[4].V.Clone;
      v207:=A[5].V.Clone;
      v208:=A[6].V.Clone;
      v209:=Scalar('INTEGER');
      v210:=Scalar('INTEGER');
      v211:=Scalar('INTEGER');
      v212:=Scalar('INTEGER');
      v213:=Scalar('INTEGER');
      v214:=Scalar('INTEGER');
      v210.V.Put(ArcBinary('-',ArcBinary('+',v208.V.Deref.V.Field('size'),v206),v2));
      v209.V.Put(ArcBinary('*',v210,v210));
      v211.V.Put(ArcBinary('-',v208.V.Deref.V.Field('x2'),v208.V.Deref.V.Field('x1')));
      v212.V.Put(ArcBinary('-',v208.V.Deref.V.Field('y2'),v208.V.Deref.V.Field('y1')));
      v213.V.Put(ArcBinary('-',v204,v202));
      v214.V.Put(ArcBinary('-',v205,v203));
      Exit(Bool(Bool(Bool(Bool(Bool(ArcBinary('#',ArcBinary('>=',ArcBinary('-',ArcBinary('*',v213,ArcBinary('-',v208.V.Deref.V.Field('y1'),v203)),ArcBinary('*',v214,ArcBinary('-',v208.V.Deref.V.Field('x1'),v202))),Num(0)),ArcBinary('>=',ArcBinary('-',ArcBinary('*',v213,ArcBinary('-',v208.V.Deref.V.Field('y2'),v203)),ArcBinary('*',v214,ArcBinary('-',v208.V.Deref.V.Field('x2'),v202))),Num(0))).V.Truth and ArcBinary('#',ArcBinary('>=',ArcBinary('-',ArcBinary('*',v211,ArcBinary('-',v203,v208.V.Deref.V.Field('y1'))),ArcBinary('*',v212,ArcBinary('-',v202,v208.V.Deref.V.Field('x1')))),Num(0)),ArcBinary('>=',ArcBinary('-',ArcBinary('*',v211,ArcBinary('-',v205,v208.V.Deref.V.Field('y1'))),ArcBinary('*',v212,ArcBinary('-',v204,v208.V.Deref.V.Field('x1')))),Num(0))).V.Truth).V.Truth or ArcBinary('<',p89([v202,v203,v204,v205,v208.V.Deref.V.Field('x1'),v208.V.Deref.V.Field('y1')]),v209).V.Truth).V.Truth or ArcBinary('<',p89([v202,v203,v204,v205,v208.V.Deref.V.Field('x2'),v208.V.Deref.V.Field('y2')]),v209).V.Truth).V.Truth or ArcBinary('<',p89([v208.V.Deref.V.Field('x1'),v208.V.Deref.V.Field('y1'),v208.V.Deref.V.Field('x2'),v208.V.Deref.V.Field('y2'),v202,v203]),v209).V.Truth).V.Truth or ArcBinary('<',p89([v208.V.Deref.V.Field('x1'),v208.V.Deref.V.Field('y1'),v208.V.Deref.V.Field('x2'),v208.V.Deref.V.Field('y2'),v204,v205]),v209).V.Truth).V.Clone);
    end;
    function p215(const A: array of ICell): ICell; { Areas }
    var
      v216: ICell;
      v217: ICell;
      v218: ICell;
      v219: ICell;
      v220: ICell;
      v221: ICell;
      v222: ICell;
      v223: ICell;
      tmp224: ICell;
      tmp225: Integer;
      tmp226: Integer;
      tmp227: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v216:=A[0].V.Clone;
      v217:=Scalar('INTEGER');
      v218:=Scalar('INTEGER');
      v219:=Scalar('INTEGER');
      v220:=Scalar('INTEGER');
      v221:=Scalar('ADDRESS');
      v222:=Scalar('ADDRESS');
      v223:=Scalar('ADDRESS');
      v195.V.Put(Num(0));
      v196.V.Put(Num(1));
      H.Call('pedCU.StartConductor',[v216]);
      v217.V.Put(Num(0));
      while ArcUnary('NOT',H.Lookup('pedCU.Empty')).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v217]);
        H.Call('pedCU.NextConductor',[]);
      end;
      if ArcBinary('<=',v217,Num(1)).V.Truth then begin
        Exit(v217.V.Clone);
      end;
      H.Call('cdsHeap.Allocate',[v194,ArcBinary('*',v217,Builtin('SIZE',[ArcRecord(['minX','minY','maxX','maxY','Id','x1','x2','y1','y2','size','layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')])]))]);
      H.Call('pedCU.StartConductor',[v216]);
      v220.V.Put(Num(0));
      while ArcUnary('NOT',H.Lookup('pedCU.Empty')).V.Truth do begin
        ExCheckpoint;
        Builtin('ASSERT',[ArcBinary('<',v220,v217)]);
        tmp224:=v194.V.Deref.V.Item(v220.V.N);
        ArcField(H,[tmp224],'x1','pedCU.x1').V.Put(ArcField(H,[tmp224],'X1','pedCU.X1'));
        ArcField(H,[tmp224],'x2','pedCU.x2').V.Put(ArcField(H,[tmp224],'X2','pedCU.X2'));
        ArcField(H,[tmp224],'y1','pedCU.y1').V.Put(ArcField(H,[tmp224],'Y1','pedCU.Y1'));
        ArcField(H,[tmp224],'y2','pedCU.y2').V.Put(ArcField(H,[tmp224],'Y2','pedCU.Y2'));
        v217.V.Put(ArcField(H,[tmp224],'Size','pedCU.Size'));
        ArcField(H,[tmp224],'layer','pedCU.layer').V.Put(ArcField(H,[tmp224],'Layer','pedCU.Layer'));
        ArcField(H,[tmp224],'minX','pedCU.minX').V.Put(ArcBinary('-',p188([ArcField(H,[tmp224],'X1','pedCU.X1'),ArcField(H,[tmp224],'X2','pedCU.X2')]),ArcField(H,[tmp224],'Size','pedCU.Size')));
        ArcField(H,[tmp224],'maxX','pedCU.maxX').V.Put(ArcBinary('+',p191([ArcField(H,[tmp224],'X1','pedCU.X1'),ArcField(H,[tmp224],'X2','pedCU.X2')]),ArcField(H,[tmp224],'Size','pedCU.Size')));
        ArcField(H,[tmp224],'minY','pedCU.minY').V.Put(ArcBinary('-',p188([ArcField(H,[tmp224],'Y1','pedCU.Y1'),ArcField(H,[tmp224],'Y2','pedCU.Y2')]),ArcField(H,[tmp224],'Size','pedCU.Size')));
        ArcField(H,[tmp224],'maxY','pedCU.maxY').V.Put(ArcBinary('+',p191([ArcField(H,[tmp224],'Y1','pedCU.Y1'),ArcField(H,[tmp224],'Y2','pedCU.Y2')]),ArcField(H,[tmp224],'Size','pedCU.Size')));
        ArcField(H,[tmp224],'Id','pedCU.Id').V.Put(v196);
        Builtin('INC',[v196]);
        Builtin('INC',[v195]);
        Builtin('INC',[v220]);
        H.Call('pedCU.NextConductor',[]);
      end;
      v223.V.Put(Builtin('ADR',[v194.V.Deref.V.Item(v217.V.N)]));
      v220.V.Put(Num(0));
      tmp225 := ArcBinary('-',v217,Num(1)).V.N;
      tmp226 := Num(1).V.N;
      while InLoop(v220,tmp225,tmp226) do begin
        ExCheckpoint;
        tmp227:=v194.V.Deref.V.Item(v220.V.N);
        v221.V.Put(Builtin('ADR',[v194.V.Deref.V.Item(ArcBinary('+',v220,Num(1)).V.N)]));
        while ArcBinary('<',v221,v223).V.Truth do begin
          ExCheckpoint;
          if Bool(ArcBinary('#',ArcField(H,[tmp227],'Id','pedCU.Id'),v221.V.Deref.V.Field('Id')).V.Truth and ArcBinary('#',ArcBinary('*',ArcField(H,[tmp227],'layer','pedCU.layer'),v221.V.Deref.V.Field('layer')),Scalar('BITSET')).V.Truth).V.Truth then begin
            if Bool(ArcUnary('NOT',Bool(Bool(Bool(ArcBinary('>=',ArcField(H,[tmp227],'minX','pedCU.minX'),v221.V.Deref.V.Field('maxX')).V.Truth or ArcBinary('>=',v221.V.Deref.V.Field('minX'),ArcField(H,[tmp227],'maxX','pedCU.maxX')).V.Truth).V.Truth or ArcBinary('>=',ArcField(H,[tmp227],'minY','pedCU.minY'),v221.V.Deref.V.Field('maxY')).V.Truth).V.Truth or ArcBinary('>=',v221.V.Deref.V.Field('minY'),ArcField(H,[tmp227],'maxY','pedCU.maxY')).V.Truth)).V.Truth and p201([ArcField(H,[tmp227],'x1','pedCU.x1'),ArcField(H,[tmp227],'y1','pedCU.y1'),ArcField(H,[tmp227],'x2','pedCU.x2'),ArcField(H,[tmp227],'y2','pedCU.y2'),v217,ArcField(H,[tmp227],'layer','pedCU.layer'),v221]).V.Truth).V.Truth then begin
              v218.V.Put(ArcField(H,[tmp227],'Id','pedCU.Id'));
              v219.V.Put(v221.V.Deref.V.Field('Id'));
              v222.V.Put(Builtin('ADR',[v194.V.Deref.V.Item(Num(0).V.N)]));
              repeat
                ExCheckpoint;
                if ArcBinary('=',v222.V.Deref.V.Field('Id'),v218).V.Truth then begin
                  StoreValue(v222.V.Deref.V.Field('Id'),v219);
                end;
                Builtin('INC',[CastTo(Scalar('INTEGER'),v222),H.Call('pedCU.TSIZE',[ArcRecord(['minX','minY','maxX','maxY','Id','x1','x2','y1','y2','size','layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')])])]);
              until ArcBinary('>=',v222,v223).V.Truth;
              Builtin('DEC',[v195]);
            end;
          end;
          Builtin('INC',[CastTo(Scalar('INTEGER'),v221),H.Call('pedCU.TSIZE',[ArcRecord(['minX','minY','maxX','maxY','Id','x1','x2','y1','y2','size','layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')])])]);
        end;
        Advance(v220,tmp226);
      end;
      H.Call('cdsHeap.Deallocate',[v194,ArcBinary('*',v217,H.Call('pedCU.TSIZE',[ArcRecord(['minX','minY','maxX','maxY','Id','x1','x2','y1','y2','size','layer'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')])]))]);
      Exit(v195.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(8);
    v2:=Num(2);
    v3:=Scalar('BITSET');
    v100:=Scalar('INTEGER');
    v101:=Scalar('INTEGER');
    v102:=Scalar('INTEGER');
    v103:=Scalar('INTEGER');
    v104:=Scalar('INTEGER');
    v105:=Scalar('INTEGER');
    v110:=H.NewValue('pedCU.IterProc');
    v111:=Scalar('BOOLEAN');
    v175:=Scalar('INTEGER');
    v176:=Scalar('INTEGER');
    v177:=Scalar('INTEGER');
    v178:=H.NewValue('pedModel.signal');
    v194:=Scalar('ADDRESS');
    v195:=Scalar('INTEGER');
    v196:=Scalar('INTEGER');
    v197:=Scalar('INTEGER');
    v198:=Scalar('INTEGER');
    v199:=Scalar('INTEGER');
    v200:=Scalar('INTEGER');
    v3.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(15)));
    if Entry='unpack' then Exit(p4(Args));
    if Entry='pack' then Exit(p10(Args));
    if Entry='app' then Exit(p18(Args));
    if Entry='del' then Exit(p30(Args));
    if Entry='extend' then Exit(p36(Args));
    if Entry='truncate' then Exit(p43(Args));
    if Entry='OnLine' then Exit(p53(Args));
    if Entry='Side' then Exit(p61(Args));
    if Entry='StrongSide' then Exit(p73(Args));
    if Entry='SQ' then Exit(p85(Args));
    if Entry='ISQ' then Exit(p87(Args));
    if Entry='Len' then Exit(p89(Args));
    if Entry='Check' then Exit(p106(Args));
    if Entry='SeekInBox0' then Exit(p112(Args));
    if Entry='SeekInBox' then Exit(p120(Args));
    if Entry='Shoted?' then Exit(p126(Args));
    if Entry='Change' then Exit(p131(Args));
    if Entry='InsertRange' then Exit(p136(Args));
    if Entry='DeleteRange' then Exit(p152(Args));
    if Entry='InsertVias' then Exit(p161(Args));
    if Entry='DeleteVias' then Exit(p173(Args));
    if Entry='FindSg' then Exit(p179(Args));
    if Entry='FindSignal' then Exit(p181(Args));
    if Entry='Min' then Exit(p188(Args));
    if Entry='Max' then Exit(p191(Args));
    if Entry='Connect' then Exit(p201(Args));
    if Entry='Areas' then Exit(p215(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['KRONOS.MOVE']);
  H.Require(['cdsHeap.Allocate']);
  H.Require(['cdsHeap.Deallocate']);
  H.Require(['pedCU.App']);
  H.Require(['pedCU.Chain']);
  H.Require(['pedCU.CurLayer']);
  H.Require(['pedCU.CurSignal']);
  H.Require(['pedCU.CurSize']);
  H.Require(['pedCU.Del']);
  H.Require(['pedCU.Empty']);
  H.Require(['pedCU.FLOAT']);
  H.Require(['pedCU.Fixed']);
  H.Require(['pedCU.Ident']);
  H.Require(['pedCU.IterProc']);
  H.Require(['pedCU.Layer']);
  H.Require(['pedCU.LineXe']);
  H.Require(['pedCU.LineXs']);
  H.Require(['pedCU.LineYe']);
  H.Require(['pedCU.LineYs']);
  H.Require(['pedCU.NextConductor']);
  H.Require(['pedCU.Shoted']);
  H.Require(['pedCU.ShotedIdent']);
  H.Require(['pedCU.ShotedSignal']);
  H.Require(['pedCU.Signal']);
  H.Require(['pedCU.Size']);
  H.Require(['pedCU.StartConductor']);
  H.Require(['pedCU.TRUNC']);
  H.Require(['pedCU.TSIZE']);
  H.Require(['pedCU.UnPackSeg']);
  H.Require(['pedCU.ViasSize']);
  H.Require(['pedCU.X1']);
  H.Require(['pedCU.X2']);
  H.Require(['pedCU.Y1']);
  H.Require(['pedCU.Y2']);
  H.Require(['pedCU.fantom']);
  H.Require(['pedCU.range']);
  H.Require(['pedCU.segment']);
  H.Require(['pedModel.board']);
  H.Require(['pedModel.seg_arr']);
  H.Require(['pedModel.seg_rec']);
  H.Require(['pedModel.signal']);
  H.Require(['pedScreen.Delete']);
  H.Require(['pedScreen.Drow']);
  Result:=Main([]);
end;
end.

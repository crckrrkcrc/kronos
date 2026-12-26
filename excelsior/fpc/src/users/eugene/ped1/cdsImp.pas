unit cdsImp;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { cdsImp }
  var
    v25: ICell;
    v26: ICell;
    function p1(const A: array of ICell): ICell; { SQ }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      Result:=ArcBinary('*',A[0],A[0]);
    end;
    function p3(const A: array of ICell): ICell; { ISQ }
    var
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v4:=A[0].V.Clone;
      Result:=ArcBinary('*',A[0],A[0]);
    end;
    function p5(const A: array of ICell): ICell; { delta }
    var
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      v10: ICell;
      v11: ICell;
      v12: ICell;
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v6:=A[0].V.Clone;
      v7:=A[1].V.Clone;
      v8:=A[2].V.Clone;
      v9:=A[3].V.Clone;
      v10:=A[4].V.Clone;
      v11:=A[5].V.Clone;
      v12:=Scalar('INTEGER');
      v13:=Scalar('INTEGER');
      v14:=Scalar('INTEGER');
      v12.V.Put(ArcBinary('-',v7,v9));
      v13.V.Put(ArcBinary('-',v8,v6));
      v14.V.Put(ArcBinary('-',ArcBinary('*',ArcUnary('-',v6),v12),ArcBinary('*',v7,v13)));
      Exit(H.Call('ModelMisc.TRUNC',[ArcBinary('/',p1([H.Call('ModelMisc.FLOAT',[ArcBinary('+',ArcBinary('+',ArcBinary('*',v12,v10),ArcBinary('*',v13,v11)),v14)])]),H.Call('ModelMisc.FLOAT',[ArcBinary('+',p3([v12]),p3([v13]))]))]).V.Clone);
    end;
    function p15(const A: array of ICell): ICell; { normal }
    var
      v16: ICell;
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v16:=A[0].V.Clone;
      v17:=A[1].V.Clone;
      v18:=A[2].V.Clone;
      v19:=A[3].V.Clone;
      v20:=A[4].V.Clone;
      v21:=A[5].V.Clone;
      v22:=Scalar('INTEGER');
      v23:=Scalar('INTEGER');
      v24:=Scalar('INTEGER');
      v22.V.Put(ArcBinary('-',v17,v19));
      v23.V.Put(ArcBinary('-',v18,v16));
      v24.V.Put(ArcBinary('-',ArcBinary('*',ArcUnary('-',v16),v22),ArcBinary('*',v17,v23)));
      H.Lookup('ModelMisc.normX').V.Put(H.Call('ModelMisc.TRUNC',[ArcBinary('/',ArcBinary('-',ArcBinary('-',ArcBinary('*',H.Call('ModelMisc.FLOAT',[p3([v23])]),H.Call('ModelMisc.FLOAT',[v20])),ArcBinary('*',H.Call('ModelMisc.FLOAT',[ArcBinary('*',v22,v23)]),H.Call('ModelMisc.FLOAT',[v21]))),ArcBinary('*',H.Call('ModelMisc.FLOAT',[v24]),H.Call('ModelMisc.FLOAT',[v22]))),H.Call('ModelMisc.FLOAT',[ArcBinary('+',p3([v22]),p3([v23]))]))]));
      H.Lookup('ModelMisc.normY').V.Put(H.Call('ModelMisc.TRUNC',[ArcBinary('/',ArcBinary('-',ArcBinary('-',ArcBinary('*',H.Call('ModelMisc.FLOAT',[p3([v22])]),H.Call('ModelMisc.FLOAT',[v21])),ArcBinary('*',H.Call('ModelMisc.FLOAT',[ArcBinary('*',v22,v23)]),H.Call('ModelMisc.FLOAT',[v20]))),ArcBinary('*',H.Call('ModelMisc.FLOAT',[v24]),H.Call('ModelMisc.FLOAT',[v23]))),H.Call('ModelMisc.FLOAT',[ArcBinary('+',p3([v22]),p3([v23]))]))]));
    end;
    function p27(const A: array of ICell): ICell; { Pnt }
    var
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      tmp32: Integer;
      tmp33: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v28:=A[0].V.Clone;
      v29:=A[1].V.Clone;
      v30:=A[2].V.Clone;
      v31:=Scalar('INTEGER');
      v31.V.Put(Num(0));
      tmp32 := Num(31).V.N;
      tmp33 := Num(1).V.N;
      while InLoop(v31,tmp32,tmp33) do begin
        ExCheckpoint;
        if ArcBinary('IN',v31,ArcBinary('*',v30,H.Lookup('ModelMisc.Layer'))).V.Truth then begin
          v25.V.Item(v26.V.N).V.Field('x').V.Put(v28);
          v25.V.Item(v26.V.N).V.Field('y').V.Put(v29);
          v25.V.Item(v26.V.N).V.Field('l').V.Put(v31);
          Builtin('INC',[v26]);
        end;
        Advance(v31,tmp33);
      end;
    end;
    function p34(const A: array of ICell): ICell; { clip }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      tmp41: Integer;
      tmp42: Integer;
      tmp43: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v35:=A[0].V.Clone;
      v36:=A[1].V.Clone;
      v37:=A[2].V.Clone;
      v38:=A[3].V.Clone;
      v39:=Scalar('INTEGER');
      v40:=Scalar('INTEGER');
      Builtin('ASSERT',[Bool(ArcBinary('#',ArcBinary('-',v37,v35),Num(0)).V.Truth or ArcBinary('#',ArcBinary('-',v38,v36),Num(0)).V.Truth)]);
      v39.V.Put(Num(0));
      tmp41 := ArcBinary('-',v26,Num(1)).V.N;
      tmp42 := Num(1).V.N;
      while InLoop(v39,tmp41,tmp42) do begin
        ExCheckpoint;
        tmp43:=v25.V.Item(v39.V.N);
        if ArcBinary('#',p5([v35,v36,v37,v38,ArcField(H,[tmp43],'x','ModelMisc.x'),ArcField(H,[tmp43],'y','ModelMisc.y')]),Num(0)).V.Truth then begin
          p15([v35,v36,v37,v38,ArcField(H,[tmp43],'x','ModelMisc.x'),ArcField(H,[tmp43],'y','ModelMisc.y')]);
          ArcField(H,[tmp43],'x','ModelMisc.x').V.Put(ArcField(H,[tmp43],'normX','ModelMisc.normX'));
          ArcField(H,[tmp43],'y','ModelMisc.y').V.Put(ArcField(H,[tmp43],'normY','ModelMisc.normY'));
        end;
        v40.V.Put(H.Call('pedTopology.Side',[v35,v36,v37,v38,ArcField(H,[tmp43],'x','ModelMisc.x'),ArcField(H,[tmp43],'y','ModelMisc.y')]));
        if ArcBinary('<',v40,Num(0)).V.Truth then begin
          ArcField(H,[tmp43],'x','ModelMisc.x').V.Put(v35);
          ArcField(H,[tmp43],'y','ModelMisc.y').V.Put(v36);
        end;
        if ArcBinary('>',v40,Num(0)).V.Truth then begin
          ArcField(H,[tmp43],'x','ModelMisc.x').V.Put(v37);
          ArcField(H,[tmp43],'y','ModelMisc.y').V.Put(v38);
        end;
        Advance(v39,tmp42);
      end;
    end;
    function p44(const A: array of ICell): ICell; { Seek }
    var
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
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
    begin
      Result:=nil;
      CheckCount(A,0);
      v45:=Scalar('INTEGER');
      v46:=Scalar('INTEGER');
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      v49:=Scalar('INTEGER');
      v50:=Scalar('BITSET');
      v51:=Scalar('INTEGER');
      v52:=Scalar('INTEGER');
      v53:=Scalar('INTEGER');
      v54:=Scalar('INTEGER');
      v55:=Scalar('INTEGER');
      v56:=Scalar('INTEGER');
      v57:=Scalar('INTEGER');
      v58:=Scalar('INTEGER');
      v59:=Scalar('INTEGER');
      v60:=Scalar('INTEGER');
      v61:=Scalar('INTEGER');
      v62:=Scalar('INTEGER');
      v45.V.Put(H.Lookup('ModelMisc.X1'));
      v47.V.Put(H.Lookup('ModelMisc.X2'));
      v46.V.Put(H.Lookup('ModelMisc.Y1'));
      v48.V.Put(H.Lookup('ModelMisc.Y2'));
      v49.V.Put(H.Lookup('ModelMisc.Size'));
      v50.V.Put(H.Lookup('ModelMisc.Layer'));
      v26.V.Put(Num(0));
      v62.V.Put(H.Lookup('ModelMisc.Ident'));
      H.Call('ModelMisc.StartConductor',[H.Lookup('ModelMisc.Signal')]);
      while ArcUnary('NOT',H.Lookup('ModelMisc.Empty')).V.Truth do begin
        ExCheckpoint;
        if Bool(ArcBinary('#',H.Lookup('ModelMisc.Ident'),v62).V.Truth and ArcBinary('#',ArcBinary('*',v50,H.Lookup('ModelMisc.Layer')),Scalar('BITSET')).V.Truth).V.Truth then begin
          v59.V.Put(p3([ArcBinary('+',H.Lookup('ModelMisc.Size'),v49)]));
          v53.V.Put(ArcBinary('-',H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.X1')));
          v54.V.Put(ArcBinary('-',H.Lookup('ModelMisc.Y2'),H.Lookup('ModelMisc.Y1')));
          v51.V.Put(ArcBinary('-',v47,v45));
          v52.V.Put(ArcBinary('-',v48,v46));
          v55.V.Put(ArcBinary('-',ArcBinary('*',v51,ArcBinary('-',H.Lookup('ModelMisc.Y1'),v46)),ArcBinary('*',v52,ArcBinary('-',H.Lookup('ModelMisc.X1'),v45))));
          v56.V.Put(ArcBinary('-',ArcBinary('*',v51,ArcBinary('-',H.Lookup('ModelMisc.Y2'),v46)),ArcBinary('*',v52,ArcBinary('-',H.Lookup('ModelMisc.X2'),v45))));
          v57.V.Put(ArcBinary('-',ArcBinary('*',v53,ArcBinary('-',v46,H.Lookup('ModelMisc.Y1'))),ArcBinary('*',v54,ArcBinary('-',v45,H.Lookup('ModelMisc.X1')))));
          v58.V.Put(ArcBinary('-',ArcBinary('*',v53,ArcBinary('-',v48,H.Lookup('ModelMisc.Y1'))),ArcBinary('*',v54,ArcBinary('-',v47,H.Lookup('ModelMisc.X1')))));
          if Bool(Bool(Bool(ArcBinary('#',v51,Num(0)).V.Truth or ArcBinary('#',v52,Num(0)).V.Truth).V.Truth and ArcBinary('=',v55,Num(0)).V.Truth).V.Truth and ArcBinary('=',v56,Num(0)).V.Truth).V.Truth then begin
            v60.V.Put(H.Call('pedTopology.Side',[v45,v46,v47,v48,H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1')]));
            v61.V.Put(H.Call('pedTopology.Side',[v45,v46,v47,v48,H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2')]));
            if Bool(ArcBinary('<',v60,Num(0)).V.Truth and ArcBinary('<',v61,Num(0)).V.Truth).V.Truth then begin
              if ArcBinary('<',H.Call('pedTopology.Len',[H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v45,v46]),v59).V.Truth then begin
                p27([v45,v46,v50]);
              end;
            end
            else
            if Bool(ArcBinary('>',v60,Num(0)).V.Truth and ArcBinary('>',v61,Num(0)).V.Truth).V.Truth then begin
              if ArcBinary('<',H.Call('pedTopology.Len',[H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v47,v48]),v59).V.Truth then begin
                p27([v47,v48,v50]);
              end;
            end
            else begin
              if ArcBinary('<',v60,Num(0)).V.Truth then begin
                p27([v45,v46,v50]);
              end
              else
              if ArcBinary('=',v60,Num(0)).V.Truth then begin
                p27([H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),v50]);
              end
              else begin
                p27([v47,v48,v50]);
              end;
              if ArcBinary('<',v61,Num(0)).V.Truth then begin
                p27([v45,v46,v50]);
              end
              else
              if ArcBinary('=',v61,Num(0)).V.Truth then begin
                p27([H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v50]);
              end
              else begin
                p27([v47,v48,v50]);
              end;
            end;
          end
          else
          if Bool(Bool(Bool(ArcBinary('#',v53,Num(0)).V.Truth or ArcBinary('#',v53,Num(0)).V.Truth).V.Truth and ArcBinary('=',v57,Num(0)).V.Truth).V.Truth and ArcBinary('=',v58,Num(0)).V.Truth).V.Truth then begin
            v60.V.Put(H.Call('pedTopology.Side',[H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v45,v46]));
            v61.V.Put(H.Call('pedTopology.Side',[H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v47,v48]));
            if Bool(ArcBinary('<',v60,Num(0)).V.Truth and ArcBinary('<',v61,Num(0)).V.Truth).V.Truth then begin
              if ArcBinary('<',H.Call('pedTopology.Len',[v45,v46,v47,v48,H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1')]),v59).V.Truth then begin
                p27([H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),v50]);
              end;
            end
            else
            if Bool(ArcBinary('>',v60,Num(0)).V.Truth and ArcBinary('>',v61,Num(0)).V.Truth).V.Truth then begin
              if ArcBinary('<',H.Call('pedTopology.Len',[v45,v46,v47,v48,H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2')]),v59).V.Truth then begin
                p27([H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v50]);
              end;
            end
            else begin
              if ArcBinary('<',v60,Num(0)).V.Truth then begin
                p27([H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),v50]);
              end
              else
              if ArcBinary('=',v60,Num(0)).V.Truth then begin
                p27([v45,v46,v50]);
              end
              else begin
                p27([H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v50]);
              end;
              if ArcBinary('<',v61,Num(0)).V.Truth then begin
                p27([H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),v50]);
              end
              else
              if ArcBinary('=',v61,Num(0)).V.Truth then begin
                p27([v47,v48,v50]);
              end
              else begin
                p27([H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v50]);
              end;
            end;
          end
          else
          if Bool(Bool(ArcBinary('#',v51,Num(0)).V.Truth or ArcBinary('#',v52,Num(0)).V.Truth).V.Truth and ArcBinary('=',v55,Num(0)).V.Truth).V.Truth then begin
            if ArcBinary('<',H.Call('pedTopology.Len',[v45,v46,v47,v48,H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1')]),v59).V.Truth then begin
              p27([H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),v50]);
            end;
          end
          else
          if Bool(Bool(ArcBinary('#',v51,Num(0)).V.Truth or ArcBinary('#',v52,Num(0)).V.Truth).V.Truth and ArcBinary('=',v56,Num(0)).V.Truth).V.Truth then begin
            if ArcBinary('<',H.Call('pedTopology.Len',[v45,v46,v47,v48,H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2')]),v59).V.Truth then begin
              p27([H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v50]);
            end;
          end
          else
          if Bool(Bool(ArcBinary('#',v53,Num(0)).V.Truth or ArcBinary('#',v54,Num(0)).V.Truth).V.Truth and ArcBinary('=',v57,Num(0)).V.Truth).V.Truth then begin
            if ArcBinary('<',H.Call('pedTopology.Len',[H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v45,v46]),v59).V.Truth then begin
              p27([v45,v46,v50]);
            end;
          end
          else
          if Bool(Bool(ArcBinary('#',v53,Num(0)).V.Truth or ArcBinary('#',v54,Num(0)).V.Truth).V.Truth and ArcBinary('=',v58,Num(0)).V.Truth).V.Truth then begin
            if ArcBinary('<',H.Call('pedTopology.Len',[H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v47,v48]),v59).V.Truth then begin
              p27([v47,v48,v50]);
            end;
          end
          else
          if Bool(ArcBinary('#',ArcBinary('>',v55,Num(0)),ArcBinary('>',v56,Num(0))).V.Truth and ArcBinary('#',ArcBinary('>',v57,Num(0)),ArcBinary('>',v58,Num(0))).V.Truth).V.Truth then begin
            p27([v45,v46,v50]);
            p27([v47,v48,v50]);
          end
          else
          if Bool(ArcBinary('=',v51,Num(0)).V.Truth and ArcBinary('=',v52,Num(0)).V.Truth).V.Truth then begin
            if ArcBinary('<',H.Call('pedTopology.Len',[H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v45,v46]),p3([ArcBinary('+',H.Lookup('ModelMisc.Size'),v49)])).V.Truth then begin
              p27([v45,v46,v50]);
            end;
          end
          else
          if Bool(ArcBinary('=',v53,Num(0)).V.Truth and ArcBinary('=',v54,Num(0)).V.Truth).V.Truth then begin
            v60.V.Put(H.Call('pedTopology.Side',[v45,v46,v47,v48,H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1')]));
            if ArcBinary('<',v60,Num(0)).V.Truth then begin
              if ArcBinary('<',ArcBinary('+',p3([ArcBinary('-',H.Lookup('ModelMisc.X1'),v45)]),p3([ArcBinary('-',H.Lookup('ModelMisc.Y1'),v46)])),v59).V.Truth then begin
                p27([v45,v46,v50]);
              end;
            end
            else
            if ArcBinary('>',v60,Num(0)).V.Truth then begin
              if ArcBinary('<',ArcBinary('+',p3([ArcBinary('-',H.Lookup('ModelMisc.X1'),v47)]),p3([ArcBinary('-',H.Lookup('ModelMisc.Y1'),v48)])),v59).V.Truth then begin
                p27([v47,v48,v50]);
              end;
            end
            else
            if ArcBinary('<',p5([v45,v46,v47,v48,H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1')]),v59).V.Truth then begin
              p15([v45,v46,v47,v48,H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1')]);
              p27([H.Lookup('ModelMisc.normX'),H.Lookup('ModelMisc.normY'),v50]);
            end;
          end
          else begin
            if Bool(Bool(Bool(ArcBinary('<',H.Call('pedTopology.Len',[v45,v46,v47,v48,H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1')]),v59).V.Truth or ArcBinary('<',H.Call('pedTopology.Len',[v45,v46,v47,v48,H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2')]),v59).V.Truth).V.Truth or ArcBinary('<',H.Call('pedTopology.Len',[H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v45,v46]),v59).V.Truth).V.Truth or ArcBinary('<',H.Call('pedTopology.Len',[H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2'),v47,v48]),v59).V.Truth).V.Truth then begin
              p27([v45,v46,v50]);
              p27([v47,v48,v50]);
            end;
          end;
        end;
        H.Call('ModelMisc.NextConductor',[]);
      end;
    end;
    function p63(const A: array of ICell): ICell; { Bril }
    var
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
      v75: ICell;
      v76: ICell;
      v77: ICell;
      tmp78: Integer;
      tmp79: Integer;
      tmp80: Integer;
      tmp81: Integer;
      tmp82: Integer;
      tmp83: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v64:=A[0].V.Clone;
      v65:=Scalar('INTEGER');
      v66:=Scalar('INTEGER');
      v67:=Scalar('INTEGER');
      v68:=Scalar('INTEGER');
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v73:=Scalar('INTEGER');
      v74:=Scalar('INTEGER');
      v75:=Scalar('INTEGER');
      v76:=Scalar('INTEGER');
      v77:=Scalar('BITSET');
      if ArcBinary('#',H.Call('Model.Tag',[v64]),H.Lookup('ModelMisc.signal')).V.Truth then begin
        Exit;
      end;
      repeat
        ExCheckpoint;
        v66.V.Put(Num(0));
        H.Call('ModelMisc.StartConductor',[v64]);
        while ArcUnary('NOT',H.Lookup('ModelMisc.Empty')).V.Truth do begin
          ExCheckpoint;
          if ArcUnary('NOT',H.Lookup('ModelMisc.Fixed')).V.Truth then begin
            v65.V.Put(H.Lookup('ModelMisc.Ident'));
            p44([]);
            H.Call('ModelMisc.FindConductor',[v65]);
            if Bool(ArcBinary('=',H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.X2')).V.Truth and ArcBinary('=',H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.Y2')).V.Truth).V.Truth then begin
              v77.V.Put(Scalar('BITSET'));
              v76.V.Put(Num(0));
              v75.V.Put(Num(0));
              tmp78 := ArcBinary('-',v26,Num(1)).V.N;
              tmp79 := Num(1).V.N;
              while InLoop(v75,tmp78,tmp79) do begin
                ExCheckpoint;
                if ArcBinary('IN',v25.V.Item(v75.V.N).V.Field('l'),H.Lookup('ModelMisc.Layer')).V.Truth then begin
                  Builtin('INCL',[v77,v25.V.Item(v75.V.N).V.Field('l')]);
                end;
                Advance(v75,tmp79);
              end;
              v75.V.Put(Num(0));
              tmp80 := Num(31).V.N;
              tmp81 := Num(1).V.N;
              while InLoop(v75,tmp80,tmp81) do begin
                ExCheckpoint;
                if ArcBinary('IN',v75,v77).V.Truth then begin
                  Builtin('INC',[v76]);
                end;
                Advance(v75,tmp81);
              end;
              if ArcBinary('<',v76,Num(2)).V.Truth then begin
                H.Call('pedTopology.Del',[]);
                Builtin('INC',[v66]);
              end;
            end
            else begin
              if ArcBinary('<',v26,Num(2)).V.Truth then begin
                H.Call('pedTopology.Del',[]);
                Builtin('INC',[v66]);
              end
              else begin
                p34([H.Lookup('ModelMisc.X1'),H.Lookup('ModelMisc.Y1'),H.Lookup('ModelMisc.X2'),H.Lookup('ModelMisc.Y2')]);
                v71.V.Put(v25.V.Item(Num(0).V.N).V.Field('x'));
                v73.V.Put(v25.V.Item(Num(0).V.N).V.Field('x'));
                v72.V.Put(v25.V.Item(Num(0).V.N).V.Field('y'));
                v74.V.Put(v25.V.Item(Num(0).V.N).V.Field('y'));
                v67.V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('-',H.Lookup('ModelMisc.X1'),v71),ArcBinary('-',H.Lookup('ModelMisc.X1'),v71)),ArcBinary('*',ArcBinary('-',H.Lookup('ModelMisc.Y1'),v72),ArcBinary('-',H.Lookup('ModelMisc.Y1'),v72))));
                v69.V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('-',H.Lookup('ModelMisc.X2'),v73),ArcBinary('-',H.Lookup('ModelMisc.X2'),v73)),ArcBinary('*',ArcBinary('-',H.Lookup('ModelMisc.Y2'),v74),ArcBinary('-',H.Lookup('ModelMisc.Y2'),v74))));
                v75.V.Put(Num(1));
                tmp82 := ArcBinary('-',v26,Num(1)).V.N;
                tmp83 := Num(1).V.N;
                while InLoop(v75,tmp82,tmp83) do begin
                  ExCheckpoint;
                  v68.V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('-',H.Lookup('ModelMisc.X1'),v25.V.Item(v75.V.N).V.Field('x')),ArcBinary('-',H.Lookup('ModelMisc.X1'),v25.V.Item(v75.V.N).V.Field('x'))),ArcBinary('*',ArcBinary('-',H.Lookup('ModelMisc.Y1'),v25.V.Item(v75.V.N).V.Field('y')),ArcBinary('-',H.Lookup('ModelMisc.Y1'),v25.V.Item(v75.V.N).V.Field('y')))));
                  v70.V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('-',H.Lookup('ModelMisc.X2'),v25.V.Item(v75.V.N).V.Field('x')),ArcBinary('-',H.Lookup('ModelMisc.X2'),v25.V.Item(v75.V.N).V.Field('x'))),ArcBinary('*',ArcBinary('-',H.Lookup('ModelMisc.Y2'),v25.V.Item(v75.V.N).V.Field('y')),ArcBinary('-',H.Lookup('ModelMisc.Y2'),v25.V.Item(v75.V.N).V.Field('y')))));
                  if ArcBinary('>',v67,v68).V.Truth then begin
                    v67.V.Put(v68);
                    v71.V.Put(v25.V.Item(v75.V.N).V.Field('x'));
                    v72.V.Put(v25.V.Item(v75.V.N).V.Field('y'));
                  end;
                  if ArcBinary('>',v69,v70).V.Truth then begin
                    v69.V.Put(v70);
                    v73.V.Put(v25.V.Item(v75.V.N).V.Field('x'));
                    v74.V.Put(v25.V.Item(v75.V.N).V.Field('y'));
                  end;
                  Advance(v75,tmp83);
                end;
                if Bool(Bool(Bool(ArcBinary('#',v71,H.Lookup('ModelMisc.X1')).V.Truth or ArcBinary('#',v72,H.Lookup('ModelMisc.Y1')).V.Truth).V.Truth or ArcBinary('#',v73,H.Lookup('ModelMisc.X2')).V.Truth).V.Truth or ArcBinary('#',v74,H.Lookup('ModelMisc.Y2')).V.Truth).V.Truth then begin
                  H.Call('pedTopology.Del',[]);
                  H.Lookup('ModelMisc.X1').V.Put(v71);
                  H.Lookup('ModelMisc.X2').V.Put(v73);
                  H.Lookup('ModelMisc.Y1').V.Put(v72);
                  H.Lookup('ModelMisc.Y2').V.Put(v74);
                  H.Call('pedTopology.App',[]);
                  Builtin('INC',[v66]);
                end;
              end;
            end;
          end;
          H.Call('ModelMisc.NextConductor',[]);
        end;
      until ArcBinary('=',v66,Num(0)).V.Truth;
    end;
  begin
    Result:=nil;
    v25:=ArcVector(Num(0),Num(99),ArcRecord(['x','y','l'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]));
    v26:=Scalar('INTEGER');
    if Entry='SQ' then Exit(p1(Args));
    if Entry='ISQ' then Exit(p3(Args));
    if Entry='delta' then Exit(p5(Args));
    if Entry='normal' then Exit(p15(Args));
    if Entry='Pnt' then Exit(p27(Args));
    if Entry='clip' then Exit(p34(Args));
    if Entry='Seek' then Exit(p44(Args));
    if Entry='Bril' then Exit(p63(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Model.Object']);
  H.Require(['Model.Tag']);
  H.Require(['ModelMisc.Empty']);
  H.Require(['ModelMisc.FLOAT']);
  H.Require(['ModelMisc.FindConductor']);
  H.Require(['ModelMisc.Fixed']);
  H.Require(['ModelMisc.Ident']);
  H.Require(['ModelMisc.Layer']);
  H.Require(['ModelMisc.NextConductor']);
  H.Require(['ModelMisc.Signal']);
  H.Require(['ModelMisc.Size']);
  H.Require(['ModelMisc.StartConductor']);
  H.Require(['ModelMisc.TRUNC']);
  H.Require(['ModelMisc.X1']);
  H.Require(['ModelMisc.X2']);
  H.Require(['ModelMisc.Y1']);
  H.Require(['ModelMisc.Y2']);
  H.Require(['ModelMisc.normX']);
  H.Require(['ModelMisc.normY']);
  H.Require(['ModelMisc.signal']);
  H.Require(['pedTopology.App']);
  H.Require(['pedTopology.Del']);
  H.Require(['pedTopology.Len']);
  H.Require(['pedTopology.Side']);
  Result:=Main([]);
end;
end.

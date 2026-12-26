unit VIDEO;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { VIDEO }
    function p1(const A: array of ICell): ICell; { setclip }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
      v5: ICell;
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v2:=A[0].V.Clone;
      v3:=A[1].V.Clone;
      v4:=A[2].V.Clone;
      v5:=A[3].V.Clone;
      v6:=Scalar('INTEGER');
      v7:=Scalar('INTEGER');
      v7.V.Put(ArcBinary('-',H.Lookup('VIDEO.Lines'),ArcBinary('*',Num(4),H.Lookup('VIDEO.charszY'))));
      if ArcBinary('>',v2,v4).V.Truth then begin
        v6.V.Put(v2);
        v2.V.Put(v4);
        v4.V.Put(v6);
      end;
      if ArcBinary('>',v3,v5).V.Truth then begin
        v6.V.Put(v3);
        v3.V.Put(v5);
        v5.V.Put(v6);
      end;
      H.Lookup('VIDEO.clipW').V.Put(H.Call('Misc.Max',[Num(0),H.Call('Misc.Min',[ArcBinary('-',H.Lookup('VIDEO.Dots'),Num(1)),v2])]));
      H.Lookup('VIDEO.clipS').V.Put(H.Call('Misc.Max',[Num(0),H.Call('Misc.Min',[ArcBinary('-',v7,Num(1)),v3])]));
      H.Lookup('VIDEO.clipE').V.Put(H.Call('Misc.Max',[Num(0),H.Call('Misc.Min',[ArcBinary('-',H.Lookup('VIDEO.Dots'),Num(1)),v4])]));
      H.Lookup('VIDEO.clipN').V.Put(H.Call('Misc.Max',[Num(0),H.Call('Misc.Min',[ArcBinary('-',v7,Num(1)),v5])]));
    end;
    function p8(const A: array of ICell): ICell; { color }
    var
      v9: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v9:=A[0].V.Clone;
      if Bool(ArcBinary('>=',v9,Num(0)).V.Truth and ArcBinary('<',v9,H.Lookup('VIDEO.Colors')).V.Truth).V.Truth then begin
        H.Call('TV.color',[v9]);
      end;
    end;
    function p10(const A: array of ICell): ICell; { mode }
    var
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v11:=A[0].V.Clone;
      H.Call('TV.mode',[v11]);
    end;
    function p12(const A: array of ICell): ICell; { patt }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
      H.Call('TV.patt',[v13]);
    end;
    function p14(const A: array of ICell): ICell; { vect }
    var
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
    begin
      Result:=nil;
      CheckCount(A,4);
      v15:=A[0].V.Clone;
      v16:=A[1].V.Clone;
      v17:=A[2].V.Clone;
      v18:=A[3].V.Clone;
      v19:=Scalar('INTEGER');
      v20:=Scalar('INTEGER');
      v21:=Scalar('INTEGER');
      v22:=Scalar('INTEGER');
      v23:=Scalar('BITSET');
      v24:=Scalar('BITSET');
      v25:=Scalar('BITSET');
      v26:=Scalar('BITSET');
      v27:=Scalar('INTEGER');
      v28:=Scalar('INTEGER');
      v29:=Scalar('INTEGER');
      v30:=Scalar('BITSET');
      v31:=Scalar('BITSET');
      v32:=Scalar('BITSET');
      v33:=Scalar('BITSET');
      v34:=Scalar('INTEGER');
      v35:=Scalar('INTEGER');
      v36:=Scalar('BOOLEAN');
      v19.V.Put(H.Lookup('VIDEO.clipN'));
      v20.V.Put(H.Lookup('VIDEO.clipE'));
      v21.V.Put(H.Lookup('VIDEO.clipS'));
      v22.V.Put(H.Lookup('VIDEO.clipW'));
      v23.V.Put(CastTo(Scalar('BITSET'),ArcBinary('<',v15,v22)));
      v24.V.Put(CastTo(Scalar('BITSET'),ArcBinary('>',v15,v20)));
      v25.V.Put(CastTo(Scalar('BITSET'),ArcBinary('<',v17,v22)));
      v26.V.Put(CastTo(Scalar('BITSET'),ArcBinary('>',v17,v20)));
      v30.V.Put(CastTo(Scalar('BITSET'),ArcBinary('<',v16,v21)));
      v31.V.Put(CastTo(Scalar('BITSET'),ArcBinary('>',v16,v19)));
      v32.V.Put(CastTo(Scalar('BITSET'),ArcBinary('<',v18,v21)));
      v33.V.Put(CastTo(Scalar('BITSET'),ArcBinary('>',v18,v19)));
      if ArcBinary('#',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('*',v23,v25),ArcBinary('*',v30,v32)),ArcBinary('*',v24,v26)),ArcBinary('*',v31,v33)),Scalar('BITSET')).V.Truth then begin
        Exit;
      end;
      if ArcUnary('NOT',CastTo(Scalar('BOOLEAN'),ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',v23,v24),v25),v26),v30),v31),v32),v33))).V.Truth then begin
        H.Call('TV.pos',[v15,v16]);
        H.Call('TV.vect',[v17,v18]);
        Exit;
      end;
      v29.V.Put(ArcBinary('-',ArcBinary('*',v15,v18),ArcBinary('*',v17,v16)));
      v27.V.Put(ArcBinary('-',v18,v16));
      v28.V.Put(ArcBinary('-',v15,v17));
      if CastTo(Scalar('BOOLEAN'),ArcBinary('+',ArcBinary('+',ArcBinary('+',v23,v24),v30),v31)).V.Truth then begin
        v36.V.Put(Bool(True));
        if CastTo(Scalar('BOOLEAN'),v23).V.Truth then begin
          v34.V.Put(v22);
          v35.V.Put(ArcBinary('DIV',ArcBinary('-',v29,ArcBinary('*',v27,v34)),v28));
          if Bool(ArcBinary('>=',v35,v21).V.Truth and ArcBinary('<=',v35,v19).V.Truth).V.Truth then begin
            v15.V.Put(v34);
            v16.V.Put(v35);
            v36.V.Put(Bool(False));
          end;
        end;
        if CastTo(Scalar('BOOLEAN'),v30).V.Truth then begin
          v35.V.Put(v21);
          v34.V.Put(ArcBinary('DIV',ArcBinary('-',v29,ArcBinary('*',v28,v35)),v27));
          if Bool(ArcBinary('>=',v34,v22).V.Truth and ArcBinary('<=',v34,v20).V.Truth).V.Truth then begin
            v15.V.Put(v34);
            v16.V.Put(v35);
            v36.V.Put(Bool(False));
          end;
        end;
        if CastTo(Scalar('BOOLEAN'),v24).V.Truth then begin
          v34.V.Put(v20);
          v35.V.Put(ArcBinary('DIV',ArcBinary('-',v29,ArcBinary('*',v27,v34)),v28));
          if Bool(ArcBinary('>=',v35,v21).V.Truth and ArcBinary('<=',v35,v19).V.Truth).V.Truth then begin
            v15.V.Put(v34);
            v16.V.Put(v35);
            v36.V.Put(Bool(False));
          end;
        end;
        if CastTo(Scalar('BOOLEAN'),v31).V.Truth then begin
          v35.V.Put(v19);
          v34.V.Put(ArcBinary('DIV',ArcBinary('-',v29,ArcBinary('*',v28,v35)),v27));
          if Bool(ArcBinary('>=',v34,v22).V.Truth and ArcBinary('<=',v34,v20).V.Truth).V.Truth then begin
            v15.V.Put(v34);
            v16.V.Put(v35);
            v36.V.Put(Bool(False));
          end;
        end;
        if v36.V.Truth then begin
          Exit;
        end;
      end;
      if CastTo(Scalar('BOOLEAN'),ArcBinary('+',ArcBinary('+',ArcBinary('+',v25,v26),v32),v33)).V.Truth then begin
        v36.V.Put(Bool(True));
        if CastTo(Scalar('BOOLEAN'),v25).V.Truth then begin
          v34.V.Put(v22);
          v35.V.Put(ArcBinary('DIV',ArcBinary('-',v29,ArcBinary('*',v27,v34)),v28));
          if Bool(ArcBinary('>=',v35,v21).V.Truth and ArcBinary('<=',v35,v19).V.Truth).V.Truth then begin
            v17.V.Put(v34);
            v18.V.Put(v35);
            v36.V.Put(Bool(False));
          end;
        end;
        if CastTo(Scalar('BOOLEAN'),v32).V.Truth then begin
          v35.V.Put(v21);
          v34.V.Put(ArcBinary('DIV',ArcBinary('-',v29,ArcBinary('*',v28,v35)),v27));
          if Bool(ArcBinary('>=',v34,v22).V.Truth and ArcBinary('<=',v34,v20).V.Truth).V.Truth then begin
            v17.V.Put(v34);
            v18.V.Put(v35);
            v36.V.Put(Bool(False));
          end;
        end;
        if CastTo(Scalar('BOOLEAN'),v26).V.Truth then begin
          v34.V.Put(v20);
          v35.V.Put(ArcBinary('DIV',ArcBinary('-',v29,ArcBinary('*',v27,v34)),v28));
          if Bool(ArcBinary('>=',v35,v21).V.Truth and ArcBinary('<=',v35,v19).V.Truth).V.Truth then begin
            v17.V.Put(v34);
            v18.V.Put(v35);
            v36.V.Put(Bool(False));
          end;
        end;
        if CastTo(Scalar('BOOLEAN'),v33).V.Truth then begin
          v35.V.Put(v19);
          v34.V.Put(ArcBinary('DIV',ArcBinary('-',v29,ArcBinary('*',v28,v35)),v27));
          if Bool(ArcBinary('>=',v34,v22).V.Truth and ArcBinary('<=',v34,v20).V.Truth).V.Truth then begin
            v17.V.Put(v34);
            v18.V.Put(v35);
            v36.V.Put(Bool(False));
          end;
        end;
        if v36.V.Truth then begin
          Exit;
        end;
      end;
      H.Call('TV.pos',[v15,v16]);
      H.Call('TV.vect',[v17,v18]);
    end;
    function p37(const A: array of ICell): ICell; { dot }
    var
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v38:=A[0].V.Clone;
      v39:=A[1].V.Clone;
      if Bool(Bool(Bool(ArcBinary('<=',H.Lookup('VIDEO.clipW'),v38).V.Truth and ArcBinary('<=',v38,H.Lookup('VIDEO.clipE')).V.Truth).V.Truth and ArcBinary('<=',H.Lookup('VIDEO.clipS'),v39).V.Truth).V.Truth and ArcBinary('<=',v39,H.Lookup('VIDEO.clipN')).V.Truth).V.Truth then begin
        H.Call('TV.pos',[v38,v39]);
        H.Call('TV.vect',[v38,v39]);
      end;
    end;
    function p40(const A: array of ICell): ICell; { frame }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v41:=A[0].V.Clone;
      v42:=A[1].V.Clone;
      v43:=A[2].V.Clone;
      v44:=A[3].V.Clone;
      p14([ArcBinary('+',v41,Num(1)),v42,ArcBinary('-',v43,Num(1)),v42]);
      p14([v43,v42,v43,v44]);
      p14([ArcBinary('-',v43,Num(1)),v44,ArcBinary('+',v41,Num(1)),v44]);
      p14([v41,v44,v41,v42]);
    end;
    function p45(const A: array of ICell): ICell; { rect }
    var
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v46:=A[0].V.Clone;
      v47:=A[1].V.Clone;
      v48:=A[2].V.Clone;
      v49:=A[3].V.Clone;
      v50:=Scalar('INTEGER');
      if ArcBinary('>',v47,v49).V.Truth then begin
        v50.V.Put(v47);
        v47.V.Put(v49);
        v49.V.Put(v50);
      end;
      if ArcBinary('>',v46,v48).V.Truth then begin
        v50.V.Put(v46);
        v46.V.Put(v48);
        v48.V.Put(v50);
      end;
      Builtin('ASSERT',[Bool(ArcBinary('<=',v47,v49).V.Truth and ArcBinary('<=',v46,v48).V.Truth)]);
      if Bool(ArcBinary('=',v47,v49).V.Truth or ArcBinary('=',v46,v48).V.Truth).V.Truth then begin
        p14([v46,v47,v48,v49]);
        Exit;
      end;
      if Bool(Bool(Bool(ArcBinary('>',v47,H.Lookup('VIDEO.clipN')).V.Truth or ArcBinary('>',v46,H.Lookup('VIDEO.clipE')).V.Truth).V.Truth or ArcBinary('<',v49,H.Lookup('VIDEO.clipS')).V.Truth).V.Truth or ArcBinary('<',v48,H.Lookup('VIDEO.clipW')).V.Truth).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<',v47,H.Lookup('VIDEO.clipS')).V.Truth then begin
        v47.V.Put(H.Lookup('VIDEO.clipS'));
      end;
      if ArcBinary('<',v46,H.Lookup('VIDEO.clipW')).V.Truth then begin
        v46.V.Put(H.Lookup('VIDEO.clipW'));
      end;
      if ArcBinary('>',v49,H.Lookup('VIDEO.clipN')).V.Truth then begin
        v49.V.Put(H.Lookup('VIDEO.clipN'));
      end;
      if ArcBinary('>',v48,H.Lookup('VIDEO.clipE')).V.Truth then begin
        v48.V.Put(H.Lookup('VIDEO.clipE'));
      end;
      H.Call('TV.pos',[v46,v47]);
      H.Call('TV.rect',[v48,v49]);
    end;
    function p51(const A: array of ICell): ICell; { trapez }
    var
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v52:=A[0].V.Clone;
      v53:=A[1].V.Clone;
      v54:=A[2].V.Clone;
      v55:=A[3].V.Clone;
      v56:=A[4].V.Clone;
      v57:=A[5].V.Clone;
      v58:=Scalar('INTEGER');
      v59:=Scalar('INTEGER');
      if Bool(ArcBinary('>',v56,H.Lookup('VIDEO.clipN')).V.Truth or ArcBinary('<',v57,H.Lookup('VIDEO.clipS')).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(ArcBinary('>',v52,H.Lookup('VIDEO.clipE')).V.Truth and ArcBinary('>',v53,H.Lookup('VIDEO.clipE')).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(ArcBinary('<',v54,H.Lookup('VIDEO.clipW')).V.Truth and ArcBinary('<',v55,H.Lookup('VIDEO.clipW')).V.Truth).V.Truth then begin
        Exit;
      end;
      if ArcBinary('>',v57,H.Lookup('VIDEO.clipN')).V.Truth then begin
        v53.V.Put(ArcBinary('+',v52,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v53,v52),ArcBinary('-',H.Lookup('VIDEO.clipN'),v56)),ArcBinary('-',v57,v56))));
        v54.V.Put(ArcBinary('+',v55,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v54,v55),ArcBinary('-',H.Lookup('VIDEO.clipN'),v56)),ArcBinary('-',v57,v56))));
        v57.V.Put(H.Lookup('VIDEO.clipN'));
      end;
      if ArcBinary('<',v56,H.Lookup('VIDEO.clipS')).V.Truth then begin
        v52.V.Put(ArcBinary('+',v52,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v53,v52),ArcBinary('-',H.Lookup('VIDEO.clipS'),v56)),ArcBinary('-',v57,v56))));
        v55.V.Put(ArcBinary('+',v55,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v54,v55),ArcBinary('-',H.Lookup('VIDEO.clipS'),v56)),ArcBinary('-',v57,v56))));
        v56.V.Put(H.Lookup('VIDEO.clipS'));
      end;
      if Bool(ArcBinary('<',v52,H.Lookup('VIDEO.clipW')).V.Truth and ArcBinary('<',v53,H.Lookup('VIDEO.clipW')).V.Truth).V.Truth then begin
        v52.V.Put(H.Lookup('VIDEO.clipW'));
        v53.V.Put(H.Lookup('VIDEO.clipW'));
      end
      else
      if ArcBinary('<',v52,H.Lookup('VIDEO.clipW')).V.Truth then begin
        v58.V.Put(ArcBinary('+',v56,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',H.Lookup('VIDEO.clipW'),v52),ArcBinary('-',v57,v56)),ArcBinary('-',v53,v52))));
        v59.V.Put(ArcBinary('+',v55,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v54,v55),ArcBinary('-',v58,v56)),ArcBinary('-',v57,v56))));
        p51([H.Lookup('VIDEO.clipW'),v53,v54,v59,v58,v57]);
        v59.V.Put(ArcBinary('+',v55,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v54,v55),ArcBinary('-',ArcBinary('-',v58,Num(1)),v56)),ArcBinary('-',v57,v56))));
        p51([H.Lookup('VIDEO.clipW'),H.Lookup('VIDEO.clipW'),v59,v55,v56,ArcBinary('-',v58,Num(1))]);
        Exit;
      end
      else
      if ArcBinary('<',v53,H.Lookup('VIDEO.clipW')).V.Truth then begin
        v58.V.Put(ArcBinary('+',v56,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',H.Lookup('VIDEO.clipW'),v52),ArcBinary('-',v57,v56)),ArcBinary('-',v53,v52))));
        v59.V.Put(ArcBinary('+',v55,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v54,v55),ArcBinary('-',v58,v56)),ArcBinary('-',v57,v56))));
        p51([v52,H.Lookup('VIDEO.clipW'),v59,v55,v56,v58]);
        v59.V.Put(ArcBinary('+',v55,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v54,v55),ArcBinary('-',ArcBinary('+',v58,Num(1)),v56)),ArcBinary('-',v57,v56))));
        p51([H.Lookup('VIDEO.clipW'),H.Lookup('VIDEO.clipW'),v54,v59,ArcBinary('+',v58,Num(1)),v57]);
        Exit;
      end;
      if Bool(ArcBinary('>',v54,H.Lookup('VIDEO.clipE')).V.Truth and ArcBinary('>',v55,H.Lookup('VIDEO.clipE')).V.Truth).V.Truth then begin
        v54.V.Put(H.Lookup('VIDEO.clipE'));
        v55.V.Put(H.Lookup('VIDEO.clipE'));
      end
      else
      if ArcBinary('>',v55,H.Lookup('VIDEO.clipE')).V.Truth then begin
        v58.V.Put(ArcBinary('+',v56,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',H.Lookup('VIDEO.clipW'),v55),ArcBinary('-',v57,v56)),ArcBinary('-',v54,v55))));
        v59.V.Put(ArcBinary('+',v52,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v53,v52),ArcBinary('-',v58,v56)),ArcBinary('-',v57,v56))));
        p51([v59,v53,v54,H.Lookup('VIDEO.clipE'),v58,v57]);
        v59.V.Put(ArcBinary('+',v52,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v53,v52),ArcBinary('-',ArcBinary('-',v58,Num(1)),v56)),ArcBinary('-',v57,v56))));
        p51([v52,v59,H.Lookup('VIDEO.clipE'),H.Lookup('VIDEO.clipE'),v56,ArcBinary('-',v58,Num(1))]);
        Exit;
      end
      else
      if ArcBinary('>',v54,H.Lookup('VIDEO.clipE')).V.Truth then begin
        v58.V.Put(ArcBinary('+',v56,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',H.Lookup('VIDEO.clipW'),v55),ArcBinary('-',v57,v56)),ArcBinary('-',v54,v55))));
        v59.V.Put(ArcBinary('+',v52,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v53,v52),ArcBinary('-',v58,v56)),ArcBinary('-',v57,v56))));
        p51([v52,v59,H.Lookup('VIDEO.clipE'),v55,v56,v58]);
        v59.V.Put(ArcBinary('+',v52,ArcBinary('DIV',ArcBinary('*',ArcBinary('-',v53,v52),ArcBinary('-',ArcBinary('+',v58,Num(1)),v56)),ArcBinary('-',v57,v56))));
        p51([v59,v53,H.Lookup('VIDEO.clipE'),H.Lookup('VIDEO.clipE'),ArcBinary('+',v58,Num(1)),v57]);
        Exit;
      end;
      if Bool(ArcBinary('=',v52,v53).V.Truth and ArcBinary('=',v54,v55).V.Truth).V.Truth then begin
        H.Call('TV.pos',[v52,v56]);
        H.Call('TV.rect',[v54,v57]);
        Exit;
      end;
      H.Call('TV.pos',[v52,v56]);
      H.Call('TV.rect_s',[v53,v57,v54,v57,v55,v56]);
    end;
    function p60(const A: array of ICell): ICell; { print }
    var
      v61: ICell;
      v62: ICell;
      v63: ICell;
      v64: ICell;
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v61:=A[0].V.Clone;
      v62:=A[1].V.Clone;
      v63:=A[2].V.Clone;
      v64:=A[3];
      v65:=ArcVector(Num(0),Num(83),Scalar('CHAR'));
      if Bool(ArcBinary('<',v61,Num(0)).V.Truth or ArcBinary('>',v61,Num(3)).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('Image.image0',[v65,v63,v64]);
      if ArcBinary('>',H.Call('Strings.Len',[v65]),ArcBinary('-',ArcBinary('DIV',H.Lookup('VIDEO.Dots'),H.Lookup('VIDEO.charszX')),v62)).V.Truth then begin
        H.Call('Strings.Truncate',[v65,ArcBinary('-',ArcBinary('DIV',H.Lookup('VIDEO.Dots'),H.Lookup('VIDEO.charszX')),v62)]);
      end;
      H.Call('TV.WriteString',[v61,v62,v65]);
    end;
    function p66(const A: array of ICell): ICell; { circ }
    var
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
    begin
      Result:=nil;
      CheckCount(A,3);
      v67:=A[0].V.Clone;
      v68:=A[1].V.Clone;
      v69:=A[2].V.Clone;
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v73:=Scalar('INTEGER');
      v74:=Scalar('INTEGER');
      v75:=Scalar('INTEGER');
      v76:=Scalar('INTEGER');
      v77:=Scalar('INTEGER');
      if ArcBinary('<=',v69,Num(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<=',v69,Num(2)).V.Truth then begin
        p37([v67,v68]);
        Exit;
      end;
      v73.V.Put(ArcBinary('*',H.Lookup('VIDEO.clipN'),Num(1024)));
      v74.V.Put(ArcBinary('*',H.Lookup('VIDEO.clipE'),Num(1024)));
      v72.V.Put(ArcBinary('*',H.Lookup('VIDEO.clipS'),Num(1024)));
      v75.V.Put(ArcBinary('*',H.Lookup('VIDEO.clipW'),Num(1024)));
      v70.V.Put(ArcBinary('*',v69,Num(1024)));
      v71.V.Put(ArcBinary('DIV',ArcBinary('*',v70,H.Lookup('VIDEO.dotszX')),H.Lookup('VIDEO.dotszY')));
      v76.V.Put(ArcBinary('*',v67,Num(1024)));
      v77.V.Put(ArcBinary('*',v68,Num(1024)));
      if Bool(Bool(Bool(ArcBinary('<=',v75,ArcBinary('-',v76,v70)).V.Truth and ArcBinary('<=',ArcBinary('+',v76,v70),v74).V.Truth).V.Truth and ArcBinary('<=',v72,ArcBinary('-',v77,v71)).V.Truth).V.Truth and ArcBinary('<=',ArcBinary('+',v77,v71),v73).V.Truth).V.Truth then begin
        H.Call('TV.pos',[v67,v68]);
        H.Call('TV.circ',[v69]);
      end;
    end;
    function p78(const A: array of ICell): ICell; { fill }
    var
      v79: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v79:=A[0].V.Clone;
      if Bool(ArcBinary('>=',v79,Num(0)).V.Truth and ArcBinary('<',v79,H.Lookup('VIDEO.Colors')).V.Truth).V.Truth then begin
        H.Call('TV.fill',[v79]);
      end
      else begin
        H.Call('TV.fill',[Num(0)]);
      end;
    end;
    function p80(const A: array of ICell): ICell; { rollN }
    var
      v81: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v81:=A[0].V.Clone;
      H.Call('TV.roll',[Num(0),v81]);
    end;
    function p82(const A: array of ICell): ICell; { rollE }
    var
      v83: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v83:=A[0].V.Clone;
      H.Call('TV.roll',[Num(1),v83]);
    end;
    function p84(const A: array of ICell): ICell; { rollS }
    var
      v85: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v85:=A[0].V.Clone;
      H.Call('TV.roll',[Num(2),v85]);
    end;
    function p86(const A: array of ICell): ICell; { rollW }
    var
      v87: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v87:=A[0].V.Clone;
      H.Call('TV.roll',[Num(3),v87]);
    end;
    function p88(const A: array of ICell): ICell; { cursor }
    var
      v89: ICell;
      v90: ICell;
      v91: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v89:=A[0].V.Clone;
      v90:=A[1].V.Clone;
      v91:=A[2].V.Clone;
      if Bool(Bool(Bool(ArcBinary('<',v89,H.Lookup('VIDEO.clipW')).V.Truth or ArcBinary('>',v89,H.Lookup('VIDEO.clipE')).V.Truth).V.Truth or ArcBinary('<',v90,H.Lookup('VIDEO.clipS')).V.Truth).V.Truth or ArcBinary('>',v90,H.Lookup('VIDEO.clipN')).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('TV.pos',[v89,v90]);
      H.Call('TV.cursor',[ArcBinary('MOD',v91,H.Lookup('VIDEO.Cursors'))]);
    end;
    function p92(const A: array of ICell): ICell; { start }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('TV.INIT',[]);
      p1([Num(0),Num(0),ArcBinary('-',H.Lookup('VIDEO.Dots'),Num(1)),ArcBinary('-',ArcBinary('-',H.Lookup('VIDEO.Lines'),Num(1)),ArcBinary('*',Num(4),H.Lookup('VIDEO.charszY')))]);
    end;
    function p93(const A: array of ICell): ICell; { finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('TV.FINISH',[]);
    end;
  begin
    Result:=nil;
    if Entry='setclip' then Exit(p1(Args));
    if Entry='color' then Exit(p8(Args));
    if Entry='mode' then Exit(p10(Args));
    if Entry='patt' then Exit(p12(Args));
    if Entry='vect' then Exit(p14(Args));
    if Entry='dot' then Exit(p37(Args));
    if Entry='frame' then Exit(p40(Args));
    if Entry='rect' then Exit(p45(Args));
    if Entry='trapez' then Exit(p51(Args));
    if Entry='print' then Exit(p60(Args));
    if Entry='circ' then Exit(p66(Args));
    if Entry='fill' then Exit(p78(Args));
    if Entry='rollN' then Exit(p80(Args));
    if Entry='rollE' then Exit(p82(Args));
    if Entry='rollS' then Exit(p84(Args));
    if Entry='rollW' then Exit(p86(Args));
    if Entry='cursor' then Exit(p88(Args));
    if Entry='start' then Exit(p92(Args));
    if Entry='finish' then Exit(p93(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Image.image0']);
  H.Require(['Misc.Max']);
  H.Require(['Misc.Min']);
  H.Require(['Strings.Len']);
  H.Require(['Strings.Truncate']);
  H.Require(['TV.FINISH']);
  H.Require(['TV.INIT']);
  H.Require(['TV.WriteString']);
  H.Require(['TV.circ']);
  H.Require(['TV.color']);
  H.Require(['TV.cursor']);
  H.Require(['TV.fill']);
  H.Require(['TV.mode']);
  H.Require(['TV.patt']);
  H.Require(['TV.pos']);
  H.Require(['TV.rect']);
  H.Require(['TV.rect_s']);
  H.Require(['TV.roll']);
  H.Require(['TV.vect']);
  H.Require(['VIDEO.Colors']);
  H.Require(['VIDEO.Cursors']);
  H.Require(['VIDEO.Dots']);
  H.Require(['VIDEO.Lines']);
  H.Require(['VIDEO.charszX']);
  H.Require(['VIDEO.charszY']);
  H.Require(['VIDEO.clipE']);
  H.Require(['VIDEO.clipN']);
  H.Require(['VIDEO.clipS']);
  H.Require(['VIDEO.clipW']);
  H.Require(['VIDEO.dotszX']);
  H.Require(['VIDEO.dotszY']);
  Result:=Main([]);
end;
end.

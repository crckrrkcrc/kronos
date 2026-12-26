unit bmpGrafic;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { bmpGrafic }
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
    v88: ICell;
    v89: ICell;
    v90: ICell;
    v91: ICell;
    v92: ICell;
    v207: ICell;
    v208: ICell;
    v209: ICell;
    v232: ICell;
    function p21(const A: array of ICell): ICell; { Tag }
    var
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0].V.Clone;
      Result:=H.Call('bmpGrafic.CODE.Tag.34c9222805',A);
    end;
    function p23(const A: array of ICell): ICell; { hline }
    var
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v34: ICell;
      function p27(const A: array of ICell): ICell; { bitmove }
      var
        v28: ICell;
        v29: ICell;
        v30: ICell;
        v31: ICell;
        v32: ICell;
        v33: ICell;
      begin
        Result:=nil;
        CheckCount(A,6);
        v28:=A[0].V.Clone;
        v29:=A[1].V.Clone;
        v30:=A[2].V.Clone;
        v31:=A[3].V.Clone;
        v32:=A[4].V.Clone;
        v33:=A[5].V.Clone;
        Result:=H.Call('bmpGrafic.CODE.bitmove.64c592bcc9',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v24:=A[0].V.Clone;
      v25:=A[1].V.Clone;
      v26:=A[2].V.Clone;
      v34:=Scalar('INTEGER');
      if ArcBinary('<',v25,Num(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('>=',v25,v17.V.Field('h')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('>',v24,v26).V.Truth then begin
        v34.V.Put(v26);
        v26.V.Put(v24);
        v24.V.Put(v34);
      end;
      if ArcBinary('<',v24,Num(0)).V.Truth then begin
        v24.V.Put(Num(0));
      end;
      if ArcBinary('>=',v26,v17.V.Field('w')).V.Truth then begin
        v26.V.Put(ArcBinary('-',v17.V.Field('w'),Num(1)));
      end;
      v34.V.Put(ArcBinary('+',ArcBinary('-',v26,v24),Num(1)));
      if ArcBinary('<=',v34,Num(0)).V.Truth then begin
        Exit;
      end;
      p27([Num(1),ArcBinary('+',v17.V.Field('base'),ArcBinary('*',v25,v17.V.Field('wpl'))),v24,v18.V.Deref.V.Item(ArcBinary('MOD',v25,Num(32)).V.N),v24,v34]);
    end;
    function p35(const A: array of ICell): ICell; { round }
    var
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v41: ICell;
      tmp42: ICell;
      function p39(const A: array of ICell): ICell; { crf }
      var
        v40: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v40:=A[0];
        Result:=H.Call('bmpGrafic.CODE.crf.731ee31c50',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v36:=A[0].V.Clone;
      v37:=A[1].V.Clone;
      v38:=A[2].V.Clone;
      v41:=ArcRecord(['x','y','co','xn','yn','do'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BOOLEAN')]);
      if Bool(Bool(Bool(ArcBinary('<',ArcBinary('+',v36,v38),Num(0)).V.Truth or ArcBinary('<',ArcBinary('+',v37,v38),Num(0)).V.Truth).V.Truth or ArcBinary('>=',ArcBinary('-',v36,v38),v17.V.Field('w')).V.Truth).V.Truth or ArcBinary('>=',ArcBinary('-',v37,v38),v17.V.Field('h')).V.Truth).V.Truth then begin
        Exit;
      end;
      tmp42:=v41;
      ArcField(H,[tmp42],'x','bmpGrafic.x').V.Put(v38);
      ArcField(H,[tmp42],'y','bmpGrafic.y').V.Put(Num(0));
      ArcField(H,[tmp42],'co','bmpGrafic.co').V.Put(ArcBinary('DIV',v38,Num(2)));
      p23([ArcBinary('-',v36,ArcField(H,[tmp42],'x','bmpGrafic.x')),ArcBinary('+',v37,ArcField(H,[tmp42],'y','bmpGrafic.y')),ArcBinary('+',v36,ArcField(H,[tmp42],'x','bmpGrafic.x'))]);
      while True do begin
        ExCheckpoint;
        p39([v41]);
        p23([ArcBinary('-',v36,ArcField(H,[tmp42],'x','bmpGrafic.x')),ArcBinary('+',v37,ArcField(H,[tmp42],'y','bmpGrafic.y')),ArcBinary('+',v36,ArcField(H,[tmp42],'x','bmpGrafic.x'))]);
        p23([ArcBinary('-',v36,ArcField(H,[tmp42],'x','bmpGrafic.x')),ArcBinary('-',v37,ArcField(H,[tmp42],'y','bmpGrafic.y')),ArcBinary('+',v36,ArcField(H,[tmp42],'x','bmpGrafic.x'))]);
        if ArcField(H,[tmp42],'do','bmpGrafic.do').V.Truth then begin
          if Bool(ArcBinary('#',ArcField(H,[tmp42],'xn','bmpGrafic.xn'),ArcField(H,[tmp42],'y','bmpGrafic.y')).V.Truth and ArcBinary('#',ArcField(H,[tmp42],'yn','bmpGrafic.yn'),ArcField(H,[tmp42],'x','bmpGrafic.x')).V.Truth).V.Truth then begin
            p23([ArcBinary('-',v36,ArcField(H,[tmp42],'yn','bmpGrafic.yn')),ArcBinary('+',v37,ArcField(H,[tmp42],'xn','bmpGrafic.xn')),ArcBinary('+',v36,ArcField(H,[tmp42],'yn','bmpGrafic.yn'))]);
            p23([ArcBinary('-',v36,ArcField(H,[tmp42],'yn','bmpGrafic.yn')),ArcBinary('-',v37,ArcField(H,[tmp42],'xn','bmpGrafic.xn')),ArcBinary('+',v36,ArcField(H,[tmp42],'yn','bmpGrafic.yn'))]);
          end;
        end;
        if ArcBinary('>=',ArcField(H,[tmp42],'y','bmpGrafic.y'),ArcField(H,[tmp42],'x','bmpGrafic.x')).V.Truth then begin
          Break;
        end;
      end;
    end;
    function p43(const A: array of ICell): ICell; { trian }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      tmp57: ICell;
      tmp58: ICell;
      tmp59: ICell;
      tmp60: ICell;
      function p50(const A: array of ICell): ICell; { trf }
      var
        v51: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v51:=A[0];
        Result:=H.Call('bmpGrafic.CODE.trf.b974bb7758',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,6);
      v44:=A[0].V.Clone;
      v45:=A[1].V.Clone;
      v46:=A[2].V.Clone;
      v47:=A[3].V.Clone;
      v48:=A[4].V.Clone;
      v49:=A[5].V.Clone;
      v52:=ArcRecord(['x','y','co','xn','yn','Dx','Dy','dx','dy','xl','Gx','case'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BOOLEAN'),Scalar('BOOLEAN')]);
      v53:=ArcRecord(['x','y','co','xn','yn','Dx','Dy','dx','dy','xl','Gx','case'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BOOLEAN'),Scalar('BOOLEAN')]);
      v54:=Scalar('INTEGER');
      v55:=Scalar('INTEGER');
      v56:=Scalar('INTEGER');
      if ArcBinary('<',v47,v45).V.Truth then begin
        v54.V.Put(v45);
        v55.V.Put(v44);
        v45.V.Put(v47);
        v44.V.Put(v46);
        v47.V.Put(v54);
        v46.V.Put(v55);
      end;
      if ArcBinary('<',v49,v45).V.Truth then begin
        v54.V.Put(v45);
        v55.V.Put(v44);
        v45.V.Put(v49);
        v44.V.Put(v48);
        v49.V.Put(v54);
        v48.V.Put(v55);
      end;
      if ArcBinary('>',ArcBinary('*',ArcBinary('-',v46,v44),ArcBinary('-',v49,v45)),ArcBinary('*',ArcBinary('-',v48,v44),ArcBinary('-',v47,v45))).V.Truth then begin
        v54.V.Put(v49);
        v55.V.Put(v48);
        v49.V.Put(v47);
        v48.V.Put(v46);
        v47.V.Put(v54);
        v46.V.Put(v55);
      end;
      if ArcBinary('<',v47,v49).V.Truth then begin
        v56.V.Put(v47);
      end
      else begin
        v56.V.Put(v49);
      end;
      tmp57:=v52;
      ArcField(H,[tmp57],'x','bmpGrafic.x').V.Put(v44);
      ArcField(H,[tmp57],'y','bmpGrafic.y').V.Put(v45);
      ArcField(H,[tmp57],'xn','bmpGrafic.xn').V.Put(ArcField(H,[tmp57],'x','bmpGrafic.x'));
      ArcField(H,[tmp57],'yn','bmpGrafic.yn').V.Put(ArcField(H,[tmp57],'y','bmpGrafic.y'));
      ArcField(H,[tmp57],'xl','bmpGrafic.xl').V.Put(v46);
      ArcField(H,[tmp57],'Dx','bmpGrafic.Dx').V.Put(ArcBinary('-',v46,v44));
      ArcField(H,[tmp57],'Dy','bmpGrafic.Dy').V.Put(ArcBinary('-',v47,v45));
      if ArcBinary('<',ArcField(H,[tmp57],'Dx','bmpGrafic.Dx'),Num(0)).V.Truth then begin
        ArcField(H,[tmp57],'Dx','bmpGrafic.Dx').V.Put(ArcUnary('-',ArcField(H,[tmp57],'Dx','bmpGrafic.Dx')));
        ArcField(H,[tmp57],'dx','bmpGrafic.dx').V.Put(ArcUnary('-',Num(1)));
        ArcField(H,[tmp57],'case','bmpGrafic.case').V.Put(Bool(True));
      end
      else begin
        ArcField(H,[tmp57],'dx','bmpGrafic.dx').V.Put(Num(1));
        ArcField(H,[tmp57],'case','bmpGrafic.case').V.Put(Bool(False));
      end;
      if ArcBinary('<',ArcField(H,[tmp57],'Dy','bmpGrafic.Dy'),Num(0)).V.Truth then begin
        ArcField(H,[tmp57],'Dy','bmpGrafic.Dy').V.Put(ArcUnary('-',ArcField(H,[tmp57],'Dy','bmpGrafic.Dy')));
        ArcField(H,[tmp57],'dy','bmpGrafic.dy').V.Put(ArcUnary('-',Num(1)));
      end
      else begin
        ArcField(H,[tmp57],'dy','bmpGrafic.dy').V.Put(Num(1));
      end;
      if ArcBinary('>=',ArcField(H,[tmp57],'Dx','bmpGrafic.Dx'),ArcField(H,[tmp57],'Dy','bmpGrafic.Dy')).V.Truth then begin
        ArcField(H,[tmp57],'Gx','bmpGrafic.Gx').V.Put(Bool(True));
        ArcField(H,[tmp57],'co','bmpGrafic.co').V.Put(ArcBinary('DIV',ArcField(H,[tmp57],'Dx','bmpGrafic.Dx'),Num(2)));
      end
      else begin
        ArcField(H,[tmp57],'Gx','bmpGrafic.Gx').V.Put(Bool(False));
        ArcField(H,[tmp57],'co','bmpGrafic.co').V.Put(ArcBinary('DIV',ArcField(H,[tmp57],'Dy','bmpGrafic.Dy'),Num(2)));
      end;
      tmp58:=v53;
      ArcField(H,[tmp58],'x','bmpGrafic.x').V.Put(v44);
      ArcField(H,[tmp58],'y','bmpGrafic.y').V.Put(v45);
      ArcField(H,[tmp58],'xn','bmpGrafic.xn').V.Put(ArcField(H,[tmp58],'x','bmpGrafic.x'));
      ArcField(H,[tmp58],'yn','bmpGrafic.yn').V.Put(ArcField(H,[tmp58],'y','bmpGrafic.y'));
      ArcField(H,[tmp58],'xl','bmpGrafic.xl').V.Put(v48);
      ArcField(H,[tmp58],'Dx','bmpGrafic.Dx').V.Put(ArcBinary('-',v48,v44));
      ArcField(H,[tmp58],'Dy','bmpGrafic.Dy').V.Put(ArcBinary('-',v49,v45));
      if ArcBinary('<',ArcField(H,[tmp58],'Dx','bmpGrafic.Dx'),Num(0)).V.Truth then begin
        ArcField(H,[tmp58],'Dx','bmpGrafic.Dx').V.Put(ArcUnary('-',ArcField(H,[tmp58],'Dx','bmpGrafic.Dx')));
        ArcField(H,[tmp58],'dx','bmpGrafic.dx').V.Put(ArcUnary('-',Num(1)));
        ArcField(H,[tmp58],'case','bmpGrafic.case').V.Put(Bool(False));
      end
      else begin
        ArcField(H,[tmp58],'dx','bmpGrafic.dx').V.Put(Num(1));
        ArcField(H,[tmp58],'case','bmpGrafic.case').V.Put(Bool(True));
      end;
      if ArcBinary('<',ArcField(H,[tmp58],'Dy','bmpGrafic.Dy'),Num(0)).V.Truth then begin
        ArcField(H,[tmp58],'Dy','bmpGrafic.Dy').V.Put(ArcUnary('-',ArcField(H,[tmp58],'Dy','bmpGrafic.Dy')));
        ArcField(H,[tmp58],'dy','bmpGrafic.dy').V.Put(ArcUnary('-',Num(1)));
      end
      else begin
        ArcField(H,[tmp58],'dy','bmpGrafic.dy').V.Put(Num(1));
      end;
      if ArcBinary('>=',ArcField(H,[tmp58],'Dx','bmpGrafic.Dx'),ArcField(H,[tmp58],'Dy','bmpGrafic.Dy')).V.Truth then begin
        ArcField(H,[tmp58],'Gx','bmpGrafic.Gx').V.Put(Bool(True));
        ArcField(H,[tmp58],'co','bmpGrafic.co').V.Put(ArcBinary('DIV',ArcField(H,[tmp58],'Dx','bmpGrafic.Dx'),Num(2)));
      end
      else begin
        ArcField(H,[tmp58],'Gx','bmpGrafic.Gx').V.Put(Bool(False));
        ArcField(H,[tmp58],'co','bmpGrafic.co').V.Put(ArcBinary('DIV',ArcField(H,[tmp58],'Dy','bmpGrafic.Dy'),Num(2)));
      end;
      while True do begin
        ExCheckpoint;
        if ArcBinary('<',v52.V.Field('dx'),Num(0)).V.Truth then begin
          p50([v52]);
        end;
        if ArcBinary('>',v53.V.Field('dx'),Num(0)).V.Truth then begin
          p50([v53]);
        end;
        p23([v52.V.Field('xn'),v52.V.Field('yn'),v53.V.Field('xn')]);
        if ArcBinary('=',v52.V.Field('yn'),v56).V.Truth then begin
          Break;
        end;
        if ArcBinary('>',v52.V.Field('dx'),Num(0)).V.Truth then begin
          p50([v52]);
        end;
        if ArcBinary('<',v53.V.Field('dx'),Num(0)).V.Truth then begin
          p50([v53]);
        end;
      end;
      if ArcBinary('=',v47,v49).V.Truth then begin
        Exit;
      end;
      if ArcBinary('=',v56,v47).V.Truth then begin
        v56.V.Put(v49);
        tmp59:=v52;
        ArcField(H,[tmp59],'x','bmpGrafic.x').V.Put(v46);
        ArcField(H,[tmp59],'y','bmpGrafic.y').V.Put(v47);
        ArcField(H,[tmp59],'xn','bmpGrafic.xn').V.Put(ArcField(H,[tmp59],'x','bmpGrafic.x'));
        ArcField(H,[tmp59],'yn','bmpGrafic.yn').V.Put(ArcField(H,[tmp59],'y','bmpGrafic.y'));
        ArcField(H,[tmp59],'xl','bmpGrafic.xl').V.Put(v48);
        ArcField(H,[tmp59],'Dx','bmpGrafic.Dx').V.Put(ArcBinary('-',v48,v46));
        ArcField(H,[tmp59],'Dy','bmpGrafic.Dy').V.Put(ArcBinary('-',v49,v47));
        if ArcBinary('<',ArcField(H,[tmp59],'Dx','bmpGrafic.Dx'),Num(0)).V.Truth then begin
          ArcField(H,[tmp59],'Dx','bmpGrafic.Dx').V.Put(ArcUnary('-',ArcField(H,[tmp59],'Dx','bmpGrafic.Dx')));
          ArcField(H,[tmp59],'dx','bmpGrafic.dx').V.Put(ArcUnary('-',Num(1)));
          ArcField(H,[tmp59],'case','bmpGrafic.case').V.Put(Bool(True));
        end
        else begin
          ArcField(H,[tmp59],'dx','bmpGrafic.dx').V.Put(Num(1));
          ArcField(H,[tmp59],'case','bmpGrafic.case').V.Put(Bool(False));
        end;
        if ArcBinary('<',ArcField(H,[tmp59],'Dy','bmpGrafic.Dy'),Num(0)).V.Truth then begin
          ArcField(H,[tmp59],'Dy','bmpGrafic.Dy').V.Put(ArcUnary('-',ArcField(H,[tmp59],'Dy','bmpGrafic.Dy')));
          ArcField(H,[tmp59],'dy','bmpGrafic.dy').V.Put(ArcUnary('-',Num(1)));
        end
        else begin
          ArcField(H,[tmp59],'dy','bmpGrafic.dy').V.Put(Num(1));
        end;
        if ArcBinary('>=',ArcField(H,[tmp59],'Dx','bmpGrafic.Dx'),ArcField(H,[tmp59],'Dy','bmpGrafic.Dy')).V.Truth then begin
          ArcField(H,[tmp59],'Gx','bmpGrafic.Gx').V.Put(Bool(True));
          ArcField(H,[tmp59],'co','bmpGrafic.co').V.Put(ArcBinary('DIV',ArcField(H,[tmp59],'Dx','bmpGrafic.Dx'),Num(2)));
        end
        else begin
          ArcField(H,[tmp59],'Gx','bmpGrafic.Gx').V.Put(Bool(False));
          ArcField(H,[tmp59],'co','bmpGrafic.co').V.Put(ArcBinary('DIV',ArcField(H,[tmp59],'Dy','bmpGrafic.Dy'),Num(2)));
        end;
        if ArcBinary('<',ArcField(H,[tmp59],'dx','bmpGrafic.dx'),Num(0)).V.Truth then begin
          p50([v52]);
        end;
      end
      else begin
        v56.V.Put(v47);
        tmp60:=v53;
        ArcField(H,[tmp60],'x','bmpGrafic.x').V.Put(v48);
        ArcField(H,[tmp60],'y','bmpGrafic.y').V.Put(v49);
        ArcField(H,[tmp60],'xn','bmpGrafic.xn').V.Put(ArcField(H,[tmp60],'x','bmpGrafic.x'));
        ArcField(H,[tmp60],'yn','bmpGrafic.yn').V.Put(ArcField(H,[tmp60],'y','bmpGrafic.y'));
        ArcField(H,[tmp60],'xl','bmpGrafic.xl').V.Put(v46);
        ArcField(H,[tmp60],'Dx','bmpGrafic.Dx').V.Put(ArcBinary('-',v46,v48));
        ArcField(H,[tmp60],'Dy','bmpGrafic.Dy').V.Put(ArcBinary('-',v47,v49));
        if ArcBinary('<',ArcField(H,[tmp60],'Dx','bmpGrafic.Dx'),Num(0)).V.Truth then begin
          ArcField(H,[tmp60],'Dx','bmpGrafic.Dx').V.Put(ArcUnary('-',ArcField(H,[tmp60],'Dx','bmpGrafic.Dx')));
          ArcField(H,[tmp60],'dx','bmpGrafic.dx').V.Put(ArcUnary('-',Num(1)));
          ArcField(H,[tmp60],'case','bmpGrafic.case').V.Put(Bool(False));
        end
        else begin
          ArcField(H,[tmp60],'dx','bmpGrafic.dx').V.Put(Num(1));
          ArcField(H,[tmp60],'case','bmpGrafic.case').V.Put(Bool(True));
        end;
        if ArcBinary('<',ArcField(H,[tmp60],'Dy','bmpGrafic.Dy'),Num(0)).V.Truth then begin
          ArcField(H,[tmp60],'Dy','bmpGrafic.Dy').V.Put(ArcUnary('-',ArcField(H,[tmp60],'Dy','bmpGrafic.Dy')));
          ArcField(H,[tmp60],'dy','bmpGrafic.dy').V.Put(ArcUnary('-',Num(1)));
        end
        else begin
          ArcField(H,[tmp60],'dy','bmpGrafic.dy').V.Put(Num(1));
        end;
        if ArcBinary('>=',ArcField(H,[tmp60],'Dx','bmpGrafic.Dx'),ArcField(H,[tmp60],'Dy','bmpGrafic.Dy')).V.Truth then begin
          ArcField(H,[tmp60],'Gx','bmpGrafic.Gx').V.Put(Bool(True));
          ArcField(H,[tmp60],'co','bmpGrafic.co').V.Put(ArcBinary('DIV',ArcField(H,[tmp60],'Dx','bmpGrafic.Dx'),Num(2)));
        end
        else begin
          ArcField(H,[tmp60],'Gx','bmpGrafic.Gx').V.Put(Bool(False));
          ArcField(H,[tmp60],'co','bmpGrafic.co').V.Put(ArcBinary('DIV',ArcField(H,[tmp60],'Dy','bmpGrafic.Dy'),Num(2)));
        end;
        if ArcBinary('>',ArcField(H,[tmp60],'dx','bmpGrafic.dx'),Num(0)).V.Truth then begin
          p50([v53]);
        end;
      end;
      repeat
        ExCheckpoint;
        p50([v52]);
        p50([v53]);
        p23([v52.V.Field('xn'),v52.V.Field('yn'),v53.V.Field('xn')]);
      until ArcBinary('=',v52.V.Field('yn'),v56).V.Truth;
    end;
    function p61(const A: array of ICell): ICell; { Sqrt }
    var
      v62: ICell;
      v63: ICell;
      v64: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v62:=A[0].V.Clone;
      v63:=Scalar('INTEGER');
      v64:=Scalar('INTEGER');
      if ArcBinary('<',v62,Num(2)).V.Truth then begin
        Exit(v62.V.Clone);
      end;
      v64.V.Put(Num(1));
      v63.V.Put(v62);
      repeat
        ExCheckpoint;
        v63.V.Put(ArcBinary('DIV',ArcBinary('+',v64,v63),Num(2)));
        v64.V.Put(ArcBinary('DIV',v62,v63));
      until ArcBinary('>=',v64,v63).V.Truth;
      Exit(v63.V.Clone);
    end;
    function p65(const A: array of ICell): ICell; { DrowSeg }
    var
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
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v66:=A[0].V.Clone;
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
      v77:=Scalar('INTEGER');
      v78:=Scalar('INTEGER');
      v79:=Scalar('INTEGER');
      v80:=Scalar('INTEGER');
      v81:=Scalar('INTEGER');
      v82:=Scalar('INTEGER');
      v83:=Scalar('INTEGER');
      v67.V.Put(H.Lookup('ModelMisc.X1'));
      v68.V.Put(H.Lookup('ModelMisc.X2'));
      v69.V.Put(H.Lookup('ModelMisc.Y1'));
      v70.V.Put(H.Lookup('ModelMisc.Y2'));
      v71.V.Put(H.Lookup('ModelMisc.Size'));
      if ArcBinary('<',v70,v69).V.Truth then begin
        v83.V.Put(v69);
        v82.V.Put(v67);
        v69.V.Put(v70);
        v67.V.Put(v68);
        v70.V.Put(v83);
        v68.V.Put(v82);
      end;
      if ArcBinary('=',v67,v68).V.Truth then begin
        v73.V.Put(Num(0));
        v72.V.Put(v71);
      end
      else
      if ArcBinary('=',v69,v70).V.Truth then begin
        v73.V.Put(v71);
        v72.V.Put(Num(0));
      end
      else begin
        v73.V.Put(p61([H.Call('bmpGrafic.TRUNC',[ArcBinary('/',ArcBinary('*',H.Call('bmpGrafic.FLOAT',[ArcBinary('*',v71,v71)]),H.Call('bmpGrafic.FLOAT',[ArcBinary('*',ArcBinary('-',v68,v67),ArcBinary('-',v68,v67))])),H.Call('bmpGrafic.FLOAT',[ArcBinary('+',ArcBinary('*',ArcBinary('-',v68,v67),ArcBinary('-',v68,v67)),ArcBinary('*',ArcBinary('-',v70,v69),ArcBinary('-',v70,v69)))]))])]));
        v72.V.Put(p61([H.Call('bmpGrafic.TRUNC',[ArcBinary('/',ArcBinary('*',H.Call('bmpGrafic.FLOAT',[ArcBinary('*',v71,v71)]),H.Call('bmpGrafic.FLOAT',[ArcBinary('*',ArcBinary('-',v70,v69),ArcBinary('-',v70,v69))])),H.Call('bmpGrafic.FLOAT',[ArcBinary('+',ArcBinary('*',ArcBinary('-',v68,v67),ArcBinary('-',v68,v67)),ArcBinary('*',ArcBinary('-',v70,v69),ArcBinary('-',v70,v69)))]))])]));
      end;
      v69.V.Put(ArcBinary('DIV',ArcBinary('+',v69,ArcBinary('DIV',v15,Num(2))),v15));
      v70.V.Put(ArcBinary('DIV',ArcBinary('+',v70,ArcBinary('DIV',v15,Num(2))),v15));
      v67.V.Put(ArcBinary('DIV',ArcBinary('+',v67,ArcBinary('DIV',v15,Num(2))),v15));
      v68.V.Put(ArcBinary('DIV',ArcBinary('+',v68,ArcBinary('DIV',v15,Num(2))),v15));
      v73.V.Put(ArcBinary('DIV',ArcBinary('+',v73,ArcBinary('DIV',v15,Num(2))),v15));
      v72.V.Put(ArcBinary('DIV',ArcBinary('+',v72,ArcBinary('DIV',v15,Num(2))),v15));
      v71.V.Put(ArcBinary('DIV',ArcBinary('+',v71,ArcBinary('DIV',v15,Num(2))),v15));
      if ArcBinary('>',v68,v67).V.Truth then begin
        v74.V.Put(ArcBinary('+',v69,v73));
        v75.V.Put(ArcBinary('+',v70,v73));
        v76.V.Put(ArcBinary('-',v69,v73));
        v77.V.Put(ArcBinary('-',v70,v73));
      end
      else begin
        v74.V.Put(ArcBinary('-',v69,v73));
        v75.V.Put(ArcBinary('-',v70,v73));
        v76.V.Put(ArcBinary('+',v69,v73));
        v77.V.Put(ArcBinary('+',v70,v73));
      end;
      v78.V.Put(ArcBinary('-',v67,v72));
      v79.V.Put(ArcBinary('-',v68,v72));
      v80.V.Put(ArcBinary('+',v67,v72));
      v81.V.Put(ArcBinary('+',v68,v72));
      if ArcUnary('NOT',ArcBinary('IN',v66,AddRange(Scalar('BITSET'),Num(0),Num(2)))).V.Truth then begin
        Exit;
      end;
      v18.V.Put(v19.V.Item(v66.V.N));
      v69.V.Put(ArcBinary('-',v69,v6));
      v70.V.Put(ArcBinary('-',v70,v6));
      v74.V.Put(ArcBinary('-',v74,v6));
      v76.V.Put(ArcBinary('-',v76,v6));
      v75.V.Put(ArcBinary('-',v75,v6));
      v77.V.Put(ArcBinary('-',v77,v6));
      p35([v67,v69,v71]);
      p35([v68,v70,v71]);
      p43([v79,v75,v81,v77,v78,v74]);
      p43([v80,v76,v81,v77,v78,v74]);
    end;
    function p84(const A: array of ICell): ICell; { DrowObj }
    var
      v85: ICell;
      v86: ICell;
      v87: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v85:=A[0].V.Clone;
      v86:=A[1].V.Clone;
      v87:=Scalar('INTEGER');
      if Bool(ArcBinary('=',p21([v85]),H.Lookup('bmpGrafic.signal')).V.Truth and H.Call('Pattern.Match',[v16,v85.V.Deref.V.Field('Name')]).V.Truth).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#115#92#114),v85.V.Deref.V.Field('Name')]);
        H.Call('ModelMisc.StartConductor',[v85,Bool(False)]);
        while ArcUnary('NOT',H.Lookup('ModelMisc.Empty')).V.Truth do begin
          ExCheckpoint;
          p65([ArcBinary('-',CastTo(Scalar('INTEGER'),H.Lookup('ModelMisc.Layer')),Num(1))]);
          H.Call('ModelMisc.NextConductor',[]);
        end;
        H.Call('Terminal.ClearLine',[]);
      end;
    end;
    function p93(const A: array of ICell): ICell; { WrBuf }
    var
      v94: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v94:=Scalar('INTEGER');
      if ArcBinary('>',v90,Num(0)).V.Truth then begin
        H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v89,ArcBinary('+',Num(1),v91),Builtin('ADR',[v92]),Num(4096)]),v88]);
        v90.V.Put(Num(0));
        Builtin('INC',[v91]);
      end;
    end;
    function p95(const A: array of ICell): ICell; { PutW }
    var
      v96: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v96:=A[0].V.Clone;
      if ArcBinary('>=',v90,Num(1024)).V.Truth then begin
        p93([]);
      end;
      v92.V.Item(v90.V.N).V.Put(v96);
      Builtin('INC',[v90]);
    end;
    function p97(const A: array of ICell): ICell; { move }
    var
      v98: ICell;
      v99: ICell;
      v100: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v98:=A[0].V.Clone;
      v99:=A[1].V.Clone;
      v100:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p101(const A: array of ICell): ICell; { WriteWindow }
    var
      v102: ICell;
      v103: ICell;
      v104: ICell;
      tmp105: ICell;
      tmp106: Integer;
      tmp107: Integer;
      tmp108: Integer;
      tmp109: Integer;
      tmp110: Integer;
      tmp111: Integer;
      tmp112: Integer;
      tmp113: Integer;
      tmp114: ICell;
      tmp115: Integer;
      tmp116: Integer;
      tmp117: Integer;
      tmp118: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v102:=ArcRecord(['sz','w','e','s','n'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
      v103:=Scalar('INTEGER');
      v104:=Scalar('INTEGER');
      if ArcBinary('=',v20,Num(0)).V.Truth then begin
        H.Call('Image.image0',[v88,TextValue(#37#115#46#98#109#112),v12.V.Deref.V.Field('Name')]);
        tmp105:=v102;
        ArcField(H,[tmp105],'sz','bmpGrafic.sz').V.Put(v2);
        ArcField(H,[tmp105],'w','bmpGrafic.w').V.Put(v4);
        ArcField(H,[tmp105],'e','bmpGrafic.e').V.Put(v5);
        ArcField(H,[tmp105],'s','bmpGrafic.s').V.Put(v6);
        ArcField(H,[tmp105],'n','bmpGrafic.n').V.Put(v7);
        H.Call('Terminal.print',[TextValue(#87#105#110#100#111#119#78#32#37#100#92#110),v7]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Create',[v89]),v88]);
        H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v89,Num(0),Builtin('ADR',[v102]),ArcBinary('*',Builtin('SIZE',[v102]),Num(4))]),v88]);
        v103.V.Put(Num(0));
        tmp106 := ArcBinary('-',v10,Num(1)).V.N;
        tmp107 := Num(1).V.N;
        while InLoop(v103,tmp106,tmp107) do begin
          ExCheckpoint;
          v104.V.Put(Num(0));
          tmp108 := ArcBinary('-',v17.V.Field('wpl'),Num(1)).V.N;
          tmp109 := Num(1).V.N;
          while InLoop(v104,tmp108,tmp109) do begin
            ExCheckpoint;
            p95([v1.V.Deref.V.Item(ArcBinary('+',ArcBinary('*',v103,v17.V.Field('wpl')),v104).V.N)]);
            Advance(v104,tmp109);
          end;
          Advance(v103,tmp107);
        end;
      end
      else
      if ArcBinary('=',v20,Num(1)).V.Truth then begin
        v103.V.Put(Num(0));
        tmp110 := ArcBinary('-',v11,Num(1)).V.N;
        tmp111 := Num(1).V.N;
        while InLoop(v103,tmp110,tmp111) do begin
          ExCheckpoint;
          v104.V.Put(Num(0));
          tmp112 := ArcBinary('-',v17.V.Field('wpl'),Num(1)).V.N;
          tmp113 := Num(1).V.N;
          while InLoop(v104,tmp112,tmp113) do begin
            ExCheckpoint;
            p95([v1.V.Deref.V.Item(ArcBinary('+',ArcBinary('*',v103,v17.V.Field('wpl')),v104).V.N)]);
            Advance(v104,tmp113);
          end;
          Advance(v103,tmp111);
        end;
        p93([]);
        H.Call('BIO.SetEof',[v89,ArcBinary('+',Num(4096),ArcBinary('*',v2,Num(4)))]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Link',[H.Call('BIO.CD',[]),v88,v89]),v88]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v89]),v88]);
      end
      else begin
        H.Call('Image.image0',[v88,TextValue(#37#115#46#98#109#112),v12.V.Deref.V.Field('Name')]);
        tmp114:=v102;
        ArcField(H,[tmp114],'sz','bmpGrafic.sz').V.Put(v2);
        ArcField(H,[tmp114],'w','bmpGrafic.w').V.Put(v4);
        ArcField(H,[tmp114],'e','bmpGrafic.e').V.Put(v5);
        ArcField(H,[tmp114],'s','bmpGrafic.s').V.Put(v6);
        ArcField(H,[tmp114],'n','bmpGrafic.n').V.Put(v7);
        H.Call('Terminal.print',[TextValue(#87#105#110#100#111#119#78#32#37#100#92#110),v7]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Create',[v89]),v88]);
        H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v89,Num(0),Builtin('ADR',[v102]),ArcBinary('*',Builtin('SIZE',[v102]),Num(4))]),v88]);
        v103.V.Put(Num(0));
        tmp115 := ArcBinary('-',v9,Num(1)).V.N;
        tmp116 := Num(1).V.N;
        while InLoop(v103,tmp115,tmp116) do begin
          ExCheckpoint;
          v104.V.Put(Num(0));
          tmp117 := ArcBinary('-',v17.V.Field('wpl'),Num(1)).V.N;
          tmp118 := Num(1).V.N;
          while InLoop(v104,tmp117,tmp118) do begin
            ExCheckpoint;
            p95([v1.V.Deref.V.Item(ArcBinary('+',ArcBinary('*',v103,v17.V.Field('wpl')),v104).V.N)]);
            Advance(v104,tmp118);
          end;
          Advance(v103,tmp116);
        end;
        p93([]);
        H.Call('BIO.SetEof',[v89,ArcBinary('+',Num(4096),ArcBinary('*',v2,Num(4)))]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Link',[H.Call('BIO.CD',[]),v88,v89]),v88]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v89]),v88]);
      end;
    end;
    function p119(const A: array of ICell): ICell; { Drow }
    var
      v120: ICell;
      v121: ICell;
      tmp122: Integer;
      tmp123: Integer;
      tmp124: Integer;
      tmp125: Integer;
      tmp126: Integer;
      tmp127: Integer;
      tmp128: Integer;
      tmp129: Integer;
      tmp130: Integer;
      tmp131: Integer;
      tmp132: Integer;
      tmp133: Integer;
      tmp134: Integer;
      tmp135: Integer;
      tmp136: Integer;
      tmp137: Integer;
      tmp138: Integer;
      tmp139: Integer;
      tmp140: Integer;
      tmp141: Integer;
      tmp142: Integer;
      tmp143: Integer;
      tmp144: ICell;
      tmp145: Integer;
      tmp146: Integer;
      tmp147: Integer;
      tmp148: Integer;
      tmp149: Integer;
      tmp150: Integer;
      tmp151: Integer;
      tmp152: Integer;
      tmp153: Integer;
      tmp154: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v120:=Scalar('INTEGER');
      v121:=Scalar('INTEGER');
      v2.V.Put(ArcBinary('*',ArcBinary('DIV',ArcBinary('+',v8,Num(31)),Num(32)),v9));
      H.Call('Terminal.print',[TextValue(#87#115#122#32#37#100#92#110),v2]);
      v10.V.Put(ArcBinary('DIV',ArcBinary('+',v9,Num(1)),Num(2)));
      v11.V.Put(ArcBinary('-',v9,v10));
      v3.V.Put(ArcBinary('*',ArcBinary('DIV',ArcBinary('+',v8,Num(31)),Num(32)),v10));
      H.Call('cdsHeap.Allocate',[v1,v3]);
      v17.V.Field('h').V.Put(v10);
      v17.V.Field('w').V.Put(v8);
      v17.V.Field('wpl').V.Put(ArcBinary('DIV',ArcBinary('+',v17.V.Field('w'),Num(31)),Num(32)));
      v17.V.Field('base').V.Put(v1);
      v17.V.Field('patt').V.Put(AddRange(Scalar('BITSET'),Num(0),Num(31)));
      v120.V.Put(Num(0));
      tmp122 := Builtin('HIGH',[v19]).V.N;
      tmp123 := Num(1).V.N;
      while InLoop(v120,tmp122,tmp123) do begin
        ExCheckpoint;
        H.Call('cdsHeap.Allocate',[v19.V.Item(v120.V.N),Builtin('SIZE',[v19.V.Item(v120.V.N).V.Deref])]);
        Advance(v120,tmp123);
      end;
      v120.V.Put(Num(0));
      tmp124 := Builtin('HIGH',[v19]).V.N;
      tmp125 := Num(1).V.N;
      while InLoop(v120,tmp124,tmp125) do begin
        ExCheckpoint;
        v121.V.Put(Num(0));
        tmp126 := Num(31).V.N;
        tmp127 := Num(1).V.N;
        while InLoop(v121,tmp126,tmp127) do begin
          ExCheckpoint;
          H.Call('cdsHeap.Allocate',[v19.V.Item(v120.V.N).V.Deref.V.Item(v121.V.N),v17.V.Field('wpl')]);
          Advance(v121,tmp127);
        end;
        Advance(v120,tmp125);
      end;
      StoreValue(v19.V.Item(Num(0).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N),AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(7),nil),Num(9),nil),Num(11),nil),Num(13),nil),Num(15),nil),Num(17),nil),Num(19),nil),Num(21),nil),Num(23),nil),Num(25),nil),Num(27),nil),Num(29),nil),Num(31),nil));
      StoreValue(v19.V.Item(Num(0).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N),ArcBinary('<<',v19.V.Item(Num(0).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N),Num(1)));
      StoreValue(v19.V.Item(Num(0).V.N).V.Deref.V.Item(Num(0).V.N).V.Deref.V.Item(Num(0).V.N),Scalar('BITSET'));
      v120.V.Put(Num(1));
      tmp128 := ArcBinary('-',v17.V.Field('wpl'),Num(1)).V.N;
      tmp129 := Num(1).V.N;
      while InLoop(v120,tmp128,tmp129) do begin
        ExCheckpoint;
        StoreValue(v19.V.Item(Num(0).V.N).V.Deref.V.Item(Num(0).V.N).V.Deref.V.Item(v120.V.N),v19.V.Item(Num(0).V.N).V.Deref.V.Item(Num(0).V.N).V.Deref.V.Item(Num(0).V.N));
        StoreValue(v19.V.Item(Num(0).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(v120.V.N),v19.V.Item(Num(0).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N));
        Advance(v120,tmp129);
      end;
      v120.V.Put(Num(2));
      tmp130 := Num(31).V.N;
      tmp131 := Num(1).V.N;
      while InLoop(v120,tmp130,tmp131) do begin
        ExCheckpoint;
        v121.V.Put(Num(0));
        tmp132 := ArcBinary('-',v17.V.Field('wpl'),Num(1)).V.N;
        tmp133 := Num(1).V.N;
        while InLoop(v121,tmp132,tmp133) do begin
          ExCheckpoint;
          StoreValue(v19.V.Item(Num(0).V.N).V.Deref.V.Item(v120.V.N).V.Deref.V.Item(v121.V.N),v19.V.Item(Num(0).V.N).V.Deref.V.Item(ArcBinary('MOD',v120,Num(2)).V.N).V.Deref.V.Item(v121.V.N));
          Advance(v121,tmp133);
        end;
        Advance(v120,tmp131);
      end;
      StoreValue(v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N).V.Deref.V.Item(Num(0).V.N),AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(4),nil),Num(8),nil),Num(12),nil),Num(16),nil),Num(20),nil),Num(24),nil),Num(28),nil));
      StoreValue(v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(2).V.N).V.Deref.V.Item(Num(0).V.N),ArcBinary('>>',v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N).V.Deref.V.Item(Num(0).V.N),Num(2)));
      StoreValue(v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N),ArcBinary('>>',v19.V.Item(Num(0).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N),Num(1)));
      StoreValue(v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(3).V.N).V.Deref.V.Item(Num(0).V.N),v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N));
      v120.V.Put(Num(1));
      tmp134 := ArcBinary('-',v17.V.Field('wpl'),Num(1)).V.N;
      tmp135 := Num(1).V.N;
      while InLoop(v120,tmp134,tmp135) do begin
        ExCheckpoint;
        StoreValue(v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N).V.Deref.V.Item(v120.V.N),v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N).V.Deref.V.Item(Num(0).V.N));
        StoreValue(v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(2).V.N).V.Deref.V.Item(v120.V.N),v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(2).V.N).V.Deref.V.Item(Num(0).V.N));
        StoreValue(v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(v120.V.N),v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(1).V.N).V.Deref.V.Item(Num(0).V.N));
        StoreValue(v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(3).V.N).V.Deref.V.Item(v120.V.N),v19.V.Item(Num(1).V.N).V.Deref.V.Item(Num(3).V.N).V.Deref.V.Item(Num(0).V.N));
        Advance(v120,tmp135);
      end;
      v120.V.Put(Num(4));
      tmp136 := Num(31).V.N;
      tmp137 := Num(1).V.N;
      while InLoop(v120,tmp136,tmp137) do begin
        ExCheckpoint;
        v121.V.Put(Num(0));
        tmp138 := ArcBinary('-',v17.V.Field('wpl'),Num(1)).V.N;
        tmp139 := Num(1).V.N;
        while InLoop(v121,tmp138,tmp139) do begin
          ExCheckpoint;
          StoreValue(v19.V.Item(Num(1).V.N).V.Deref.V.Item(v120.V.N).V.Deref.V.Item(v121.V.N),v19.V.Item(Num(1).V.N).V.Deref.V.Item(ArcBinary('MOD',v120,Num(4)).V.N).V.Deref.V.Item(v121.V.N));
          Advance(v121,tmp139);
        end;
        Advance(v120,tmp137);
      end;
      v120.V.Put(Num(0));
      tmp140 := Num(31).V.N;
      tmp141 := Num(1).V.N;
      while InLoop(v120,tmp140,tmp141) do begin
        ExCheckpoint;
        v121.V.Put(Num(0));
        tmp142 := ArcBinary('-',v17.V.Field('wpl'),Num(1)).V.N;
        tmp143 := Num(1).V.N;
        while InLoop(v121,tmp142,tmp143) do begin
          ExCheckpoint;
          StoreValue(v19.V.Item(Num(2).V.N).V.Deref.V.Item(v120.V.N).V.Deref.V.Item(v121.V.N),AddRange(Scalar('BITSET'),Num(0),Num(31)));
          Advance(v121,tmp143);
        end;
        Advance(v120,tmp141);
      end;
      tmp144:=Num(0);
      tmp144.V.Put(Num(0));
      tmp145 := Num(1).V.N;
      tmp146 := Num(1).V.N;
      while InLoop(tmp144,tmp145,tmp146) do begin
        ExCheckpoint;
        v20.V.Put(tmp144);
        H.Call('Terminal.print',[TextValue(#112#97#115#115#32#37#100#92#110),v20]);
        v120.V.Put(Num(0));
        tmp147 := ArcBinary('-',v3,Num(1)).V.N;
        tmp148 := Num(1).V.N;
        while InLoop(v120,tmp147,tmp148) do begin
          ExCheckpoint;
          StoreValue(v1.V.Deref.V.Item(v120.V.N),Scalar('BITSET'));
          Advance(v120,tmp148);
        end;
        if ArcBinary('=',v20,Num(1)).V.Truth then begin
          v17.V.Field('h').V.Put(v11);
          v6.V.Put(v10);
        end;
        H.Call('Model.Iterate',[v12.V.Deref.V.Field('All'),Callback(@p84),Num(0)]);
        p101([]);
        Advance(tmp144,tmp146);
      end;
      H.Call('cdsHeap.Deallocate',[v1,v3]);
      v120.V.Put(Num(0));
      tmp149 := Builtin('HIGH',[v19]).V.N;
      tmp150 := Num(1).V.N;
      while InLoop(v120,tmp149,tmp150) do begin
        ExCheckpoint;
        v121.V.Put(Num(0));
        tmp151 := Num(31).V.N;
        tmp152 := Num(1).V.N;
        while InLoop(v121,tmp151,tmp152) do begin
          ExCheckpoint;
          H.Call('cdsHeap.Deallocate',[v19.V.Item(v120.V.N).V.Deref.V.Item(v121.V.N),ArcBinary('DIV',ArcBinary('+',v8,Num(31)),Num(32))]);
          Advance(v121,tmp152);
        end;
        Advance(v120,tmp150);
      end;
      v120.V.Put(Num(0));
      tmp153 := Builtin('HIGH',[v19]).V.N;
      tmp154 := Num(1).V.N;
      while InLoop(v120,tmp153,tmp154) do begin
        ExCheckpoint;
        H.Call('cdsHeap.Deallocate',[v19.V.Item(v120.V.N),Builtin('SIZE',[v19.V.Item(v120.V.N).V.Deref])]);
        Advance(v120,tmp154);
      end;
    end;
    function p155(const A: array of ICell): ICell; { Print }
    var
      v156: ICell;
      v157: ICell;
      v158: ICell;
      v159: ICell;
      v160: ICell;
      v161: ICell;
      v162: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v156:=A[0].V.Clone;
      v157:=A[1].V.Clone;
      v158:=A[2].V.Clone;
      v159:=Scalar('INTEGER');
      v160:=Scalar('INTEGER');
      v161:=Scalar('INTEGER');
      v162:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v12.V.Put(v156);
      v15.V.Put(v157);
      v159.V.Put(ArcBinary('DIV',ArcBinary('+',v156.V.Deref.V.Field('ctX'),ArcBinary('DIV',v15,Num(2))),v15));
      v160.V.Put(ArcBinary('DIV',ArcBinary('+',v156.V.Deref.V.Field('ctY'),ArcBinary('DIV',v15,Num(2))),v15));
      v6.V.Put(Num(0));
      v7.V.Put(ArcBinary('-',v160,Num(1)));
      v4.V.Put(Num(0));
      v5.V.Put(ArcBinary('-',v159,Num(1)));
      v8.V.Put(ArcBinary('+',ArcBinary('-',v5,v4),Num(1)));
      v9.V.Put(ArcBinary('+',ArcBinary('-',v7,v6),Num(1)));
      H.Call('Strings.Str1',[v16,v158]);
      p119([]);
    end;
    function p163(const A: array of ICell): ICell; { PrintPins }
    var
      v164: ICell;
      v165: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v164:=A[0].V.Clone;
      v165:=A[1].V.Clone;
    end;
    function p166(const A: array of ICell): ICell; { Vector }
    var
      v167: ICell;
      v168: ICell;
      v169: ICell;
      v170: ICell;
      v171: ICell;
      v172: ICell;
      v173: ICell;
      v174: ICell;
      v175: ICell;
      v176: ICell;
      v177: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v167:=A[0].V.Clone;
      v168:=A[1].V.Clone;
      v169:=A[2].V.Clone;
      v170:=A[3].V.Clone;
      v171:=Scalar('INTEGER');
      v172:=Scalar('INTEGER');
      v173:=Scalar('INTEGER');
      v174:=Scalar('INTEGER');
      v175:=Scalar('INTEGER');
      v176:=Scalar('INTEGER');
      v177:=Scalar('INTEGER');
      if ArcBinary('=',v167,v169).V.Truth then begin
        while True do begin
          ExCheckpoint;
          v14.V.Invoke([v167,v168]);
          if ArcBinary('=',v170,v168).V.Truth then begin
            Exit;
          end;
          if ArcBinary('<',v170,v168).V.Truth then begin
            Builtin('DEC',[v168]);
          end
          else begin
            Builtin('INC',[v168]);
          end;
        end;
      end;
      if ArcBinary('=',v168,v170).V.Truth then begin
        while True do begin
          ExCheckpoint;
          v14.V.Invoke([v167,v168]);
          if ArcBinary('=',v169,v167).V.Truth then begin
            Exit;
          end;
          if ArcBinary('<',v169,v167).V.Truth then begin
            Builtin('DEC',[v167]);
          end
          else begin
            Builtin('INC',[v167]);
          end;
        end;
      end;
      v171.V.Put(ArcBinary('-',v169,v167));
      v172.V.Put(ArcBinary('-',v170,v168));
      v175.V.Put(Builtin('ABS',[v171]));
      v176.V.Put(Builtin('ABS',[v172]));
      v173.V.Put(ArcBinary('DIV',v175,Num(2)));
      v174.V.Put(ArcBinary('DIV',v176,Num(2)));
      if ArcBinary('>',v171,v172).V.Truth then begin
        while True do begin
          ExCheckpoint;
          v14.V.Invoke([v167,v168]);
          if ArcBinary('=',v167,v169).V.Truth then begin
            v14.V.Invoke([v169,v170]);
            Exit;
          end;
          if ArcBinary('>',v171,Num(0)).V.Truth then begin
            Builtin('INC',[v167]);
          end
          else begin
            Builtin('DEC',[v167]);
          end;
          Builtin('INC',[v174,v176]);
          if ArcBinary('>=',v174,v175).V.Truth then begin
            Builtin('DEC',[v174,v175]);
            if ArcBinary('>',v172,Num(0)).V.Truth then begin
              Builtin('INC',[v168]);
            end
            else begin
              Builtin('DEC',[v168]);
            end;
          end;
        end;
      end
      else begin
        while True do begin
          ExCheckpoint;
          v14.V.Invoke([v167,v168]);
          if ArcBinary('=',v168,v170).V.Truth then begin
            v14.V.Invoke([v169,v170]);
            Exit;
          end;
          if ArcBinary('>',v172,Num(0)).V.Truth then begin
            Builtin('INC',[v168]);
          end
          else begin
            Builtin('DEC',[v168]);
          end;
          Builtin('INC',[v173,v175]);
          if ArcBinary('>=',v173,v176).V.Truth then begin
            Builtin('DEC',[v173,v176]);
            if ArcBinary('>',v171,Num(0)).V.Truth then begin
              Builtin('INC',[v167]);
            end
            else begin
              Builtin('DEC',[v167]);
            end;
          end;
        end;
      end;
    end;
    function p178(const A: array of ICell): ICell; { Char }
    var
      v179: ICell;
      v180: ICell;
      v181: ICell;
      v182: ICell;
      v183: ICell;
      v184: ICell;
      v185: ICell;
      v186: ICell;
      tmp187: Integer;
      tmp188: Integer;
      tmp189: Integer;
      tmp190: Integer;
      tmp191: Integer;
      tmp192: Integer;
      tmp193: Integer;
      tmp194: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v179:=A[0].V.Clone;
      v180:=A[1].V.Clone;
      v181:=A[2].V.Clone;
      v182:=A[3].V.Clone;
      v183:=Scalar('INTEGER');
      v184:=Scalar('INTEGER');
      v185:=Scalar('INTEGER');
      v186:=Scalar('INTEGER');
      v183.V.Put(Num(0));
      tmp187 := Num(11).V.N;
      tmp188 := Num(1).V.N;
      while InLoop(v183,tmp187,tmp188) do begin
        ExCheckpoint;
        v184.V.Put(Num(0));
        tmp189 := Num(7).V.N;
        tmp190 := Num(1).V.N;
        while InLoop(v184,tmp189,tmp190) do begin
          ExCheckpoint;
          if ArcBinary('IN',v184,CastTo(Scalar('BITSET'),v13.V.Item(v182.V.N).V.Item(v183.V.N))).V.Truth then begin
            v185.V.Put(Num(0));
            tmp191 := ArcBinary('-',v181,Num(1)).V.N;
            tmp192 := Num(1).V.N;
            while InLoop(v185,tmp191,tmp192) do begin
              ExCheckpoint;
              v186.V.Put(Num(0));
              tmp193 := ArcBinary('-',v181,Num(1)).V.N;
              tmp194 := Num(1).V.N;
              while InLoop(v186,tmp193,tmp194) do begin
                ExCheckpoint;
                v14.V.Invoke([ArcBinary('+',ArcBinary('+',v179,ArcBinary('*',v184,v181)),v186),ArcBinary('+',ArcBinary('+',v180,ArcBinary('*',ArcBinary('-',Num(11),v183),v181)),v185)]);
                Advance(v186,tmp194);
              end;
              Advance(v185,tmp192);
            end;
          end;
          Advance(v184,tmp190);
        end;
        Advance(v183,tmp188);
      end;
    end;
    function p195(const A: array of ICell): ICell; { Text }
    var
      v196: ICell;
      v197: ICell;
      v198: ICell;
      v199: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v196:=A[0].V.Clone;
      v197:=A[1].V.Clone;
      v198:=A[2].V.Clone;
      v199:=Scalar('INTEGER');
      v199.V.Put(Num(0));
      while Bool(ArcBinary('<=',v199,Builtin('HIGH',[v198])).V.Truth and ArcBinary('#',v198.V.Item(v199.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        p178([v196,v197,Num(2),v198.V.Item(v199.V.N)]);
        Builtin('INC',[v196,Num(20)]);
        Builtin('INC',[v199]);
      end;
    end;
    function p200(const A: array of ICell): ICell; { DrowChipPin }
    var
      v201: ICell;
      v202: ICell;
      v203: ICell;
      v204: ICell;
      v205: ICell;
      v206: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v201:=A[0].V.Clone;
      v202:=A[1].V.Clone;
      v203:=H.NewValue('Model.Object');
      v204:=H.NewValue('Model.Object');
      v205:=Scalar('INTEGER');
      v206:=Scalar('INTEGER');
      v203.V.Put(v201.V.Deref.V.Field('Chip'));
      v203.V.Put(v203.V.Deref.V.Field('ChipType'));
      v204.V.Put(H.Call('Model.Lget',[v203.V.Deref.V.Field('ExternalPins'),v201.V.Deref.V.Field('No')]));
      v205.V.Put(ArcBinary('DIV',v204.V.Deref.V.Field('PinX'),v15));
      v206.V.Put(ArcBinary('DIV',v204.V.Deref.V.Field('PinY'),v15));
      p166([ArcBinary('-',v205,Num(8)),ArcBinary('-',v206,Num(8)),ArcBinary('+',v205,Num(8)),ArcBinary('-',v206,Num(8))]);
      p166([ArcBinary('+',v205,Num(8)),ArcBinary('-',v206,Num(8)),ArcBinary('+',v205,Num(8)),ArcBinary('+',v206,Num(8))]);
      p166([ArcBinary('+',v205,Num(8)),ArcBinary('+',v206,Num(8)),ArcBinary('-',v205,Num(8)),ArcBinary('+',v206,Num(8))]);
      p166([ArcBinary('-',v205,Num(8)),ArcBinary('+',v206,Num(8)),ArcBinary('-',v205,Num(8)),ArcBinary('-',v206,Num(8))]);
      if ArcBinary('=',v201.V.Deref.V.Field('No'),Num(0)).V.Truth then begin
        p166([ArcBinary('-',v205,Num(8)),ArcBinary('-',v206,Num(8)),ArcBinary('+',v205,Num(8)),ArcBinary('+',v206,Num(8))]);
        p166([ArcBinary('-',v205,Num(8)),ArcBinary('+',v206,Num(8)),ArcBinary('+',v205,Num(8)),ArcBinary('-',v206,Num(8))]);
      end;
    end;
    function p210(const A: array of ICell): ICell; { Point }
    var
      v211: ICell;
      v212: ICell;
      v213: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v211:=A[0].V.Clone;
      v212:=A[1].V.Clone;
      v213:=Scalar('INTEGER');
      if CastTo(Scalar('BOOLEAN'),ArcBinary('*',ArcBinary('*',ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>=',v211,v4)),CastTo(Scalar('BITSET'),ArcBinary('<=',v211,v5))),CastTo(Scalar('BITSET'),ArcBinary('>=',v212,v6))),CastTo(Scalar('BITSET'),ArcBinary('<=',v212,v7)))).V.Truth then begin
        v212.V.Put(ArcBinary('-',v212,v6));
        v211.V.Put(ArcBinary('-',v211,v4));
        Builtin('INCL',[v1.V.Deref.V.Item(ArcBinary('+',ArcBinary('*',v212,v17.V.Field('wpl')),ArcBinary('DIV',v211,Num(32))).V.N),ArcBinary('MOD',v211,Num(32))]);
      end;
    end;
    function p214(const A: array of ICell): ICell; { chPoint }
    var
      v215: ICell;
      v216: ICell;
      v217: ICell;
      v218: ICell;
      tmp219: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v215:=A[0].V.Clone;
      v216:=A[1].V.Clone;
      v217:=Scalar('INTEGER');
      v218:=Scalar('INTEGER');
      tmp219 := ArcBinary('MOD',v209,Num(4)).V.Clone;
      if Matches(tmp219,Num(0),nil) then begin
        v217.V.Put(ArcBinary('+',v208,v215));
        v218.V.Put(ArcBinary('+',v207,v216));
      end else
      if Matches(tmp219,Num(1),nil) then begin
        v217.V.Put(ArcBinary('+',v208,v216));
        v218.V.Put(ArcBinary('-',v207,v215));
      end else
      if Matches(tmp219,Num(2),nil) then begin
        v217.V.Put(ArcBinary('-',v208,v215));
        v218.V.Put(ArcBinary('-',v207,v216));
      end else
      if Matches(tmp219,Num(3),nil) then begin
        v217.V.Put(ArcBinary('-',v208,v216));
        v218.V.Put(ArcBinary('+',v207,v215));
      end else
      raise EMxFault.Create('CASE range');
      p210([v217,v218]);
    end;
    function p220(const A: array of ICell): ICell; { DrowChip }
    var
      v221: ICell;
      v222: ICell;
      v223: ICell;
      v224: ICell;
      v225: ICell;
      v226: ICell;
      v227: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v221:=A[0].V.Clone;
      v222:=A[1].V.Clone;
      v223:=Scalar('INTEGER');
      v224:=Scalar('INTEGER');
      v225:=Scalar('INTEGER');
      v226:=Scalar('INTEGER');
      v227:=H.NewValue('Model.Object');
      if ArcBinary('#',p21([v221]),H.Lookup('bmpGrafic.chip')).V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.print',[TextValue(#37#115#92#114),v221.V.Deref.V.Field('Name')]);
      v208.V.Put(ArcBinary('DIV',v221.V.Deref.V.Field('XB'),v15));
      v207.V.Put(ArcBinary('DIV',v221.V.Deref.V.Field('YB'),v15));
      v209.V.Put(v221.V.Deref.V.Field('RB'));
      v227.V.Put(v221.V.Deref.V.Field('ChipType'));
      p166([Num(0),Num(0),ArcBinary('DIV',v227.V.Deref.V.Field('ctX'),v15),Num(0)]);
      p166([ArcBinary('DIV',v227.V.Deref.V.Field('ctX'),v15),Num(0),ArcBinary('DIV',v227.V.Deref.V.Field('ctX'),v15),ArcBinary('DIV',v227.V.Deref.V.Field('ctY'),v15)]);
      p166([ArcBinary('DIV',v227.V.Deref.V.Field('ctX'),v15),ArcBinary('DIV',v227.V.Deref.V.Field('ctY'),v15),Num(0),ArcBinary('DIV',v227.V.Deref.V.Field('ctY'),v15)]);
      p166([Num(0),ArcBinary('DIV',v227.V.Deref.V.Field('ctY'),v15),Num(0),Num(0)]);
      H.Call('Model.Iterate',[v221.V.Deref.V.Field('Pins'),Callback(@p200),Num(0)]);
      p195([Num(10),Num(10),v221.V.Deref.V.Field('Name')]);
    end;
    function p228(const A: array of ICell): ICell; { DrowChips }
    var
      v229: ICell;
      tmp230: Integer;
      tmp231: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v229:=Scalar('INTEGER');
      v2.V.Put(ArcBinary('*',ArcBinary('DIV',ArcBinary('+',v8,Num(31)),Num(32)),v9));
      H.Call('cdsHeap.Allocate',[v1,v2]);
      v229.V.Put(Num(0));
      tmp230 := ArcBinary('-',v2,Num(1)).V.N;
      tmp231 := Num(1).V.N;
      while InLoop(v229,tmp230,tmp231) do begin
        ExCheckpoint;
        StoreValue(v1.V.Deref.V.Item(v229.V.N),Scalar('BITSET'));
        Advance(v229,tmp231);
      end;
      H.Call('Model.Iterate',[v12.V.Deref.V.Field('All'),Callback(@p220),Num(0)]);
      v208.V.Put(Num(0));
      v207.V.Put(Num(0));
      v209.V.Put(Num(0));
      p166([Num(0),Num(0),ArcBinary('DIV',v12.V.Deref.V.Field('ctX'),v15),Num(0)]);
      p166([ArcBinary('DIV',v12.V.Deref.V.Field('ctX'),v15),Num(0),ArcBinary('DIV',v12.V.Deref.V.Field('ctX'),v15),ArcBinary('DIV',v12.V.Deref.V.Field('ctY'),v15)]);
      p166([ArcBinary('DIV',v12.V.Deref.V.Field('ctX'),v15),ArcBinary('-',ArcBinary('DIV',v12.V.Deref.V.Field('ctY'),v15),Num(1)),Num(0),ArcBinary('-',ArcBinary('DIV',v12.V.Deref.V.Field('ctY'),v15),Num(1))]);
      p166([Num(0),ArcBinary('DIV',v12.V.Deref.V.Field('ctY'),v15),Num(0),Num(0)]);
      p101([]);
      H.Call('cdsHeap.Deallocate',[v1,v2]);
    end;
    function p233(const A: array of ICell): ICell; { PrintChips }
    var
      v234: ICell;
      v235: ICell;
      v236: ICell;
      v237: ICell;
      v238: ICell;
      v239: ICell;
      v240: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v234:=A[0].V.Clone;
      v235:=A[1].V.Clone;
      v236:=Scalar('INTEGER');
      v237:=Scalar('INTEGER');
      v238:=Scalar('INTEGER');
      v239:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v240:=H.NewValue('FsPublic.File');
      H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v240,v232]),v232]);
      H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v240,Num(0),Builtin('ADR',[v13]),ArcBinary('*',Builtin('SIZE',[v13]),Num(4))]),v232]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v240]),v232]);
      v12.V.Put(v234);
      v15.V.Put(v235);
      v236.V.Put(ArcBinary('+',ArcBinary('DIV',v234.V.Deref.V.Field('ctX'),v15),Num(1)));
      v237.V.Put(ArcBinary('+',ArcBinary('DIV',v234.V.Deref.V.Field('ctY'),v15),Num(1)));
      v6.V.Put(Num(0));
      v7.V.Put(ArcBinary('-',v237,Num(1)));
      v4.V.Put(Num(0));
      v5.V.Put(ArcBinary('-',v236,Num(1)));
      v8.V.Put(ArcBinary('+',ArcBinary('-',v5,v4),Num(1)));
      v9.V.Put(ArcBinary('+',ArcBinary('-',v7,v6),Num(1)));
      v17.V.Field('h').V.Put(v9);
      v17.V.Field('w').V.Put(v8);
      v17.V.Field('wpl').V.Put(ArcBinary('DIV',ArcBinary('+',v17.V.Field('w'),Num(31)),Num(32)));
      v17.V.Field('base').V.Put(v1);
      v17.V.Field('patt').V.Put(AddRange(Scalar('BITSET'),Num(0),Num(31)));
      v14.V.Put(Callback(@p214));
      v20.V.Put(ArcUnary('-',Num(1)));
      p228([]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('ADDRESS');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v12:=H.NewValue('Model.Object');
    v13:=ArcVector(Character(0),Character(255),ArcVector(Num(0),Num(11),Scalar('CHAR')));
    v14:=Scalar('PROC');
    v15:=Scalar('INTEGER');
    v16:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v17:=ArcRecord(['w','h','wpl','base','patt'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('BITSET')]);
    v18:=Scalar('ADDRESS');
    v19:=ArcVector(Num(0),Num(2),Scalar('ADDRESS'));
    v20:=Scalar('INTEGER');
    v88:=H.NewValue('FsPublic.FileName');
    v89:=H.NewValue('FsPublic.File');
    v90:=Scalar('INTEGER');
    v91:=Scalar('INTEGER');
    v92:=ArcVector(Num(0),Num(1023),Scalar('WORD'));
    v207:=Scalar('INTEGER');
    v208:=Scalar('INTEGER');
    v209:=Scalar('INTEGER');
    v232:=TextValue(#70#79#78#84#46#102#110#116);
    v90.V.Put(Num(0));
    v91.V.Put(Num(0));
    if Entry='Tag' then Exit(p21(Args));
    if Entry='hline' then Exit(p23(Args));
    if Entry='round' then Exit(p35(Args));
    if Entry='trian' then Exit(p43(Args));
    if Entry='Sqrt' then Exit(p61(Args));
    if Entry='DrowSeg' then Exit(p65(Args));
    if Entry='DrowObj' then Exit(p84(Args));
    if Entry='WrBuf' then Exit(p93(Args));
    if Entry='PutW' then Exit(p95(Args));
    if Entry='move' then Exit(p97(Args));
    if Entry='WriteWindow' then Exit(p101(Args));
    if Entry='Drow' then Exit(p119(Args));
    if Entry='Print' then Exit(p155(Args));
    if Entry='PrintPins' then Exit(p163(Args));
    if Entry='Vector' then Exit(p166(Args));
    if Entry='Char' then Exit(p178(Args));
    if Entry='Text' then Exit(p195(Args));
    if Entry='DrowChipPin' then Exit(p200(Args));
    if Entry='Point' then Exit(p210(Args));
    if Entry='chPoint' then Exit(p214(Args));
    if Entry='DrowChip' then Exit(p220(Args));
    if Entry='DrowChips' then Exit(p228(Args));
    if Entry='PrintChips' then Exit(p233(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.CD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.Create']);
  H.Require(['BIO.Link']);
  H.Require(['BIO.OpenOnDir']);
  H.Require(['BIO.SetEof']);
  H.Require(['BIO.bRead']);
  H.Require(['BIO.bWrite']);
  H.Require(['BIO.checkHALT']);
  H.Require(['FsPublic.File']);
  H.Require(['FsPublic.FileName']);
  H.Require(['Image.image0']);
  H.Require(['Model.Iterate']);
  H.Require(['Model.Lget']);
  H.Require(['Model.Object']);
  H.Require(['Model.Objects']);
  H.Require(['ModelMisc.Empty']);
  H.Require(['ModelMisc.Layer']);
  H.Require(['ModelMisc.NextConductor']);
  H.Require(['ModelMisc.Size']);
  H.Require(['ModelMisc.StartConductor']);
  H.Require(['ModelMisc.X1']);
  H.Require(['ModelMisc.X2']);
  H.Require(['ModelMisc.Y1']);
  H.Require(['ModelMisc.Y2']);
  H.Require(['Pattern.Match']);
  H.Require(['Strings.Str1']);
  H.Require(['Terminal.ClearLine']);
  H.Require(['Terminal.print']);
  H.Require(['bmpGrafic.CODE.Tag.34c9222805']);
  H.Require(['bmpGrafic.CODE.bitmove.64c592bcc9']);
  H.Require(['bmpGrafic.CODE.crf.731ee31c50']);
  H.Require(['bmpGrafic.CODE.trf.b974bb7758']);
  H.Require(['bmpGrafic.FLOAT']);
  H.Require(['bmpGrafic.TRUNC']);
  H.Require(['bmpGrafic.chip']);
  H.Require(['bmpGrafic.signal']);
  H.Require(['cdsHeap.Allocate']);
  H.Require(['cdsHeap.Deallocate']);
  Result:=Main([]);
end;
end.

unit p1351;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Toshiba }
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
    v29: ICell;
    v30: ICell;
    function p16(const A: array of ICell): ICell; { inp }
    var
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v17:=A[0].V.Clone;
      Result:=H.Call('Toshiba.CODE.inp.b85a47dee8',A);
    end;
    function p18(const A: array of ICell): ICell; { out }
    var
      v19: ICell;
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v19:=A[0].V.Clone;
      v20:=A[1].V.Clone;
      Result:=H.Call('Toshiba.CODE.out.7b49b0f06f',A);
    end;
    function p21(const A: array of ICell): ICell; { PutCh }
    var
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0].V.Clone;
      repeat
        ExCheckpoint;
      until ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p16([v2]))).V.Truth;
      p18([v3,v22]);
    end;
    function p23(const A: array of ICell): ICell; { WrBuf }
    var
      v24: ICell;
      tmp25: Integer;
      tmp26: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v24:=Scalar('INTEGER');
      if ArcBinary('>',v14,Num(0)).V.Truth then begin
        v24.V.Put(Num(0));
        tmp25 := ArcBinary('-',v14,Num(1)).V.N;
        tmp26 := Num(1).V.N;
        while InLoop(v24,tmp25,tmp26) do begin
          ExCheckpoint;
          p21([v13.V.Item(v24.V.N)]);
          Advance(v24,tmp26);
        end;
        v14.V.Put(Num(0));
      end;
    end;
    function p27(const A: array of ICell): ICell; { PutChar }
    var
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v28:=A[0].V.Clone;
      if ArcBinary('>=',v14,Num(4096)).V.Truth then begin
        p23([]);
      end;
      v13.V.Item(v14.V.N).V.Put(v28);
      Builtin('INC',[v14]);
    end;
    function p31(const A: array of ICell): ICell; { ReadWindow }
    var
      v32: ICell;
      v33: ICell;
      tmp34: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v32:=A[0].V.Clone;
      v33:=ArcRecord(['sz','w','e','s','n'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
      H.Call('Image.image0',[v29,TextValue(#37#115#46#98#109#112),v32]);
      H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v30,v29]),v29]);
      H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v30,Num(0),Builtin('ADR',[v33]),ArcBinary('*',Builtin('SIZE',[v33]),Num(4))]),v29]);
      tmp34:=v33;
      v5.V.Put(ArcField(H,[tmp34],'sz','Toshiba.sz'));
      v7.V.Put(ArcField(H,[tmp34],'e','Toshiba.e'));
      v6.V.Put(ArcField(H,[tmp34],'w','Toshiba.w'));
      v8.V.Put(H.Lookup('Toshiba.s'));
      v9.V.Put(ArcField(H,[tmp34],'n','Toshiba.n'));
      H.Call('cdsHeap.Allocate',[v4,v5]);
      H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v30,Num(1),v4,ArcBinary('*',v5,Num(4))]),v29]);
      v10.V.Put(ArcBinary('+',ArcBinary('-',v7,v6),Num(1)));
      v11.V.Put(ArcBinary('+',ArcBinary('-',v9,v8),Num(1)));
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v30]),v29]);
      if ArcBinary('>',v11,v1).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#84#111#111#32#108#111#110#103#32#89#32#115#105#122#101#46#46#46#92#110)]);
        Builtin('HALT',[]);
      end;
    end;
    function p35(const A: array of ICell): ICell; { bbb }
    var
      v36: ICell;
      v37: ICell;
      v38: ICell;
      tmp43: Integer;
      tmp44: Integer;
      tmp45: Integer;
      tmp46: Integer;
      function p39(const A: array of ICell): ICell; { move }
      var
        v40: ICell;
        v41: ICell;
        v42: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v40:=A[0].V.Clone;
        v41:=A[1].V.Clone;
        v42:=A[2].V.Clone;
        ArcMove(A[0],A[1],A[2]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v36:=Scalar('ADDRESS');
      v37:=Scalar('INTEGER');
      v38:=Scalar('INTEGER');
      p31([TextValue(#116#116)]);
      v36.V.Put(CastTo(Scalar('ADDRESS'),Num(2064384)));
      StoreValue(v36.V.Deref.V.Item(Num(0).V.N).V.Item(Num(0).V.N),Num(0));
      p39([CastTo(Scalar('ADDRESS'),ArcBinary('+',CastTo(Scalar('INTEGER'),v36),Num(1))),v36,ArcBinary('-',ArcBinary('*',ArcBinary('*',Num(512),Num(16)),Num(4)),Num(1))]);
      H.Call('Terminal.print',[TextValue(#87#105#110#100#111#119#89#32#37#100#92#110),v11]);
      H.Call('Terminal.print',[TextValue(#87#105#110#100#111#119#88#32#37#100#92#110),v10]);
      H.Call('Terminal.print',[TextValue(#87#115#122#32#32#32#32#32#37#100#92#110),v5]);
      H.Call('Terminal.print',[TextValue(#87#115#122#32#32#115#32#32#37#100#92#110),ArcBinary('*',ArcBinary('DIV',ArcBinary('+',v10,Num(31)),Num(32)),v11)]);
      v38.V.Put(Num(0));
      tmp43 := ArcBinary('-',v11,Num(1)).V.N;
      tmp44 := Num(1).V.N;
      while InLoop(v38,tmp43,tmp44) do begin
        ExCheckpoint;
        v37.V.Put(Num(0));
        tmp45 := ArcBinary('-',ArcBinary('DIV',ArcBinary('+',v10,Num(31)),Num(32)),Num(1)).V.N;
        tmp46 := Num(1).V.N;
        while InLoop(v37,tmp45,tmp46) do begin
          ExCheckpoint;
          if ArcBinary('<',ArcBinary('+',ArcBinary('*',ArcBinary('DIV',ArcBinary('+',v10,Num(31)),Num(32)),v38),v37),v5).V.Truth then begin
            StoreValue(v36.V.Deref.V.Item(v38.V.N).V.Item(v37.V.N),v4.V.Deref.V.Item(ArcBinary('+',ArcBinary('*',ArcBinary('DIV',ArcBinary('+',v10,Num(31)),Num(32)),v38),v37).V.N));
          end;
          Advance(v37,tmp46);
        end;
        Advance(v38,tmp44);
      end;
      Builtin('HALT',[]);
    end;
    function p47(const A: array of ICell): ICell; { BIT }
    var
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v48:=A[0].V.Clone;
      Result:=ArcBit(A[0]);
    end;
    function p49(const A: array of ICell): ICell; { PrintWindow }
    var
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
      tmp61: Integer;
      tmp62: Integer;
      tmp63: Integer;
      tmp64: Integer;
      tmp65: Integer;
      tmp66: Integer;
      tmp67: Integer;
      tmp68: Integer;
      tmp69: Integer;
      tmp70: Integer;
      tmp71: Integer;
      tmp72: Integer;
      tmp73: Integer;
      tmp74: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v50:=A[0].V.Clone;
      v51:=ArcVector(Num(0),Num(4),ArcVector(Num(0),ArcBinary('-',v1,Num(1)),Scalar('CHAR')));
      v52:=Scalar('INTEGER');
      v53:=Scalar('INTEGER');
      v54:=Scalar('INTEGER');
      v55:=Scalar('INTEGER');
      v56:=Scalar('INTEGER');
      v57:=Scalar('INTEGER');
      v58:=Scalar('INTEGER');
      v59:=Scalar('INTEGER');
      v60:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      p31([v50]);
      v14.V.Put(Num(0));
      v52.V.Put(Num(0));
      H.Call('Image.image0',[v60,TextValue(#37#36#52#100),v11]);
      while ArcBinary('<',v52,v10).V.Truth do begin
        ExCheckpoint;
        v53.V.Put(Num(0));
        tmp61 := ArcBinary('-',v11,Num(1)).V.N;
        tmp62 := Num(1).V.N;
        while InLoop(v53,tmp61,tmp62) do begin
          ExCheckpoint;
          v51.V.Item(Num(0).V.N).V.Item(v53.V.N).V.Put(Character(0));
          v51.V.Item(Num(1).V.N).V.Item(v53.V.N).V.Put(Character(0));
          v51.V.Item(Num(2).V.N).V.Item(v53.V.N).V.Put(Character(0));
          v51.V.Item(Num(3).V.N).V.Item(v53.V.N).V.Put(Character(0));
          Advance(v53,tmp62);
        end;
        v53.V.Put(Num(0));
        tmp63 := ArcBinary('-',v11,Num(1)).V.N;
        tmp64 := Num(1).V.N;
        while InLoop(v53,tmp63,tmp64) do begin
          ExCheckpoint;
          v57.V.Put(Num(0));
          v54.V.Put(v52);
          tmp65 := ArcBinary('+',v52,Num(23)).V.N;
          tmp66 := Num(1).V.N;
          while InLoop(v54,tmp65,tmp66) do begin
            ExCheckpoint;
            if ArcBinary('<=',v54,v10).V.Truth then begin
              v55.V.Put(ArcBinary('+',ArcBinary('DIV',v54,Num(32)),ArcBinary('*',ArcBinary('DIV',ArcBinary('+',v10,Num(31)),Num(32)),v53)));
              if ArcBinary('IN',ArcBinary('MOD',v54,Num(32)),v4.V.Deref.V.Item(v55.V.N)).V.Truth then begin
                v55.V.Put(ArcBinary('-',v54,v52));
                v56.V.Put(ArcBinary('-',Num(5),ArcBinary('MOD',v55,Num(6))));
                v55.V.Put(ArcBinary('DIV',v55,Num(6)));
                v51.V.Item(v55.V.N).V.Item(v53.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',CastTo(Scalar('BITSET'),v51.V.Item(v55.V.N).V.Item(v53.V.N)),AddRange(Scalar('BITSET'),v56,nil))));
                Builtin('INC',[v57]);
              end;
            end;
            Advance(v54,tmp66);
          end;
          v51.V.Item(Num(4).V.N).V.Item(v53.V.N).V.Put(CastTo(Scalar('CHAR'),v57));
          Advance(v53,tmp64);
        end;
        repeat
          ExCheckpoint;
          v58.V.Put(Num(200));
          v57.V.Put(Num(0));
          p27([Character(27)]);
          p27([TextValue(#59)]);
          p27([v60.V.Item(Num(0).V.N)]);
          p27([v60.V.Item(Num(1).V.N)]);
          p27([v60.V.Item(Num(2).V.N)]);
          p27([v60.V.Item(Num(3).V.N)]);
          v53.V.Put(Num(0));
          tmp67 := ArcBinary('-',v11,Num(1)).V.N;
          tmp68 := Num(1).V.N;
          while InLoop(v53,tmp67,tmp68) do begin
            ExCheckpoint;
            if ArcBinary('>',v58,Num(0)).V.Truth then begin
              v54.V.Put(Num(0));
              tmp69 := Num(3).V.N;
              tmp70 := Num(1).V.N;
              while InLoop(v54,tmp69,tmp70) do begin
                ExCheckpoint;
                p27([v51.V.Item(v54.V.N).V.Item(v53.V.N)]);
                Advance(v54,tmp70);
              end;
              Builtin('DEC',[v58,ArcBinary('-',Builtin('ORD',[v51.V.Item(Num(4).V.N).V.Item(v53.V.N)]),Num(10))]);
              v54.V.Put(Num(0));
              tmp71 := Num(4).V.N;
              tmp72 := Num(1).V.N;
              while InLoop(v54,tmp71,tmp72) do begin
                ExCheckpoint;
                v51.V.Item(v54.V.N).V.Item(v53.V.N).V.Put(Character(0));
                Advance(v54,tmp72);
              end;
            end
            else begin
              v54.V.Put(Num(0));
              tmp73 := Num(3).V.N;
              tmp74 := Num(1).V.N;
              while InLoop(v54,tmp73,tmp74) do begin
                ExCheckpoint;
                p27([Character(0)]);
                Advance(v54,tmp74);
              end;
              Builtin('INC',[v58,Num(10)]);
            end;
            Builtin('INC',[v57,Builtin('ORD',[v51.V.Item(Num(4).V.N).V.Item(v53.V.N)])]);
            if ArcBinary('>',v58,Num(200)).V.Truth then begin
              v58.V.Put(Num(200));
            end;
            Advance(v53,tmp68);
          end;
          p27([Character(13)]);
        until ArcBinary('=',v57,Num(0)).V.Truth;
        p27([Character(27)]);
        p27([TextValue(#76)]);
        p27([TextValue(#48)]);
        p27([TextValue(#55)]);
        p27([Num(10)]);
        Builtin('INC',[v52,Num(24)]);
      end;
      p23([]);
      H.Call('cdsHeap.Deallocate',[v4,v5]);
    end;
  begin
    Result:=nil;
    v1:=Num(2400);
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('ADDRESS');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v12:=Scalar('INTEGER');
    v13:=ArcVector(Num(0),Num(4095),Scalar('CHAR'));
    v14:=Scalar('INTEGER');
    v15:=Scalar('INTEGER');
    v29:=H.NewValue('FsPublic.FileName');
    v30:=H.NewValue('FsPublic.File');
    v2.V.Put(ArcBinary('DIV',Num(65356),Num(2)));
    v3.V.Put(ArcBinary('+',v2,Num(1)));
    if Entry='inp' then Exit(p16(Args));
    if Entry='out' then Exit(p18(Args));
    if Entry='PutCh' then Exit(p21(Args));
    if Entry='WrBuf' then Exit(p23(Args));
    if Entry='PutChar' then Exit(p27(Args));
    if Entry='ReadWindow' then Exit(p31(Args));
    if Entry='bbb' then Exit(p35(Args));
    if Entry='BIT' then Exit(p47(Args));
    if Entry='PrintWindow' then Exit(p49(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.CD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.OpenOnDir']);
  H.Require(['BIO.bRead']);
  H.Require(['BIO.checkHALT']);
  H.Require(['FsPublic.File']);
  H.Require(['FsPublic.FileName']);
  H.Require(['Image.image0']);
  H.Require(['Terminal.print']);
  H.Require(['Toshiba.CODE.inp.b85a47dee8']);
  H.Require(['Toshiba.CODE.out.7b49b0f06f']);
  H.Require(['Toshiba.s']);
  H.Require(['cdsHeap.Allocate']);
  H.Require(['cdsHeap.Deallocate']);
  Result:=Main([]);
end;
end.

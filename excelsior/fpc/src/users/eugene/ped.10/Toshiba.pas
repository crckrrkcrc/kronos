unit Toshiba;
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
    function p13(const A: array of ICell): ICell; { WrBuf }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>',v12,Num(0)).V.Truth then begin
        if H.Call('Media.WriteDisk',[v10,Num(0),Builtin('ADR',[v11]),v12]).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#69#114#114#111#114#46#46#46#92#110)]);
        end;
        v12.V.Put(Num(0));
      end;
    end;
    function p14(const A: array of ICell): ICell; { PutChar }
    var
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v15:=A[0].V.Clone;
      if ArcBinary('>=',v12,Num(4096)).V.Truth then begin
        p13([]);
      end;
      v11.V.Item(v12.V.N).V.Put(v15);
      Builtin('INC',[v12]);
    end;
    function p16(const A: array of ICell): ICell; { ReadWindow }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
      tmp21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v17:=A[0].V.Clone;
      v18:=H.NewValue('FsPublic.FileName');
      v19:=H.NewValue('FsPublic.File');
      v20:=ArcRecord(['sz','w','e','s','n'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
      H.Call('Image.image0',[v18,TextValue(#37#115#46#98#109#112),v17]);
      H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v19,v18]),v18]);
      H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v19,Num(0),Builtin('ADR',[v20]),ArcBinary('*',Builtin('SIZE',[v20]),Num(4))]),v18]);
      tmp21:=v20;
      v3.V.Put(ArcField(H,[tmp21],'sz','Toshiba.sz'));
      v5.V.Put(ArcField(H,[tmp21],'e','Toshiba.e'));
      v4.V.Put(ArcField(H,[tmp21],'w','Toshiba.w'));
      v6.V.Put(ArcField(H,[tmp21],'s','Toshiba.s'));
      v7.V.Put(ArcField(H,[tmp21],'n','Toshiba.n'));
      H.Call('cdsHeap.Allocate',[v2,v3]);
      H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v19,Num(1),v2,ArcBinary('*',v3,Num(4))]),v18]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v19]),v18]);
      v8.V.Put(ArcBinary('+',ArcBinary('-',v5,v4),Num(1)));
      v9.V.Put(ArcBinary('+',ArcBinary('-',v7,v6),Num(1)));
      if ArcBinary('>',v9,v1).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#84#111#111#32#108#111#110#103#32#89#32#115#105#122#101#46#46#46#92#110)]);
        Builtin('HALT',[]);
      end;
    end;
    function p22(const A: array of ICell): ICell; { BIT }
    var
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0].V.Clone;
      Result:=ArcBit(A[0]);
    end;
    function p24(const A: array of ICell): ICell; { PrintWindow }
    var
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
      tmp35: Integer;
      tmp36: Integer;
      tmp37: Integer;
      tmp38: Integer;
      tmp39: Integer;
      tmp40: Integer;
      tmp41: Integer;
      tmp42: Integer;
      tmp43: Integer;
      tmp44: Integer;
      tmp45: Integer;
      tmp46: Integer;
      tmp47: Integer;
      tmp48: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v25:=A[0].V.Clone;
      v26:=ArcVector(Num(0),Num(3),ArcVector(Num(0),ArcBinary('-',v1,Num(1)),Scalar('CHAR')));
      v27:=Scalar('CARDINAL');
      v28:=Scalar('CARDINAL');
      v29:=Scalar('CARDINAL');
      v30:=Scalar('CARDINAL');
      v31:=Scalar('CARDINAL');
      v32:=Scalar('CARDINAL');
      v33:=Scalar('INTEGER');
      v34:=Scalar('INTEGER');
      H.Call('BIO.checkHALT',[H.Call('Media.DevDrv',[TextValue(#108#112#48),v10]),TextValue(#108#112#48)]);
      p16([v25]);
      v12.V.Put(Num(0));
      v27.V.Put(v4);
      while ArcBinary('<=',v27,v5).V.Truth do begin
        ExCheckpoint;
        v28.V.Put(Num(0));
        tmp35 := ArcBinary('-',v9,Num(1)).V.N;
        tmp36 := Num(1).V.N;
        while InLoop(v28,tmp35,tmp36) do begin
          ExCheckpoint;
          v26.V.Item(Num(0).V.N).V.Item(v28.V.N).V.Put(Character(0));
          v26.V.Item(Num(1).V.N).V.Item(v28.V.N).V.Put(Character(0));
          v26.V.Item(Num(2).V.N).V.Item(v28.V.N).V.Put(Character(0));
          Advance(v28,tmp36);
        end;
        v28.V.Put(Num(0));
        tmp37 := ArcBinary('-',v9,Num(1)).V.N;
        tmp38 := Num(1).V.N;
        while InLoop(v28,tmp37,tmp38) do begin
          ExCheckpoint;
          v32.V.Put(Num(0));
          v29.V.Put(v27);
          tmp39 := ArcBinary('+',v27,Num(23)).V.N;
          tmp40 := Num(1).V.N;
          while InLoop(v29,tmp39,tmp40) do begin
            ExCheckpoint;
            if ArcBinary('<=',v29,v5).V.Truth then begin
              v30.V.Put(ArcBinary('+',ArcBinary('-',v29,v4),ArcBinary('*',v8,v28)));
              if ArcBinary('IN',ArcBinary('MOD',v30,Num(32)),v2.V.Deref.V.Item(ArcBinary('DIV',v30,Num(32)).V.N)).V.Truth then begin
                v30.V.Put(ArcBinary('-',v29,v27));
                v31.V.Put(ArcBinary('-',Num(7),ArcBinary('MOD',v30,Num(8))));
                v30.V.Put(ArcBinary('DIV',v30,Num(8)));
                v26.V.Item(v30.V.N).V.Item(v28.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',CastTo(Scalar('BITSET'),v26.V.Item(v30.V.N).V.Item(v28.V.N)),AddRange(Scalar('BITSET'),v31,nil))));
                Builtin('INC',[v32]);
              end;
            end;
            Advance(v29,tmp40);
          end;
          v26.V.Item(Num(3).V.N).V.Item(v28.V.N).V.Put(CastTo(Scalar('CHAR'),v32));
          Advance(v28,tmp38);
        end;
        repeat
          ExCheckpoint;
          v33.V.Put(Num(200));
          v32.V.Put(Num(0));
          p14([Character(27)]);
          p14([TextValue(#73)]);
          p14([CastTo(Scalar('CHAR'),ArcBinary('DIV',v9,Num(256)))]);
          p14([CastTo(Scalar('CHAR'),ArcBinary('MOD',v9,Num(256)))]);
          v28.V.Put(Num(0));
          tmp41 := ArcBinary('-',v9,Num(1)).V.N;
          tmp42 := Num(1).V.N;
          while InLoop(v28,tmp41,tmp42) do begin
            ExCheckpoint;
            if ArcBinary('>',v33,Num(0)).V.Truth then begin
              v29.V.Put(Num(0));
              tmp43 := Num(2).V.N;
              tmp44 := Num(1).V.N;
              while InLoop(v29,tmp43,tmp44) do begin
                ExCheckpoint;
                p14([v26.V.Item(v29.V.N).V.Item(v28.V.N)]);
                Advance(v29,tmp44);
              end;
              Builtin('DEC',[v33,ArcBinary('-',Builtin('ORD',[v26.V.Item(Num(3).V.N).V.Item(v28.V.N)]),Num(10))]);
              v29.V.Put(Num(0));
              tmp45 := Num(3).V.N;
              tmp46 := Num(1).V.N;
              while InLoop(v29,tmp45,tmp46) do begin
                ExCheckpoint;
                v26.V.Item(v29.V.N).V.Item(v28.V.N).V.Put(Character(0));
                Advance(v29,tmp46);
              end;
            end
            else begin
              v29.V.Put(Num(0));
              tmp47 := Num(2).V.N;
              tmp48 := Num(1).V.N;
              while InLoop(v29,tmp47,tmp48) do begin
                ExCheckpoint;
                p14([Character(0)]);
                Advance(v29,tmp48);
              end;
              Builtin('INC',[v33,Num(10)]);
            end;
            Builtin('INC',[v32,Builtin('ORD',[v26.V.Item(Num(3).V.N).V.Item(v28.V.N)])]);
            if ArcBinary('>',v33,Num(200)).V.Truth then begin
              v33.V.Put(Num(200));
            end;
            Advance(v28,tmp42);
          end;
          p14([Character(13)]);
        until ArcBinary('=',v32,Num(0)).V.Truth;
        p14([Character(27)]);
        p14([TextValue(#87)]);
        p14([TextValue(#48)]);
        p14([TextValue(#48)]);
        p14([TextValue(#49)]);
        p14([TextValue(#54)]);
        Builtin('INC',[v27,Num(24)]);
      end;
      p13([]);
      H.Call('cdsHeap.Deallocate',[v2,v3]);
    end;
  begin
    Result:=nil;
    v1:=Num(2400);
    v2:=Scalar('ADDRESS');
    v3:=Scalar('INTEGER');
    v4:=Scalar('CARDINAL');
    v5:=Scalar('CARDINAL');
    v6:=Scalar('CARDINAL');
    v7:=Scalar('CARDINAL');
    v8:=Scalar('CARDINAL');
    v9:=Scalar('CARDINAL');
    v10:=Scalar('INTEGER');
    v11:=ArcVector(Num(0),Num(4095),Scalar('CHAR'));
    v12:=Scalar('INTEGER');
    if Entry='WrBuf' then Exit(p13(Args));
    if Entry='PutChar' then Exit(p14(Args));
    if Entry='ReadWindow' then Exit(p16(Args));
    if Entry='BIT' then Exit(p22(Args));
    if Entry='PrintWindow' then Exit(p24(Args));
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
  H.Require(['Media.DevDrv']);
  H.Require(['Media.WriteDisk']);
  H.Require(['Terminal.print']);
  H.Require(['cdsHeap.Allocate']);
  H.Require(['cdsHeap.Deallocate']);
  Result:=Main([]);
end;
end.

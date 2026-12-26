unit pedDigitizer;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { pedDigitizer }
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
    function p20(const A: array of ICell): ICell; { Finish }
    var
      v21: ICell;
      v22: ICell;
      tmp23: ICell;
      tmp24: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v21:=Scalar('CARDINAL');
      v22:=Scalar('CARDINAL');
      v21.V.Put(ArcBinary('MOD',ArcBinary('+',v10,Num(1)),v1));
      if ArcBinary('=',v21,v9).V.Truth then begin
        Exit;
      end;
      if Bool(v17.V.Truth and ArcBinary('=',v5,v14).V.Truth).V.Truth then begin
        if Bool(ArcBinary('<',Builtin('ABS',[ArcBinary('-',v3,v16)]),v13).V.Truth and ArcBinary('<',Builtin('ABS',[ArcBinary('-',v4,v15)]),v13).V.Truth).V.Truth then begin
          Exit;
        end;
        if ArcBinary('#',v9,v10).V.Truth then begin
          if ArcBinary('=',v10,Num(0)).V.Truth then begin
            v22.V.Put(ArcBinary('-',v1,Num(1)));
          end
          else begin
            v22.V.Put(ArcBinary('-',v10,Num(1)));
          end;
          tmp23:=v8.V.Item(v22.V.N);
          ArcField(H,[tmp23],'bx','pedDigitizer.bx').V.Put(ArcBinary('DIV',ArcBinary('+',v3,v12),v11));
          ArcField(H,[tmp23],'by','pedDigitizer.by').V.Put(ArcBinary('DIV',ArcBinary('+',v4,v12),v11));
          v16.V.Put(ArcBinary('*',ArcField(H,[tmp23],'bx','pedDigitizer.bx'),v11));
          v15.V.Put(ArcBinary('*',ArcField(H,[tmp23],'by','pedDigitizer.by'),v11));
          Exit;
        end;
      end;
      tmp24:=v8.V.Item(v10.V.N);
      if ArcBinary('#',v5,Num(4)).V.Truth then begin
        ArcField(H,[tmp24],'bx','pedDigitizer.bx').V.Put(ArcBinary('DIV',ArcBinary('+',v3,v12),v11));
        ArcField(H,[tmp24],'by','pedDigitizer.by').V.Put(ArcBinary('DIV',ArcBinary('+',v4,v12),v11));
      end
      else begin
        ArcField(H,[tmp24],'bx','pedDigitizer.bx').V.Put(ArcBinary('DIV',v16,v11));
        ArcField(H,[tmp24],'by','pedDigitizer.by').V.Put(ArcBinary('DIV',v15,v11));
      end;
      ArcField(H,[tmp24],'bz','pedDigitizer.bz').V.Put(v5);
      v14.V.Put(v5);
      v16.V.Put(ArcBinary('*',ArcField(H,[tmp24],'bx','pedDigitizer.bx'),v11));
      v15.V.Put(ArcBinary('*',ArcField(H,[tmp24],'by','pedDigitizer.by'),v11));
      v10.V.Put(v21);
      v17.V.Put(Bool(True));
    end;
    function p25(const A: array of ICell): ICell; { Get }
    var
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v26:=Scalar('CARDINAL');
      v27:=Scalar('CARDINAL');
      v28:=Scalar('CARDINAL');
      v29:=Scalar('CARDINAL');
      v30:=Scalar('CHAR');
      v31:=Scalar('CARDINAL');
    end;
    function p32(const A: array of ICell): ICell; { BusyRead }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
      tmp36: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v33:=A[0];
      v34:=A[1];
      v35:=A[2];
      Exit(Bool(False).V.Clone);
      p25([]);
      if ArcBinary('=',v9,v10).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      tmp36:=v8.V.Item(v9.V.N);
      v33.V.Put(ArcBinary('*',ArcField(H,[tmp36],'bx','pedDigitizer.bx'),Num(48)));
      v34.V.Put(ArcBinary('*',ArcField(H,[tmp36],'by','pedDigitizer.by'),Num(48)));
      v35.V.Put(ArcField(H,[tmp36],'bz','pedDigitizer.bz'));
      v9.V.Put(ArcBinary('MOD',ArcBinary('+',v9,Num(1)),v1));
      Builtin('INC',[v33,v18]);
      Builtin('INC',[v34,v19]);
      Exit(Bool(True).V.Clone);
    end;
    function p37(const A: array of ICell): ICell; { SetWindow }
    var
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v38:=A[0].V.Clone;
      v39:=A[1].V.Clone;
      v40:=A[2].V.Clone;
      v41:=Scalar('CARDINAL');
      v41.V.Put(ArcBinary('DIV',Num(11000),v38));
      if ArcBinary('=',v41,Num(0)).V.Truth then begin
        v41.V.Put(Num(1));
      end;
      v11.V.Put(ArcBinary('*',Num(50),v41));
      v13.V.Put(ArcBinary('*',Num(40),v41));
      v12.V.Put(ArcBinary('*',Num(25),v41));
      v18.V.Put(ArcBinary('-',v39,ArcBinary('DIV',Num(5500),v41)));
      Builtin('DEC',[v18,ArcBinary('MOD',v18,Num(48))]);
      v19.V.Put(ArcBinary('-',v40,ArcBinary('DIV',Num(5500),v41)));
      Builtin('DEC',[v19,ArcBinary('MOD',v19,Num(48))]);
    end;
    function p42(const A: array of ICell): ICell; { SetBoard }
    var
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v43:=A[0].V.Clone;
      v44:=A[1].V.Clone;
    end;
  begin
    Result:=nil;
    v1:=Num(16);
    v2:=Scalar('CARDINAL');
    v3:=Scalar('CARDINAL');
    v4:=Scalar('CARDINAL');
    v5:=Scalar('CARDINAL');
    v6:=Scalar('BOOLEAN');
    v7:=Scalar('BOOLEAN');
    v8:=ArcVector(Num(0),ArcBinary('-',v1,Num(1)),ArcRecord(['bx','by','bz'],[Scalar('CARDINAL'),Scalar('CARDINAL'),Scalar('CARDINAL')]));
    v9:=Scalar('CARDINAL');
    v10:=Scalar('CARDINAL');
    v11:=Scalar('CARDINAL');
    v12:=Scalar('CARDINAL');
    v13:=Scalar('CARDINAL');
    v14:=Scalar('CARDINAL');
    v15:=Scalar('CARDINAL');
    v16:=Scalar('CARDINAL');
    v17:=Scalar('BOOLEAN');
    v18:=Scalar('CARDINAL');
    v19:=Scalar('CARDINAL');
    v2.V.Put(Num(0));
    v9.V.Put(Num(0));
    v10.V.Put(Num(0));
    v11.V.Put(Num(50));
    v13.V.Put(Num(40));
    v12.V.Put(Num(25));
    v17.V.Put(Bool(False));
    if Entry='Finish' then Exit(p20(Args));
    if Entry='Get' then Exit(p25(Args));
    if Entry='BusyRead' then Exit(p32(Args));
    if Entry='SetWindow' then Exit(p37(Args));
    if Entry='SetBoard' then Exit(p42(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  Result:=Main([]);
end;
end.

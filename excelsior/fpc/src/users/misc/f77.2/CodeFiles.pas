unit CodeFiles;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { CodeFiles }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    function p5(const A: array of ICell): ICell; { Check }
    var
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v6:=A[0].V.Clone;
      v7:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      if ArcBinary('<',v6,Num(0)).V.Truth then begin
        H.Call('StdIO.Why?',[v6,v7]);
        H.Call('StdIO.WriteString',[v7]);
        H.Call('StdIO.Show',[v2]);
        v4.V.Invoke([]);
      end;
    end;
    function p8(const A: array of ICell): ICell; { write }
    var
      v9: ICell;
      v10: ICell;
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v9:=A[0];
      v10:=A[1].V.Clone;
      v11:=Scalar('INTEGER');
      v10.V.Put(ArcBinary('*',v10,v1));
      v11.V.Put(H.Call('Streams.Write',[v3,Builtin('ADR',[v9]),v10]));
      if ArcBinary('<',v11,Num(0)).V.Truth then begin
        p5([v11]);
      end
      else
      if ArcBinary('#',v11,v10).V.Truth then begin
        H.Call('StdIO.WriteString',[TextValue(#207#219#201#194#203#193#32#218#193#208#201#211#201#32)]);
        H.Call('StdIO.Show',[v2]);
        v4.V.Invoke([]);
      end;
    end;
    function p12(const A: array of ICell): ICell; { errfn }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
      H.Call('StdIO.Show',[v13]);
      v4.V.Invoke([]);
    end;
    function p14(const A: array of ICell): ICell; { CreateCode }
    var
      v15: ICell;
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v15:=A[0].V.Clone;
      v16:=A[1].V.Clone;
      v17:=Scalar('INTEGER');
      v4.V.Put(v16);
      H.Lookup('FileNames.error').V.Put(Callback(@p12));
      H.Call('Strings.Str1',[v2,v15]);
      H.Call('FileNames.AppExt',[v2,H.Lookup('FileNames.codext')]);
      v3.V.Put(H.Call('Streams.Create',[v2]));
    end;
    function p18(const A: array of ICell): ICell; { Catrs }
    var
      v19: ICell;
      v20: ICell;
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v19:=A[0].V.Clone;
      v20:=A[1];
      v21:=Scalar('INTEGER');
      H.Call('Code.Default',[v19]);
      if ArcBinary('=',v20.V.Field('CPU'),Num(1)).V.Truth then begin
        H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.Vers'),Num(256)]);
      end
      else begin
        H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.Vers'),Num(257)]);
      end;
      H.Call('Code.SetKind',[v19,v20.V.Field('Language')]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.DefT'),v20.V.Field('DefTime')]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.ImpT'),v20.V.Field('ImpTime')]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.NoPrc'),v20.V.Field('ProcCo')]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.NoExt'),v20.V.Field('ExtsCo')]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.Stk0'),v20.V.Field('MinProcStack')]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.StkSz'),v20.V.Field('OptimalStack')]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.StrSz'),v20.V.Field('ConstsSize')]);
      v21.V.Put(v20.V.Field('CodeSize'));
      if ArcBinary('=',v20.V.Field('CPU'),Num(1)).V.Truth then begin
        Builtin('INC',[v21,ArcBinary('DIV',ArcBinary('+',v20.V.Field('ProcCo'),Num(1)),Num(2))]);
      end
      else begin
        Builtin('INC',[v21,v20.V.Field('ProcCo')]);
      end;
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.CodeSz'),v21]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.GloSz'),ArcBinary('+',v20.V.Field('GlobalsSize'),v20.V.Field('ExtsCo'))]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.XrefOfs'),Num(65535)]);
      H.Call('Code.SetCatr',[v19,H.Lookup('CodeFiles.SymOfs'),Num(65535)]);
    end;
    function p22(const A: array of ICell): ICell; { WriteInfo }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
      tmp26: Integer;
      tmp27: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0];
      v24:=ArcVector(Num(0),ArcBinary('-',H.Lookup('Code.NoCatrs'),Num(1)),Scalar('WORD'));
      v25:=Scalar('INTEGER');
      v25.V.Put(Num(0));
      tmp26 := Builtin('HIGH',[v24]).V.N;
      tmp27 := Num(1).V.N;
      while InLoop(v25,tmp26,tmp27) do begin
        ExCheckpoint;
        v24.V.Item(v25.V.N).V.Put(Num(0));
        Advance(v25,tmp27);
      end;
      p18([Builtin('ADR',[v24]),v23]);
      p8([v24,H.Lookup('Code.NoCatrs')]);
    end;
    function p28(const A: array of ICell): ICell; { WriteExt }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v29:=A[0].V.Clone;
      v30:=A[1].V.Clone;
      v31:=ArcVector(Num(0),Num(35),Scalar('CHAR'));
      v32:=Scalar('INTEGER');
      H.Call('Strings.Str1',[v31,v30]);
      v32.V.Put(H.Call('Strings.Len',[v31]));
      repeat
        ExCheckpoint;
        v31.V.Item(v32.V.N).V.Put(Character(0));
        Builtin('INC',[v32]);
      until ArcBinary('=',ArcBinary('MOD',v32,v1),Num(0)).V.Truth;
      p8([v31,ArcBinary('DIV',v32,v1)]);
    end;
    function p33(const A: array of ICell): ICell; { WriteProcTable }
    var
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      tmp40: Integer;
      tmp41: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v34:=A[0];
      v35:=A[1];
      v36:=Scalar('INTEGER');
      v37:=Scalar('INTEGER');
      v38:=Scalar('INTEGER');
      v39:=Scalar('INTEGER');
      if ArcBinary('#',v34.V.Field('CPU'),Num(1)).V.Truth then begin
        v36.V.Put(Num(0));
        tmp40 := ArcBinary('-',v34.V.Field('ProcCo'),Num(1)).V.N;
        tmp41 := Num(1).V.N;
        while InLoop(v36,tmp40,tmp41) do begin
          ExCheckpoint;
          if ArcBinary('#',v35.V.Item(v36.V.N),Num(65535)).V.Truth then begin
            Builtin('INC',[v35.V.Item(v36.V.N),ArcBinary('*',v34.V.Field('ProcCo'),Num(4))]);
          end;
          Advance(v36,tmp41);
        end;
        p8([v35,v34.V.Field('ProcCo')]);
      end
      else begin
        if Builtin('ODD',[v34.V.Field('ProcCo')]).V.Truth then begin
          v39.V.Put(ArcBinary('+',v34.V.Field('ProcCo'),Num(1)));
        end
        else begin
          v39.V.Put(v34.V.Field('ProcCo'));
        end;
        v36.V.Put(Num(0));
        while ArcBinary('<',v36,v39).V.Truth do begin
          ExCheckpoint;
          v37.V.Put(v35.V.Item(v36.V.N));
          v38.V.Put(v35.V.Item(ArcBinary('+',v36,Num(1)).V.N));
          Builtin('ASSERT',[Bool(ArcBinary('<',v37,Num(65536)).V.Truth and ArcBinary('<',v38,Num(65536)).V.Truth)]);
          if ArcBinary('#',v37,Num(65535)).V.Truth then begin
            Builtin('INC',[v37,ArcBinary('*',v39,Num(2))]);
          end;
          if ArcBinary('#',v38,Num(65535)).V.Truth then begin
            Builtin('INC',[v38,ArcBinary('*',v39,Num(2))]);
          end;
          v35.V.Item(ArcBinary('DIV',v36,Num(2)).V.N).V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),v37),CastTo(Scalar('BITSET'),ArcBinary('<<',v38,Num(16))))));
          Builtin('INC',[v36,Num(2)]);
        end;
        p8([v35,ArcBinary('DIV',v39,Num(2))]);
      end;
    end;
    function p42(const A: array of ICell): ICell; { WriteConsts }
    var
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v43:=A[0].V.Clone;
      v44:=A[1];
      p8([v44,v43.V.Field('ConstsSize')]);
    end;
    function p45(const A: array of ICell): ICell; { WriteCode }
    var
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v46:=A[0];
      v47:=A[1];
      p8([v47,v46.V.Field('CodeSize')]);
    end;
    function p48(const A: array of ICell): ICell; { CloseCode }
    begin
      Result:=nil;
      CheckCount(A,0);
      p5([H.Call('Streams.Close',[v3])]);
    end;
  begin
    Result:=nil;
    v1:=Num(4);
    v2:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v3:=H.NewValue('Streams.Stream');
    v4:=Scalar('PROC');
    if Entry='Check' then Exit(p5(Args));
    if Entry='write' then Exit(p8(Args));
    if Entry='errfn' then Exit(p12(Args));
    if Entry='CreateCode' then Exit(p14(Args));
    if Entry='Catrs' then Exit(p18(Args));
    if Entry='WriteInfo' then Exit(p22(Args));
    if Entry='WriteExt' then Exit(p28(Args));
    if Entry='WriteProcTable' then Exit(p33(Args));
    if Entry='WriteConsts' then Exit(p42(Args));
    if Entry='WriteCode' then Exit(p45(Args));
    if Entry='CloseCode' then Exit(p48(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Code.Default']);
  H.Require(['Code.NoCatrs']);
  H.Require(['Code.SetCatr']);
  H.Require(['Code.SetKind']);
  H.Require(['CodeFiles.Attrs']);
  H.Require(['CodeFiles.CodeSz']);
  H.Require(['CodeFiles.DefT']);
  H.Require(['CodeFiles.GloSz']);
  H.Require(['CodeFiles.ImpT']);
  H.Require(['CodeFiles.NoExt']);
  H.Require(['CodeFiles.NoPrc']);
  H.Require(['CodeFiles.Stk0']);
  H.Require(['CodeFiles.StkSz']);
  H.Require(['CodeFiles.StrSz']);
  H.Require(['CodeFiles.SymOfs']);
  H.Require(['CodeFiles.Vers']);
  H.Require(['CodeFiles.XrefOfs']);
  H.Require(['FileNames.AppExt']);
  H.Require(['FileNames.codext']);
  H.Require(['FileNames.error']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.Why?']);
  H.Require(['StdIO.WriteString']);
  H.Require(['Streams.Close']);
  H.Require(['Streams.Create']);
  H.Require(['Streams.Stream']);
  H.Require(['Streams.Write']);
  H.Require(['Strings.Len']);
  H.Require(['Strings.Str1']);
  Result:=Main([]);
end;
end.

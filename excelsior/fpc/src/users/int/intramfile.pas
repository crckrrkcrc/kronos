unit intramfile;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { intRAM }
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
    function p10(const A: array of ICell): ICell; { CoreRD }
    var
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v11:=A[0].V.Clone;
      if ArcBinary('>=',v7,Num(1024)).V.Truth then begin
        H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v9,v6,Builtin('ADR',[v5]),Num(4096)]),v8]);
        Builtin('INC',[v6]);
        v7.V.Put(Num(0));
      end;
      v11.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('-',CastTo(Scalar('BITSET'),v11),v3),v2)));
      v5.V.Item(v7.V.N).V.Put(v11);
      Builtin('INC',[v7]);
      Exit(v4.V.Item(v11.V.N).V.Clone);
    end;
    function p12(const A: array of ICell): ICell; { CoreWR }
    var
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v13:=A[0].V.Clone;
      v14:=A[1].V.Clone;
      if ArcBinary('>=',v7,Num(1024)).V.Truth then begin
        H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v9,v6,Builtin('ADR',[v5]),Num(4096)]),v8]);
        Builtin('INC',[v6]);
        v7.V.Put(Num(0));
      end;
      v13.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('-',CastTo(Scalar('BITSET'),v13),v3),v2)));
      v5.V.Item(v7.V.N).V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),v13),AddRange(Scalar('BITSET'),Num(31),nil))));
      Builtin('INC',[v7]);
      v4.V.Item(v13.V.N).V.Put(v14);
    end;
    function p15(const A: array of ICell): ICell; { SetTag }
    var
      v16: ICell;
      tmp17: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v16:=A[0].V.Clone;
      v1.V.Put(v16);
      tmp17 := v16.V.Clone;
      if Matches(tmp17,Num(0),nil) then begin
        v2.V.Put(Scalar('BITSET'));
      end else
      if Matches(tmp17,Num(1),nil) then begin
        v2.V.Put(AddRange(Scalar('BITSET'),Num(30),nil));
      end else
      if Matches(tmp17,Num(2),nil) then begin
        v2.V.Put(AddRange(Scalar('BITSET'),Num(31),nil));
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p18(const A: array of ICell): ICell; { CalcPH }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p19(const A: array of ICell): ICell; { GetCode }
    var
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0].V.Clone;
      v20.V.Put(ArcBinary('MOD',v20,Num(1048576)));
      Exit(Builtin('ADR',[v4.V.Item(v20.V.N)]).V.Clone);
    end;
    function p21(const A: array of ICell): ICell; { ShowStat }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p22(const A: array of ICell): ICell; { Finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('BIO.SetEof',[v9,ArcBinary('+',ArcBinary('*',v6,Num(4096)),ArcBinary('*',v7,Num(4)))]);
      if ArcBinary('>',v7,Num(0)).V.Truth then begin
        H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v9,v6,Builtin('ADR',[v5]),ArcBinary('+',ArcBinary('*',v7,Num(4)),Num(4))]),v8]);
      end;
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v9]),v8]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('BITSET');
    v3:=Scalar('BITSET');
    v4:=ArcVector(Num(0),Num(65535),Scalar('WORD'));
    v5:=ArcVector(Num(0),Num(1023),Scalar('INTEGER'));
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=H.NewValue('FsPublic.FileName');
    v9:=H.NewValue('FsPublic.File');
    v8.V.Put(TextValue(#65#68#82#46#83#84));
    v3.V.Put(AddRange(AddRange(Scalar('BITSET'),Num(30),nil),Num(31),nil));
    p15([Num(0)]);
    H.Lookup('intRAM.MMon').V.Put(Bool(False));
    v6.V.Put(Num(0));
    v7.V.Put(Num(0));
    H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v9,v8]),v8]);
    H.Call('Resource.Final',[Callback(@p22)]);
    if Entry='CoreRD' then Exit(p10(Args));
    if Entry='CoreWR' then Exit(p12(Args));
    if Entry='SetTag' then Exit(p15(Args));
    if Entry='CalcPH' then Exit(p18(Args));
    if Entry='GetCode' then Exit(p19(Args));
    if Entry='ShowStat' then Exit(p21(Args));
    if Entry='Finish' then Exit(p22(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.CD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.OpenOnDir']);
  H.Require(['BIO.SetEof']);
  H.Require(['BIO.bWrite']);
  H.Require(['BIO.checkHALT']);
  H.Require(['FsPublic.File']);
  H.Require(['FsPublic.FileName']);
  H.Require(['Resource.Final']);
  H.Require(['intRAM.MMon']);
  Result:=Main([]);
end;
end.

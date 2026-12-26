unit ld;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { ld }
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
    tmp16: Integer;
    tmp17: Integer;
    tmp18: Integer;
    tmp19: Integer;
  begin
    Result:=nil;
    v1:=ArcBinary('DIV',Num(65360),Num(2));
    v2:=ArcBinary('+',v1,Num(1));
    v3:=ArcBinary('+',v1,Num(2));
    v4:=ArcBinary('+',v1,Num(3));
    v5:=ArcVector(Num(0),Num(4095),ArcVector(Num(0),Num(7),Scalar('CHAR')));
    v6:=H.NewValue('FsPublic.FileName');
    v7:=H.NewValue('FsPublic.File');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v12:=Scalar('INTEGER');
    v13:=ArcVector(Num(0),Num(3),Scalar('CHAR'));
    v14:=Scalar('INTEGER');
    v15:=Scalar('INTEGER');
    v5.V.Item(Num(0).V.N).V.Item(Num(0).V.N).V.Put(Character(0));
    v5.V.Item(Num(0).V.N).V.Item(Num(1).V.N).V.Put(Character(0));
    v5.V.Item(Num(0).V.N).V.Item(Num(2).V.N).V.Put(Character(0));
    v5.V.Item(Num(0).V.N).V.Item(Num(3).V.N).V.Put(Character(0));
    H.Call('KRONOS.MOVE',[ArcBinary('+',Builtin('ADR',[v5]),Num(1)),Builtin('ADR',[v5]),ArcBinary('-',Builtin('SIZE',[v5]),Num(1))]);
    H.Call('Args.ScanFlags',[]);
    H.Call('Args.TakeWord',[v6]);
    H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v7,v6]),v6]);
    v8.V.Put(ArcBinary('*',Builtin('SIZE',[v5]),Num(4)));
    if ArcBinary('>',v8,H.Call('BIO.GetEof',[v7])).V.Truth then begin
      v8.V.Put(H.Call('BIO.GetEof',[v7]));
    end;
    H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v7,Num(0),Builtin('ADR',[v5]),v8]),v6]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v7]),v6]);
    H.Call('Labtam8086.InitBCB',[H.Call('Labtam8086.Channel',[Num(3)])]);
    H.Lookup('Labtam8086.SISO').V.Put(Bool(False));
    H.Lookup('Labtam8086.NewLine').V.Put(Bool(False));
    H.Lookup('Labtam8086.EndString').V.Put(Bool(False));
    v9.V.Put(Num(0));
    tmp16 := Builtin('HIGH',[v5]).V.N;
    tmp17 := Num(1).V.N;
    while InLoop(v9,tmp16,tmp17) do begin
      ExCheckpoint;
      if ArcBinary('=',ArcBinary('MOD',v9,Num(100)),Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#53#100#92#114),v9]);
      end;
      v10.V.Put(Num(0));
      tmp18 := Num(7).V.N;
      tmp19 := Num(1).V.N;
      while InLoop(v10,tmp18,tmp19) do begin
        ExCheckpoint;
        v13.V.Item(Num(0).V.N).V.Put(v5.V.Item(v9.V.N).V.Item(ArcBinary('-',Num(7),v10).V.N));
        v14.V.Put(Num(0));
        v15.V.Put(Num(1));
        repeat
          ExCheckpoint;
          H.Call('Labtam8086.puts',[v13,v14,v15]);
        until ArcBinary('=',v15,Num(0)).V.Truth;
        Advance(v10,tmp19);
      end;
      Advance(v9,tmp17);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Args.ScanFlags']);
  H.Require(['Args.TakeWord']);
  H.Require(['BIO.CD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.GetEof']);
  H.Require(['BIO.OpenOnDir']);
  H.Require(['BIO.bRead']);
  H.Require(['BIO.checkHALT']);
  H.Require(['FsPublic.File']);
  H.Require(['FsPublic.FileName']);
  H.Require(['KRONOS.MOVE']);
  H.Require(['Labtam8086.Channel']);
  H.Require(['Labtam8086.EndString']);
  H.Require(['Labtam8086.InitBCB']);
  H.Require(['Labtam8086.NewLine']);
  H.Require(['Labtam8086.SISO']);
  H.Require(['Labtam8086.puts']);
  H.Require(['Terminal.print']);
  Result:=Main([]);
end;
end.

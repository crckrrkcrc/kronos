unit ExFor;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { for }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    function p5(const A: array of ICell): ICell; { Fpstart }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fcScan.InitZeroScan',[v2]);
      H.Call('fcGen.InitGen',[v3]);
      H.Call('fcGen.InitPool',[v3]);
      H.Call('objFile.CreateObj',[v3]);
      v4.V.Put(Num(0));
      H.Lookup('fcDcl.ProcNo').V.Put(Num(1));
    end;
    function p6(const A: array of ICell): ICell; { Fpfinish }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fcGen.pSpool',[]);
      H.Call('objFile.pTag',[H.Lookup('objFile.EOF')]);
      H.Call('objFile.CloseObj',[]);
    end;
    function p7(const A: array of ICell): ICell; { UnitParser }
    var
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v8:=Scalar('INTEGER');
      H.Call('fcScan.InitScan',[]);
      H.Call('fcStm.InitLabels',[]);
      H.Call('fcStm.InitStm',[]);
      H.Call('fcDcl.declare',[]);
      if H.Call('Args.Flag?',[TextValue(#116)]).V.Truth then begin
        H.Call('fcObj.VisIdTable',[]);
      end;
      while True do begin
        ExCheckpoint;
        H.Call('fcStm.Statement',[]);
        if H.Lookup('fcStm.EndUnit').V.Truth then begin
          v8.V.Put(ArcBinary('-',ArcBinary('-',H.Lookup('fcDcl.Toffs'),H.Lookup('fcDcl.Mapoffs')),H.Lookup('fcDcl.Maplength')));
          H.Call('objFile.pEndproc',[H.Lookup('fcDcl.ProcId'),H.Lookup('fcDcl.Maplength'),H.Lookup('fcDcl.Loffs'),v8]);
          Break;
        end;
        if ArcBinary('=',H.Lookup('fcDcl.self'),H.Lookup('for.blockdata')).V.Truth then begin
          H.Call('fcScan.Error',[Num(44)]);
        end;
        H.Call('fcScan.NewLine',[]);
      end;
      H.Call('fcStm.FinishCheck',[]);
      v4.V.Put(ArcBinary('+',v4,H.Lookup('fcScan.ErrorCo')));
      if ArcBinary('=',H.Lookup('fcScan.ErrorCo'),Num(0)).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#238#197#212#32#207#219#201#194#207#203#32#92#110)]);
      end
      else begin
        H.Call('StdIO.Show',[TextValue(#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42)]);
        H.Call('StdIO.print',[TextValue(#254#201#211#204#207#32#207#219#201#194#207#203#32#37#100#92#110),H.Lookup('fcScan.ErrorCo')]);
      end;
      if H.Call('Args.Flag?',[TextValue(#116)]).V.Truth then begin
        H.Call('fcObj.VisIdTable',[]);
      end;
    end;
    function p9(const A: array of ICell): ICell; { Parser }
    begin
      Result:=nil;
      CheckCount(A,0);
      p5([]);
      repeat
        ExCheckpoint;
        p7([]);
        H.Call('fcHeap.ReleaseHeap',[]);
      until H.Lookup('fcScan.BuffIsEmpty').V.Truth;
      p6([]);
    end;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v2:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v3:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v4:=Scalar('INTEGER');
    H.Call('Args.ScanFlags',[]);
    while True do begin
      ExCheckpoint;
      H.Call('Args.TakeWord',[v2]);
      if ArcBinary('=',v2.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        Break;
      end;
      v1.V.Put(v2);
      H.Call('FileNames.LastPart',[v1,v3]);
      p9([]);
    end;
    if Entry='Fpstart' then Exit(p5(Args));
    if Entry='Fpfinish' then Exit(p6(Args));
    if Entry='UnitParser' then Exit(p7(Args));
    if Entry='Parser' then Exit(p9(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Args.Flag?']);
  H.Require(['Args.ScanFlags']);
  H.Require(['Args.TakeWord']);
  H.Require(['FileNames.LastPart']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.print']);
  H.Require(['fcDcl.Loffs']);
  H.Require(['fcDcl.Maplength']);
  H.Require(['fcDcl.Mapoffs']);
  H.Require(['fcDcl.ProcId']);
  H.Require(['fcDcl.ProcNo']);
  H.Require(['fcDcl.Toffs']);
  H.Require(['fcDcl.declare']);
  H.Require(['fcDcl.self']);
  H.Require(['fcGen.InitGen']);
  H.Require(['fcGen.InitPool']);
  H.Require(['fcGen.pSpool']);
  H.Require(['fcHeap.ReleaseHeap']);
  H.Require(['fcObj.VisIdTable']);
  H.Require(['fcScan.BuffIsEmpty']);
  H.Require(['fcScan.Error']);
  H.Require(['fcScan.ErrorCo']);
  H.Require(['fcScan.InitScan']);
  H.Require(['fcScan.InitZeroScan']);
  H.Require(['fcScan.NewLine']);
  H.Require(['fcStm.EndUnit']);
  H.Require(['fcStm.FinishCheck']);
  H.Require(['fcStm.InitLabels']);
  H.Require(['fcStm.InitStm']);
  H.Require(['fcStm.Statement']);
  H.Require(['for.blockdata']);
  H.Require(['objFile.CloseObj']);
  H.Require(['objFile.CreateObj']);
  H.Require(['objFile.EOF']);
  H.Require(['objFile.pEndproc']);
  H.Require(['objFile.pTag']);
  Result:=Main([]);
end;
end.

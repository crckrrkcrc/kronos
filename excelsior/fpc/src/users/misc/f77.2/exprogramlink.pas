unit ExProgramlink;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { link }
  var
    v2: ICell; { fname }
    function proc1(const A: array of ICell): ICell; { Run }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('lkPass.Pass1',[]);
      H.Call('lkPass.AfterPass1',[]);
      H.Call('lkPass.BeforePass2',[]);
      H.Call('lkPass.Pass2',[]);
      H.Call('lkPass.AfterPass2',[]);
    end;
  begin
    Result := nil;
    v2 := H.NewValue('lkPass.filename');
    H.Call('Args.ScanFlags',[]);
    H.Call('lkPass.InitLink',[]);
    H.Lookup('lkPass.filelist').V.Put(Scalar('ADDRESS'));
    H.Lookup('lkPass.objlist').V.Put(Scalar('ADDRESS'));
    H.Lookup('lkPass.liblist').V.Put(Scalar('ADDRESS'));
    while True do begin
      ExCheckpoint;
      H.Call('Args.TakeWord',[v2]);
      if Binary('=',v2.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        Break;
      end;
      H.Call('fcHeap.Give',[H.Lookup('lkPass.curfile'),Builtin('SIZE',[H.Lookup('lkPass.fileDesc')])]);
      StoreValue(H.Lookup('lkPass.curfile').V.Deref.V.Field('fname'),v2);
      StoreValue(H.Lookup('lkPass.curfile').V.Deref.V.Field('fnext'),Scalar('ADDRESS'));
      if Binary('=',H.Lookup('lkPass.filelist'),Scalar('ADDRESS')).V.Truth then begin
        H.Lookup('lkPass.filelist').V.Put(H.Lookup('lkPass.curfile'));
      end;
      if Binary('#',H.Lookup('lkPass.objlist'),Scalar('ADDRESS')).V.Truth then begin
        StoreValue(H.Lookup('lkPass.objlist').V.Deref.V.Field('fnext'),H.Lookup('lkPass.curfile'));
      end;
      H.Lookup('lkPass.objlist').V.Put(H.Lookup('lkPass.curfile'));
    end;
    proc1([]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.ScanFlags','Args.TakeWord','fcHeap.Give','lkPass.AfterPass1','lkPass.AfterPass2','lkPass.BeforePass2','lkPass.InitLink','lkPass.Pass1','lkPass.Pass2','lkPass.curfile','lkPass.fileDesc','lkPass.filelist','lkPass.filename','lkPass.liblist','lkPass.objlist']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

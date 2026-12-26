unit osCodeInfo;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { osCodeInfo }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    function p5(const A: array of ICell): ICell; { currentVersion }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v2.V.Clone);
    end;
    function p6(const A: array of ICell): ICell; { version }
    var
      v7: ICell;
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v7:=A[0].V.Clone;
      v8:=H.NewValue('osCodeInfo.StrPtr');
      v8.V.Put(v7);
      Exit(Builtin('ORD',[v8.V.Deref.V.Item(Num(1).V.N)]).V.Clone);
    end;
    function p9(const A: array of ICell): ICell; { infoSize }
    var
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v10:=A[0].V.Clone;
      if ArcBinary('=',p6([v10]),Num(1)).V.Truth then begin
        Exit(Num(16).V.Clone);
      end
      else begin
        Exit(Num(9).V.Clone);
      end;
    end;
    function p11(const A: array of ICell): ICell; { getInfo }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
      v15: ICell;
      tmp16: ICell;
      tmp17: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v12:=A[0].V.Clone;
      v13:=A[1];
      v14:=Scalar('ADDRESS');
      v15:=Scalar('ADDRESS');
      v14.V.Put(v12);
      v15.V.Put(v12);
      v13.V.Field('version').V.Put(p6([v12]));
      tmp16:=v13;
      tmp17 := Callback(@p6).V.Clone;
      if Matches(tmp17,Num(1),nil) then begin
        ArcField(H,[tmp16],'defTime','osCodeInfo.defTime').V.Put(v14.V.Deref.V.Item(Num(1).V.N));
        ArcField(H,[tmp16],'impTime','osCodeInfo.impTime').V.Put(v14.V.Deref.V.Item(Num(2).V.N));
        ArcField(H,[tmp16],'strOfs','osCodeInfo.strOfs').V.Put(p9([v12]));
        ArcField(H,[tmp16],'name','osCodeInfo.name').V.Put(ArcBinary('+',v12,ArcField(H,[tmp16],'strOfs','osCodeInfo.strOfs')));
        ArcField(H,[tmp16],'codeOfs','osCodeInfo.codeOfs').V.Put(ArcBinary('+',v14.V.Deref.V.Item(Num(3).V.N),ArcField(H,[tmp16],'strOfs','osCodeInfo.strOfs')));
        ArcField(H,[tmp16],'extOfs','osCodeInfo.extOfs').V.Put(ArcBinary('+',v14.V.Deref.V.Item(Num(4).V.N),ArcField(H,[tmp16],'codeOfs','osCodeInfo.codeOfs')));
        ArcField(H,[tmp16],'stack0','osCodeInfo.stack0').V.Put(v14.V.Deref.V.Item(Num(5).V.N));
        ArcField(H,[tmp16],'addstk','osCodeInfo.addstk').V.Put(v14.V.Deref.V.Item(Num(6).V.N));
        ArcField(H,[tmp16],'noglo','osCodeInfo.noglo').V.Put(v14.V.Deref.V.Item(Num(7).V.N));
        ArcField(H,[tmp16],'noext','osCodeInfo.noext').V.Put(v14.V.Deref.V.Item(Num(8).V.N));
        ArcField(H,[tmp16],'noproc','osCodeInfo.noproc').V.Put(v14.V.Deref.V.Item(Num(9).V.N));
        ArcField(H,[tmp16],'compiler','osCodeInfo.compiler').V.Put(H.Call('osCodeInfo.String4',[Builtin('ADR',[v14.V.Deref.V.Item(Num(12).V.N)])]));
        ArcField(H,[tmp16],'size','osCodeInfo.size').V.Put(v14.V.Deref.V.Item(Num(11).V.N));
      end else
      if Matches(tmp17,v2,nil) then begin
        Builtin('ASSERT',[ArcBinary('=',v14.V.Deref.V.Item(v4.V.N),v1),Num(79)]);
        ArcField(H,[tmp16],'defTime','osCodeInfo.defTime').V.Put(v14.V.Deref.V.Item(Num(1).V.N));
        ArcField(H,[tmp16],'impTime','osCodeInfo.impTime').V.Put(v14.V.Deref.V.Item(Num(2).V.N));
        ArcField(H,[tmp16],'codeOfs','osCodeInfo.codeOfs').V.Put(v14.V.Deref.V.Item(Num(3).V.N));
        ArcField(H,[tmp16],'extOfs','osCodeInfo.extOfs').V.Put(v14.V.Deref.V.Item(Num(4).V.N));
        ArcField(H,[tmp16],'stack0','osCodeInfo.stack0').V.Put(v14.V.Deref.V.Item(Num(5).V.N));
        ArcField(H,[tmp16],'addstk','osCodeInfo.addstk').V.Put(v14.V.Deref.V.Item(Num(6).V.N));
        ArcField(H,[tmp16],'size','osCodeInfo.size').V.Put(v14.V.Deref.V.Item(Num(8).V.N));
        ArcField(H,[tmp16],'compiler','osCodeInfo.compiler').V.Put(H.Call('osCodeInfo.String4',[Builtin('ADR',[v14.V.Deref.V.Item(Num(7).V.N)])]));
        ArcField(H,[tmp16],'strOfs','osCodeInfo.strOfs').V.Put(p9([v12]));
        ArcField(H,[tmp16],'name','osCodeInfo.name').V.Put(ArcBinary('+',v12,ArcField(H,[tmp16],'strOfs','osCodeInfo.strOfs')));
        ArcField(H,[tmp16],'noproc','osCodeInfo.noproc').V.Put(Builtin('ORD',[v15.V.Deref.V.Item(Num(0).V.N)]));
        ArcField(H,[tmp16],'noglo','osCodeInfo.noglo').V.Put(Builtin('ORD',[v15.V.Deref.V.Item(Num(2).V.N)]));
        ArcField(H,[tmp16],'noext','osCodeInfo.noext').V.Put(Builtin('ORD',[v15.V.Deref.V.Item(Num(3).V.N)]));
      end else
      begin
        Builtin('ASSERT',[Bool(False),Num(79)]);
      end;
    end;
    function p18(const A: array of ICell): ICell; { putInfo }
    var
      v19: ICell;
      v20: ICell;
      v21: ICell;
      v22: ICell;
      tmp23: ICell;
      tmp24: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v19:=A[0].V.Clone;
      v20:=A[1];
      v21:=Scalar('ADDRESS');
      v22:=Scalar('ADDRESS');
      v21.V.Put(v19);
      v22.V.Put(v19);
      v20.V.Field('version').V.Put(p6([v19]));
      tmp23:=v20;
      tmp24 := Callback(@p6).V.Clone;
      if Matches(tmp24,Num(1),nil) then begin
        StoreValue(v21.V.Deref.V.Item(Num(1).V.N),ArcField(H,[tmp23],'defTime','osCodeInfo.defTime'));
        StoreValue(v21.V.Deref.V.Item(Num(2).V.N),ArcField(H,[tmp23],'impTime','osCodeInfo.impTime'));
        StoreValue(v21.V.Deref.V.Item(Num(3).V.N),ArcBinary('-',ArcField(H,[tmp23],'codeOfs','osCodeInfo.codeOfs'),ArcField(H,[tmp23],'strOfs','osCodeInfo.strOfs')));
        StoreValue(v21.V.Deref.V.Item(Num(4).V.N),ArcBinary('-',ArcField(H,[tmp23],'extOfs','osCodeInfo.extOfs'),ArcField(H,[tmp23],'codeOfs','osCodeInfo.codeOfs')));
        StoreValue(v21.V.Deref.V.Item(Num(5).V.N),ArcField(H,[tmp23],'stack0','osCodeInfo.stack0'));
        StoreValue(v21.V.Deref.V.Item(Num(6).V.N),ArcField(H,[tmp23],'addstk','osCodeInfo.addstk'));
        StoreValue(v21.V.Deref.V.Item(Num(7).V.N),ArcField(H,[tmp23],'noglo','osCodeInfo.noglo'));
        StoreValue(v21.V.Deref.V.Item(Num(8).V.N),ArcField(H,[tmp23],'noext','osCodeInfo.noext'));
        StoreValue(v21.V.Deref.V.Item(Num(9).V.N),ArcField(H,[tmp23],'noproc','osCodeInfo.noproc'));
        StoreValue(H.Call('osCodeInfo.String4',[Builtin('ADR',[v21.V.Deref.V.Item(Num(12).V.N)])]),ArcField(H,[tmp23],'compiler','osCodeInfo.compiler'));
        StoreValue(v21.V.Deref.V.Item(Num(11).V.N),ArcField(H,[tmp23],'size','osCodeInfo.size'));
      end else
      if Matches(tmp24,v2,nil) then begin
        StoreValue(v21.V.Deref.V.Item(v4.V.N),v1);
        StoreValue(v21.V.Deref.V.Item(Num(1).V.N),ArcField(H,[tmp23],'defTime','osCodeInfo.defTime'));
        StoreValue(v21.V.Deref.V.Item(Num(2).V.N),ArcField(H,[tmp23],'impTime','osCodeInfo.impTime'));
        StoreValue(v21.V.Deref.V.Item(Num(3).V.N),ArcField(H,[tmp23],'codeOfs','osCodeInfo.codeOfs'));
        StoreValue(v21.V.Deref.V.Item(Num(4).V.N),ArcField(H,[tmp23],'extOfs','osCodeInfo.extOfs'));
        StoreValue(v21.V.Deref.V.Item(Num(5).V.N),ArcField(H,[tmp23],'stack0','osCodeInfo.stack0'));
        StoreValue(v21.V.Deref.V.Item(Num(6).V.N),ArcField(H,[tmp23],'addstk','osCodeInfo.addstk'));
        StoreValue(v21.V.Deref.V.Item(Num(8).V.N),ArcField(H,[tmp23],'size','osCodeInfo.size'));
        StoreValue(v22.V.Deref.V.Item(Num(0).V.N),ArcField(H,[tmp23],'noproc','osCodeInfo.noproc'));
        StoreValue(v22.V.Deref.V.Item(Num(2).V.N),ArcField(H,[tmp23],'noglo','osCodeInfo.noglo'));
        StoreValue(v22.V.Deref.V.Item(Num(3).V.N),ArcField(H,[tmp23],'noext','osCodeInfo.noext'));
        StoreValue(H.Call('osCodeInfo.String4',[Builtin('ADR',[v21.V.Deref.V.Item(Num(7).V.N)])]),ArcField(H,[tmp23],'compiler','osCodeInfo.compiler'));
      end else
      begin
        Builtin('ASSERT',[Bool(False),Num(79)]);
      end;
    end;
    function p25(const A: array of ICell): ICell; { default }
    var
      v26: ICell;
      tmp27: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0];
      tmp27:=v26;
      Callback(@p6).V.Put(v2);
      ArcField(H,[tmp27],'name','osCodeInfo.name').V.Put(Scalar('ADDRESS'));
      ArcField(H,[tmp27],'compiler','osCodeInfo.compiler').V.Put(TextValue(#77#50));
      ArcField(H,[tmp27],'defTime','osCodeInfo.defTime').V.Put(Num(0));
      ArcField(H,[tmp27],'impTime','osCodeInfo.impTime').V.Put(Num(0));
      ArcField(H,[tmp27],'noproc','osCodeInfo.noproc').V.Put(Num(0));
      ArcField(H,[tmp27],'noglo','osCodeInfo.noglo').V.Put(Num(0));
      ArcField(H,[tmp27],'noext','osCodeInfo.noext').V.Put(Num(0));
      ArcField(H,[tmp27],'strOfs','osCodeInfo.strOfs').V.Put(Num(0));
      ArcField(H,[tmp27],'codeOfs','osCodeInfo.codeOfs').V.Put(Num(0));
      ArcField(H,[tmp27],'extOfs','osCodeInfo.extOfs').V.Put(Num(0));
      ArcField(H,[tmp27],'size','osCodeInfo.size').V.Put(Num(0));
      ArcField(H,[tmp27],'stack0','osCodeInfo.stack0').V.Put(Num(0));
      ArcField(H,[tmp27],'addstk','osCodeInfo.addstk').V.Put(ArcBinary('*',Num(16),Num(256)));
    end;
    function p28(const A: array of ICell): ICell; { noExternals }
    var
      v29: ICell;
      v30: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v29:=A[0].V.Clone;
      v30:=H.NewValue('osCodeInfo.Info');
      p11([v29,v30]);
      Exit(v30.V.Field('noext').V.Clone);
    end;
    function p31(const A: array of ICell): ICell; { noGlobals }
    var
      v32: ICell;
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v32:=A[0].V.Clone;
      v33:=H.NewValue('osCodeInfo.Info');
      p11([v32,v33]);
      Exit(v33.V.Field('noglo').V.Clone);
    end;
    function p34(const A: array of ICell): ICell; { defTime }
    var
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v35:=A[0].V.Clone;
      v36:=H.NewValue('osCodeInfo.Info');
      p11([v35,v36]);
      Exit(v36.V.Field('defTime').V.Clone);
    end;
    function p37(const A: array of ICell): ICell; { impTime }
    var
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v38:=A[0].V.Clone;
      v39:=H.NewValue('osCodeInfo.Info');
      p11([v38,v39]);
      Exit(v39.V.Field('impTime').V.Clone);
    end;
    function p40(const A: array of ICell): ICell; { address }
    var
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v41:=A[0].V.Clone;
      Result:=H.Call('osCodeInfo.CODE.address.6bff4d14b8',A);
    end;
    function p42(const A: array of ICell): ICell; { Code }
    var
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v43:=A[0].V.Clone;
      v44:=Scalar('ADDRESS');
      Builtin('INC',[v43]);
      v44.V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),v43.V.Deref),ArcBinary('-',v3,v4)));
      if ArcBinary('=',v44.V.Deref,v1).V.Truth then begin
        Exit(p40([ArcBinary('-',CastTo(Scalar('INTEGER'),v43.V.Deref),v3)]).V.Clone);
      end
      else begin
        Exit(p40([ArcBinary('-',CastTo(Scalar('INTEGER'),v43.V.Deref),Num(16))]).V.Clone);
      end;
    end;
    function p45(const A: array of ICell): ICell; { FirstExternal }
    var
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v46:=A[0].V.Clone;
      v47:=A[1];
      v48:=A[2];
      v49:=H.NewValue('osCodeInfo.Info');
      v50:=Scalar('ADDRESS');
      p11([v46,v49]);
      if ArcBinary('=',v49.V.Field('version'),v2).V.Truth then begin
        v50.V.Put(ArcBinary('+',v46,v49.V.Field('extOfs')));
        v47.V.Put(ArcBinary('+',v50,Num(1)));
        v48.V.Put(v50.V.Deref);
      end
      else begin
        v47.V.Put(ArcBinary('+',v46,v49.V.Field('extOfs')));
        v48.V.Put(ArcUnary('-',Num(1)));
      end;
    end;
    function p51(const A: array of ICell): ICell; { NextExternal }
    var
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v52:=A[0].V.Clone;
      v53:=A[1];
      v54:=A[2];
      v55:=Scalar('INTEGER');
      v56:=Scalar('ADDRESS');
      v55.V.Put(Num(0));
      while ArcBinary('#',v53.V.Deref.V.Item(v55.V.N),Character(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v55]);
      end;
      v55.V.Put(ArcBinary('+',v55,ArcBinary('-',Num(4),ArcBinary('MOD',v55,Num(4)))));
      if ArcBinary('=',p6([v52]),v2).V.Truth then begin
        v56.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v53),ArcBinary('DIV',v55,Num(4))));
        v53.V.Put(ArcBinary('+',v56,Num(1)));
        v54.V.Put(v56.V.Deref);
      end
      else begin
        v53.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),v53),ArcBinary('DIV',v55,Num(4))));
        v54.V.Put(ArcUnary('-',Num(1)));
      end;
    end;
    function p57(const A: array of ICell): ICell; { ModuleName }
    var
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v58:=A[0].V.Clone;
      v58.V.Put(ArcBinary('+',v58,Num(1)));
      Exit(p40([v58.V.Deref]).V.Clone);
    end;
    function p59(const A: array of ICell): ICell; { Entry }
    var
      v60: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v60:=A[0].V.Clone;
      v60.V.Put(ArcBinary('-',v60,Num(1)));
      Exit(p40([v60.V.Deref]).V.Clone);
    end;
    function p61(const A: array of ICell): ICell; { ProcTableAddress }
    var
      v62: ICell;
      v63: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v62:=A[0].V.Clone;
      v63:=H.NewValue('osCodeInfo.Info');
      p11([v62,v63]);
      Exit(p40([ArcBinary('+',v62,v63.V.Field('codeOfs'))]).V.Clone);
    end;
    function p64(const A: array of ICell): ICell; { StringsAddress }
    var
      v65: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v65:=A[0].V.Clone;
      Exit(p40([ArcBinary('+',v65,Num(16))]).V.Clone);
    end;
    function p66(const A: array of ICell): ICell; { CodeName }
    var
      v67: ICell;
      v68: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v67:=A[0].V.Clone;
      v68:=H.NewValue('osCodeInfo.Info');
      p11([v67,v68]);
      Exit(v68.V.Field('name').V.Clone);
    end;
    function p69(const A: array of ICell): ICell; { getSize }
    var
      v70: ICell;
      v71: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v70:=A[0].V.Clone;
      v71:=H.NewValue('osCodeInfo.Info');
      p11([v70,v71]);
      Exit(v71.V.Field('size').V.Clone);
    end;
    function p72(const A: array of ICell): ICell; { putSize }
    var
      v73: ICell;
      v74: ICell;
      v75: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v73:=A[0].V.Clone;
      v74:=A[1].V.Clone;
      v75:=H.NewValue('osCodeInfo.Info');
      p11([v73,v75]);
      v75.V.Field('size').V.Put(v74);
      p18([v73,v75]);
    end;
  begin
    Result:=nil;
    v1:=Num(1146041380);
    v2:=Num(2);
    v3:=Num(10);
    v4:=Num(9);
    H.Call('Universe.IamUnic',[]);
    if Entry='currentVersion' then Exit(p5(Args));
    if Entry='version' then Exit(p6(Args));
    if Entry='infoSize' then Exit(p9(Args));
    if Entry='getInfo' then Exit(p11(Args));
    if Entry='putInfo' then Exit(p18(Args));
    if Entry='default' then Exit(p25(Args));
    if Entry='noExternals' then Exit(p28(Args));
    if Entry='noGlobals' then Exit(p31(Args));
    if Entry='defTime' then Exit(p34(Args));
    if Entry='impTime' then Exit(p37(Args));
    if Entry='address' then Exit(p40(Args));
    if Entry='Code' then Exit(p42(Args));
    if Entry='FirstExternal' then Exit(p45(Args));
    if Entry='NextExternal' then Exit(p51(Args));
    if Entry='ModuleName' then Exit(p57(Args));
    if Entry='Entry' then Exit(p59(Args));
    if Entry='ProcTableAddress' then Exit(p61(Args));
    if Entry='StringsAddress' then Exit(p64(Args));
    if Entry='CodeName' then Exit(p66(Args));
    if Entry='getSize' then Exit(p69(Args));
    if Entry='putSize' then Exit(p72(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Universe.IamUnic']);
  H.Require(['osCodeInfo.CODE.address.6bff4d14b8']);
  H.Require(['osCodeInfo.CodePtr']);
  H.Require(['osCodeInfo.Info']);
  H.Require(['osCodeInfo.StrPtr']);
  H.Require(['osCodeInfo.String4']);
  Result:=Main([]);
end;
end.

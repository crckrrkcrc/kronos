unit VD;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { VD }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    function p4(const A: array of ICell): ICell; { get_spec }
    var
      v5: ICell;
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v5:=A[0];
      v6:=Scalar('INTEGER');
      if ArcBinary('=',v5.V.Field('drn'),Num(0)).V.Truth then begin
        v6.V.Put(Num(4896));
      end
      else begin
        v6.V.Put(Num(4896));
      end;
      v5.V.Field('dmode').V.Put(ArcBinary('+',H.Lookup('defRequest.ready'),H.Lookup('defRequest.wint')));
      v5.V.Field('ssc').V.Put(v1);
      v5.V.Field('secsize').V.Put(v2);
      v5.V.Field('minsec').V.Put(ArcUnary('-',Num(1)));
      v5.V.Field('maxsec').V.Put(ArcUnary('-',Num(1)));
      v5.V.Field('cyls').V.Put(ArcUnary('-',Num(1)));
      v5.V.Field('ressec').V.Put(ArcUnary('-',Num(1)));
      v5.V.Field('heads').V.Put(ArcUnary('-',Num(1)));
      v5.V.Field('precomp').V.Put(ArcUnary('-',Num(1)));
      v5.V.Field('rate').V.Put(ArcUnary('-',Num(1)));
      v5.V.Field('dsecs').V.Put(v6);
    end;
    function p7(const A: array of ICell): ICell; { set_spec }
    var
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v8:=A[0];
    end;
    function p9(const A: array of ICell): ICell; { drive }
    var
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v10:=A[0].V.Clone;
      Result:=H.Call('VD.CODE.drive.42ba9730b0',A);
    end;
    function p11(const A: array of ICell): ICell; { read }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v12:=A[0].V.Clone;
      v13:=A[1].V.Clone;
      v14:=A[2].V.Clone;
      Result:=H.Call('VD.CODE.read.c9a459984f',A);
    end;
    function p15(const A: array of ICell): ICell; { write }
    var
      v16: ICell;
      v17: ICell;
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v16:=A[0].V.Clone;
      v17:=A[1].V.Clone;
      v18:=A[2].V.Clone;
      Result:=H.Call('VD.CODE.write.3bb4221452',A);
    end;
    function p19(const A: array of ICell): ICell; { doio }
    var
      v20: ICell;
      tmp21: ICell;
      tmp22: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0];
      tmp21:=v20;
      ArcField(H,[tmp21],'res','VD.res').V.Put(H.Lookup('defErrors.ok'));
      tmp22 := v20.V.Field('op').V.Clone;
      if Matches(tmp22,H.Lookup('defRequest.NOP'),nil) then begin
      end else
      if Matches(tmp22,H.Lookup('defRequest.READ'),nil) then begin
        if Bool(p9([ArcField(H,[tmp21],'drn','VD.drn')]).V.Truth or p11([ArcField(H,[tmp21],'ofs','VD.ofs'),ArcField(H,[tmp21],'buf','VD.buf'),ArcBinary('*',ArcField(H,[tmp21],'len','VD.len'),v2)]).V.Truth).V.Truth then begin
          ArcField(H,[tmp21],'res','VD.res').V.Put(H.Lookup('defErrors.io_error'));
        end;
      end else
      if Matches(tmp22,H.Lookup('defRequest.WRITE'),nil) then begin
        if Bool(p9([ArcField(H,[tmp21],'drn','VD.drn')]).V.Truth or p15([ArcField(H,[tmp21],'ofs','VD.ofs'),ArcField(H,[tmp21],'buf','VD.buf'),ArcBinary('*',ArcField(H,[tmp21],'len','VD.len'),v2)]).V.Truth).V.Truth then begin
          ArcField(H,[tmp21],'res','VD.res').V.Put(H.Lookup('defErrors.io_error'));
        end;
      end else
      if Matches(tmp22,H.Lookup('defRequest.MOUNT'),nil) then begin
      end else
      if Matches(tmp22,H.Lookup('defRequest.UNMOUNT'),nil) then begin
      end else
      if Matches(tmp22,H.Lookup('defRequest.SEEK'),nil) then begin
      end else
      if Matches(tmp22,H.Lookup('defRequest.POWER_OFF'),nil) then begin
      end else
      if Matches(tmp22,H.Lookup('defRequest.GET_SPEC'),nil) then begin
        p4([v20]);
      end else
      if Matches(tmp22,H.Lookup('defRequest.SET_SPEC'),nil) then begin
        p7([v20]);
      end else
      if Matches(tmp22,H.Lookup('defRequest.FORMAT'),nil) then begin
      end else
      begin
        v20.V.Field('res').V.Put(H.Lookup('defErrors.inv_op'));
      end;
    end;
    function p23(const A: array of ICell): ICell; { define }
    var
      v24: ICell;
      v25: ICell;
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v24:=A[0].V.Clone;
      v25:=A[1].V.Clone;
      v26:=Scalar('INTEGER');
      v26.V.Put(H.Call('osFiles.define_driver',[v24,v24,v25,H.Lookup('osFiles.disk'),Callback(@p19)]));
      if ArcBinary('#',v26,H.Lookup('defErrors.ok')).V.Truth then begin
        Builtin('ASSERT',[Bool(False),v26]);
      end;
      H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v24,Bool(True)]);
    end;
  begin
    Result:=nil;
    v1:=Num(12);
    v2:=ArcBinary('<<',Num(1),v1);
    v3:=Num(4096);
    p23([TextValue(#118#100#48),Num(0)]);
    p23([TextValue(#118#100#49),Num(1)]);
    p23([TextValue(#118#100#50),Num(2)]);
    p23([TextValue(#118#100#51),Num(3)]);
    H.Call('tskEnv.become_ipr',[]);
    H.Call('osKernel.suspend',[H.Call('osKernel.active',[]),ArcUnary('-',Num(1))]);
    if Entry='get_spec' then Exit(p4(Args));
    if Entry='set_spec' then Exit(p7(Args));
    if Entry='drive' then Exit(p9(Args));
    if Entry='read' then Exit(p11(Args));
    if Entry='write' then Exit(p15(Args));
    if Entry='doio' then Exit(p19(Args));
    if Entry='define' then Exit(p23(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['VD.CODE.drive.42ba9730b0']);
  H.Require(['VD.CODE.read.c9a459984f']);
  H.Require(['VD.CODE.write.3bb4221452']);
  H.Require(['defErrors.inv_op']);
  H.Require(['defErrors.io_error']);
  H.Require(['defErrors.ok']);
  H.Require(['defRequest.FORMAT']);
  H.Require(['defRequest.GET_SPEC']);
  H.Require(['defRequest.MOUNT']);
  H.Require(['defRequest.NOP']);
  H.Require(['defRequest.POWER_OFF']);
  H.Require(['defRequest.READ']);
  H.Require(['defRequest.REQUEST']);
  H.Require(['defRequest.SEEK']);
  H.Require(['defRequest.SET_SPEC']);
  H.Require(['defRequest.UNMOUNT']);
  H.Require(['defRequest.WRITE']);
  H.Require(['defRequest.ready']);
  H.Require(['defRequest.wint']);
  H.Require(['osFiles.define_driver']);
  H.Require(['osFiles.disk']);
  H.Require(['osKernel.active']);
  H.Require(['osKernel.suspend']);
  H.Require(['tskEnv.become_ipr']);
  H.Require(['tskEnv.info']);
  H.Require(['tskEnv.put_str']);
  Result:=Main([]);
end;
end.

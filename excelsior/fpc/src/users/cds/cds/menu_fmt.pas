unit menu_fmt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { MenuFragment }
    function p1(const A: array of ICell): ICell; { menu }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
      v5: ICell;
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
      tmp22: ICell;
      function p9(const A: array of ICell): ICell; { num }
      var
        v10: ICell;
        v11: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v10:=Scalar('INTEGER');
        v11:=Scalar('ADDRESS');
        v10.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          if Bool(ArcBinary('=',v4,Character(0)).V.Truth or ArcBinary('=',v4,TextValue(#124)).V.Truth).V.Truth then begin
            Exit(v10.V.Clone);
          end;
          if ArcBinary('=',v4,TextValue(#44)).V.Truth then begin
            Builtin('INC',[v5]);
            v4.V.Put(v2.V.Item(v5.V.N));
            Exit(v10.V.Clone);
          end;
          if ArcBinary('=',v4,TextValue(#42)).V.Truth then begin
            Builtin('INC',[v5]);
            v4.V.Put(v2.V.Item(v5.V.N));
            if ArcBinary('<=',v6,Builtin('HIGH',[v3])).V.Truth then begin
              v10.V.Put(v3.V.Item(v6.V.N));
              Builtin('INC',[v6]);
            end;
          end
          else
          if Bool(ArcBinary('>=',v4,TextValue(#48)).V.Truth and ArcBinary('<=',v4,TextValue(#57)).V.Truth).V.Truth then begin
            v10.V.Put(ArcBinary('+',ArcBinary('*',v10,Num(10)),ArcBinary('-',Builtin('ORD',[v4]),Builtin('ORD',[TextValue(#48)]))));
            Builtin('INC',[v5]);
            v4.V.Put(v2.V.Item(v5.V.N));
          end
          else
          if ArcBinary('=',v4,TextValue(#63)).V.Truth then begin
            Builtin('INC',[v5]);
            v4.V.Put(v2.V.Item(v5.V.N));
            if ArcBinary('<=',v6,Builtin('HIGH',[v3])).V.Truth then begin
              v11.V.Put(v3.V.Item(v6.V.N));
              Builtin('INC',[v6]);
              if ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth then begin
                v10.V.Put(H.Call('vg.string_len',[v8,v11.V.Deref,Num(0)]));
              end;
            end;
          end
          else begin
            Builtin('INC',[v5]);
            v4.V.Put(v2.V.Item(v5.V.N));
          end;
        end;
      end;
      function p12(const A: array of ICell): ICell; { next }
      begin
        Result:=nil;
        CheckCount(A,0);
        while Bool(ArcBinary('#',v4,TextValue(#124)).V.Truth and ArcBinary('#',v4,Character(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
        end;
        if ArcBinary('=',v4,TextValue(#124)).V.Truth then begin
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
        end;
      end;
      function p13(const A: array of ICell): ICell; { mode }
      var
        v14: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v14:=H.NewValue('vg.modes');
        if ArcBinary('=',v4,TextValue(#98)).V.Truth then begin
          v14.V.Put(H.Lookup('vg.bic'));
        end
        else
        if ArcBinary('=',v4,TextValue(#111)).V.Truth then begin
          v14.V.Put(H.Lookup('vg.or'));
        end
        else
        if ArcBinary('=',v4,TextValue(#120)).V.Truth then begin
          v14.V.Put(H.Lookup('vg.xor'));
        end
        else begin
          v14.V.Put(H.Lookup('vg.rep'));
        end;
        while True do begin
          ExCheckpoint;
          if Bool(ArcBinary('=',v4,Character(0)).V.Truth or ArcBinary('=',v4,TextValue(#124)).V.Truth).V.Truth then begin
            Exit(v14.V.Clone);
          end;
          if ArcBinary('=',v4,TextValue(#44)).V.Truth then begin
            Builtin('INC',[v5]);
            v4.V.Put(v2.V.Item(v5.V.N));
            Exit(v14.V.Clone);
          end;
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
        end;
      end;
      function p15(const A: array of ICell): ICell; { str }
      var
        v16: ICell;
        v17: ICell;
        v18: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v16:=A[0];
        v17:=Scalar('CHAR');
        v18:=Scalar('INTEGER');
        v18.V.Put(Num(0));
        if ArcBinary('=',v4,Character(0)).V.Truth then begin
          v16.V.Put(TextValue(''));
          Exit;
        end;
        if ArcBinary('=',v4,TextValue(#42)).V.Truth then begin
          if ArcBinary('>',v6,Builtin('HIGH',[v3])).V.Truth then begin
            v16.V.Put(TextValue(''));
            Exit;
          end;
          H.Lookup('MenuFragment.p').V.Put(v3.V.Item(v6.V.N));
          Builtin('INC',[v6]);
          while Bool(ArcBinary('<',v18,Builtin('HIGH',[v16])).V.Truth and ArcBinary('#',H.Lookup('MenuFragment.p').V.Deref.V.Item(v18.V.N),Character(0)).V.Truth).V.Truth do begin
            ExCheckpoint;
            v16.V.Item(v18.V.N).V.Put(H.Lookup('MenuFragment.p').V.Deref.V.Item(v18.V.N));
            Builtin('INC',[v18]);
          end;
          v16.V.Item(v18.V.N).V.Put(Character(0));
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
        end
        else begin
          v17.V.Put(v4);
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
          while True do begin
            ExCheckpoint;
            if ArcBinary('=',v4,Character(0)).V.Truth then begin
              v16.V.Item(v18.V.N).V.Put(Character(0));
              Exit;
            end;
            if ArcBinary('=',v4,v17).V.Truth then begin
              Builtin('INC',[v5]);
              v4.V.Put(v2.V.Item(v5.V.N));
              v16.V.Item(v18.V.N).V.Put(Character(0));
              Break;
            end;
            if ArcBinary('<',v18,Builtin('HIGH',[v16])).V.Truth then begin
              v16.V.Item(v18.V.N).V.Put(v4);
              Builtin('INC',[v18]);
            end;
            Builtin('INC',[v5]);
            v4.V.Put(v2.V.Item(v5.V.N));
          end;
        end;
        while True do begin
          ExCheckpoint;
          if Bool(ArcBinary('=',v4,Character(0)).V.Truth or ArcBinary('=',v4,TextValue(#124)).V.Truth).V.Truth then begin
            Exit;
          end;
          if ArcBinary('=',v4,TextValue(#44)).V.Truth then begin
            Builtin('INC',[v5]);
            v4.V.Put(v2.V.Item(v5.V.N));
            Exit;
          end;
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v2:=A[0].V.Clone;
      v3:=A[1];
      v4:=Scalar('CHAR');
      v5:=Scalar('INTEGER');
      v6:=Scalar('INTEGER');
      v7:=H.NewValue('wnd.window');
      v8:=Scalar('BOOLEAN');
      v19:=Scalar('INTEGER');
      v20:=Scalar('INTEGER');
      v21:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v5.V.Put(Num(0));
      v6.V.Put(Num(0));
      v4.V.Put(v2.V.Item(v5.V.N));
      v7.V.Put(Scalar('ADDRESS'));
      v8.V.Put(Bool(False));
      H.Lookup('MenuFragment.cl').V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        tmp22 := v4.V.Clone;
        if Matches(tmp22,Character(0),nil) then begin
          if ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth then begin
            H.Call('wnd.open',[v7]);
          end;
          Exit;
        end else
        if Matches(tmp22,TextValue(#119),nil) then begin
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
          v7.V.Put(H.Call('wnd.create',[p9([]),p9([])]));
          StoreValue(v7.V.Deref.V.Field('x'),p9([]));
          StoreValue(v7.V.Deref.V.Field('y'),p9([]));
          p12([]);
          H.Call('vg.color',[v7,Num(1)]);
          H.Call('vg.frame',[v7,Num(0),Num(0),ArcBinary('-',v7.V.Deref.V.Field('sx'),Num(1)),ArcBinary('-',v7.V.Deref.V.Field('sy'),Num(1))]);
          H.Call('vg.color',[v7,Num(2)]);
          H.Call('vg.box',[v7,Num(0),Num(1),ArcBinary('-',v7.V.Deref.V.Field('sx'),Num(2)),ArcBinary('-',v7.V.Deref.V.Field('sy'),Num(1))]);
        end else
        if Matches(tmp22,TextValue(#102),nil) then begin
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
          v8.V.Put(CastTo(Scalar('BOOLEAN'),p9([])));
          if ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth then begin
            H.Call('vg.prop_font',[v7,v8]);
          end;
          p12([]);
        end else
        if Matches(tmp22,TextValue(#116),nil) then begin
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
          if ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth then begin
            v19.V.Put(p9([]));
            v20.V.Put(p9([]));
            p15([v21]);
            H.Call('vg.write_string',[v7,v19,v20,v21]);
          end;
          p12([]);
        end else
        if Matches(tmp22,TextValue(#98),nil) then begin
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
          v19.V.Put(p9([]));
          v20.V.Put(p9([]));
          H.Lookup('MenuFragment.sx').V.Put(p9([]));
          H.Lookup('MenuFragment.sy').V.Put(p9([]));
          p12([]);
          if ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth then begin
            H.Call('vg.color',[v7,Num(15)]);
          end;
        end else
        if Matches(tmp22,TextValue(#99),nil) then begin
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
          if ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth then begin
            H.Lookup('MenuFragment.cl').V.Put(p9([]));
            H.Call('vg.color',[v7,H.Lookup('MenuFragment.cl')]);
          end;
          p12([]);
        end else
        if Matches(tmp22,TextValue(#109),nil) then begin
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
          if ArcBinary('#',v7,Scalar('ADDRESS')).V.Truth then begin
            H.Call('vg.mode',[v7,p13([])]);
          end;
          p12([]);
        end else
        begin
          Builtin('INC',[v5]);
          v4.V.Put(v2.V.Item(v5.V.N));
          p12([]);
        end;
      end;
    end;
  begin
    Result:=nil;
    p1([TextValue(#119#50#48#48#44#50#48#48#44#49#48#44#49#48#124#99#49#53#124#109#120#124#116#49#53#44#49#53#44#43#97#115#100#102#103#104#43#124),SequenceOf([])]);
    if Entry='menu' then Exit(p1(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['MenuFragment.cl']);
  H.Require(['MenuFragment.p']);
  H.Require(['MenuFragment.sx']);
  H.Require(['MenuFragment.sy']);
  H.Require(['vg.bic']);
  H.Require(['vg.box']);
  H.Require(['vg.color']);
  H.Require(['vg.frame']);
  H.Require(['vg.mode']);
  H.Require(['vg.modes']);
  H.Require(['vg.or']);
  H.Require(['vg.prop_font']);
  H.Require(['vg.rep']);
  H.Require(['vg.string_len']);
  H.Require(['vg.write_string']);
  H.Require(['vg.xor']);
  H.Require(['wnd.create']);
  H.Require(['wnd.open']);
  H.Require(['wnd.window']);
  Result:=Main([]);
end;
end.

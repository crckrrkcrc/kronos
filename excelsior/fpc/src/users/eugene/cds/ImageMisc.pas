unit ImageMisc;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { ImageMisc }
    function p1(const A: array of ICell): ICell; { DIP14 }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
      v5: ICell;
      tmp6: Integer;
      tmp7: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      v3:=H.NewValue('ImageMisc.Object');
      v4:=Scalar('CARDINAL');
      v5:=H.NewValue('Images.Image');
      H.Lookup('ImageMisc.mdl').V.Put(H.Call('Model.NewObject',[H.Lookup('ImageMisc.chiptype')]));
      H.Call('Strings.Str1',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Name'),v2]);
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('X1'),Num(0));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Y1'),Num(0));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('X2'),ArcBinary('*',Num(6),Num(2500)));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Y2'),Num(7500));
      v4.V.Put(Num(0));
      tmp6 := Num(13).V.N;
      tmp7 := Num(1).V.N;
      while InLoop(v4,tmp6,tmp7) do begin
        ExCheckpoint;
        v3.V.Put(H.Call('Model.NewObject',[H.Lookup('ImageMisc.externalpin')]));
        H.Call('Model.Tie',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('All'),v3]);
        H.Call('Model.Lset',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('ExternalPins'),v4,v3]);
        StoreValue(v3.V.Deref.V.Field('EPinNo'),v4);
        StoreValue(v3.V.Deref.V.Field('Host'),H.Lookup('ImageMisc.mdl'));
        if ArcBinary('<',v4,Num(7)).V.Truth then begin
          StoreValue(v3.V.Deref.V.Field('PinX'),ArcBinary('*',v4,Num(2500)));
          StoreValue(v3.V.Deref.V.Field('PinY'),Num(0));
        end
        else begin
          StoreValue(v3.V.Deref.V.Field('PinX'),ArcBinary('*',ArcBinary('-',Num(13),v4),Num(2500)));
          StoreValue(v3.V.Deref.V.Field('PinY'),Num(7500));
        end;
        Advance(v4,tmp7);
      end;
      H.Call('Images.New',[v5,v2]);
      H.Lookup('Images.Img').V.Put(v5);
    end;
    function p8(const A: array of ICell): ICell; { DIP16 }
    var
      v9: ICell;
      v10: ICell;
      v11: ICell;
      v12: ICell;
      tmp13: Integer;
      tmp14: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v9:=A[0].V.Clone;
      v10:=H.NewValue('ImageMisc.Object');
      v11:=Scalar('CARDINAL');
      v12:=H.NewValue('Images.Image');
      H.Lookup('ImageMisc.mdl').V.Put(H.Call('Model.NewObject',[H.Lookup('ImageMisc.chiptype')]));
      H.Call('Strings.Str1',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Name'),v9]);
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('X1'),Num(0));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Y1'),Num(0));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('X2'),ArcBinary('*',Num(7),Num(2500)));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Y2'),Num(7500));
      v11.V.Put(Num(0));
      tmp13 := Num(15).V.N;
      tmp14 := Num(1).V.N;
      while InLoop(v11,tmp13,tmp14) do begin
        ExCheckpoint;
        v10.V.Put(H.Call('Model.NewObject',[H.Lookup('ImageMisc.externalpin')]));
        H.Call('Model.Tie',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('All'),v10]);
        H.Call('Model.Lset',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('ExternalPins'),v11,v10]);
        StoreValue(v10.V.Deref.V.Field('EPinNo'),v11);
        StoreValue(v10.V.Deref.V.Field('Host'),H.Lookup('ImageMisc.mdl'));
        if ArcBinary('<',v11,Num(8)).V.Truth then begin
          StoreValue(v10.V.Deref.V.Field('PinX'),ArcBinary('*',v11,Num(2500)));
          StoreValue(v10.V.Deref.V.Field('PinY'),Num(0));
        end
        else begin
          StoreValue(v10.V.Deref.V.Field('PinX'),ArcBinary('*',ArcBinary('-',Num(15),v11),Num(2500)));
          StoreValue(v10.V.Deref.V.Field('PinY'),Num(7500));
        end;
        Advance(v11,tmp14);
      end;
      H.Call('Images.New',[v12,v9]);
      H.Lookup('Images.Img').V.Put(v12);
    end;
    function p15(const A: array of ICell): ICell; { DIP20 }
    var
      v16: ICell;
      v17: ICell;
      v18: ICell;
      v19: ICell;
      tmp20: Integer;
      tmp21: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v16:=A[0].V.Clone;
      v17:=H.NewValue('ImageMisc.Object');
      v18:=Scalar('CARDINAL');
      v19:=H.NewValue('Images.Image');
      H.Lookup('ImageMisc.mdl').V.Put(H.Call('Model.NewObject',[H.Lookup('ImageMisc.chiptype')]));
      H.Call('Strings.Str1',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Name'),v16]);
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('X1'),Num(0));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Y1'),Num(0));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('X2'),ArcBinary('*',Num(9),Num(2500)));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Y2'),Num(7500));
      v18.V.Put(Num(0));
      tmp20 := Num(19).V.N;
      tmp21 := Num(1).V.N;
      while InLoop(v18,tmp20,tmp21) do begin
        ExCheckpoint;
        v17.V.Put(H.Call('Model.NewObject',[H.Lookup('ImageMisc.externalpin')]));
        H.Call('Model.Tie',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('All'),v17]);
        H.Call('Model.Lset',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('ExternalPins'),v18,v17]);
        StoreValue(v17.V.Deref.V.Field('EPinNo'),v18);
        StoreValue(v17.V.Deref.V.Field('Host'),H.Lookup('ImageMisc.mdl'));
        if ArcBinary('<',v18,Num(10)).V.Truth then begin
          StoreValue(v17.V.Deref.V.Field('PinX'),ArcBinary('*',v18,Num(2500)));
          StoreValue(v17.V.Deref.V.Field('PinY'),Num(0));
        end
        else begin
          StoreValue(v17.V.Deref.V.Field('PinX'),ArcBinary('*',ArcBinary('-',Num(19),v18),Num(2500)));
          StoreValue(v17.V.Deref.V.Field('PinY'),Num(7500));
        end;
        Advance(v18,tmp21);
      end;
      H.Call('Images.New',[v19,v16]);
      H.Lookup('Images.Img').V.Put(v19);
    end;
    function p22(const A: array of ICell): ICell; { DIP24 }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      tmp27: Integer;
      tmp28: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0].V.Clone;
      v24:=H.NewValue('ImageMisc.Object');
      v25:=Scalar('CARDINAL');
      v26:=H.NewValue('Images.Image');
      H.Lookup('ImageMisc.mdl').V.Put(H.Call('Model.NewObject',[H.Lookup('ImageMisc.chiptype')]));
      H.Call('Strings.Str1',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Name'),v23]);
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('X1'),Num(0));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Y1'),Num(0));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('X2'),ArcBinary('*',Num(11),Num(2500)));
      StoreValue(H.Lookup('ImageMisc.mdl').V.Deref.V.Field('Y2'),Num(7500));
      v25.V.Put(Num(0));
      tmp27 := Num(23).V.N;
      tmp28 := Num(1).V.N;
      while InLoop(v25,tmp27,tmp28) do begin
        ExCheckpoint;
        v24.V.Put(H.Call('Model.NewObject',[H.Lookup('ImageMisc.externalpin')]));
        H.Call('Model.Tie',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('All'),v24]);
        H.Call('Model.Lset',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('ExternalPins'),v25,v24]);
        StoreValue(v24.V.Deref.V.Field('EPinNo'),v25);
        StoreValue(v24.V.Deref.V.Field('Host'),H.Lookup('ImageMisc.mdl'));
        if ArcBinary('<',v25,Num(12)).V.Truth then begin
          StoreValue(v24.V.Deref.V.Field('PinX'),ArcBinary('*',v25,Num(2500)));
          StoreValue(v24.V.Deref.V.Field('PinY'),Num(0));
        end
        else begin
          StoreValue(v24.V.Deref.V.Field('PinX'),ArcBinary('*',ArcBinary('-',Num(23),v25),Num(2500)));
          StoreValue(v24.V.Deref.V.Field('PinY'),Num(7500));
        end;
        Advance(v25,tmp28);
      end;
      H.Call('Images.New',[v26,v23]);
      H.Lookup('Images.Img').V.Put(v26);
    end;
    function p29(const A: array of ICell): ICell; { AppPin }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v30:=A[0].V.Clone;
      v31:=A[1].V.Clone;
      v32:=A[2].V.Clone;
      v33:=A[3].V.Clone;
      v34:=A[4].V.Clone;
      v35:=A[5].V.Clone;
      v36:=H.NewValue('ImageMisc.Object');
      v37:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      Builtin('DEC',[v30]);
      v36.V.Put(H.Call('Model.Lget',[H.Lookup('ImageMisc.mdl').V.Deref.V.Field('ExternalPins'),v30]));
      Builtin('ASSERT',[ArcBinary('#',v36,Scalar('ADDRESS'))]);
      StoreValue(v36.V.Deref.V.Field('PinDX'),v31);
      StoreValue(v36.V.Deref.V.Field('PinDY'),v32);
      StoreValue(v36.V.Deref.V.Field('PinDR'),v33);
      if ArcBinary('=',v33,Num(0)).V.Truth then begin
        H.Call('Strings.Str0',[v37]);
        H.Call('Convert.AppNum',[v37,TextValue(#37#100#50#37),ArcBinary('+',v30,Num(1))]);
        H.Call('Images.Point',[v31,v32]);
        H.Call('Images.Vector',[ArcBinary('+',v31,Num(30)),v32]);
        if ArcBinary('IN',H.Lookup('ImageMisc.neg'),v34).V.Truth then begin
          H.Call('Images.Circle',[ArcBinary('+',v31,Num(30)),v32,Num(5)]);
        end;
        H.Call('Images.Text',[ArcBinary('+',v31,Num(38)),ArcBinary('-',v32,Num(5)),v35]);
        H.Call('Images.Text',[ArcBinary('+',v31,Num(5)),ArcBinary('+',v32,Num(5)),v37]);
      end
      else
      if ArcBinary('=',v33,Num(2)).V.Truth then begin
        H.Call('Strings.Str0',[v37]);
        H.Call('Convert.AppNum',[v37,TextValue(#37#100#42#37),ArcBinary('+',v30,Num(1))]);
        H.Call('Images.Point',[v31,v32]);
        H.Call('Images.Vector',[ArcBinary('-',v31,Num(30)),v32]);
        if ArcBinary('IN',H.Lookup('ImageMisc.neg'),v34).V.Truth then begin
          H.Call('Images.Circle',[ArcBinary('-',v31,Num(30)),v32,Num(5)]);
        end;
        H.Call('Images.Text',[ArcBinary('-',v31,Num(56)),ArcBinary('-',v32,Num(5)),v35]);
        H.Call('Images.Text',[ArcBinary('-',v31,Num(25)),ArcBinary('+',v32,Num(5)),v37]);
      end;
    end;
    function p38(const A: array of ICell): ICell; { Finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Images.Save',[H.Lookup('Images.Img')]);
      H.Call('ModelIO.WriteModel',[H.Lookup('ImageMisc.mdl')]);
    end;
  begin
    Result:=nil;
    if Entry='DIP14' then Exit(p1(Args));
    if Entry='DIP16' then Exit(p8(Args));
    if Entry='DIP20' then Exit(p15(Args));
    if Entry='DIP24' then Exit(p22(Args));
    if Entry='AppPin' then Exit(p29(Args));
    if Entry='Finish' then Exit(p38(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Convert.AppNum']);
  H.Require(['ImageMisc.Object']);
  H.Require(['ImageMisc.chiptype']);
  H.Require(['ImageMisc.externalpin']);
  H.Require(['ImageMisc.mdl']);
  H.Require(['ImageMisc.neg']);
  H.Require(['Images.Circle']);
  H.Require(['Images.Image']);
  H.Require(['Images.Img']);
  H.Require(['Images.New']);
  H.Require(['Images.Point']);
  H.Require(['Images.Save']);
  H.Require(['Images.Text']);
  H.Require(['Images.Vector']);
  H.Require(['Model.Lget']);
  H.Require(['Model.Lset']);
  H.Require(['Model.NewObject']);
  H.Require(['Model.Tie']);
  H.Require(['ModelIO.WriteModel']);
  H.Require(['Strings.Str0']);
  H.Require(['Strings.Str1']);
  Result:=Main([]);
end;
end.

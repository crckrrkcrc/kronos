unit VisModel;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { VisModel }
  var
    v1: ICell;
    v2: ICell;
    function p3(const A: array of ICell): ICell; { ShowPins }
    var
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v4:=A[0].V.Clone;
      if ArcBinary('>=',v2,Num(4)).V.Truth then begin
        v2.V.Put(Num(0));
        H.Call('StdIO.WriteLn',[]);
      end;
      H.Call('StdIO.WriteInt',[ArcBinary('+',v4.V.Deref.V.Field('No'),Num(1)),Num(3)]);
      H.Call('StdIO.Write',[TextValue(#32)]);
      if ArcBinary('#',v4.V.Deref.V.Field('Chip'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('StdIO.WriteLeft',[v4.V.Deref.V.Field('Chip').V.Deref.V.Field('Name'),Num(15)]);
      end
      else begin
        H.Call('StdIO.WriteString',[TextValue(#32#43#43#43#43#43#43#43#43#43#43#43#43#43#32)]);
      end;
      Builtin('INC',[v2]);
    end;
    function p5(const A: array of ICell): ICell; { ShowPins1 }
    var
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v6:=A[0].V.Clone;
      if ArcBinary('>=',v2,Num(4)).V.Truth then begin
        v2.V.Put(Num(0));
        H.Call('StdIO.WriteLn',[]);
      end;
      H.Call('StdIO.WriteInt',[ArcBinary('+',v6.V.Deref.V.Field('No'),Num(1)),Num(3)]);
      H.Call('StdIO.Write',[TextValue(#32)]);
      if ArcBinary('#',v6.V.Deref.V.Field('Signal'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('StdIO.WriteLeft',[v6.V.Deref.V.Field('Signal').V.Deref.V.Field('Name'),Num(15)]);
      end
      else begin
        H.Call('StdIO.WriteString',[TextValue(#32#43#43#43#43#43#43#43#43#43#43#43#43#43#32)]);
      end;
      Builtin('INC',[v2]);
    end;
    function p7(const A: array of ICell): ICell; { ShowPins2 }
    var
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v8:=A[0].V.Clone;
      if ArcBinary('>=',v2,Num(4)).V.Truth then begin
        v2.V.Put(Num(0));
        H.Call('StdIO.WriteLn',[]);
      end;
      H.Call('StdIO.WriteInt',[ArcBinary('+',v8.V.Deref.V.Field('EPinNo'),Num(1)),Num(3)]);
      H.Call('StdIO.Write',[TextValue(#32)]);
      if ArcBinary('#',v8.V.Deref.V.Field('Host'),Scalar('ADDRESS')).V.Truth then begin
        H.Call('StdIO.WriteLeft',[v8.V.Deref.V.Field('Host').V.Deref.V.Field('Name'),Num(15)]);
      end
      else begin
        H.Call('StdIO.WriteString',[TextValue(#32#43#43#43#43#43#43#43#43#43#43#43#43#43#32)]);
      end;
      Builtin('INC',[v2]);
    end;
    function p9(const A: array of ICell): ICell; { VisObject }
    var
      v10: ICell;
      v11: ICell;
      tmp12: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v10:=A[0].V.Clone;
      v11:=H.NewValue('VisModel.Stream');
      v11.V.Put(H.Lookup('StdIO.StdOut'));
      H.Lookup('StdIO.StdOut').V.Put(H.Lookup('VisModel.Output'));
      tmp12 := v10.V.Deref.V.Field('Tag').V.Clone;
      if Matches(tmp12,H.Lookup('VisModel.signal'),nil) then begin
        H.Call('StdIO.WriteString',[TextValue(#83#105#103#110#97#108#32)]);
        H.Call('StdIO.Show',[v10.V.Deref.V.Field('Name')]);
        v2.V.Put(Num(0));
        H.Call('Model.Iterate',[v10.V.Deref.V.Field('TiedPins'),Callback(@p3)]);
        if ArcBinary('>',v2,Num(0)).V.Truth then begin
          H.Call('StdIO.WriteLn',[]);
        end;
      end else
      if Matches(tmp12,H.Lookup('VisModel.pin'),nil) then begin
        H.Call('StdIO.WriteString',[TextValue(#80#105#110#32)]);
        H.Call('StdIO.WriteString',[v10.V.Deref.V.Field('Name')]);
        H.Call('StdIO.WriteInt',[v10.V.Deref.V.Field('No'),Num(4)]);
        H.Call('StdIO.Write',[TextValue(#32)]);
        if ArcBinary('#',v10.V.Deref.V.Field('Chip'),Scalar('ADDRESS')).V.Truth then begin
          H.Call('StdIO.WriteLeft',[v10.V.Deref.V.Field('Chip').V.Deref.V.Field('Name'),Num(15)]);
        end
        else begin
          H.Call('StdIO.WriteString',[TextValue(#32#43#43#43#43#43#43#43#43#43#43#43#43#43#32)]);
        end;
        H.Call('StdIO.WriteLn',[]);
      end else
      if Matches(tmp12,H.Lookup('VisModel.chip'),nil) then begin
        H.Call('StdIO.WriteString',[TextValue(#67#104#105#112#32)]);
        H.Call('StdIO.WriteString',[v10.V.Deref.V.Field('Name')]);
        if ArcBinary('#',v10.V.Deref.V.Field('ChipType'),Scalar('ADDRESS')).V.Truth then begin
          H.Call('StdIO.WriteString',[TextValue(#44#32#116#121#112#101#32)]);
          H.Call('StdIO.Show',[v10.V.Deref.V.Field('ChipType').V.Deref.V.Field('Name')]);
        end
        else begin
          H.Call('StdIO.WriteLn',[]);
        end;
        H.Call('StdIO.WriteNum',[TextValue(#32#32#32#32#112#97#103#101#32#37#100#42#37#92#110),v10.V.Deref.V.Field('Image')]);
        v2.V.Put(Num(0));
        H.Call('Model.Iterate',[v10.V.Deref.V.Field('Pins'),Callback(@p5)]);
        if ArcBinary('>',v2,Num(0)).V.Truth then begin
          H.Call('StdIO.WriteLn',[]);
        end;
      end else
      if Matches(tmp12,H.Lookup('VisModel.chiptype'),nil) then begin
        H.Call('StdIO.WriteString',[TextValue(#67#104#105#112#32#116#121#112#101#32)]);
        H.Call('StdIO.Show',[v10.V.Deref.V.Field('Name')]);
        v2.V.Put(Num(0));
        H.Call('Model.Iterate',[v10.V.Deref.V.Field('ExternalPins'),Callback(@p7)]);
        if ArcBinary('>',v2,Num(0)).V.Truth then begin
          H.Call('StdIO.WriteLn',[]);
        end;
      end else
      if Matches(tmp12,H.Lookup('VisModel.bus'),nil) then begin
      end else
      if Matches(tmp12,H.Lookup('VisModel.conductor'),nil) then begin
      end else
      raise EMxFault.Create('CASE range');
      H.Lookup('StdIO.StdOut').V.Put(v11);
    end;
  begin
    Result:=nil;
    v1:=Scalar('CARDINAL');
    v2:=Scalar('CARDINAL');
    H.Lookup('VisModel.Output').V.Put(H.Lookup('StdIO.StdOut'));
    if Entry='ShowPins' then Exit(p3(Args));
    if Entry='ShowPins1' then Exit(p5(Args));
    if Entry='ShowPins2' then Exit(p7(Args));
    if Entry='VisObject' then Exit(p9(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Model.Iterate']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.StdOut']);
  H.Require(['StdIO.Write']);
  H.Require(['StdIO.WriteInt']);
  H.Require(['StdIO.WriteLeft']);
  H.Require(['StdIO.WriteLn']);
  H.Require(['StdIO.WriteNum']);
  H.Require(['StdIO.WriteString']);
  H.Require(['VisModel.Object']);
  H.Require(['VisModel.Output']);
  H.Require(['VisModel.Stream']);
  H.Require(['VisModel.bus']);
  H.Require(['VisModel.chip']);
  H.Require(['VisModel.chiptype']);
  H.Require(['VisModel.conductor']);
  H.Require(['VisModel.pin']);
  H.Require(['VisModel.signal']);
  Result:=Main([]);
end;
end.

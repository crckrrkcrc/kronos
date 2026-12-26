unit ExProgramsig;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { sig }
  var
    v1: ICell; { e }
    v2: ICell; { Name }
    v3: ICell; { mdl }
    v4: ICell; { Patt }
    v5: ICell; { FindName }
    v6: ICell; { FindSig }
    v7: ICell; { cmds }
    function proc8(const A: array of ICell): ICell; { FindCmd }
    var
      v9: ICell; { cmd }
      v10: ICell; { i }
      v11: ICell; { j }
      v12: ICell; { k }
      tmp13: Integer;
      tmp14: Integer;
    begin
      Result := nil;
      CheckCount(A,1);
      v9 := A[0].V.Clone;
      v10 := Scalar('INTEGER');
      v11 := Scalar('INTEGER');
      v12 := Scalar('INTEGER');
      v11.V.Put(Unary('-',Num(1)));
      v10.V.Put(Num(0));
      tmp13 := Builtin('HIGH',[v7]).V.N;
      tmp14 := Num(1).V.N;
      while InLoop(v10,tmp13,tmp14) do begin
        ExCheckpoint;
        v12.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          if Binary('=',v7.V.Item(v10.V.N).V.Item(v12.V.N),Character(0)).V.Truth then begin
            if Binary('#',v9.V.Item(v12.V.N),Character(0)).V.Truth then begin
              Break;
            end;
            if Binary('>=',v11,Num(0)).V.Truth then begin
              Exit(Unary('-',Num(2)).V.Clone);
            end;
            v11.V.Put(v10);
            Break;
          end
          else begin
            if Binary('=',v9.V.Item(v12.V.N),Character(0)).V.Truth then begin
              if Binary('>=',v11,Num(0)).V.Truth then begin
                Exit(Unary('-',Num(2)).V.Clone);
              end
              else begin
                v11.V.Put(v10);
                Break;
              end;
            end;
            if Binary('=',v9.V.Item(v12.V.N),v7.V.Item(v10.V.N).V.Item(v12.V.N)).V.Truth then begin
              Builtin('INC',[v12]);
            end
            else begin
              Break;
            end;
          end;
        end;
        Advance(v10,tmp14);
      end;
      Exit(v11.V.Clone);
    end;
    function proc15(const A: array of ICell): ICell; { EditSignal }
    var
      v16: ICell; { cmd }
      v17: ICell; { i }
      tmp18: ICell;
    begin
      Result := nil;
      CheckCount(A,0);
      v16 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v17 := Scalar('INTEGER');
      v7.V.Item(Num(0).V.N).V.Put(TextValue(#102#105#120#101#100));
      v7.V.Item(Num(1).V.N).V.Put(TextValue(#102#97#110#116#111#109));
      v7.V.Item(Num(2).V.N).V.Put(TextValue(#112#111#119#101#114));
      v7.V.Item(Num(3).V.N).V.Put(TextValue(#98#121#101));
      v7.V.Item(Num(4).V.N).V.Put(TextValue(#110#97#109#101));
      while True do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#243#201#199#206#193#204#32#37#115#92#110),v6.V.Deref.V.Field('Name')]);
        H.Call('Terminal.print',[TextValue(#225#212#210#201#194#213#212#217#32#58)]);
        if Binary('IN',H.Lookup('Model.fixed'),v6.V.Deref.V.Field('sType')).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#32#102#105#120#101#100)]);
        end;
        if Binary('IN',H.Lookup('Model.fantom'),v6.V.Deref.V.Field('sType')).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#32#102#97#110#116#111#109)]);
        end;
        if Binary('IN',H.Lookup('Model.power'),v6.V.Deref.V.Field('sType')).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#32#112#111#119#101#114)]);
        end;
        H.Call('Terminal.print',[TextValue(#92#110)]);
        H.Call('Edit.ReadString',[TextValue(#62),v16]);
        H.Call('Terminal.print',[TextValue(#92#110)]);
        v17.V.Put(proc8([v16]));
        tmp18 := v17.V.Clone;
        if Matches(tmp18,Num(0),nil) then begin
          if Binary('IN',H.Lookup('Model.fixed'),v6.V.Deref.V.Field('sType')).V.Truth then begin
            Builtin('EXCL',[v6.V.Deref.V.Field('sType'),H.Lookup('Model.fixed')]);
          end
          else begin
            Builtin('INCL',[v6.V.Deref.V.Field('sType'),H.Lookup('Model.fixed')]);
          end;
        end else
        if Matches(tmp18,Num(1),nil) then begin
          if Binary('IN',H.Lookup('Model.fantom'),v6.V.Deref.V.Field('sType')).V.Truth then begin
            Builtin('EXCL',[v6.V.Deref.V.Field('sType'),H.Lookup('Model.fantom')]);
          end
          else begin
            Builtin('INCL',[v6.V.Deref.V.Field('sType'),H.Lookup('Model.fantom')]);
          end;
        end else
        if Matches(tmp18,Num(2),nil) then begin
          if Binary('IN',H.Lookup('Model.power'),v6.V.Deref.V.Field('sType')).V.Truth then begin
            Builtin('EXCL',[v6.V.Deref.V.Field('sType'),H.Lookup('Model.power')]);
          end
          else begin
            Builtin('INCL',[v6.V.Deref.V.Field('sType'),H.Lookup('Model.power')]);
          end;
        end else
        if Matches(tmp18,Num(3),nil) then begin
          Exit;
        end else
        if Matches(tmp18,Num(4),nil) then begin
          H.Call('Edit.ReadString',[TextValue(#78#101#119#32#110#97#109#101#58),v6.V.Deref.V.Field('Name')]);
          H.Call('Terminal.print',[TextValue(#92#110)]);
        end else
        begin
          H.Call('Terminal.print',[TextValue(#238#197#208#207#206#209#212#206#193#209#32#203#207#205#193#206#196#193#46#92#110)]);
        end;
      end;
    end;
    function proc19(const A: array of ICell): ICell; { FindSignal }
    var
      v20: ICell; { o }
    begin
      Result := nil;
      CheckCount(A,1);
      v20 := A[0].V.Clone;
      if Binary('#',H.Call('Model.Tag',[v20]),H.Lookup('Model.signal')).V.Truth then begin
        Exit;
      end;
      if Binary('#',v20.V.Deref.V.Field('Name'),v5).V.Truth then begin
        Exit;
      end;
      v6.V.Put(v20);
    end;
  begin
    Result := nil;
    v1 := H.NewValue('ModelPbl.Reaction');
    v2 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v3 := H.NewValue('Model.Object');
    v4 := Vector(Num(79).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v5 := H.NewValue('Model.String');
    v6 := H.NewValue('Model.Object');
    v7 := Vector(Num(4).V.N+1-(Num(0).V.N),Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N),Num(0).V.N);
    H.Call('Args.ScanFlags',[]);
    H.Call('Args.TakeWord',[v2]);
    if Binary('=',v2.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
      Builtin('HALT',[]);
    end;
    if H.Call('ModelPbl.Exception?',[v1]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#37#115),H.Lookup('ModelPbl.Message')]);
      Builtin('HALT',[]);
    end;
    v3.V.Put(H.Call('ModelIO.ReadModel',[v2]));
    H.Call('Image.image0',[v5,TextValue(#71#78#68)]);
    while True do begin
      ExCheckpoint;
      H.Call('Edit.ReadString',[TextValue(#233#205#209#32#211#201#199#206#193#204#193#58#32),v5]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
      if Binary('=',v5.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        Break;
      end;
      v6.V.Put(Scalar('ADDRESS'));
      H.Call('Model.Iterate',[v3.V.Deref.V.Field('All'),Callback(@proc19)]);
      if Binary('#',v6,Scalar('ADDRESS')).V.Truth then begin
        proc15([]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#238#197#212#32#211#201#199#206#193#204#193#32#37#115#92#110),v5]);
      end;
    end;
    H.Call('ModelIO.WriteModel',[v3]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.ScanFlags','Args.TakeWord','Edit.ReadString','Image.image0','Model.Iterate','Model.Object','Model.String','Model.Tag','Model.fantom','Model.fixed','Model.power','Model.signal','ModelIO.ReadModel','ModelIO.WriteModel','ModelPbl.Exception?','ModelPbl.Message','ModelPbl.Reaction','Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

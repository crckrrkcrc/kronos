unit ExProgramve;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { ve }
  var
    v1: ICell; { step }
    v2: ICell; { Gold }
    v30: ICell; { e }
    v31: ICell; { Name }
    function proc3(const A: array of ICell): ICell; { Refresh }
    var
      v4: ICell; { x }
      v5: ICell; { y }
      v6: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,0);
      v4 := Scalar('INTEGER');
      v5 := Scalar('INTEGER');
      v6 := Scalar('INTEGER');
      H.Call('VIDEO.fill',[Num(0)]);
      H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
      H.Call('VIDEO.color',[Num(1)]);
      H.Call('veSeg.DrowTree',[H.Lookup('vePbl.Root'),H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.Root').V.Deref.V.Field('pX1'),H.Lookup('vePbl.Root').V.Deref.V.Field('pY1')]);
      H.Call('VIDEO.color',[Num(3)]);
      H.Call('veSeg.Drow',[H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
      H.Call('veSeg.vect',[Num(0),Num(0),Num(2399),Num(0)]);
      H.Call('veSeg.vect',[Num(2399),Num(0),Num(2399),Num(1799)]);
      H.Call('veSeg.vect',[Num(2399),Num(1799),Num(0),Num(1799)]);
      H.Call('veSeg.vect',[Num(0),Num(1799),Num(0),Num(0)]);
      H.Call('VIDEO.color',[Num(2)]);
      H.Call('veSeg.DrowRingTree',[H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown'),Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
    end;
    function proc7(const A: array of ICell): ICell; { Center }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Lookup('vePbl.WndX').V.Put(Binary('-',H.Lookup('vePbl.X'),Binary('DIV',Binary('*',Binary('-',H.Lookup('VIDEO.clipE'),H.Lookup('VIDEO.clipW')),Num(2)),H.Lookup('vePbl.Scale'))));
      H.Lookup('vePbl.WndY').V.Put(Binary('-',H.Lookup('vePbl.Y'),Binary('DIV',Binary('*',Binary('-',H.Lookup('VIDEO.clipN'),H.Lookup('VIDEO.clipS')),Num(4)),H.Lookup('vePbl.Scale'))));
      proc3([]);
    end;
    function proc8(const A: array of ICell): ICell; { MoveCrs }
    var
      v9: ICell; { c }
      tmp10: ICell;
    begin
      Result := nil;
      CheckCount(A,1);
      v9 := A[0].V.Clone;
      tmp10 := v9.V.Clone;
      if Matches(tmp10,H.Lookup('Keyboard.left'),nil) then begin
        Builtin('DEC',[H.Lookup('vePbl.X'),v1]);
      end else
      if Matches(tmp10,H.Lookup('Keyboard.right'),nil) then begin
        Builtin('INC',[H.Lookup('vePbl.X'),v1]);
      end else
      if Matches(tmp10,H.Lookup('Keyboard.up'),nil) then begin
        Builtin('INC',[H.Lookup('vePbl.Y'),v1]);
      end else
      if Matches(tmp10,H.Lookup('Keyboard.dw'),nil) then begin
        Builtin('DEC',[H.Lookup('vePbl.Y'),v1]);
      end else
      if Matches(tmp10,H.Lookup('Keyboard.rtab'),nil) then begin
        if Binary('=',v1,Num(10)).V.Truth then begin
          v1.V.Put(Num(1));
        end
        else begin
          v1.V.Put(Num(10));
          H.Lookup('vePbl.X').V.Put(Binary('*',Binary('DIV',Binary('+',H.Lookup('vePbl.X'),Num(5)),Num(10)),Num(10)));
          H.Lookup('vePbl.Y').V.Put(Binary('*',Binary('DIV',Binary('+',H.Lookup('vePbl.Y'),Num(5)),Num(10)),Num(10)));
        end;
      end else
      if Matches(tmp10,H.Lookup('Keyboard.silver'),nil) then begin
        proc7([]);
      end else
      if Matches(tmp10,H.Lookup('Keyboard.dupln'),nil) then begin
        if Binary('<',H.Lookup('vePbl.Scale'),Num(64)).V.Truth then begin
          H.Lookup('vePbl.Scale').V.Put(Binary('*',H.Lookup('vePbl.Scale'),Num(2)));
          proc7([]);
        end;
      end else
      if Matches(tmp10,H.Lookup('Keyboard.eraln'),nil) then begin
        if Binary('>=',H.Lookup('vePbl.Scale'),Num(2)).V.Truth then begin
          H.Lookup('vePbl.Scale').V.Put(Binary('DIV',H.Lookup('vePbl.Scale'),Num(2)));
          proc7([]);
        end;
      end else
      begin
        if Binary('=',v9,TextValue(#114)).V.Truth then begin
          proc3([]);
        end
        else begin
          Exit(Bool(True).V.Clone);
        end;
      end;
      Exit(Bool(False).V.Clone);
    end;
    function proc11(const A: array of ICell): ICell; { StartLine }
    var
      v12: ICell; { c }
      v13: ICell; { x }
      v14: ICell; { y }
    begin
      Result := nil;
      CheckCount(A,1);
      v12 := A[0].V.Clone;
      v13 := Scalar('INTEGER');
      v14 := Scalar('INTEGER');
      if Binary('#',v12,H.Lookup('Keyboard.insln')).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v13.V.Put(H.Lookup('vePbl.X'));
      v14.V.Put(H.Lookup('vePbl.Y'));
      while True do begin
        ExCheckpoint;
        H.Call('VIDEO.mode',[H.Lookup('VIDEO.com')]);
        H.Call('VIDEO.color',[Num(3)]);
        H.Call('veSeg.vect',[v13,v14,H.Lookup('vePbl.X'),H.Lookup('vePbl.Y')]);
        H.Call('veSeg.cursor',[H.Lookup('vePbl.X'),H.Lookup('vePbl.Y'),Num(2)]);
        v12.V.Put(H.Call('Keyboard.ReadKey',[]));
        H.Call('veSeg.cursor',[H.Lookup('vePbl.X'),H.Lookup('vePbl.Y'),Num(2)]);
        H.Call('veSeg.vect',[v13,v14,H.Lookup('vePbl.X'),H.Lookup('vePbl.Y')]);
        if proc8([v12]).V.Truth then begin
          if Bool(Binary('=',v12,H.Lookup('Keyboard.lf')).V.Truth or Binary('=',v12,H.Lookup('Keyboard.cr')).V.Truth).V.Truth then begin
            H.Call('veSeg.AppLine',[v13,v14,H.Lookup('vePbl.X'),H.Lookup('vePbl.Y')]);
            H.Call('VIDEO.mode',[H.Lookup('VIDEO.add')]);
            H.Call('VIDEO.color',[Num(3)]);
            H.Call('veSeg.vect',[v13,v14,H.Lookup('vePbl.X'),H.Lookup('vePbl.Y')]);
            v13.V.Put(H.Lookup('vePbl.X'));
            v14.V.Put(H.Lookup('vePbl.Y'));
            if Binary('=',v12,H.Lookup('Keyboard.lf')).V.Truth then begin
              Exit(Bool(False).V.Clone);
            end;
          end
          else begin
            H.Call('Terminal.Write',[Character(7)]);
          end;
        end;
      end;
      Exit(Bool(False).V.Clone);
    end;
    function proc15(const A: array of ICell): ICell; { MovePict }
    var
      v16: ICell; { c }
      v17: ICell; { x }
      v18: ICell; { y }
    begin
      Result := nil;
      CheckCount(A,1);
      v16 := A[0].V.Clone;
      v17 := Scalar('INTEGER');
      v18 := Scalar('INTEGER');
      if Binary('#',v16,H.Lookup('Keyboard.delln')).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      H.Lookup('vePbl.X').V.Put(H.Lookup('vePbl.curpX'));
      H.Lookup('vePbl.Y').V.Put(H.Lookup('vePbl.curpY'));
      v17.V.Put(H.Lookup('vePbl.X'));
      v18.V.Put(H.Lookup('vePbl.Y'));
      while True do begin
        ExCheckpoint;
        H.Call('VIDEO.mode',[H.Lookup('VIDEO.com')]);
        H.Call('VIDEO.color',[Num(3)]);
        H.Call('veSeg.vect',[v17,v18,H.Lookup('vePbl.X'),H.Lookup('vePbl.Y')]);
        H.Call('veSeg.cursor',[H.Lookup('vePbl.X'),H.Lookup('vePbl.Y'),Num(3)]);
        v16.V.Put(H.Call('Keyboard.ReadKey',[]));
        H.Call('veSeg.cursor',[H.Lookup('vePbl.X'),H.Lookup('vePbl.Y'),Num(3)]);
        H.Call('veSeg.vect',[v17,v18,H.Lookup('vePbl.X'),H.Lookup('vePbl.Y')]);
        if proc8([v16]).V.Truth then begin
          if Binary('=',v16,H.Lookup('Keyboard.lf')).V.Truth then begin
            H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
            H.Call('VIDEO.color',[Num(0)]);
            H.Call('veSeg.DrowTree',[H.Lookup('vePbl.CurPict'),Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
            Builtin('INC',[H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1'),Binary('-',H.Lookup('vePbl.X'),v17)]);
            Builtin('INC',[H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX2'),Binary('-',H.Lookup('vePbl.X'),v17)]);
            Builtin('INC',[H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1'),Binary('-',H.Lookup('vePbl.Y'),v18)]);
            Builtin('INC',[H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY2'),Binary('-',H.Lookup('vePbl.Y'),v18)]);
            H.Lookup('vePbl.curpX').V.Put(H.Lookup('vePbl.X'));
            H.Lookup('vePbl.curpY').V.Put(H.Lookup('vePbl.Y'));
            H.Call('VIDEO.color',[Num(3)]);
            H.Call('veSeg.Drow',[H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
            H.Call('VIDEO.color',[Num(2)]);
            H.Call('veSeg.DrowRingTree',[H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown'),Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
            Exit(Bool(False).V.Clone);
          end
          else begin
            H.Call('Terminal.Write',[Character(7)]);
          end;
        end;
      end;
    end;
    function proc19(const A: array of ICell): ICell; { Find }
    var
      v20: ICell; { c }
      v21: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v20 := A[0].V.Clone;
      v21 := H.NewValue('Model.Object');
      if Bool(v2.V.Truth and Binary('=',v20,H.Lookup('Keyboard.uppg')).V.Truth).V.Truth then begin
        if Binary('#',H.Lookup('vePbl.CurPict').V.Deref.V.Field('pUp'),Scalar('ADDRESS')).V.Truth then begin
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(2)]);
          H.Call('veSeg.DrowRingTree',[H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown'),Binary('-',H.Lookup('vePbl.curpX'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1')),Binary('-',H.Lookup('vePbl.curpY'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1'))]);
          Builtin('DEC',[H.Lookup('vePbl.curpX'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1')]);
          Builtin('DEC',[H.Lookup('vePbl.curpY'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1')]);
          StoreValue(H.Lookup('vePbl.CurPict').V.Deref.V.Field('pUp').V.Deref.V.Field('pDown'),H.Lookup('vePbl.CurPict'));
          H.Lookup('vePbl.CurPict').V.Put(H.Lookup('vePbl.CurPict').V.Deref.V.Field('pUp'));
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(3)]);
          H.Call('veSeg.Drow',[H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
        end;
      end
      else
      if Bool(v2.V.Truth and Binary('=',v20,H.Lookup('Keyboard.dwpg')).V.Truth).V.Truth then begin
        if Binary('#',H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown'),Scalar('ADDRESS')).V.Truth then begin
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(1)]);
          H.Call('veSeg.DrowTree',[H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
          H.Lookup('vePbl.CurPict').V.Put(H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown'));
          Builtin('INC',[H.Lookup('vePbl.curpX'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1')]);
          Builtin('INC',[H.Lookup('vePbl.curpY'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1')]);
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(3)]);
          H.Call('veSeg.Drow',[H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
        end;
      end
      else
      if Binary('=',v20,H.Lookup('Keyboard.upswp')).V.Truth then begin
        if Binary('#',H.Lookup('vePbl.CurPict').V.Deref.V.Field('pRight'),H.Lookup('vePbl.CurPict')).V.Truth then begin
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(1)]);
          H.Call('veSeg.DrowTree',[H.Lookup('vePbl.CurPict'),Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
          Builtin('DEC',[H.Lookup('vePbl.curpX'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1')]);
          Builtin('DEC',[H.Lookup('vePbl.curpY'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1')]);
          H.Lookup('vePbl.CurPict').V.Put(H.Lookup('vePbl.CurPict').V.Deref.V.Field('pRight'));
          Builtin('INC',[H.Lookup('vePbl.curpX'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1')]);
          Builtin('INC',[H.Lookup('vePbl.curpY'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1')]);
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(3)]);
          H.Call('veSeg.Drow',[H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
          v21.V.Put(H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown'));
          H.Call('VIDEO.color',[Num(2)]);
          H.Call('veSeg.DrowRingTree',[v21,Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
        end;
      end
      else
      if Binary('=',v20,H.Lookup('Keyboard.dwswp')).V.Truth then begin
        if Binary('#',H.Lookup('vePbl.CurPict').V.Deref.V.Field('pLeft'),H.Lookup('vePbl.CurPict')).V.Truth then begin
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(1)]);
          H.Call('veSeg.DrowTree',[H.Lookup('vePbl.CurPict'),Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
          Builtin('DEC',[H.Lookup('vePbl.curpX'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1')]);
          Builtin('DEC',[H.Lookup('vePbl.curpY'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1')]);
          H.Lookup('vePbl.CurPict').V.Put(H.Lookup('vePbl.CurPict').V.Deref.V.Field('pLeft'));
          Builtin('INC',[H.Lookup('vePbl.curpX'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1')]);
          Builtin('INC',[H.Lookup('vePbl.curpY'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1')]);
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(3)]);
          H.Call('veSeg.Drow',[H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
          v21.V.Put(H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown'));
          H.Call('VIDEO.color',[Num(2)]);
          H.Call('veSeg.DrowRingTree',[v21,Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
        end;
      end
      else
      if Binary('=',v20,TextValue(#42)).V.Truth then begin
        H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
        H.Call('VIDEO.color',[Num(1)]);
        H.Call('veSeg.DrowTree',[H.Lookup('vePbl.CurPict'),Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
        v21.V.Put(H.Call('veSeg.New',[]));
        StoreValue(v21.V.Deref.V.Field('pUp'),H.Lookup('vePbl.CurPict'));
        H.Call('veSeg.Tie',[v21,H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown')]);
        H.Lookup('vePbl.CurPict').V.Put(v21);
        Builtin('INC',[H.Lookup('vePbl.curpX'),v21.V.Deref.V.Field('pX1')]);
        Builtin('INC',[H.Lookup('vePbl.curpY'),v21.V.Deref.V.Field('pY1')]);
      end
      else
      if Binary('=',v20,TextValue(#43)).V.Truth then begin
        if Binary('#',H.Lookup('vePbl.CurPict').V.Deref.V.Field('pUp'),Scalar('ADDRESS')).V.Truth then begin
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(1)]);
          H.Call('veSeg.DrowTree',[H.Lookup('vePbl.CurPict'),Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
          v21.V.Put(H.Call('veSeg.CopyTree',[H.Lookup('vePbl.CurPict')]));
          H.Call('veSeg.Tie',[v21,H.Lookup('vePbl.CurPict').V.Deref.V.Field('pUp').V.Deref.V.Field('pDown')]);
          Builtin('INC',[v21.V.Deref.V.Field('pX1'),Num(32)]);
          Builtin('INC',[v21.V.Deref.V.Field('pY1'),Num(32)]);
          Builtin('DEC',[H.Lookup('vePbl.curpX'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1')]);
          Builtin('DEC',[H.Lookup('vePbl.curpY'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1')]);
          H.Lookup('vePbl.CurPict').V.Put(v21);
          Builtin('INC',[H.Lookup('vePbl.curpX'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pX1')]);
          Builtin('INC',[H.Lookup('vePbl.curpY'),H.Lookup('vePbl.CurPict').V.Deref.V.Field('pY1')]);
          H.Call('VIDEO.mode',[H.Lookup('VIDEO.rep')]);
          H.Call('VIDEO.color',[Num(3)]);
          H.Call('veSeg.Drow',[H.Lookup('vePbl.CurPict'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
          v21.V.Put(H.Lookup('vePbl.CurPict').V.Deref.V.Field('pDown'));
          H.Call('VIDEO.color',[Num(2)]);
          H.Call('veSeg.DrowRingTree',[v21,Scalar('ADDRESS'),H.Lookup('vePbl.curpX'),H.Lookup('vePbl.curpY')]);
        end;
      end
      else begin
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function proc22(const A: array of ICell): ICell; { Finish }
    var
      v23: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,1);
      v23 := A[0].V.Clone;
      if Binary('=',v23,TextValue(#113)).V.Truth then begin
      end
      else
      if Binary('=',v23,H.Lookup('Keyboard.exit')).V.Truth then begin
        H.Call('ModelIO.WriteModel',[H.Lookup('vePbl.Mdl')]);
      end
      else begin
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function proc24(const A: array of ICell): ICell; { Monitor }
    var
      v25: ICell; { c }
    begin
      Result := nil;
      CheckCount(A,0);
      v25 := Scalar('CHAR');
      H.Lookup('vePbl.X').V.Put(Num(0));
      H.Lookup('vePbl.Y').V.Put(Num(0));
      v1.V.Put(Num(10));
      proc3([]);
      while True do begin
        ExCheckpoint;
        H.Call('VIDEO.mode',[H.Lookup('VIDEO.com')]);
        H.Call('VIDEO.color',[Num(3)]);
        H.Call('veSeg.cursor',[H.Lookup('vePbl.X'),H.Lookup('vePbl.Y'),Num(1)]);
        v25.V.Put(H.Call('Keyboard.ReadKey',[]));
        if Binary('=',v25,H.Lookup('Keyboard.gold')).V.Truth then begin
          v2.V.Put(Bool(True));
          v25.V.Put(H.Call('Keyboard.ReadKey',[]));
        end
        else begin
          v2.V.Put(Bool(False));
        end;
        H.Call('veSeg.cursor',[H.Lookup('vePbl.X'),H.Lookup('vePbl.Y'),Num(1)]);
        if Bool(Bool(Bool(proc8([v25]).V.Truth and proc11([v25]).V.Truth).V.Truth and proc15([v25]).V.Truth).V.Truth and proc19([v25]).V.Truth).V.Truth then begin
          if proc22([v25]).V.Truth then begin
            H.Call('Terminal.Write',[Character(7)]);
          end
          else begin
            Exit;
          end;
        end;
      end;
    end;
    function proc26(const A: array of ICell): ICell; { runHelp }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#32#118#101#32#91#32#102#105#108#101#110#97#109#101#32#32#93#32#91#45#110#93#92#110)]);
    end;
    function proc27(const A: array of ICell): ICell; { FindRoot }
    var
      v28: ICell; { o }
      v29: ICell; { ch }
    begin
      Result := nil;
      CheckCount(A,1);
      v28 := A[0].V.Clone;
      v29 := Scalar('CHAR');
      if Binary('=',H.Call('Model.Tag',[v28]),H.Lookup('Model.picture')).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#115#32#63#32),v28.V.Deref.V.Field('Name')]);
        v29.V.Put(H.Call('Terminal.Read',[]));
        if Binary('=',v29,TextValue(#121)).V.Truth then begin
          H.Lookup('vePbl.Root').V.Put(v28);
        end;
        H.Call('Terminal.print',[TextValue(#37#99#92#110),v29]);
      end;
    end;
  begin
    Result := nil;
    v1 := Scalar('INTEGER');
    v2 := Scalar('BOOLEAN');
    v30 := H.NewValue('ModelPbl.Reaction');
    v31 := H.NewValue('Model.String');
    if H.Call('ModelPbl.Exception?',[v30]).V.Truth then begin
      H.Call('VIDEO.finish',[]);
      H.Call('Terminal.print',[TextValue(#37#115#92#110),H.Lookup('ModelPbl.Message')]);
      Builtin('HALT',[Num(1)]);
    end;
    H.Call('Args.ScanFlags',[]);
    H.Call('Args.TakeWord',[v31]);
    if Bool(H.Call('Args.Flag?',[TextValue(#104)]).V.Truth or Binary('=',v31.V.Item(Num(0).V.N),Character(0)).V.Truth).V.Truth then begin
      proc26([]);
      Builtin('HALT',[]);
    end;
    H.Call('Resource.Final',[H.Lookup('VIDEO.finish')]);
    if H.Call('Args.Flag?',[TextValue(#110)]).V.Truth then begin
      H.Lookup('vePbl.Mdl').V.Put(H.Call('Model.NewObject',[H.Lookup('Model.chiptype')]));
      StoreValue(H.Lookup('vePbl.Mdl').V.Deref.V.Field('Name'),v31);
      H.Lookup('vePbl.Root').V.Put(H.Call('veSeg.New',[]));
      StoreValue(H.Lookup('vePbl.Root').V.Deref.V.Field('Name'),v31);
      H.Call('Model.Tie',[H.Lookup('vePbl.Mdl').V.Deref.V.Field('All'),H.Lookup('vePbl.Root')]);
    end
    else begin
      H.Lookup('vePbl.Mdl').V.Put(H.Call('ModelIO.ReadModel',[v31]));
      H.Call('Model.Iterate',[H.Lookup('vePbl.Mdl').V.Deref.V.Field('All'),Callback(@proc27)]);
      if Binary('=',H.Lookup('vePbl.Root'),Scalar('ADDRESS')).V.Truth then begin
        Builtin('HALT',[]);
      end;
    end;
    H.Call('VIDEO.start',[]);
    H.Lookup('vePbl.CurPict').V.Put(H.Lookup('vePbl.Root'));
    H.Lookup('vePbl.curpX').V.Put(H.Lookup('vePbl.Root').V.Deref.V.Field('pX1'));
    H.Lookup('vePbl.curpY').V.Put(H.Lookup('vePbl.Root').V.Deref.V.Field('pY1'));
    proc24([]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.Flag?','Args.ScanFlags','Args.TakeWord','Keyboard.ReadKey','Keyboard.cr','Keyboard.delln','Keyboard.dupln','Keyboard.dw','Keyboard.dwpg','Keyboard.dwswp','Keyboard.eraln','Keyboard.exit','Keyboard.gold','Keyboard.insln','Keyboard.left','Keyboard.lf','Keyboard.right','Keyboard.rtab','Keyboard.silver','Keyboard.up','Keyboard.uppg','Keyboard.upswp','Model.Iterate','Model.NewObject','Model.Object','Model.String','Model.Tag','Model.Tie','Model.chiptype','Model.picture','ModelIO.ReadModel','ModelIO.WriteModel','ModelPbl.Exception?','ModelPbl.Message','ModelPbl.Reaction','Resource.Final','Terminal.Read','Terminal.Write','Terminal.print','VIDEO.add','VIDEO.clipE','VIDEO.clipN','VIDEO.clipS','VIDEO.clipW','VIDEO.color','VIDEO.com','VIDEO.fill','VIDEO.finish','VIDEO.mode','VIDEO.rep','VIDEO.start','vePbl.CurPict','vePbl.Mdl','vePbl.Root','vePbl.Scale','vePbl.WndX','vePbl.WndY','vePbl.X','vePbl.Y','vePbl.curpX','vePbl.curpY','veSeg.AppLine','veSeg.CopyTree','veSeg.Drow','veSeg.DrowRingTree','veSeg.DrowTree','veSeg.New','veSeg.Tie','veSeg.cursor','veSeg.vect']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

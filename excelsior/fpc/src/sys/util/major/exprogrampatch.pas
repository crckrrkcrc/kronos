unit ExProgrampatch;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { patch }
  var
    v1: ICell; { name }
    v2: ICell; { eof }
    v3: ICell; { file }
    v4: ICell; { buff }
    v22: ICell; { feof }
    function proc5(const A: array of ICell): ICell; { help }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#92#110#32#112#97#116#99#104#32#91#111#112#116#105#111#110#115#93#32#91#102#105#108#101#95#110#97#109#101#93#92#110#32#32#32#32#32#32#32#111#112#116#105#111#110#115#58#92#110#32#32#45#119#32#32#32#101#110#97#98#108#101#32#119#114#105#116#101#32#99#111#114#114#101#99#116#101#100#32#102#105#108#101#92#110#32#32#45#109#101#109#32#115#104#111#119#32#97#110#100#32#101#100#105#116#32#109#101#109#111#114#121#92#110#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#105#110#32#99#111#109#109#97#110#100#32#109#111#100#101#58#92#110#32#32#48#46#46#57#44#65#46#46#70#32#99#104#97#110#103#101#32#119#111#114#100#32#99#111#110#116#101#110#99#101#92#110#32#32#47#32#32#32#32#32#32#32#32#32#100#101#114#101#102#101#114#101#110#99#101#32#119#111#114#100#92#110#32#32#87#32#32#32#32#32#32#32#32#32#119#114#105#116#101#32#38#32#113#117#105#116#92#110#32#32#81#44#69#83#67#32#32#32#32#32#113#117#105#116#92#110#32#32#76#70#44#68#79#87#78#32#32#32#105#110#99#114#101#109#101#110#116#32#97#100#114#92#110#32#32#67#82#44#85#80#32#32#32#32#32#100#101#99#114#101#109#101#110#116#32#97#100#114#92#110)]);
    end;
    function proc6(const A: array of ICell): ICell; { edit }
    var
      v7: ICell; { adr }
      v8: ICell; { new }
      v9: ICell; { dir }
      v10: ICell; { ch }
      v11: ICell; { i }
      v12: ICell; { c }
      v13: ICell; { x }
      v14: ICell; { pos }
      v15: ICell; { pha }
      tmp16: ICell;
      tmp17: Integer;
      tmp18: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v7 := Scalar('ADDRESS');
      v8 := Scalar('ADDRESS');
      v9 := Scalar('CHAR');
      v10 := Scalar('CHAR');
      v11 := Scalar('INTEGER');
      v12 := Scalar('INTEGER');
      v13 := Scalar('INTEGER');
      v14 := Scalar('INTEGER');
      v15 := Scalar('ADDRESS');
      v7.V.Put(Num(0));
      v9.V.Put(TextValue(#32));
      while True do begin
        ExCheckpoint;
        if Binary('<',v7,Num(0)).V.Truth then begin
          v7.V.Put(Num(0));
        end
        else
        if Binary('>=',v7,v2).V.Truth then begin
          v7.V.Put(Binary('-',v2,Num(1)));
        end;
        v8.V.Put(Num(0));
        v15.V.Put(Binary('+',v7,v4));
        v13.V.Put(v15.V.Deref);
        H.Call('Terminal.print',[TextValue(#92#110#37#99#37#36#56#104#61#37#36#56#104#32),v9,v7,v13]);
        v14.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          H.Call('Keyboard.read',[v10]);
          if Bool(Binary('<=',TextValue(#97),v10).V.Truth and Binary('<=',v10,TextValue(#122)).V.Truth).V.Truth then begin
            v10.V.Put(Builtin('CAP',[v10]));
          end;
          tmp16 := v10.V.Clone;
          if Matches(tmp16,TextValue(#48),TextValue(#57)) then begin
            if Binary('<',v14,Num(8)).V.Truth then begin
              v8.V.Put(Binary('-',Binary('+',Builtin('INTEGER',[Binary('<<',v8,Num(4))]),Builtin('ORD',[v10])),Builtin('ORD',[TextValue(#48)])));
              Builtin('INC',[v14]);
            end;
          end else
          if Matches(tmp16,TextValue(#65),TextValue(#70)) then begin
            if Binary('<',v14,Num(8)).V.Truth then begin
              v8.V.Put(Binary('+',Binary('-',Binary('+',Builtin('INTEGER',[Binary('<<',v8,Num(4))]),Builtin('ORD',[v10])),Builtin('ORD',[TextValue(#65)])),Num(10)));
              Builtin('INC',[v14]);
            end;
          end else
          if Matches(tmp16,TextValue(#39),nil) or Matches(tmp16,TextValue(#34),nil) then begin
            H.Call('Terminal.print',[TextValue(#32)]);
            v11.V.Put(Num(0));
            tmp17 := Num(3).V.N;
            tmp18 := Num(1).V.N;
            while InLoop(v11,tmp17,tmp18) do begin
              ExCheckpoint;
              v12.V.Put(Binary('MOD',v13,Num(256)));
              v13.V.Put(Binary('>>',v13,Num(8)));
              if Binary('>=',Binary('MOD',v12,Num(128)),Num(32)).V.Truth then begin
                v10.V.Put(Builtin('CHAR',[v12]));
              end
              else begin
                v10.V.Put(TextValue(#63));
              end;
              H.Call('Terminal.print',[TextValue(#37#99),v10]);
              Advance(v11,tmp18);
            end;
            if Binary('<',v7,v2).V.Truth then begin
              Builtin('INC',[v7]);
              v9.V.Put(TextValue(#32));
              Break;
            end;
          end else
          if Matches(tmp16,H.Lookup('Keyboard.back'),nil) then begin
            if Binary('>',v14,Num(0)).V.Truth then begin
              Builtin('DEC',[v14]);
              v8.V.Put(Builtin('ADDRESS',[Binary('>>',Binary('-',Builtin('BITSET',[v8]),AddRange(Scalar('BITSET'),Num(0),Num(3))),Num(4))]));
            end;
          end else
          if Matches(tmp16,H.Lookup('Keyboard.dw'),nil) or Matches(tmp16,H.Lookup('Keyboard.lf'),nil) then begin
            if Binary('>',v14,Num(0)).V.Truth then begin
              StoreValue(v15.V.Deref,v8);
            end;
            if Binary('<',v7,v2).V.Truth then begin
              Builtin('INC',[v7]);
              v9.V.Put(TextValue(#32));
              Break;
            end;
          end else
          if Matches(tmp16,H.Lookup('Keyboard.up'),nil) or Matches(tmp16,H.Lookup('Keyboard.cr'),nil) then begin
            if Binary('>',v14,Num(0)).V.Truth then begin
              StoreValue(v15.V.Deref,v8);
            end;
            if Binary('>',v7,Num(0)).V.Truth then begin
              Builtin('DEC',[v7]);
              v9.V.Put(TextValue(#45));
              Break;
            end;
          end else
          if Matches(tmp16,TextValue(#47),nil) then begin
            if Binary('=',v14,Num(0)).V.Truth then begin
              v8.V.Put(v13);
            end;
            H.Call('Terminal.print',[TextValue(#47)]);
            v11.V.Put(Builtin('INTEGER',[Binary('-',Builtin('BITSET',[v8]),AddRange(Scalar('BITSET'),Num(31),nil))]));
            if Bool(Binary('>=',v11,Num(0)).V.Truth and Binary('<=',v11,v2).V.Truth).V.Truth then begin
              v7.V.Put(v11);
              v9.V.Put(TextValue(#32));
              Break;
            end;
          end else
          if Matches(tmp16,TextValue(#81),nil) or Matches(tmp16,Character(27),nil) then begin
            H.Call('Terminal.print',[TextValue(#92#110)]);
            Exit(TextValue(#81).V.Clone);
          end else
          if Matches(tmp16,TextValue(#87),nil) then begin
            H.Call('Terminal.print',[TextValue(#92#110)]);
            Exit(TextValue(#87).V.Clone);
          end else
          if Matches(tmp16,TextValue(#72),nil) then begin
            proc5([]);
          end else
          begin
          end;
          if Binary('>',v14,Num(8)).V.Truth then begin
            v14.V.Put(Num(8));
          end;
          if Binary('#',v14,Num(0)).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#92#114#37#99#37#36#56#104#61#37#36#56#104#32#37#36#42#104),v9,v7,v13,v14,v8]);
          end
          else begin
            H.Call('Terminal.print',[TextValue(#92#114#37#99#37#36#56#104#61#37#36#56#104#32),v9,v7,v13]);
          end;
          H.Call('Terminal.erase_line',[Num(0)]);
        end;
      end;
    end;
    function proc19(const A: array of ICell): ICell; { query }
    var
      v20: ICell; { s }
      v21: ICell; { ch }
    begin
      Result := nil;
      CheckCount(A,1);
      v20 := A[0];
      v21 := Scalar('CHAR');
      H.Call('Terminal.print',[TextValue(#37#115),v20]);
      repeat
        ExCheckpoint;
        H.Call('Keyboard.read',[v21]);
      until Bool(Binary('=',Builtin('CAP',[v21]),TextValue(#89)).V.Truth or Binary('=',Builtin('CAP',[v21]),TextValue(#78)).V.Truth).V.Truth;
      H.Call('Terminal.print',[TextValue(#37#99#92#110),v21]);
      Exit(Binary('=',Builtin('CAP',[v21]),TextValue(#89)).V.Clone);
    end;
  begin
    Result := nil;
    v1 := Vector(Num(127).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := Scalar('INTEGER');
    v3 := H.NewValue('BIO.FILE');
    v4 := Scalar('ADDRESS');
    v22 := Scalar('INTEGER');
    if Binary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      v1.V.Put(TextValue(''));
    end
    else begin
      H.Call('Strings.copy',[v1,H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
    end;
    if Bool(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#109)]).V.Truth and H.Call('tskArgs.flag',[TextValue(#45),TextValue(#101)]).V.Truth).V.Truth then begin
      v4.V.Put(Num(0));
      v2.V.Put(Num(2147483647));
      if Binary('#',proc6([]),Character(0)).V.Truth then begin
      end;
      Builtin('HALT',[]);
    end;
    if Bool(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth or Binary('=',v1,TextValue('')).V.Truth).V.Truth then begin
      proc5([]);
      Builtin('HALT',[]);
    end;
    H.Call('BIO.open',[v3,v1,TextValue(#109)]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#108#111#111#107#117#112#40#34#37#115#34#41#58#32#37#37#115#92#110),v1]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    v22.V.Put(H.Call('BIO.eof',[v3]));
    v2.V.Put(Binary('DIV',Binary('+',v22,Num(3)),Num(4)));
    H.Call('Heap.ALLOCATE',[v4,v2]);
    if Binary('=',v4,Scalar('ADDRESS')).V.Truth then begin
      H.Call('StdIO.print',[TextValue(#110#111#32#109#101#109#111#114#121#92#110)]);
      Builtin('HALT',[Num(1)]);
    end;
    H.Call('lowLevel._zero',[v4,v2]);
    H.Call('BIO.read',[v3,v4,v22]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#114#101#97#100#40#34#37#115#34#41#58#32#37#37#115#92#110),v1]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
    if Binary('=',proc6([]),TextValue(#87)).V.Truth then begin
      if Bool(H.Call('tskArgs.flag',[TextValue(#45),TextValue(#119)]).V.Truth or proc19([TextValue(#89#111#117#32#100#111#110#39#116#32#117#115#101#32#102#108#97#103#32#45#119#32#59#32#65#114#101#32#121#111#117#32#114#101#97#108#121#32#115#117#114#101#63)]).V.Truth).V.Truth then begin
        H.Call('BIO.seek',[v3,Num(0),Num(0)]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#115#101#101#107#40#34#37#115#34#44#48#44#48#41#58#32#37#37#115#92#110),v1]);
          Builtin('HALT',[H.Lookup('BIO.error')]);
        end;
        H.Call('BIO.write',[v3,v4,v22]);
        if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
          H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#119#114#105#116#101#40#34#37#115#34#41#58#32#37#37#115#92#110),v1]);
          Builtin('HALT',[H.Lookup('BIO.error')]);
        end;
      end;
    end;
    H.Call('BIO.close',[v3]);
    if Unary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#99#108#111#115#101#40#34#37#115#34#41#58#32#37#37#115#92#110),v1]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.FILE','BIO.close','BIO.done','BIO.eof','BIO.error','BIO.open','BIO.read','BIO.seek','BIO.write','Heap.ALLOCATE','Keyboard.back','Keyboard.cr','Keyboard.dw','Keyboard.lf','Keyboard.read','Keyboard.up','StdIO.print','Strings.copy','Terminal.erase_line','Terminal.perror','Terminal.print','lowLevel._zero','tskArgs.flag','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

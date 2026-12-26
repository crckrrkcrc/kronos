unit memGD;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { memGD }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    function p6(const A: array of ICell): ICell; { MOVE }
    var
      v7: ICell;
      v8: ICell;
      v9: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v7:=A[0].V.Clone;
      v8:=A[1].V.Clone;
      v9:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p10(const A: array of ICell): ICell; { MySelf }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('memGD.CODE.MySelf.75f69d0c65',A);
    end;
    function p11(const A: array of ICell): ICell; { GETM }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('memGD.CODE.GETM.30891d1675',A);
    end;
    function p12(const A: array of ICell): ICell; { TRANSFER }
    var
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v13:=A[0];
      v14:=A[1];
      Result:=H.Call('memGD.CODE.TRANSFER.44a41caa8b',A);
    end;
    function p15(const A: array of ICell): ICell; { out }
    var
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v16:=A[0].V.Clone;
      v17:=A[1].V.Clone;
      Result:=H.Call('memGD.CODE.out.4e87382601',A);
    end;
    function p18(const A: array of ICell): ICell; { inp }
    var
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v19:=A[0].V.Clone;
      Result:=H.Call('memGD.CODE.inp.33e13eec7b',A);
    end;
    function p20(const A: array of ICell): ICell; { Err }
    var
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v21:=A[0].V.Clone;
      v22:=A[1].V.Clone;
      v23:=A[2].V.Clone;
      v24:=Scalar('WORD');
      v24.V.Put(ArcBinary('/',CastTo(Scalar('BITSET'),v22),CastTo(Scalar('BITSET'),v23)));
      H.Call('Terminal.print',[TextValue(#92#114#97#100#114#32#37#36#53#104#44#32#119#114#105#116#101#32#37#36#56#104#44#32#114#101#97#100#32#37#36#56#104#92#110#32#32#32#32#32#32#32#32#32#32#32#100#105#102#102#32#37#36#56#104#44#32#110#101#120#116#32#114#101#97#100#32#37#36#56#104),v21,v23,v22,v24,v21.V.Deref]);
      if ArcUnary('NOT',v5).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#44#32#104#101#109#109#105#110#103#32#111#102#102#92#110)]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#92#110)]);
      end;
    end;
    function p25(const A: array of ICell): ICell; { CheckPeace }
    var
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      tmp35: Integer;
      tmp36: Integer;
      tmp37: Integer;
      tmp38: Integer;
      tmp39: Integer;
      tmp40: Integer;
      tmp41: Integer;
      tmp42: Integer;
      tmp43: Integer;
      tmp44: Integer;
      tmp45: Integer;
      tmp46: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v26:=A[0].V.Clone;
      v27:=A[1].V.Clone;
      v28:=A[2].V.Clone;
      v29:=Scalar('ADDRESS');
      v30:=Scalar('ADDRESS');
      v31:=Scalar('WORD');
      v32:=Scalar('WORD');
      v33:=Scalar('INTEGER');
      v34:=Scalar('INTEGER');
      if ArcBinary('>',v26,v27).V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.print',[TextValue(#32#32#37#36#53#104#46#46#37#36#53#104),v26,v27]);
      v30.V.Put(v26);
      tmp35 := v27.V.N;
      tmp36 := Num(33).V.N;
      while InLoop(v30,tmp35,tmp36) do begin
        ExCheckpoint;
        v31.V.Put(v28);
        if ArcBinary('>',v27,ArcBinary('+',v30,Num(32))).V.Truth then begin
          v29.V.Put(v30);
          v34.V.Put(Num(0));
          tmp37 := Num(3).V.N;
          tmp38 := Num(1).V.N;
          while InLoop(v34,tmp37,tmp38) do begin
            ExCheckpoint;
            StoreValue(v29.V.Deref,v31);
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            StoreValue(v29.V.Deref,v31);
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            StoreValue(v29.V.Deref,v31);
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            StoreValue(v29.V.Deref,v31);
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            StoreValue(v29.V.Deref,v31);
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            StoreValue(v29.V.Deref,v31);
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            StoreValue(v29.V.Deref,v31);
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            StoreValue(v29.V.Deref,v31);
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            Advance(v34,tmp38);
          end;
          StoreValue(v29.V.Deref,v31);
        end
        else begin
          v33.V.Put(v27);
          v29.V.Put(v30);
          tmp39 := v33.V.N;
          tmp40 := Num(1).V.N;
          while InLoop(v29,tmp39,tmp40) do begin
            ExCheckpoint;
            StoreValue(v29.V.Deref,v31);
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Advance(v29,tmp40);
          end;
        end;
        Advance(v30,tmp36);
      end;
      v30.V.Put(v26);
      tmp41 := v27.V.N;
      tmp42 := Num(33).V.N;
      while InLoop(v30,tmp41,tmp42) do begin
        ExCheckpoint;
        v31.V.Put(v28);
        if ArcBinary('>',v27,ArcBinary('+',v30,Num(32))).V.Truth then begin
          v29.V.Put(v30);
          v34.V.Put(Num(0));
          tmp43 := Num(7).V.N;
          tmp44 := Num(1).V.N;
          while InLoop(v34,tmp43,tmp44) do begin
            ExCheckpoint;
            v32.V.Put(v29.V.Deref);
            if ArcBinary('#',v32,v31).V.Truth then begin
              p20([v29,v32,v31]);
            end;
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            v32.V.Put(v29.V.Deref);
            if ArcBinary('#',v32,v31).V.Truth then begin
              p20([v29,v32,v31]);
            end;
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            v32.V.Put(v29.V.Deref);
            if ArcBinary('#',v32,v31).V.Truth then begin
              p20([v29,v32,v31]);
            end;
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            v32.V.Put(v29.V.Deref);
            if ArcBinary('#',v32,v31).V.Truth then begin
              p20([v29,v32,v31]);
            end;
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Builtin('INC',[v29]);
            Advance(v34,tmp44);
          end;
          v32.V.Put(v29.V.Deref);
          if ArcBinary('#',v32,v31).V.Truth then begin
            p20([v29,v32,v31]);
          end;
        end
        else begin
          v33.V.Put(v27);
          v29.V.Put(v30);
          tmp45 := v33.V.N;
          tmp46 := Num(1).V.N;
          while InLoop(v29,tmp45,tmp46) do begin
            ExCheckpoint;
            v32.V.Put(v29.V.Deref);
            if ArcBinary('#',v32,v31).V.Truth then begin
              p20([v29,v32,v31]);
            end;
            v31.V.Put(ArcBinary('<<',v31,Num(1)));
            Advance(v29,tmp46);
          end;
        end;
        Advance(v30,tmp42);
      end;
    end;
    function p47(const A: array of ICell): ICell; { Test }
    var
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v48:=Scalar('INTEGER');
      v49:=Scalar('INTEGER');
      v4.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#92#110#112#97#115#115#32#37#52#100#44),v4]);
        v3.V.Put(ArcBinary('/',AddRange(Scalar('BITSET'),Num(0),Num(31)),CastTo(Scalar('BITSET'),ArcBinary('<<',v3,Num(1)))));
        v48.V.Put(Num(0));
        p25([ArcBinary('+',CastTo(Scalar('ADDRESS'),Num(15728640)),ArcBinary('DIV',Num(983040),Num(4))),ArcBinary('-',ArcBinary('+',CastTo(Scalar('ADDRESS'),Num(15728640)),ArcBinary('DIV',Num(1015808),Num(4))),Num(1)),v3]);
        Builtin('INC',[v4]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(49600);
    v2:=Scalar('BITSET');
    v3:=Scalar('BITSET');
    v4:=Scalar('INTEGER');
    v5:=Scalar('BOOLEAN');
    v3.V.Put(AddRange(Scalar('BITSET'),Num(1),Num(31)));
    H.Call('Terminal.print',[TextValue(#32#71#68#32#109#101#109#111#114#121#32#116#101#115#116#32#40#99#41#32#75#82#79#78#79#83#92#110)]);
    p47([]);
    if Entry='MOVE' then Exit(p6(Args));
    if Entry='MySelf' then Exit(p10(Args));
    if Entry='GETM' then Exit(p11(Args));
    if Entry='TRANSFER' then Exit(p12(Args));
    if Entry='out' then Exit(p15(Args));
    if Entry='inp' then Exit(p18(Args));
    if Entry='Err' then Exit(p20(Args));
    if Entry='CheckPeace' then Exit(p25(Args));
    if Entry='Test' then Exit(p47(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Scheduler.PROCESS']);
  H.Require(['Terminal.print']);
  H.Require(['memGD.CODE.GETM.30891d1675']);
  H.Require(['memGD.CODE.MySelf.75f69d0c65']);
  H.Require(['memGD.CODE.TRANSFER.44a41caa8b']);
  H.Require(['memGD.CODE.inp.33e13eec7b']);
  H.Require(['memGD.CODE.out.4e87382601']);
  Result:=Main([]);
end;
end.

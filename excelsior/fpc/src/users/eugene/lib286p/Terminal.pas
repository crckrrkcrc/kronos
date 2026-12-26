unit Terminal;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Terminal }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    function p8(const A: array of ICell): ICell; { ws }
    var
      v9: ICell;
      v10: ICell;
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v9:=A[0].V.Clone;
      v10:=A[1].V.Clone;
      v11:=A[2].V.Clone;
      Result:=H.Call('Terminal.CODE.ws.d19ccf58d1',A);
    end;
    function p12(const A: array of ICell): ICell; { ws_sp }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
      Result:=H.Call('Terminal.CODE.ws_sp.127eba09e6',A);
    end;
    function p14(const A: array of ICell): ICell; { adr }
    var
      v15: ICell;
      function p16(const A: array of ICell): ICell; { real_adr }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('Terminal.CODE.real_adr.45bf4aeab7',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v15:=A[0].V.Clone;
      Exit(p16([]).V.Clone);
    end;
    function p17(const A: array of ICell): ICell; { Write }
    var
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v18:=A[0].V.Clone;
      p8([p14([Builtin('ADR',[v18])]),Num(1),v2]);
    end;
    function p19(const A: array of ICell): ICell; { WriteString }
    var
      v20: ICell;
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0].V.Clone;
      v21:=Scalar('INTEGER');
      if Bool(ArcBinary('<',Builtin('HIGH',[v20]),Num(0)).V.Truth or ArcBinary('=',v20.V.Item(Num(0).V.N),Character(0)).V.Truth).V.Truth then begin
        Exit;
      end;
      v21.V.Put(Num(0));
      repeat
        ExCheckpoint;
        v21.V.Put(ArcBinary('+',v21,Num(1)));
      until Bool(ArcBinary('>',v21,Builtin('HIGH',[v20])).V.Truth or ArcBinary('=',v20.V.Item(v21.V.N),Character(0)).V.Truth).V.Truth;
      p8([p14([Builtin('ADR',[v20])]),CastTo(H.NewValue('def_GDT.CAR16'),v21),v2]);
    end;
    function p22(const A: array of ICell): ICell; { write }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v23:=A[0].V.Clone;
      v24:=A[1].V.Clone;
      v25:=A[2].V.Clone;
      if ArcBinary('>=',v24,v25).V.Truth then begin
        Exit;
      end;
      p8([p14([Builtin('ADR',[v23.V.Item(v24.V.N)])]),CastTo(H.NewValue('def_GDT.CAR16'),ArcBinary('-',v25,v24)),v2]);
    end;
    function p26(const A: array of ICell): ICell; { write_x }
    var
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v27:=A[0].V.Clone;
      v28:=A[1].V.Clone;
      v29:=A[2].V.Clone;
      v30:=A[3].V.Clone;
      if ArcBinary('>=',v29,v30).V.Truth then begin
        Exit;
      end;
      p8([p14([Builtin('ADR',[v28.V.Item(v29.V.N)])]),CastTo(H.NewValue('def_GDT.CAR16'),ArcBinary('-',v30,v29)),v2]);
    end;
    function p31(const A: array of ICell): ICell; { print }
    var
      v32: ICell;
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v32:=A[0].V.Clone;
      v33:=A[1];
      H.Call('Formats.format',[Num(0),Callback(@p26),v32,v33]);
    end;
    function p34(const A: array of ICell): ICell; { WriteLn }
    begin
      Result:=nil;
      CheckCount(A,0);
      p22([TextValue(#13#10),Num(0),Num(2)]);
    end;
    function p35(const A: array of ICell): ICell; { Show }
    var
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v36:=A[0].V.Clone;
      p19([v36]);
      p34([]);
    end;
    function p37(const A: array of ICell): ICell; { set_pos }
    var
      v38: ICell;
      v39: ICell;
      function p40(const A: array of ICell): ICell; { pos }
      var
        v41: ICell;
        v42: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v41:=A[0].V.Clone;
        v42:=A[1].V.Clone;
        Result:=H.Call('Terminal.CODE.pos.c7cda8f8aa',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v38:=A[0].V.Clone;
      v39:=A[1].V.Clone;
      if ArcBinary('<',v38,Num(0)).V.Truth then begin
        v38.V.Put(Num(0));
      end
      else
      if ArcBinary('>=',v38,v1).V.Truth then begin
        v38.V.Put(ArcBinary('-',v1,Num(1)));
      end;
      if ArcBinary('<',v39,Num(0)).V.Truth then begin
        v39.V.Put(Num(0));
      end
      else
      if ArcBinary('>',v39,CastTo(Scalar('INTEGER'),v5)).V.Truth then begin
        v39.V.Put(CastTo(Scalar('INTEGER'),v5));
      end;
      p40([CastTo(H.NewValue('def_GDT.CAR8'),v39),CastTo(H.NewValue('def_GDT.CAR8'),v38)]);
    end;
    function p43(const A: array of ICell): ICell; { get_pos }
    var
      v44: ICell;
      v45: ICell;
      v47: ICell;
      function p46(const A: array of ICell): ICell; { pos }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('Terminal.CODE.pos.0518f1e906',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v44:=A[0];
      v45:=A[1];
      v47:=H.NewValue('def_GDT.CAR16');
      v45.V.Put(ArcBinary('MOD',CastTo(Scalar('INTEGER'),v47),Num(256)));
      v44.V.Put(ArcBinary('MOD',CastTo(Scalar('INTEGER'),ArcBinary('>>',v47,Num(8))),Num(256)));
    end;
    function p48(const A: array of ICell): ICell; { home }
    begin
      Result:=nil;
      CheckCount(A,0);
      p37([Num(0),Num(0)]);
    end;
    function p49(const A: array of ICell): ICell; { bottom }
    begin
      Result:=nil;
      CheckCount(A,0);
      p37([ArcBinary('-',v1,Num(1)),Num(0)]);
    end;
    function p50(const A: array of ICell): ICell; { repeat }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
      tmp54: Integer;
      tmp55: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v51:=A[0].V.Clone;
      v52:=A[1].V.Clone;
      v53:=Scalar('INTEGER');
      v53.V.Put(Num(0));
      tmp54 := ArcBinary('-',v52,Num(1)).V.N;
      tmp55 := Num(1).V.N;
      while InLoop(v53,tmp54,tmp55) do begin
        ExCheckpoint;
        p17([v51]);
        Advance(v53,tmp55);
      end;
    end;
    function p56(const A: array of ICell): ICell; { erase }
    var
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
      tmp61: ICell;
      tmp62: Integer;
      tmp63: Integer;
      tmp64: Integer;
      tmp65: Integer;
      tmp66: Integer;
      tmp67: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v57:=A[0].V.Clone;
      v58:=Scalar('INTEGER');
      v59:=Scalar('INTEGER');
      v60:=Scalar('INTEGER');
      if ArcUnary('NOT',ArcBinary('IN',v57,AddRange(Scalar('BITSET'),Num(0),Num(2)))).V.Truth then begin
        v57.V.Put(Num(0));
      end;
      p43([v58,v59]);
      tmp61 := v57.V.Clone;
      if Matches(tmp61,Num(0),nil) then begin
        H.Call('Terminal.erase_line',[Num(0)]);
        v60.V.Put(ArcBinary('+',v58,Num(1)));
        tmp62 := ArcBinary('-',v1,Num(1)).V.N;
        tmp63 := Num(1).V.N;
        while InLoop(v60,tmp62,tmp63) do begin
          ExCheckpoint;
          p37([v60,Num(0)]);
          p12([v5]);
          Advance(v60,tmp63);
        end;
      end else
      if Matches(tmp61,Num(1),nil) then begin
        H.Call('Terminal.erase_line',[Num(1)]);
        v60.V.Put(Num(0));
        tmp64 := ArcBinary('-',v58,Num(1)).V.N;
        tmp65 := Num(1).V.N;
        while InLoop(v60,tmp64,tmp65) do begin
          ExCheckpoint;
          p37([v60,Num(0)]);
          p12([v5]);
          Advance(v60,tmp65);
        end;
      end else
      if Matches(tmp61,Num(2),nil) then begin
        v60.V.Put(Num(0));
        tmp66 := ArcBinary('-',v1,Num(1)).V.N;
        tmp67 := Num(1).V.N;
        while InLoop(v60,tmp66,tmp67) do begin
          ExCheckpoint;
          p37([v60,Num(0)]);
          p12([v5]);
          Advance(v60,tmp67);
        end;
      end else
      raise EMxFault.Create('CASE range');
      p37([v58,v59]);
    end;
    function p68(const A: array of ICell): ICell; { erase_line }
    var
      v69: ICell;
      v70: ICell;
      v71: ICell;
      tmp72: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v69:=A[0].V.Clone;
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      p43([v70,v71]);
      tmp72 := v69.V.Clone;
      if Matches(tmp72,Num(1),nil) then begin
        p37([v70,Num(0)]);
        p12([CastTo(H.NewValue('def_GDT.CAR8'),v71)]);
        p37([v70,v71]);
      end else
      if Matches(tmp72,Num(2),nil) then begin
        p37([v70,Num(0)]);
        p12([v5]);
        p37([v70,v71]);
      end else
      begin
        p12([ArcBinary('-',v5,CastTo(H.NewValue('def_GDT.CAR8'),v71))]);
      end;
    end;
    function p73(const A: array of ICell): ICell; { set_cursor }
    var
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v74:=A[0].V.Clone;
    end;
    function p75(const A: array of ICell): ICell; { set_color }
    var
      v76: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v76:=A[0].V.Clone;
      v2.V.Put(ArcBinary('+',ArcBinary('-',v2,AddRange(Scalar('BITSET'),Num(0),Num(3))),ArcBinary('*',CastTo(Scalar('BITSET'),v76),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
    end;
    function p77(const A: array of ICell): ICell; { set_back }
    var
      v78: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v78:=A[0].V.Clone;
      v2.V.Put(ArcBinary('+',ArcBinary('-',v2,AddRange(Scalar('BITSET'),Num(4),Num(6))),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('<<',v78,Num(4))),AddRange(Scalar('BITSET'),Num(4),Num(6)))));
    end;
    function p79(const A: array of ICell): ICell; { set_blinking }
    var
      v80: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v80:=A[0].V.Clone;
      if ArcBinary('=',v80,Num(0)).V.Truth then begin
        Builtin('EXCL',[v2,Num(7)]);
      end
      else begin
        Builtin('INCL',[v2,Num(7)]);
      end;
    end;
    function p81(const A: array of ICell): ICell; { set_something }
    var
      v82: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v82:=A[0].V.Clone;
      if ArcBinary('=',v82,Num(0)).V.Truth then begin
        Builtin('EXCL',[v2,Num(7)]);
      end
      else begin
        Builtin('INCL',[v2,Num(7)]);
      end;
    end;
    function p83(const A: array of ICell): ICell; { get_mode }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('Terminal.CODE.get_mode.c35e3a06ef',A);
    end;
  begin
    Result:=nil;
    v1:=Num(25);
    v2:=Scalar('BITSET');
    v3:=H.NewValue('def_GDT.CAR8');
    v4:=H.NewValue('def_GDT.CAR8');
    v5:=H.NewValue('def_GDT.CAR8');
    v6:=H.NewValue('def_GDT.selector');
    v7:=H.NewValue('def_GDT.selector');
    p83([]);
    v2.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(2)));
    v6.V.Put(H.Lookup('def_GDT.gdt_s'));
    v7.V.Put(H.Lookup('def_GDT.dos_s'));
    if Entry='ws' then Exit(p8(Args));
    if Entry='ws_sp' then Exit(p12(Args));
    if Entry='adr' then Exit(p14(Args));
    if Entry='Write' then Exit(p17(Args));
    if Entry='WriteString' then Exit(p19(Args));
    if Entry='write' then Exit(p22(Args));
    if Entry='write_x' then Exit(p26(Args));
    if Entry='print' then Exit(p31(Args));
    if Entry='WriteLn' then Exit(p34(Args));
    if Entry='Show' then Exit(p35(Args));
    if Entry='set_pos' then Exit(p37(Args));
    if Entry='get_pos' then Exit(p43(Args));
    if Entry='home' then Exit(p48(Args));
    if Entry='bottom' then Exit(p49(Args));
    if Entry='repeat' then Exit(p50(Args));
    if Entry='erase' then Exit(p56(Args));
    if Entry='erase_line' then Exit(p68(Args));
    if Entry='set_cursor' then Exit(p73(Args));
    if Entry='set_color' then Exit(p75(Args));
    if Entry='set_back' then Exit(p77(Args));
    if Entry='set_blinking' then Exit(p79(Args));
    if Entry='set_something' then Exit(p81(Args));
    if Entry='get_mode' then Exit(p83(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Formats.format']);
  H.Require(['Terminal.CODE.get_mode.c35e3a06ef']);
  H.Require(['Terminal.CODE.pos.0518f1e906']);
  H.Require(['Terminal.CODE.pos.c7cda8f8aa']);
  H.Require(['Terminal.CODE.real_adr.45bf4aeab7']);
  H.Require(['Terminal.CODE.ws.d19ccf58d1']);
  H.Require(['Terminal.CODE.ws_sp.127eba09e6']);
  H.Require(['Terminal.erase_line']);
  H.Require(['def_GDT.CAR16']);
  H.Require(['def_GDT.CAR8']);
  H.Require(['def_GDT.dos_s']);
  H.Require(['def_GDT.gdt_s']);
  H.Require(['def_GDT.selector']);
  Result:=Main([]);
end;
end.

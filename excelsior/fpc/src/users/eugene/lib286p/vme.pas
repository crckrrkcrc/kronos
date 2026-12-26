unit vme;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { vme }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    v9: ICell;
    v10: ICell;
    v11: ICell;
    v12: ICell;
    v13: ICell;
    v14: ICell;
    v15: ICell;
    v16: ICell;
    v17: ICell;
    v18: ICell;
    v19: ICell;
    v20: ICell;
    v21: ICell;
    v22: ICell;
    v23: ICell;
    v24: ICell;
    v25: ICell;
    v26: ICell;
    v27: ICell;
    v28: ICell;
    v29: ICell;
    v30: ICell;
    function p31(const A: array of ICell): ICell; { write }
    var
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v32:=A[0].V.Clone;
      Result:=H.Call('vme.CODE.write.33cf51503d',A);
    end;
    function p33(const A: array of ICell): ICell; { read }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('vme.CODE.read.2333d2644d',A);
    end;
    function p34(const A: array of ICell): ICell; { ws }
    var
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v35:=A[0].V.Clone;
      v36:=Scalar('INTEGER');
      v36.V.Put(Num(0));
      while ArcBinary('#',v35.V.Item(v36.V.N),Character(0)).V.Truth do begin
        ExCheckpoint;
        p31([v35.V.Item(v36.V.N)]);
        Builtin('INC',[v36]);
      end;
    end;
    function p37(const A: array of ICell): ICell; { write_hex }
    var
      v38: ICell;
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v38:=A[0].V.Clone;
      v39:=A[1].V.Clone;
      v40:=Scalar('INTEGER');
      while ArcBinary('>',v39,Num(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('DEC',[v39]);
        v40.V.Put(ArcBinary('MOD',ArcBinary('>>',v38,ArcBinary('*',v39,Num(4))),Num(16)));
        if ArcBinary('>',v40,Num(9)).V.Truth then begin
          v40.V.Put(ArcBinary('+',v40,Num(7)));
        end;
        p31([CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v40))]);
      end;
    end;
    function p41(const A: array of ICell): ICell; { run_task }
      function p42(const A: array of ICell): ICell; { run }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('vme.CODE.run.f5aa9583dc',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      p42([]);
    end;
    function p43(const A: array of ICell): ICell; { exit_trap }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v44:=Scalar('INTEGER');
      v45:=Scalar('INTEGER');
      v46:=Scalar('INTEGER');
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      v49:=Scalar('INTEGER');
      v50:=Scalar('INTEGER');
      v51:=Scalar('ADDRESS');
      v52:=Scalar('ADDRESS');
      v44.V.Put(ArcBinary('DIV',CastTo(Scalar('INTEGER'),v14.V.Item(Num(1).V.N)),Num(8)));
      v45.V.Put(ArcBinary('DIV',CastTo(Scalar('INTEGER'),v14.V.Item(Num(2).V.N)),Num(8)));
      v46.V.Put(CastTo(Scalar('INTEGER'),v14.V.Item(Num(4).V.N)));
      v50.V.Put(CastTo(Scalar('INTEGER'),v14.V.Item(Num(5).V.N)));
      v49.V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v12.V.Item(v45.V.N).V.Field('base')),ArcBinary('*',CastTo(Scalar('INTEGER'),v12.V.Item(v45.V.N).V.Field('base_h')),Num(65536))));
      v52.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',ArcBinary('MOD',v49,Num(16)),ArcBinary('*',ArcBinary('DIV',v49,Num(16)),Num(65536)))));
      v48.V.Put(ArcBinary('+',CastTo(Scalar('INTEGER'),v12.V.Item(v44.V.N).V.Field('base')),ArcBinary('*',CastTo(Scalar('INTEGER'),v12.V.Item(v44.V.N).V.Field('base_h')),Num(65536))));
      v51.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',ArcBinary('MOD',v48,Num(16)),ArcBinary('*',ArcBinary('DIV',v48,Num(16)),Num(65536)))));
      v47.V.Put(ArcBinary('+',Builtin('ORD',[v52.V.Deref.V.Item(v46.V.N)]),ArcBinary('*',Builtin('ORD',[v52.V.Deref.V.Item(ArcBinary('+',v46,Num(1)).V.N)]),Num(256))));
      v50.V.Put(ArcBinary('MOD',v50,Num(256)));
      if Bool(ArcBinary('=',v50,Num(0)).V.Truth or ArcBinary('=',v50,Num(71)).V.Truth).V.Truth then begin
        Builtin('HALT',[]);
      end;
      p34([TextValue(#109#111#100#117#108#101#32)]);
      p34([v51.V.Deref]);
      p34([TextValue(#44#32#101#120#105#116#32#99#111#100#101#32)]);
      p37([ArcBinary('MOD',v50,Num(256)),Num(2)]);
      p34([TextValue(#44#32#112#99#32)]);
      p37([v47,Num(4)]);
      p34([TextValue(#13#10)]);
      Builtin('HALT',[]);
    end;
    function p53(const A: array of ICell): ICell; { int_trap }
      function p54(const A: array of ICell): ICell; { trap_code }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('vme.CODE.trap_code.b928aea732',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      p54([]);
      p43([]);
    end;
    function p55(const A: array of ICell): ICell; { init_IDT }
    var
      v56: ICell;
      v57: ICell;
      tmp58: Integer;
      tmp59: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v56:=Scalar('INTEGER');
      v57:=Scalar('PROC');
      v57.V.Put(Callback(@p53));
      v57.V.Invoke([]);
      v56.V.Put(Num(0));
      tmp58 := Builtin('HIGH',[v11]).V.N;
      tmp59 := Num(1).V.N;
      while InLoop(v56,tmp58,tmp59) do begin
        ExCheckpoint;
        v11.V.Item(v56.V.N).V.Field('limit').V.Put(ArcBinary('+',v13,ArcBinary('*',CastTo(H.NewValue('def_GDT.CAR16'),v56),Num(4))));
        v11.V.Item(v56.V.N).V.Field('base').V.Put(CastTo(H.NewValue('def_GDT.CAR16'),v6));
        v11.V.Item(v56.V.N).V.Field('base_h').V.Put(Num(0));
        v11.V.Item(v56.V.N).V.Field('mode').V.Put(ArcBinary('+',H.Lookup('def_GDT.trap_entry'),AddRange(AddRange(AddRange(Scalar('BITSET'),H.Lookup('def_GDT.sm_avail'),nil),H.Lookup('def_GDT.sm_dpl0'),nil),H.Lookup('def_GDT.sm_dpl1'),nil)));
        v11.V.Item(v56.V.N).V.Field('res').V.Put(Num(0));
        Advance(v56,tmp59);
      end;
    end;
    function p60(const A: array of ICell): ICell; { r_ph }
    var
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v61:=A[0].V.Clone;
      Exit(ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v61,Num(12))),AddRange(Scalar('BITSET'),Num(4),Num(19)))),CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v61),AddRange(Scalar('BITSET'),Num(0),Num(15))))).V.Clone);
    end;
    function p62(const A: array of ICell): ICell; { set_gdt }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      tmp67: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v63:=A[0].V.Clone;
      v64:=A[1].V.Clone;
      v65:=A[2].V.Clone;
      v66:=A[3].V.Clone;
      tmp67:=v12.V.Item(v63.V.N);
      ArcField(H,[tmp67],'limit','vme.limit').V.Put(CastTo(H.NewValue('def_GDT.CAR16'),ArcBinary('-',v65,Num(1))));
      ArcField(H,[tmp67],'base','vme.base').V.Put(CastTo(H.NewValue('def_GDT.CAR16'),v64));
      ArcField(H,[tmp67],'base_h','vme.base_h').V.Put(H.Call('def_GDT.CAR8',[ArcBinary('>>',v64,Num(16))]));
      ArcField(H,[tmp67],'mode','vme.mode').V.Put(v66);
      ArcField(H,[tmp67],'res','vme.res').V.Put(Num(0));
    end;
    function p68(const A: array of ICell): ICell; { init_GDT }
    var
      v71: ICell;
      v72: ICell;
      tmp73: Integer;
      tmp74: Integer;
      tmp75: Integer;
      tmp76: Integer;
      function p69(const A: array of ICell): ICell; { get_ss }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('vme.CODE.get_ss.75bbfccaaf',A);
      end;
      function p70(const A: array of ICell): ICell; { get_ds }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('vme.CODE.get_ds.f3b33db0a4',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v71.V.Put(Num(0));
      tmp73 := Builtin('HIGH',[v12]).V.N;
      tmp74 := Num(1).V.N;
      while InLoop(v71,tmp73,tmp74) do begin
        ExCheckpoint;
        p62([v71,Num(0),Num(0),Scalar('BITSET')]);
        Advance(v71,tmp74);
      end;
      v72.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',Callback(@p53),Num(16))),AddRange(Scalar('BITSET'),Num(0),Num(15)))));
      p62([H.Lookup('def_GDT.idt_i'),p60([Builtin('ADR',[v11])]),Builtin('BYTES',[v11]),v10]);
      p62([H.Lookup('def_GDT.gdt_i'),p60([Builtin('ADR',[v12])]),Builtin('BYTES',[v12]),v10]);
      p62([v1,ArcBinary('*',v72,Num(16)),Num(65536),v9]);
      p62([v2,ArcBinary('*',p70([]),Num(16)),Num(65536),v10]);
      p62([v3,ArcBinary('*',p69([]),Num(16)),Num(65536),v10]);
      p62([v4,p60([Builtin('ADR',[v27])]),Builtin('BYTES',[v27]),v10]);
      p62([H.Lookup('def_GDT.vga_i'),Num(655360),Num(65536),v10]);
      p62([H.Lookup('def_GDT.dos_i'),p60([Builtin('ADR',[v30])]),Num(4),v10]);
      p62([H.Lookup('def_GDT.prm_i'),p60([Builtin('ADR',[v28])]),Builtin('BYTES',[v28]),v10]);
      p62([H.Lookup('def_GDT.env_i'),p60([Builtin('ADR',[v29])]),Builtin('BYTES',[v29]),v10]);
      v71.V.Put(H.Lookup('def_GDT.mem_i'));
      tmp75 := H.Lookup('def_GDT.top_i').V.N;
      tmp76 := Num(1).V.N;
      while InLoop(v71,tmp75,tmp76) do begin
        ExCheckpoint;
        if ArcBinary('>=',v71,ArcBinary('+',H.Lookup('def_GDT.mem_i'),Num(32))).V.Truth then begin
          p62([v71,ArcBinary('+',Num(1048576),ArcBinary('*',ArcBinary('-',v71,H.Lookup('def_GDT.mem_i')),Num(32768))),Num(65536),v10]);
        end;
        Advance(v71,tmp76);
      end;
    end;
    function p77(const A: array of ICell): ICell; { load_task }
    var
      v78: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
      tmp96: ICell;
      function p79(const A: array of ICell): ICell; { open }
      var
        v80: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v80:=A[0].V.Clone;
        Result:=H.Call('vme.CODE.open.a428421191',A);
      end;
      function p81(const A: array of ICell): ICell; { close }
      var
        v82: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v82:=A[0].V.Clone;
        Result:=H.Call('vme.CODE.close.ca28ba78e2',A);
      end;
      function p83(const A: array of ICell): ICell; { read }
      var
        v84: ICell;
        v85: ICell;
        v86: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v84:=A[0].V.Clone;
        v85:=A[1].V.Clone;
        v86:=A[2].V.Clone;
        Result:=H.Call('vme.CODE.read.e7604f6dfb',A);
      end;
      function p87(const A: array of ICell): ICell; { alloc }
      var
        v88: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v88:=A[0].V.Clone;
        Result:=H.Call('vme.CODE.alloc.4fc5e84bf7',A);
      end;
      function p89(const A: array of ICell): ICell; { chk }
      var
        v90: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v90:=A[0].V.Clone;
        if ArcBinary('<',v90,Num(0)).V.Truth then begin
          p34([TextValue(#102#105#108#101#32#114#101#97#100#32#101#114#114#111#114#13#10)]);
          Builtin('HALT',[]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v78:=A[0].V.Clone;
      v91:=Scalar('INTEGER');
      v92:=Scalar('INTEGER');
      v93:=Scalar('INTEGER');
      v94:=Scalar('INTEGER');
      v95:=Scalar('ADDRESS');
      v91.V.Put(p79([Builtin('ADR',[v78])]));
      if ArcBinary('<',v91,Num(0)).V.Truth then begin
        p34([TextValue(#102#105#108#101#32#110#111#116#32#102#111#117#110#100#13#10)]);
        Builtin('HALT',[]);
      end;
      while True do begin
        ExCheckpoint;
        p89([p83([CastTo(H.NewValue('def_GDT.CAR16'),v91),Builtin('ADR',[v92]),Num(4)])]);
        if ArcBinary('<',v92,Num(0)).V.Truth then begin
          Break;
        end;
        p89([p83([CastTo(H.NewValue('def_GDT.CAR16'),v91),Builtin('ADR',[v93]),Num(4)])]);
        p89([p83([CastTo(H.NewValue('def_GDT.CAR16'),v91),Builtin('ADR',[v94]),Num(4)])]);
        if ArcBinary('>=',v94,Num(65536)).V.Truth then begin
          p34([TextValue(#98#97#100#32#102#105#108#101#32#115#116#114#117#99#116#117#114#101#13#10)]);
          Builtin('HALT',[]);
        end;
        if ArcBinary('>',v92,Builtin('HIGH',[v12])).V.Truth then begin
          p34([TextValue(#98#97#100#32#102#105#108#101#32#115#116#114#117#99#116#117#114#101#13#10)]);
          Builtin('HALT',[]);
        end;
        v95.V.Put(ArcBinary('<<',CastTo(Scalar('INTEGER'),p87([CastTo(H.NewValue('def_GDT.CAR16'),ArcBinary('DIV',ArcBinary('+',v94,Num(15)),Num(16)))])),Num(16)));
        if ArcBinary('=',v95,CastTo(Scalar('ADDRESS'),Num(0))).V.Truth then begin
          p34([TextValue(#105#115#117#102#102#105#99#105#101#110#116#32#109#101#109#111#114#121#13#10)]);
          Builtin('HALT',[]);
        end;
        tmp96 := v93.V.Clone;
        if Matches(tmp96,Num(0),nil) then begin
          p89([p83([CastTo(H.NewValue('def_GDT.CAR16'),v91),v95,CastTo(H.NewValue('def_GDT.CAR16'),v94)])]);
          p62([v92,p60([v95]),v94,v10]);
        end else
        if Matches(tmp96,Num(1),nil) then begin
          p89([p83([CastTo(H.NewValue('def_GDT.CAR16'),v91),v95,CastTo(H.NewValue('def_GDT.CAR16'),v94)])]);
          p62([v92,p60([v95]),v94,v9]);
        end else
        if Matches(tmp96,Num(2),nil) then begin
          p62([v92,p60([v95]),v94,v10]);
        end else
        begin
          p34([TextValue(#98#97#100#32#102#105#108#101#32#115#116#114#117#99#116#117#114#101#13#10)]);
          Builtin('HALT',[]);
        end;
      end;
      p81([CastTo(H.NewValue('def_GDT.CAR16'),v91)]);
      v22.V.Put(H.Call('def_GDT.selector',[Num(8)]));
      v24.V.Put(v20);
      v23.V.Put(H.Call('def_GDT.selector',[ArcBinary('*',v4,Num(8))]));
      v25.V.Put(CastTo(H.NewValue('def_GDT.CAR16'),Builtin('BYTES',[v27])));
      v26.V.Put(Num(0));
      v30.V.Put(Num(0));
    end;
    function p97(const A: array of ICell): ICell; { read_ln }
    var
      v98: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      function p99(const A: array of ICell): ICell; { arg }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('vme.CODE.arg.136675e47f',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v98:=A[0];
      v100:=Scalar('INTEGER');
      v101:=Scalar('INTEGER');
      v102:=Scalar('INTEGER');
      v103:=Scalar('ADDRESS');
      v103.V.Put(p99([]));
      v100.V.Put(Num(1));
      v101.V.Put(Num(0));
      v102.V.Put(Builtin('ORD',[v103.V.Deref.V.Item(Num(0).V.N)]));
      while Bool(ArcBinary('<=',v100,v102).V.Truth and ArcBinary('=',v103.V.Deref.V.Item(v100.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v100]);
      end;
      while Bool(ArcBinary('<=',v100,v102).V.Truth and ArcBinary('#',v103.V.Deref.V.Item(v100.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v98.V.Item(v101.V.N).V.Put(v103.V.Deref.V.Item(v100.V.N));
        Builtin('INC',[v100]);
        Builtin('INC',[v101]);
      end;
      while Bool(ArcBinary('<=',v100,v102).V.Truth and ArcBinary('=',v103.V.Deref.V.Item(v100.V.N),TextValue(#32)).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v100]);
      end;
      v98.V.Item(v101.V.N).V.Put(TextValue(#46));
      Builtin('INC',[v101]);
      v98.V.Item(v101.V.N).V.Put(TextValue(#118));
      Builtin('INC',[v101]);
      v98.V.Item(v101.V.N).V.Put(TextValue(#109));
      Builtin('INC',[v101]);
      v98.V.Item(v101.V.N).V.Put(TextValue(#101));
      Builtin('INC',[v101]);
      v98.V.Item(v101.V.N).V.Put(Character(0));
      v101.V.Put(Num(0));
      while ArcBinary('<=',v100,v102).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('<',v101,Builtin('HIGH',[v28])).V.Truth then begin
          v28.V.Item(v101.V.N).V.Put(v103.V.Deref.V.Item(v100.V.N));
          Builtin('INC',[v101]);
        end;
        Builtin('INC',[v100]);
      end;
      v28.V.Item(v101.V.N).V.Put(Character(0));
    end;
    function p104(const A: array of ICell): ICell; { init_run }
    var
      v105: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v105:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v15.V.Field('limit').V.Put(Num(1023));
      v15.V.Field('base').V.Put(Num(0));
      v15.V.Field('base_h').V.Put(Num(0));
      v15.V.Field('mode').V.Put(Scalar('BITSET'));
      v15.V.Field('res').V.Put(Num(0));
      v20.V.Put(v5);
      v19.V.Put(v6);
      v21.V.Put(H.Call('def_GDT.selector',[ArcBinary('*',v3,Num(8))]));
      p68([]);
      p55([]);
      v29.V.Put(TextValue(''));
      p97([v105]);
      p77([v105]);
      p41([]);
    end;
  begin
    Result:=nil;
    v1:=ArcBinary('+',H.Lookup('def_GDT.oth_i'),Num(0));
    v2:=ArcBinary('+',H.Lookup('def_GDT.oth_i'),Num(1));
    v3:=ArcBinary('+',H.Lookup('def_GDT.oth_i'),Num(2));
    v4:=H.Lookup('def_GDT.stk_i');
    v5:=H.Call('def_GDT.selector',[ArcBinary('*',v2,Num(8))]);
    v6:=H.Call('def_GDT.selector',[ArcBinary('*',v1,Num(8))]);
    v7:=ArcBinary('*',H.Lookup('def_GDT.idt_i'),Num(8));
    v8:=ArcBinary('*',H.Lookup('def_GDT.gdt_i'),Num(8));
    v9:=ArcBinary('+',H.Lookup('def_GDT.code_read'),AddRange(Scalar('BITSET'),H.Lookup('def_GDT.sm_avail'),nil));
    v10:=ArcBinary('+',H.Lookup('def_GDT.data_write'),AddRange(Scalar('BITSET'),H.Lookup('def_GDT.sm_avail'),nil));
    v11:=ArcVector(Num(0),Num(255),H.NewValue('def_GDT.selector_body'));
    v12:=ArcVector(Num(0),H.Lookup('def_GDT.top_i'),H.NewValue('def_GDT.selector_body'));
    v13:=H.NewValue('def_GDT.CAR16');
    v14:=ArcVector(Num(0),Num(7),H.NewValue('def_GDT.CAR16'));
    v15:=H.NewValue('def_GDT.selector_body');
    v16:=H.NewValue('def_GDT.CAR16');
    v17:=H.NewValue('def_GDT.CAR16');
    v18:=H.NewValue('def_GDT.CAR16');
    v19:=H.NewValue('def_GDT.selector');
    v20:=H.NewValue('def_GDT.selector');
    v21:=H.NewValue('def_GDT.selector');
    v22:=H.NewValue('def_GDT.selector');
    v23:=H.NewValue('def_GDT.selector');
    v24:=H.NewValue('def_GDT.selector');
    v25:=H.NewValue('def_GDT.CAR16');
    v26:=H.NewValue('def_GDT.CAR16');
    v27:=ArcVector(Num(0),Num(32767),Scalar('CHAR'));
    v28:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v29:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v30:=Scalar('INTEGER');
    p104([]);
    if Entry='write' then Exit(p31(Args));
    if Entry='read' then Exit(p33(Args));
    if Entry='ws' then Exit(p34(Args));
    if Entry='write_hex' then Exit(p37(Args));
    if Entry='run_task' then Exit(p41(Args));
    if Entry='exit_trap' then Exit(p43(Args));
    if Entry='int_trap' then Exit(p53(Args));
    if Entry='init_IDT' then Exit(p55(Args));
    if Entry='r_ph' then Exit(p60(Args));
    if Entry='set_gdt' then Exit(p62(Args));
    if Entry='init_GDT' then Exit(p68(Args));
    if Entry='load_task' then Exit(p77(Args));
    if Entry='read_ln' then Exit(p97(Args));
    if Entry='init_run' then Exit(p104(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['def_GDT.CAR16']);
  H.Require(['def_GDT.CAR8']);
  H.Require(['def_GDT.code_read']);
  H.Require(['def_GDT.data_write']);
  H.Require(['def_GDT.dos_i']);
  H.Require(['def_GDT.env_i']);
  H.Require(['def_GDT.gdt_i']);
  H.Require(['def_GDT.idt_i']);
  H.Require(['def_GDT.mem_i']);
  H.Require(['def_GDT.oth_i']);
  H.Require(['def_GDT.prm_i']);
  H.Require(['def_GDT.s_mode']);
  H.Require(['def_GDT.selector']);
  H.Require(['def_GDT.selector_body']);
  H.Require(['def_GDT.sm_avail']);
  H.Require(['def_GDT.sm_dpl0']);
  H.Require(['def_GDT.sm_dpl1']);
  H.Require(['def_GDT.stk_i']);
  H.Require(['def_GDT.top_i']);
  H.Require(['def_GDT.trap_entry']);
  H.Require(['def_GDT.vga_i']);
  H.Require(['vme.CODE.alloc.4fc5e84bf7']);
  H.Require(['vme.CODE.arg.136675e47f']);
  H.Require(['vme.CODE.close.ca28ba78e2']);
  H.Require(['vme.CODE.get_ds.f3b33db0a4']);
  H.Require(['vme.CODE.get_ss.75bbfccaaf']);
  H.Require(['vme.CODE.open.a428421191']);
  H.Require(['vme.CODE.read.2333d2644d']);
  H.Require(['vme.CODE.read.e7604f6dfb']);
  H.Require(['vme.CODE.run.f5aa9583dc']);
  H.Require(['vme.CODE.trap_code.b928aea732']);
  H.Require(['vme.CODE.write.33cf51503d']);
  Result:=Main([]);
end;
end.

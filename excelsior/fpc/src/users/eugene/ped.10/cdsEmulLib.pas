unit cdsEmulLib;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { cdsEmulLib }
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
    v42: ICell;
    function p11(const A: array of ICell): ICell; { setter }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v12:=Scalar('ADDRESS');
      v13:=Scalar('ADDRESS');
      v14:=H.NewValue('Universe.ProcessDesc');
      H.Call('KRONOS.SETM',[ArcBinary('-',H.Call('KRONOS.GETM',[]),AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      while True do begin
        ExCheckpoint;
        v14.V.Put(H.Call('Universe.ProcessDesc',[v5]));
        if ArcBinary('=',v9,Num(0)).V.Truth then begin
          v12.V.Put(v14.V.Deref.V.Field('S_reg'));
          v13.V.Put(v14.V.Deref.V.Field('H_reg'));
          StoreValue(v14.V.Deref.V.Field('S_reg'),ArcBinary('+',v7,Num(1)));
          StoreValue(v14.V.Deref.V.Field('H_reg'),v8);
          StoreValue(v7.V.Deref,Num(0));
        end
        else begin
          StoreValue(v14.V.Deref.V.Field('S_reg'),v12);
          StoreValue(v14.V.Deref.V.Field('H_reg'),v13);
          Builtin('DEC',[v12]);
          StoreValue(v12.V.Deref,Num(0));
        end;
        H.Call('SYSTEM.TRANSFER',[v6,v5]);
      end;
    end;
    function p15(const A: array of ICell): ICell; { alloc }
    var
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v16:=A[0];
      v17:=A[1].V.Clone;
      if ArcBinary('>',v17,Num(0)).V.Truth then begin
        H.Call('cdsHeap.Allocate',[v16,v17]);
      end
      else begin
        H.Call('cdsHeap.Deallocate',[v16,ArcUnary('-',v17)]);
      end;
    end;
    function p18(const A: array of ICell): ICell; { get }
    var
      v19: ICell;
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v19:=A[0].V.Clone;
      v20:=A[1];
      v21:=A[2];
      v22:=A[3].V.Clone;
      v23:=A[4];
      v24:=H.NewValue('FsPublic.FileName');
      v25:=H.NewValue('FsPublic.File');
      v26:=Scalar('BOOLEAN');
      H.Call('Image.image0',[v24,TextValue(#37#115#46#99#111#100),v19]);
      H.Call('Terminal.print',[TextValue(#82#101#97#100#32#102#105#108#101#32#37#115#92#110),v24]);
      v26.V.Put(H.Call('BIO.OpenOnDir',[v10,v25,v24]));
      if ArcUnary('NOT',v26).V.Truth then begin
        v21.V.Put(ArcBinary('DIV',ArcBinary('+',H.Call('BIO.GetEof',[v25]),Num(3)),Num(4)));
        v22.V.Invoke([v20,v21]);
        v26.V.Put(H.Call('BIO.bRead',[v25,Num(0),v20,ArcBinary('*',v21,Num(4))]));
        v26.V.Put(Bool(H.Call('BIO.Close',[v25]).V.Truth or v26.V.Truth));
      end;
      if v26.V.Truth then begin
        v22.V.Invoke([v20,ArcUnary('-',v21)]);
        H.Call('FsPublic.VisFSerr',[v26,v23]);
      end;
      Exit(ArcUnary('NOT',v26).V.Clone);
    end;
    function p27(const A: array of ICell): ICell; { lookup }
    var
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      tmp32: Integer;
      tmp33: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v28:=A[0].V.Clone;
      v29:=A[1];
      v30:=Scalar('INTEGER');
      v31:=Scalar('ADDRESS');
      if H.Call('cdsLoader.lookupModule',[H.Lookup('cdsLoader.TSK'),v28,v29]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      if H.Call('cdsLoader.lookupModule',[H.Lookup('cdsLoader.SYS'),v28,v29]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v30.V.Put(Num(0));
      tmp32 := ArcBinary('-',v2,Num(1)).V.N;
      tmp33 := Num(1).V.N;
      while InLoop(v30,tmp32,tmp33) do begin
        ExCheckpoint;
        if H.Call('cdsLoader.lookupModule',[v1.V.Item(v30.V.N),v28,v29]).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        Advance(v30,tmp33);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p34(const A: array of ICell): ICell; { CreEmulation }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v35:=A[0].V.Clone;
      v36:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v37:=Scalar('ADDRESS');
      if ArcBinary('#',H.Call('Model.Tag',[v35]),H.Lookup('cdsEmulLib.chip')).V.Truth then begin
        Exit;
      end;
      if ArcBinary('>',v2,Builtin('HIGH',[v1])).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#84#111#111#32#109#97#110#121#32#99#104#105#112#115#32#105#110#32#109#111#100#101#108#44#32#97#98#111#114#116#101#100#46#46#46#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
      H.Call('Image.image0',[v36,TextValue(#37#115),v35.V.Deref.V.Field('ChipType').V.Deref.V.Field('Name')]);
      if ArcBinary('#',H.Call('cdsLoader.Load',[v1.V.Item(v2.V.N),v36,Callback(@p27),Callback(@p18),Callback(@p15),Num(10)]),Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#76#111#97#100#105#110#103#32#37#115#32#101#114#114#111#114#58#32#37#115#92#110),v35.V.Deref.V.Field('ChipType').V.Deref.V.Field('Name'),v36]);
        Builtin('HALT',[Num(1)]);
      end;
      v7.V.Put(v4);
      v8.V.Put(Builtin('ADR',[v3.V.Item(Builtin('HIGH',[v3]).V.N)]));
      v9.V.Put(Num(0));
      H.Call('SYSTEM.TRANSFER',[v5,v6]);
      v4.V.Put(H.Call('cdsLoader.Call',[v1.V.Item(v2.V.N)]));
      v9.V.Put(Num(1));
      H.Call('SYSTEM.TRANSFER',[v5,v6]);
      H.Call('Image.image0',[v36,TextValue(#37#115),v35.V.Deref.V.Field('ChipType').V.Deref.V.Field('Name')]);
      Builtin('ASSERT',[H.Call('cdsLoader.lookupModule',[v1.V.Item(v2.V.N),v36,v37])]);
      v37.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('-',v37,Num(1))).V.Deref);
      StoreValue(v35.V.Deref.V.Field('cBefor'),CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('*',CastTo(Scalar('BITSET'),v37),AddRange(Scalar('BITSET'),Num(0),Num(23))),AddRange(Scalar('BITSET'),Num(24),nil))));
      StoreValue(v35.V.Deref.V.Field('cInit'),CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('*',CastTo(Scalar('BITSET'),v37),AddRange(Scalar('BITSET'),Num(0),Num(23))),AddRange(Scalar('BITSET'),Num(25),nil))));
      StoreValue(v35.V.Deref.V.Field('cAfter'),CastTo(Scalar('INTEGER'),ArcBinary('+',ArcBinary('*',CastTo(Scalar('BITSET'),v37),AddRange(Scalar('BITSET'),Num(0),Num(23))),AddRange(AddRange(Scalar('BITSET'),Num(24),nil),Num(25),nil))));
      Builtin('INC',[v2]);
    end;
    function p38(const A: array of ICell): ICell; { InitEmulation }
    var
      v39: ICell;
      v40: ICell;
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v39:=A[0].V.Clone;
      v40:=H.NewValue('FsPublic.File');
      v41:=H.NewValue('FsPublic.FileName');
      if ArcBinary('>',v2,Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#238#197#32#210#197#193#204#201#218#207#215#193#206#193#32#207#212#199#210#213#218#203#193#32#205#207#196#213#204#197#202#32#46#46#46#92#110)]);
        Builtin('HALT',[Num(1)]);
      end;
      v41.V.Put(TextValue(#46#46));
      H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v40,v41]),TextValue(#46#46#47#108#105#98)]);
      v41.V.Put(TextValue(#108#105#98));
      H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[v40,v10,v41]),TextValue(#46#46#47#108#105#98)]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v40]),TextValue(#46#46#47#108#105#98)]);
      v4.V.Put(Builtin('ADR',[v3]));
      H.Call('Model.Iterate',[v39.V.Deref.V.Field('All'),Callback(@p34)]);
      H.Call('Terminal.print',[TextValue(#70#114#101#101#32#109#101#109#111#114#121#32#37#100#32#98#121#116#101#115#46#92#110),ArcBinary('*',ArcBinary('+',ArcBinary('-',Builtin('ADR',[v3.V.Item(Builtin('HIGH',[v3]).V.N)]),v4),Num(1)),Num(4))]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v10]),TextValue(#46#46#47#108#105#98)]);
    end;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(999),H.NewValue('cdsLoader.DFT'));
    v2:=Scalar('INTEGER');
    v3:=ArcVector(Num(0),Num(999),Scalar('INTEGER'));
    v4:=Scalar('ADDRESS');
    v5:=H.NewValue('SYSTEM.PROCESS');
    v6:=H.NewValue('SYSTEM.PROCESS');
    v7:=Scalar('ADDRESS');
    v8:=Scalar('ADDRESS');
    v9:=Scalar('INTEGER');
    v10:=H.NewValue('FsPublic.File');
    v42:=ArcVector(Num(0),Num(99),Scalar('INTEGER'));
    H.Call('Universe.NewPrs',[Callback(@p11),Builtin('ADR',[v42]),Builtin('SIZE',[v42]),v6]);
    v2.V.Put(Num(0));
    if Entry='setter' then Exit(p11(Args));
    if Entry='alloc' then Exit(p15(Args));
    if Entry='get' then Exit(p18(Args));
    if Entry='lookup' then Exit(p27(Args));
    if Entry='CreEmulation' then Exit(p34(Args));
    if Entry='InitEmulation' then Exit(p38(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.CD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.GetEof']);
  H.Require(['BIO.OpenOnDir']);
  H.Require(['BIO.bRead']);
  H.Require(['BIO.checkHALT']);
  H.Require(['FsPublic.File']);
  H.Require(['FsPublic.FileName']);
  H.Require(['FsPublic.VisFSerr']);
  H.Require(['Image.image0']);
  H.Require(['KRONOS.GETM']);
  H.Require(['KRONOS.SETM']);
  H.Require(['Model.Iterate']);
  H.Require(['Model.Object']);
  H.Require(['Model.Tag']);
  H.Require(['SYSTEM.PROCESS']);
  H.Require(['SYSTEM.TRANSFER']);
  H.Require(['Terminal.print']);
  H.Require(['Universe.NewPrs']);
  H.Require(['Universe.ProcessDesc']);
  H.Require(['cdsEmulLib.chip']);
  H.Require(['cdsHeap.Allocate']);
  H.Require(['cdsHeap.Deallocate']);
  H.Require(['cdsLoader.Call']);
  H.Require(['cdsLoader.DFT']);
  H.Require(['cdsLoader.Load']);
  H.Require(['cdsLoader.SYS']);
  H.Require(['cdsLoader.TSK']);
  H.Require(['cdsLoader.allocProc']);
  H.Require(['cdsLoader.lookupModule']);
  Result:=Main([]);
end;
end.

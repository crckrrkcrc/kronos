unit stat;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { stat }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v17: ICell;
    v18: ICell;
    tmp19: Integer;
    tmp20: Integer;
    tmp21: Integer;
    tmp22: Integer;
    tmp23: Integer;
    tmp24: Integer;
    function p4(const A: array of ICell): ICell; { one }
    var
      v5: ICell;
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      v10: ICell;
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v5:=A[0].V.Clone;
      v6:=Scalar('ADDRESS');
      v7:=ArcVector(Num(0),Num(4095),Scalar('INTEGER'));
      v8:=Scalar('INTEGER');
      v9:=Scalar('INTEGER');
      v10:=Scalar('INTEGER');
      v11:=H.NewValue('FsPublic.File');
      if ArcBinary('=',v5.V.Field('Name').V.Item(Num(0).V.N),Character(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('=',v5.V.Field('Name').V.Item(Num(0).V.N),TextValue(#46)).V.Truth then begin
        Exit;
      end;
      if ArcUnary('NOT',H.Call('Pattern.Match',[v3,v5.V.Field('Name')])).V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.print',[TextValue(#37#115#92#114),v5.V.Field('Name')]);
      H.Call('BIO.checkHALT',[H.Call('BIO.dOpen',[v5,v11]),v5.V.Field('Name')]);
      v8.V.Put(H.Call('BIO.GetEof',[v11]));
      if ArcBinary('>',v8,ArcBinary('*',Builtin('SIZE',[v7]),Num(4))).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#84#111#111#32#108#111#110#103#58#32#37#115#92#110),v5.V.Field('Name')]);
        Builtin('HALT',[]);
      end;
      H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v11,Num(0),Builtin('ADR',[v7]),v8]),v5.V.Field('Name')]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v11]),v5.V.Field('Name')]);
      v6.V.Put(ArcBinary('+',CastTo(Scalar('ADDRESS'),H.Call('Code.GetCatr',[Builtin('ADR',[v7]),H.Lookup('stat.CodeAdr')])),CastTo(Scalar('ADDRESS'),H.Call('Code.GetCatr',[Builtin('ADR',[v7]),H.Lookup('stat.NoPrc')]))));
      v8.V.Put(ArcBinary('-',CastTo(Scalar('INTEGER'),H.Call('Code.GetCatr',[Builtin('ADR',[v7]),H.Lookup('stat.CodeSz')])),CastTo(Scalar('INTEGER'),H.Call('Code.GetCatr',[Builtin('ADR',[v7]),H.Lookup('stat.NoPrc')]))));
      v9.V.Put(Num(0));
      v8.V.Put(ArcBinary('*',v8,Num(4)));
      while ArcBinary('<',v9,v8).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v1.V.Item(Builtin('ORD',[v6.V.Deref.V.Item(v9.V.N)]).V.N)]);
        v10.V.Put(H.Lookup('mCode.CmdLen').V.Item(Builtin('ORD',[v6.V.Deref.V.Item(v9.V.N)]).V.N));
        if ArcBinary('>=',v10,Num(0)).V.Truth then begin
          Builtin('INC',[v9,ArcBinary('+',v10,Num(1))]);
        end
        else
        if ArcBinary('=',v10,ArcUnary('-',Num(1))).V.Truth then begin
          Builtin('INC',[v9,ArcBinary('+',Builtin('ORD',[v6.V.Deref.V.Item(ArcBinary('+',v9,Num(1)).V.N)]),Num(1))]);
        end
        else begin
          H.Call('Terminal.print',[TextValue(#73#108#108#101#103#97#108#32#99#109#100#58#32#37#115#91#37#100#93#61#37#50#36#104#92#110),v5.V.Field('Name'),v9,v6.V.Deref.V.Item(v9.V.N)]);
          Builtin('HALT',[]);
        end;
      end;
      H.Call('Terminal.ClearLine',[]);
    end;
    function p12(const A: array of ICell): ICell; { vis }
    var
      v13: ICell;
      v14: ICell;
      tmp15: Integer;
      tmp16: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v13:=Scalar('INTEGER');
      v14:=ArcVector(Num(0),Num(7),Scalar('CHAR'));
      v13.V.Put(Num(0));
      tmp15 := Num(255).V.N;
      tmp16 := Num(1).V.N;
      while InLoop(v13,tmp15,tmp16) do begin
        ExCheckpoint;
        if ArcBinary('>',v1.V.Item(v13.V.N),Num(0)).V.Truth then begin
          H.Call('mCode.VisCommand',[v13,v14]);
          H.Call('StdIO.print',[TextValue(#37#115#32#37#52#100#92#110),v14,v1.V.Item(v13.V.N)]);
        end;
        Advance(v13,tmp16);
      end;
    end;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(255),Scalar('INTEGER'));
    v2:=ArcVector(Num(0),Num(3),ArcVector(Num(0),Num(15),Scalar('INTEGER')));
    v3:=H.NewValue('FsPublic.FileName');
    v17:=Scalar('INTEGER');
    v18:=Scalar('INTEGER');
    H.Call('Args.ScanFlags',[]);
    H.Call('Args.TakeWord',[v3]);
    if Bool(ArcBinary('=',v3,TextValue('')).V.Truth or H.Call('Args.Flag?',[TextValue(#104)]).V.Truth).V.Truth then begin
      H.Call('StdIO.print',[TextValue(#115#116#97#116#32#60#201#205#209#32#203#207#196#207#198#193#202#204#193#62#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#215#217#196#193#197#212#32#206#193#32#211#212#193#206#196#193#210#212#206#217#202#32#215#217#215#207#196#32#211#212#193#212#201#211#212#201#203#213#32#201#211#208#207#204#216#218#207#215#193#206#201#209#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#203#207#205#193#206#196#32#196#204#209#32#213#203#193#218#193#206#206#217#200#32#203#207#196#207#198#193#202#204#207#215#46#92#110)]);
      Builtin('HALT',[]);
    end;
    v17.V.Put(Num(0));
    tmp19 := Builtin('HIGH',[v1]).V.N;
    tmp20 := Num(1).V.N;
    while InLoop(v17,tmp19,tmp20) do begin
      ExCheckpoint;
      v1.V.Item(v17.V.N).V.Put(Num(0));
      Advance(v17,tmp20);
    end;
    v17.V.Put(Num(0));
    tmp21 := Builtin('HIGH',[v2]).V.N;
    tmp22 := Num(1).V.N;
    while InLoop(v17,tmp21,tmp22) do begin
      ExCheckpoint;
      v18.V.Put(Num(0));
      tmp23 := Builtin('HIGH',[v2.V.Item(v17.V.N)]).V.N;
      tmp24 := Num(1).V.N;
      while InLoop(v18,tmp23,tmp24) do begin
        ExCheckpoint;
        v2.V.Item(v17.V.N).V.Item(v18.V.N).V.Put(Num(0));
        Advance(v18,tmp24);
      end;
      Advance(v17,tmp22);
    end;
    H.Call('BIO.checkHALT',[H.Call('BIO.Ls',[H.Call('BIO.CD',[]),Callback(@p4),Bool(False)]),TextValue(#76#115#32#67#68)]);
    p12([]);
    if Entry='one' then Exit(p4(Args));
    if Entry='vis' then Exit(p12(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Args.Flag?']);
  H.Require(['Args.ScanFlags']);
  H.Require(['Args.TakeWord']);
  H.Require(['BIO.CD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.GetEof']);
  H.Require(['BIO.Ls']);
  H.Require(['BIO.bRead']);
  H.Require(['BIO.checkHALT']);
  H.Require(['BIO.dOpen']);
  H.Require(['Code.GetCatr']);
  H.Require(['FsPublic.File']);
  H.Require(['FsPublic.FileName']);
  H.Require(['FsPublic.dNode']);
  H.Require(['Pattern.Match']);
  H.Require(['StdIO.print']);
  H.Require(['Terminal.ClearLine']);
  H.Require(['Terminal.print']);
  H.Require(['mCode.CmdLen']);
  H.Require(['mCode.VisCommand']);
  H.Require(['stat.CodeAdr']);
  H.Require(['stat.CodeSz']);
  H.Require(['stat.NoPrc']);
  Result:=Main([]);
end;
end.

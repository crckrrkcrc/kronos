unit intConsol;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { intConsol }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    function p5(const A: array of ICell): ICell; { WriteAdr }
    var
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v6:=Scalar('INTEGER');
      H.Call('Terminal.WriteLn',[]);
      if Bool(ArcBinary('<=',v4,H.Lookup('intConsol.Max')).V.Truth and ArcBinary('>=',v4,Num(0)).V.Truth).V.Truth then begin
        H.Call('intConsol.Core',[v4,v6,H.Lookup('intConsol.RE'),H.Lookup('intConsol.Wd')]);
        H.Call('Terminal.print',[TextValue(#37#36#53#104#61#37#36#56#104#32),v4,v6]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#36#53#104#61#37#36#56#104#32),v4,Num(0)]);
      end;
    end;
    function p7(const A: array of ICell): ICell; { BootDX }
    var
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v8:=H.NewValue('FsPublic.File');
      H.Call('BIO.checkHALT',[H.Call('BIO.Open',[v8,TextValue(#47#105#105#47#117#115#101#114#115#47#106#111#104#110#47#105#110#116#47#73#78#84#46#68#73#83#75#32),H.Lookup('Terminal.Show')]),TextValue(#66#111#111#116#86#68#48#58#32)]);
      H.Call('BIO.Read',[v8,Num(0),H.Lookup('intConsol.PCore'),Num(4096)]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v8]),TextValue(#66#111#111#116#84#83#84#58#32)]);
    end;
    function p9(const A: array of ICell): ICell; { next }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('<',v4,H.Lookup('intConsol.Nil')).V.Truth then begin
        Builtin('INC',[v4]);
      end
      else begin
        v4.V.Put(Num(0));
      end;
      p5([]);
      v3.V.Put(Num(0));
    end;
    function p10(const A: array of ICell): ICell; { Pred }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>',v4,Num(0)).V.Truth then begin
        Builtin('DEC',[v4]);
      end
      else begin
        v4.V.Put(H.Lookup('intConsol.Nil'));
      end;
      p5([]);
      v3.V.Put(Num(0));
    end;
    function p11(const A: array of ICell): ICell; { NI }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.Write',[TextValue(#63)]);
      p5([]);
      v3.V.Put(Num(0));
    end;
    function p12(const A: array of ICell): ICell; { App }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('<',v3,Num(79)).V.Truth then begin
        v2.V.Item(v3.V.N).V.Put(v1);
        Builtin('INC',[v3]);
      end
      else begin
        p11([]);
      end;
    end;
    function p13(const A: array of ICell): ICell; { Caps }
    var
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0].V.Clone;
      if Bool(Bool(ArcBinary('>',Builtin('ORD',[v14]),Num(96)).V.Truth and ArcBinary('<',Builtin('ORD',[v14]),Num(128)).V.Truth).V.Truth or Bool(ArcBinary('>',Builtin('ORD',[v14]),Num(224)).V.Truth and ArcBinary('<=',Builtin('ORD',[v14]),Num(255)).V.Truth).V.Truth).V.Truth then begin
        Exit(CastTo(Scalar('CHAR'),ArcBinary('-',Builtin('ORD',[v14]),Num(32))).V.Clone);
      end
      else begin
        Exit(v14.V.Clone);
      end;
    end;
    function p15(const A: array of ICell): ICell; { GetValue }
    var
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v16:=Scalar('INTEGER');
      v17:=ArcVector(Num(0),Num(10),Scalar('CHAR'));
      v16.V.Put(Num(0));
      while Bool(ArcBinary('<',v16,Num(8)).V.Truth and ArcBinary('>',ArcBinary('-',v3,v16),Num(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v17.V.Item(ArcBinary('-',Num(7),v16).V.N).V.Put(v2.V.Item(ArcBinary('-',ArcBinary('-',v3,v16),Num(1)).V.N));
        Builtin('INC',[v16]);
      end;
      while ArcBinary('<',v16,Num(8)).V.Truth do begin
        ExCheckpoint;
        v17.V.Item(ArcBinary('-',Num(7),v16).V.N).V.Put(Character(48));
        Builtin('INC',[v16]);
      end;
      v17.V.Item(Num(8).V.N).V.Put(TextValue(#104));
      v17.V.Item(Num(9).V.N).V.Put(Character(0));
      v3.V.Put(Num(0));
      Builtin('ASSERT',[ArcBinary('>=',H.Call('Image.GetNum',[v17,v16]),Num(0))]);
      Exit(v16.V.Clone);
    end;
    function p18(const A: array of ICell): ICell; { SetAdr }
    var
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v19:=Scalar('INTEGER');
      if ArcBinary('=',v3,Num(0)).V.Truth then begin
        if ArcBinary('<=',v4,H.Lookup('intConsol.Max')).V.Truth then begin
          H.Call('intConsol.Core',[v4,v19,H.Lookup('intConsol.RE'),H.Lookup('intConsol.Wd')]);
          v4.V.Put(ArcBinary('MOD',v19,H.Lookup('intConsol.Nil')));
        end
        else begin
          v4.V.Put(Num(0));
        end;
        Exit;
      end;
      v4.V.Put(ArcBinary('MOD',p15([]),H.Lookup('intConsol.Nil')));
    end;
    function p20(const A: array of ICell): ICell; { SetValue }
    var
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v21:=Scalar('INTEGER');
      if ArcBinary('=',v3,Num(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<=',v4,H.Lookup('intConsol.Max')).V.Truth then begin
        v21.V.Put(p15([]));
        H.Call('intConsol.Core',[v4,v21,H.Lookup('intConsol.WE'),H.Lookup('intConsol.Wd')]);
      end;
    end;
    function p22(const A: array of ICell): ICell; { Header }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#92#110#92#110#92#110#92#110#92#110#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#40#99#41#32#75#114#111#110#111#115#32#32#71#114#111#117#112#32#49#57#56#55#92#110#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#75#114#111#110#111#115#32#51#50#45#98#105#116#32#102#97#109#105#108#121#32#109#101#109#98#101#114#32#40#80#52#46#49#41#92#110#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#78#111#118#111#115#105#98#105#114#115#107#92#110#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#77#97#100#101#32#105#110#32#32#85#83#83#82)]);
      H.Call('Terminal.print',[TextValue(#92#110#92#110#92#110#92#110#92#110#92#110)]);
    end;
    function p23(const A: array of ICell): ICell; { Consol }
    var
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      tmp28: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v24:=A[0].V.Clone;
      v25:=ArcVector(Num(0),H.Lookup('intConsol.HIGH.BOOLEAN'),ArcVector(Num(0),Num(3),Scalar('CHAR')));
      v26:=Scalar('INTEGER');
      v27:=Scalar('INTEGER');
      if ArcBinary('=',v24,Num(8)).V.Truth then begin
        p22([]);
      end;
      v25.V.Item(Bool(False).V.N).V.Put(TextValue(#79#70#70));
      v25.V.Item(Bool(True).V.N).V.Put(TextValue(#79#78));
      H.Call('Terminal.print',[TextValue(#92#110#72#97#108#116#32#37#36#50#104#92#110),v24]);
      v4.V.Put(Num(1));
      p5([]);
      while True do begin
        ExCheckpoint;
        v1.V.Put(H.Call('Terminal.Read',[]));
        tmp28 := v1.V.Clone;
        if Matches(tmp28,TextValue(#48),TextValue(#57)) or Matches(tmp28,TextValue(#65),TextValue(#70)) or Matches(tmp28,TextValue(#97),TextValue(#102)) then begin
          p12([]);
          H.Call('Terminal.Write',[p13([v1])]);
        end else
        if Matches(tmp28,TextValue(#47),nil) then begin
          H.Call('Terminal.Write',[TextValue(#47)]);
          p18([]);
          p5([]);
        end else
        if Matches(tmp28,TextValue(#84),nil) or Matches(tmp28,TextValue(#116),nil) then begin
          H.Lookup('intConsol.trace').V.Put(ArcUnary('NOT',H.Lookup('intConsol.trace')));
          H.Call('Terminal.print',[TextValue(#116#114#97#99#101#32#37#115),v25.V.Item(H.Lookup('intConsol.trace').V.N)]);
          p5([]);
        end else
        if Matches(tmp28,TextValue(#83),nil) or Matches(tmp28,TextValue(#115),nil) then begin
          H.Lookup('intConsol.show').V.Put(ArcUnary('NOT',H.Lookup('intConsol.show')));
          H.Call('Terminal.print',[TextValue(#115#104#111#119#32#37#115),v25.V.Item(H.Lookup('intConsol.show').V.N)]);
          p5([]);
        end else
        if Matches(tmp28,TextValue(#76),nil) or Matches(tmp28,TextValue(#108),nil) then begin
          H.Call('Terminal.Write',[TextValue(#76)]);
          p7([]);
          H.Call('intConsol.InitCash',[]);
          v4.V.Put(Num(1));
          p5([]);
        end else
        if Matches(tmp28,Character(13),nil) or Matches(tmp28,TextValue(#109),nil) then begin
          p20([]);
          p10([]);
        end else
        if Matches(tmp28,Character(10),nil) or Matches(tmp28,TextValue(#110),nil) then begin
          p20([]);
          p9([]);
        end else
        if Matches(tmp28,Character(27),nil) then begin
        end else
        if Matches(tmp28,TextValue(#71),nil) or Matches(tmp28,TextValue(#103),nil) then begin
          H.Call('Terminal.Show',[TextValue(#71)]);
          Break;
        end else
        begin
          H.Call('Terminal.Write',[TextValue(#32)]);
          p11([]);
        end;
      end;
    end;
  begin
    Result:=nil;
    v1:=Scalar('CHAR');
    v2:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    if Entry='WriteAdr' then Exit(p5(Args));
    if Entry='BootDX' then Exit(p7(Args));
    if Entry='next' then Exit(p9(Args));
    if Entry='Pred' then Exit(p10(Args));
    if Entry='NI' then Exit(p11(Args));
    if Entry='App' then Exit(p12(Args));
    if Entry='Caps' then Exit(p13(Args));
    if Entry='GetValue' then Exit(p15(Args));
    if Entry='SetAdr' then Exit(p18(Args));
    if Entry='SetValue' then Exit(p20(Args));
    if Entry='Header' then Exit(p22(Args));
    if Entry='Consol' then Exit(p23(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.Close']);
  H.Require(['BIO.Open']);
  H.Require(['BIO.Read']);
  H.Require(['BIO.checkHALT']);
  H.Require(['FsPublic.File']);
  H.Require(['Image.GetNum']);
  H.Require(['Terminal.Read']);
  H.Require(['Terminal.Show']);
  H.Require(['Terminal.Write']);
  H.Require(['Terminal.WriteLn']);
  H.Require(['Terminal.print']);
  H.Require(['intConsol.Core']);
  H.Require(['intConsol.HIGH.BOOLEAN']);
  H.Require(['intConsol.InitCash']);
  H.Require(['intConsol.Max']);
  H.Require(['intConsol.Nil']);
  H.Require(['intConsol.PCore']);
  H.Require(['intConsol.RE']);
  H.Require(['intConsol.WE']);
  H.Require(['intConsol.Wd']);
  H.Require(['intConsol.show']);
  H.Require(['intConsol.trace']);
  Result:=Main([]);
end;
end.

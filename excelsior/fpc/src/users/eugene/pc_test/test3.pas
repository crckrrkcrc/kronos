unit test3;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
const CaseCount=68;
function RunCase(H:TImports; Index:Integer):ICell;
implementation
uses ExArchive,ExKronos;
function Case1(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P1D1 }
  var
    v1: ICell;
    v2: ICell;
    function p3(const A: array of ICell): ICell; { SideEffect }
    var
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v4:=A[0].V.Clone;
      v2.V.Put(ArcBinary('+',v2,Num(1)));
      Exit(ArcBinary('+',v4,Num(1)).V.Clone);
    end;
  begin
    Result:=nil;
    v1:=ArcVector(Num(1),Num(3),Scalar('INTEGER'));
    v2:=Scalar('INTEGER');
    v2.V.Put(Num(1));
    v1.V.Item(Num(1).V.N).V.Put(Num(0));
    v1.V.Item(Num(2).V.N).V.Put(Num(0));
    v1.V.Item(v2.V.N).V.Put(p3([Num(1)]));
    if ArcBinary('=',v1.V.Item(Num(1).V.N),Num(2)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#236#197#215#193#209#44#32#218#193#212#197#205#32#208#210#193#215#193#209#32#46#46#46#57#46#49#45#49),Num(30)]);
    end
    else
    if ArcBinary('=',v1.V.Item(Num(2).V.N),Num(2)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#240#210#193#215#193#209#44#32#218#193#212#197#205#32#204#197#215#193#209#32#46#46#46#57#46#49#45#49),Num(30)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#79#251#233#226#75#65#32#33),Num(10)]);
    end;
    if Entry='SideEffect' then Exit(p3(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case2(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P4D1 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: Integer;
    tmp4: Integer;
  begin
    Result:=nil;
    v1:=Bool(False);
    v2:=Scalar('BOOLEAN');
    v2.V.Put(Bool(False));
    tmp3 := Bool(True).V.N;
    tmp4 := Num(1).V.N;
    while InLoop(v2,tmp3,tmp4) do begin
      ExCheckpoint;
      if v2.V.Truth then begin
        if v1.V.Truth then begin
          H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#52#45#49),Num(12)]);
        end
        else
        if ArcUnary('NOT',v2).V.Truth then begin
          H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#52#45#49),Num(12)]);
        end
        else begin
          H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#52#45#49),Num(12)]);
        end;
      end;
      Advance(v2,tmp4);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case4(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P4D3 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=Bool(False);
    if v1.V.Truth then begin
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#52#45#53),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case5(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P4D4 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=Bool(True);
    if v1.V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#52#45#52),Num(12)]);
    end
    else begin
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case6(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P4D5 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    tmp4: Integer;
    tmp5: Integer;
  begin
    Result:=nil;
    v1:=ArcVector(Num(1),Num(100),Scalar('INTEGER'));
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v2.V.Put(Num(1));
    tmp4 := Num(99).V.N;
    tmp5 := Num(1).V.N;
    while InLoop(v2,tmp4,tmp5) do begin
      ExCheckpoint;
      v1.V.Item(v2.V.N).V.Put(ArcBinary('+',v2,Num(1)));
      Advance(v2,tmp5);
    end;
    v1.V.Item(Num(100).V.N).V.Put(Num(100));
    v3.V.Put(Num(0));
    if ArcBinary('=',v1.V.Item(Num(1).V.N),Num(1)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(2).V.N),Num(2)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(3).V.N),Num(3)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(4).V.N),Num(4)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(5).V.N),Num(5)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(6).V.N),Num(6)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(7).V.N),Num(7)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(8).V.N),Num(8)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(9).V.N),Num(9)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(10).V.N),Num(10)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(11).V.N),Num(11)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(12).V.N),Num(12)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(13).V.N),Num(13)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(14).V.N),Num(14)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(15).V.N),Num(15)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(16).V.N),Num(16)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(17).V.N),Num(17)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(18).V.N),Num(18)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(19).V.N),Num(19)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(20).V.N),Num(20)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(21).V.N),Num(21)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(22).V.N),Num(22)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(23).V.N),Num(23)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(24).V.N),Num(24)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(25).V.N),Num(25)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(26).V.N),Num(26)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(27).V.N),Num(27)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(28).V.N),Num(28)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(29).V.N),Num(29)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(30).V.N),Num(30)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(31).V.N),Num(31)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(32).V.N),Num(32)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(33).V.N),Num(33)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(34).V.N),Num(34)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(35).V.N),Num(35)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(36).V.N),Num(36)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(37).V.N),Num(37)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(38).V.N),Num(38)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(39).V.N),Num(39)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(40).V.N),Num(40)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(41).V.N),Num(41)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(42).V.N),Num(42)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(43).V.N),Num(43)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(44).V.N),Num(44)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(45).V.N),Num(45)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(46).V.N),Num(46)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(47).V.N),Num(47)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(48).V.N),Num(48)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(49).V.N),Num(49)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(50).V.N),Num(50)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(51).V.N),Num(51)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(52).V.N),Num(52)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(53).V.N),Num(53)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(54).V.N),Num(54)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(55).V.N),Num(55)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(56).V.N),Num(56)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(57).V.N),Num(57)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(58).V.N),Num(58)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(59).V.N),Num(59)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(60).V.N),Num(60)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(61).V.N),Num(61)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(62).V.N),Num(62)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(63).V.N),Num(63)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(64).V.N),Num(64)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(65).V.N),Num(65)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(66).V.N),Num(66)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(67).V.N),Num(67)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(68).V.N),Num(68)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(69).V.N),Num(69)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(70).V.N),Num(70)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(71).V.N),Num(71)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(72).V.N),Num(72)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(73).V.N),Num(73)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(74).V.N),Num(74)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(75).V.N),Num(75)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(76).V.N),Num(76)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(77).V.N),Num(77)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(78).V.N),Num(78)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(79).V.N),Num(79)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(80).V.N),Num(80)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(81).V.N),Num(81)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(82).V.N),Num(82)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(83).V.N),Num(83)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(84).V.N),Num(84)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(85).V.N),Num(85)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(86).V.N),Num(86)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(87).V.N),Num(87)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(88).V.N),Num(88)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(89).V.N),Num(89)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(90).V.N),Num(90)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(91).V.N),Num(91)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(92).V.N),Num(92)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(93).V.N),Num(93)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(94).V.N),Num(94)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(95).V.N),Num(95)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(96).V.N),Num(96)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(97).V.N),Num(97)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(98).V.N),Num(98)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(99).V.N),Num(99)).V.Truth then begin
      v3.V.Put(ArcBinary('+',v3,Num(1)));
    end
    else
    if ArcBinary('=',v1.V.Item(Num(100).V.N),Num(100)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#49#48#48#32#69#76#83#73#70#32#97#114#101#32#117#115#101#100),Num(21)]);
    end;
    if ArcBinary('#',v3,Num(0)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#52#45#53),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case8(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P5D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    tmp8: ICell;
    tmp9: ICell;
    tmp10: ICell;
    tmp11: ICell;
    tmp12: ICell;
    tmp13: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('CHAR');
    v4:=Scalar('BOOLEAN');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v7.V.Put(Num(0));
    v1.V.Put(ArcUnary('-',Num(10)));
    v4.V.Put(Bool(True));
    v2.V.Put(Num(0));
    v3.V.Put(TextValue(#65));
    v5.V.Put(Num(0));
    v6.V.Put(TextValue(#53));
    tmp8 := v1.V.Clone;
    if Matches(tmp8,ArcUnary('-',Num(10)),nil) then begin
      v7.V.Put(ArcBinary('+',v7,Num(1)));
    end else
    begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#49#46#46#46#73),Num(16)]);
    end;
    tmp9 := v4.V.Clone;
    if Matches(tmp9,Bool(True),nil) then begin
      v7.V.Put(ArcBinary('+',v7,Num(1)));
    end else
    begin
      H.Call('InOut.WriteLn',[]);
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#49#46#46#46#66),Num(16)]);
    end;
    tmp10 := v2.V.Clone;
    if Matches(tmp10,Num(0),nil) then begin
      v7.V.Put(ArcBinary('+',v7,Num(1)));
    end else
    begin
      H.Call('InOut.WriteLn',[]);
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#49#46#46#46#75),Num(16)]);
    end;
    tmp11 := v3.V.Clone;
    if Matches(tmp11,TextValue(#65),nil) then begin
      v7.V.Put(ArcBinary('+',v7,Num(1)));
    end else
    begin
      H.Call('InOut.WriteLn',[]);
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#49#46#46#46#67),Num(16)]);
    end;
    tmp12 := v5.V.Clone;
    if Matches(tmp12,Num(0),nil) then begin
      v7.V.Put(ArcBinary('+',v7,Num(1)));
    end else
    begin
      H.Call('InOut.WriteLn',[]);
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#49#46#46#46#68#65#89),Num(18)]);
    end;
    tmp13 := v6.V.Clone;
    if Matches(tmp13,TextValue(#53),nil) then begin
      v7.V.Put(ArcBinary('+',v7,Num(1)));
    end else
    begin
      H.Call('InOut.WriteLn',[]);
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#49#46#46#46#68#73#71#73#84),Num(20)]);
    end;
    if ArcBinary('=',v7,Num(6)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#53#45#49),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case9(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P5D2 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    tmp4: Integer;
    tmp5: Integer;
    tmp6: ICell;
    tmp7: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    v2.V.Put(Num(0));
    v3.V.Put(Num(1));
    tmp4 := Num(5).V.N;
    tmp5 := Num(1).V.N;
    while InLoop(v3,tmp4,tmp5) do begin
      ExCheckpoint;
      tmp6 := v3.V.Clone;
      if Matches(tmp6,Num(1),nil) then begin
        v1.V.Put(ArcBinary('+',v1,Num(1)));
      end else
      if Matches(tmp6,Num(3),nil) then begin
        v1.V.Put(ArcBinary('+',v1,Num(1)));
      end else
      if Matches(tmp6,Num(5),nil) then begin
        v1.V.Put(ArcBinary('+',v1,Num(1)));
      end else
      raise EMxFault.Create('CASE range');
      tmp7 := v3.V.Clone;
      if Matches(tmp7,Num(1),nil) then begin
        v2.V.Put(ArcBinary('+',v2,Num(1)));
      end else
      if Matches(tmp7,Num(3),nil) then begin
        v2.V.Put(ArcBinary('+',v2,Num(1)));
      end else
      if Matches(tmp7,Num(5),nil) then begin
        v2.V.Put(ArcBinary('+',v2,Num(1)));
      end else
      begin
        v2.V.Put(ArcBinary('+',v2,Num(1)));
      end;
      Advance(v3,tmp5);
    end;
    if Bool(ArcBinary('=',v2,Num(5)).V.Truth and ArcBinary('=',v1,Num(3)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#53#45#50),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#50),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case10(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P5D3 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    function p5(const A: array of ICell): ICell; { Func }
    var
      v6: ICell;
      v7: ICell;
      v8: ICell;
      tmp9: ICell;
      tmp10: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v6:=A[0].V.Clone;
      v7:=A[1].V.Clone;
      v8:=Scalar('BOOLEAN');
      tmp9 := v6.V.Clone;
      if Matches(tmp9,Bool(True),nil) then begin
        tmp10 := v7.V.Clone;
        if Matches(tmp10,Bool(True),nil) then begin
          v8.V.Put(Bool(True));
        end else
        if Matches(tmp10,Bool(False),nil) then begin
          v8.V.Put(Bool(False));
        end else
        raise EMxFault.Create('CASE range');
      end else
      if Matches(tmp9,Bool(False),nil) then begin
        v8.V.Put(Bool(False));
      end else
      raise EMxFault.Create('CASE range');
      Exit(v8.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('BOOLEAN');
    v4:=Scalar('BOOLEAN');
    v1.V.Put(p5([Bool(False),Bool(False)]));
    v2.V.Put(p5([Bool(False),Bool(True)]));
    v3.V.Put(p5([Bool(True),Bool(False)]));
    v4.V.Put(p5([Bool(True),Bool(True)]));
    if Bool(ArcUnary('NOT',Bool(Bool(v1.V.Truth and v2.V.Truth).V.Truth and v3.V.Truth)).V.Truth and v4.V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#53#45#51),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#51),Num(12)]);
    end;
    if Entry='Func' then Exit(p5(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case11(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P5D4 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    tmp6: Integer;
    tmp7: Integer;
    tmp8: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    v2.V.Put(Num(0));
    v3.V.Put(Num(0));
    v4.V.Put(Num(0));
    v5.V.Put(Num(1));
    tmp6 := Num(9).V.N;
    tmp7 := Num(1).V.N;
    while InLoop(v5,tmp6,tmp7) do begin
      ExCheckpoint;
      tmp8 := v5.V.Clone;
      if Matches(tmp8,Num(1),nil) then begin
        v1.V.Put(ArcBinary('+',v1,Num(1)));
      end else
      if Matches(tmp8,Num(2),nil) or Matches(tmp8,Num(3),nil) then begin
        v2.V.Put(ArcBinary('+',v2,Num(1)));
      end else
      if Matches(tmp8,Num(4),nil) or Matches(tmp8,Num(5),nil) or Matches(tmp8,Num(6),nil) or Matches(tmp8,Num(7),nil) or Matches(tmp8,Num(8),nil) then begin
        v3.V.Put(ArcBinary('+',v3,Num(1)));
      end else
      begin
        v4.V.Put(ArcBinary('+',v4,Num(1)));
      end;
      Advance(v5,tmp7);
    end;
    if Bool(Bool(Bool(ArcBinary('=',v1,Num(1)).V.Truth and ArcBinary('=',v2,Num(2)).V.Truth).V.Truth and ArcBinary('=',v3,Num(5)).V.Truth).V.Truth and ArcBinary('=',v4,Num(1)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#53#45#52),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#52),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case18(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P5D13 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: Integer;
    tmp4: Integer;
    tmp5: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v1.V.Put(Num(10));
    v2.V.Put(Num(1));
    tmp3 := Num(2).V.N;
    tmp4 := Num(1).V.N;
    while InLoop(v2,tmp3,tmp4) do begin
      ExCheckpoint;
      tmp5 := v1.V.Clone;
      if Matches(tmp5,Num(10),nil) then begin
        v1.V.Put(ArcBinary('+',v1,Num(10)));
      end else
      if Matches(tmp5,Num(20),nil) then begin
        H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#53#45#49#51),Num(14)]);
      end else
      raise EMxFault.Create('CASE range');
      Advance(v2,tmp4);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case19(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P5D14 }
  var
    v1: ICell;
    tmp2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    tmp2 := v1.V.Clone;
    if Matches(tmp2,Num(0),nil) then begin
    end else
    if Matches(tmp2,Num(1),nil) then begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#53#45#49#52),Num(13)]);
    end else
    raise EMxFault.Create('CASE range');
    H.Call('InOut.WriteLn',[]);
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#53#45#49#52),Num(13)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case22(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P5D17 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: Integer;
    tmp4: Integer;
    tmp5: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    v2.V.Put(Num(0));
    tmp3 := Num(255).V.N;
    tmp4 := Num(1).V.N;
    while InLoop(v2,tmp3,tmp4) do begin
      ExCheckpoint;
      tmp5 := v2.V.Clone;
      if Matches(tmp5,Num(0),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(1),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(2),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(3),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(4),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(5),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(6),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(7),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(8),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(9),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(10),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(11),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(12),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(13),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(14),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(15),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(16),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(17),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(18),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(19),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(20),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(21),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(22),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(23),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(24),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(25),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(26),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(27),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(28),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(29),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(30),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(31),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(32),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(33),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(34),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(35),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(36),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(37),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(38),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(39),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(40),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(41),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(42),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(43),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(44),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(45),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(46),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(47),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(48),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(49),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(50),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(51),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(52),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(53),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(54),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(55),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(56),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(57),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(58),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(59),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(60),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(61),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(62),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(63),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(64),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(65),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(66),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(67),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(68),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(69),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(70),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(71),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(72),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(73),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(74),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(75),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(76),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(77),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(78),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(79),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(80),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(81),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(82),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(83),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(84),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(85),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(86),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(87),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(88),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(89),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(90),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(91),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(92),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(93),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(94),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(95),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(96),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(97),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(98),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(99),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(100),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(101),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(102),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(103),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(104),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(105),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(106),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(107),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(108),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(109),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(110),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(111),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(112),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(113),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(114),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(115),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(116),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(117),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(118),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(119),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(120),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(121),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(122),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(123),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(124),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(125),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(126),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(127),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(128),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(129),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(130),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(131),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(132),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(133),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(134),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(135),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(136),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(137),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(138),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(139),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(140),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(141),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(142),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(143),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(144),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(145),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(146),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(147),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(148),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(149),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(150),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(151),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(152),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(153),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(154),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(155),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(156),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(157),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(158),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(159),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(160),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(161),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(162),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(163),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(164),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(165),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(166),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(167),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(168),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(169),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(170),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(171),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(172),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(173),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(174),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(175),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(176),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(177),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(178),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(179),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(180),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(181),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(182),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(183),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(184),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(185),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(186),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(187),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(188),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(189),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(190),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(191),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(192),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(193),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(194),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(195),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(196),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(197),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(198),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(199),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(200),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(201),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(202),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(203),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(204),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(205),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(206),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(207),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(208),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(209),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(210),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(211),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(212),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(213),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(214),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(215),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(216),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(217),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(218),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(219),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(220),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(221),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(222),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(223),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(224),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(225),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(226),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(227),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(228),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(229),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(230),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(231),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(232),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(233),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(234),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(235),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(236),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(237),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(238),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(239),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(240),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(241),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(242),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(243),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(244),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(245),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(246),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(247),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(248),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(249),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(250),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(251),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(252),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(253),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(254),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      if Matches(tmp5,Num(255),nil) then begin
        v1.V.Put(ArcBinary('+',v1,v2));
      end else
      raise EMxFault.Create('CASE range');
      Advance(v2,tmp4);
    end;
    H.Call('InOut.WriteString',[TextValue(#79#240#69#80#65#84#79#80#32#66#249#226#79#80#65#32#67#32#50#53#54#32#65#236#248#84#69#80#72#65#84#233#66#65#77#233),Num(37)]);
    if ArcBinary('=',v1,Num(32640)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#46#46#46#80#97#115#115#46#46#46#57#46#53#45#49#55#46#46#46#81#85#65#76#73#84#89),Num(26)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#46#46#46#70#65#73#76#46#46#46#57#46#53#45#49#55#46#46#46#81#85#65#76#73#84#89),Num(26)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case23(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P6D1 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v2.V.Put(Num(10));
    v1.V.Put(Num(0));
    while ArcBinary('>',v2,Num(0)).V.Truth do begin
      ExCheckpoint;
      v2.V.Put(ArcBinary('-',v2,Num(1)));
      v1.V.Put(ArcBinary('+',v1,Num(1)));
    end;
    if Bool(ArcBinary('=',v2,Num(0)).V.Truth and ArcBinary('=',v1,Num(10)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#54#45#49),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#54#45#49),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case24(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P6D2 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('INTEGER');
    v2.V.Put(Num(0));
    v1.V.Put(Bool(False));
    while v1.V.Truth do begin
      ExCheckpoint;
      v2.V.Put(ArcBinary('+',v2,Num(1)));
      v1.V.Put(Bool(True));
    end;
    if ArcBinary('=',v2,Num(0)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#54#45#50),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteInt',[v2,Num(20)]);
      H.Call('InOut.WriteLn',[]);
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#54#45#50),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteInt']);
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case25(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P6D3 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v1.V.Put(Bool(False));
    while v1.V.Truth do begin
      ExCheckpoint;
    end;
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#54#45#51),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case26(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P7D1 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    v2.V.Put(Num(10));
    repeat
      ExCheckpoint;
      v2.V.Put(ArcBinary('-',v2,Num(1)));
      v1.V.Put(ArcBinary('+',v1,Num(1)));
    until ArcBinary('=',v2,Num(0)).V.Truth;
    if Bool(ArcBinary('=',v2,Num(0)).V.Truth and ArcBinary('=',v1,Num(10)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#55#45#49),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#55#45#49),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case27(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P7D2 }
  var
    v1: ICell;
    v2: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('BOOLEAN');
    v1.V.Put(Num(0));
    v2.V.Put(Bool(True));
    repeat
      ExCheckpoint;
      v1.V.Put(ArcBinary('+',v1,Num(1)));
    until v2.V.Truth;
    if ArcBinary('=',v1,Num(1)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#55#45#50),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#55#45#50),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case28(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P7D3 }
  var
    v1: ICell;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v1.V.Put(Bool(True));
    repeat
      ExCheckpoint;
    until v1.V.Truth;
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#55#45#51),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case29(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D1 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    tmp6: Integer;
    tmp7: Integer;
    tmp8: Integer;
    tmp9: Integer;
  begin
    Result:=nil;
    v1:=Num(3);
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v5.V.Put(Num(0));
    v4.V.Put(Num(0));
    v2.V.Put(Num(1));
    tmp6 := Num(10).V.N;
    tmp7 := Num(2).V.N;
    while InLoop(v2,tmp6,tmp7) do begin
      ExCheckpoint;
      v5.V.Put(ArcBinary('+',v5,Num(1)));
      Advance(v2,tmp7);
    end;
    v3.V.Put(ArcBinary('-',v1,Num(1)));
    tmp8 := ArcBinary('*',ArcUnary('-',ArcBinary('+',v1,Num(1))),Num(2)).V.N;
    tmp9 := ArcUnary('-',Num(1)).V.N;
    while InLoop(v3,tmp8,tmp9) do begin
      ExCheckpoint;
      v4.V.Put(ArcBinary('+',v4,Num(1)));
      Advance(v3,tmp9);
    end;
    if Bool(ArcBinary('=',v5,Num(5)).V.Truth and ArcBinary('=',v4,Num(11)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#56#45#49),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#56#45#49),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case30(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D2 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    tmp4: Integer;
    tmp5: Integer;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v2.V.Put(Num(0));
    v3.V.Put(Num(0));
    v1.V.Put(Num(1));
    tmp4 := Num(10).V.N;
    tmp5 := Num(1).V.N;
    while InLoop(v1,tmp4,tmp5) do begin
      ExCheckpoint;
      if ArcBinary('#',ArcBinary('-',v1,v2),Num(1)).V.Truth then begin
        v3.V.Put(ArcBinary('+',v3,Num(1)));
      end;
      v2.V.Put(v1);
      Advance(v1,tmp5);
    end;
    if ArcBinary('=',v3,Num(0)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#56#45#50),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#56#45#50),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case31(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D3 }
  var
    v1: ICell;
    tmp2: Integer;
    tmp3: Integer;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v1.V.Put(Num(1));
    tmp2 := Num(10).V.N;
    tmp3 := Num(1).V.N;
    while InLoop(v1,tmp2,tmp3) do begin
      ExCheckpoint;
      Advance(v1,tmp3);
    end;
    H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#56#45#51),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case32(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D4 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    tmp4: Integer;
    tmp5: Integer;
    tmp6: Integer;
    tmp7: Integer;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v2.V.Put(Num(0));
    v3.V.Put(Num(0));
    v1.V.Put(Num(1));
    tmp4 := Num(10).V.N;
    tmp5 := Num(10).V.N;
    while InLoop(v1,tmp4,tmp5) do begin
      ExCheckpoint;
      v2.V.Put(ArcBinary('+',v2,Num(1)));
      Advance(v1,tmp5);
    end;
    v1.V.Put(Num(10));
    tmp6 := Num(1).V.N;
    tmp7 := Num(1).V.N;
    while InLoop(v1,tmp6,tmp7) do begin
      ExCheckpoint;
      v3.V.Put(ArcBinary('+',v3,Num(1)));
      Advance(v1,tmp7);
    end;
    if Bool(ArcBinary('=',v2,Num(1)).V.Truth and ArcBinary('=',v3,Num(0)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#56#45#52),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#56#45#52),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case33(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D5 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    tmp7: Integer;
    tmp8: Integer;
    tmp9: Integer;
    tmp10: Integer;
    tmp11: Integer;
    tmp12: Integer;
    tmp13: Integer;
    tmp14: Integer;
    tmp15: Integer;
    tmp16: Integer;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v6.V.Put(Num(0));
    v1.V.Put(Num(1));
    tmp7 := Num(10).V.N;
    tmp8 := Num(2).V.N;
    while InLoop(v1,tmp7,tmp8) do begin
      ExCheckpoint;
      v6.V.Put(ArcBinary('+',v6,Num(1)));
      Advance(v1,tmp8);
    end;
    H.Call('InOut.WriteString',[TextValue(#73#49#61),Num(3)]);
    H.Call('InOut.WriteInt',[v1,Num(3)]);
    v2.V.Put(Num(2));
    tmp9 := ArcUnary('-',Num(8)).V.N;
    tmp10 := ArcUnary('-',Num(1)).V.N;
    while InLoop(v2,tmp9,tmp10) do begin
      ExCheckpoint;
      v6.V.Put(ArcBinary('+',v6,Num(1)));
      Advance(v2,tmp10);
    end;
    H.Call('InOut.WriteString',[TextValue(#32#32#32#32#32#73#50#61),Num(8)]);
    H.Call('InOut.WriteInt',[v2,Num(3)]);
    v3.V.Put(Num(10));
    tmp11 := Num(1).V.N;
    tmp12 := Num(1).V.N;
    while InLoop(v3,tmp11,tmp12) do begin
      ExCheckpoint;
      v6.V.Put(ArcBinary('+',v6,Num(1)));
      Advance(v3,tmp12);
    end;
    H.Call('InOut.WriteString',[TextValue(#32#32#32#32#32#73#51#61),Num(8)]);
    H.Call('InOut.WriteInt',[v3,Num(3)]);
    v4.V.Put(Num(1));
    tmp13 := Num(10).V.N;
    tmp14 := Num(10).V.N;
    while InLoop(v4,tmp13,tmp14) do begin
      ExCheckpoint;
      v6.V.Put(ArcBinary('+',v6,Num(1)));
      Advance(v4,tmp14);
    end;
    H.Call('InOut.WriteString',[TextValue(#32#32#32#32#32#73#52#61),Num(8)]);
    H.Call('InOut.WriteInt',[v4,Num(3)]);
    v5.V.Put(Num(1));
    tmp15 := Num(10).V.N;
    tmp16 := ArcUnary('-',Num(1)).V.N;
    while InLoop(v5,tmp15,tmp16) do begin
      ExCheckpoint;
      v6.V.Put(ArcBinary('+',v6,Num(1)));
      Advance(v5,tmp16);
    end;
    H.Call('InOut.WriteString',[TextValue(#32#32#32#32#32#73#53#61),Num(8)]);
    H.Call('InOut.WriteInt',[v5,Num(3)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteInt']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case35(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D8 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: Integer;
    tmp4: Integer;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v2.V.Put(Num(1));
    while True do begin
      ExCheckpoint;
      v1.V.Put(Num(1));
      tmp3 := Num(10).V.N;
      tmp4 := Num(1).V.N;
      while InLoop(v1,tmp3,tmp4) do begin
        ExCheckpoint;
        if ArcBinary('=',v2,Num(5)).V.Truth then begin
          Break;
        end;
        v2.V.Put(ArcBinary('+',v2,Num(1)));
        Advance(v1,tmp4);
      end;
    end;
    if ArcBinary('=',v1,v2).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#56#45#56),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#56#45#56),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case44(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D17 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    tmp5: Integer;
    tmp6: Integer;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=ArcVector(Num(0),Num(7),Scalar('INTEGER'));
    v4.V.Item(Num(0).V.N).V.Put(Num(0));
    v4.V.Item(Num(1).V.N).V.Put(Num(1));
    v4.V.Item(Num(2).V.N).V.Put(Num(2));
    v4.V.Item(Num(3).V.N).V.Put(Num(3));
    v4.V.Item(Num(4).V.N).V.Put(Num(4));
    v4.V.Item(Num(5).V.N).V.Put(Num(5));
    v4.V.Item(Num(6).V.N).V.Put(Num(6));
    v4.V.Item(Num(7).V.N).V.Put(Num(7));
    v2.V.Put(Num(0));
    v1.V.Put(v4.V.Item(v2.V.N));
    tmp5 := v4.V.Item(ArcBinary('+',v2,Num(7)).V.N).V.N;
    tmp6 := Num(1).V.N;
    while InLoop(v1,tmp5,tmp6) do begin
      ExCheckpoint;
      v2.V.Put(ArcBinary('+',v2,Num(1)));
      H.Call('InOut.WriteString',[TextValue(#105#61),Num(2)]);
      H.Call('InOut.WriteInt',[v1,Num(1)]);
      H.Call('InOut.WriteString',[TextValue(#59#32#106#61),Num(4)]);
      H.Call('InOut.WriteInt',[v2,Num(1)]);
      H.Call('InOut.WriteLn',[]);
      Advance(v1,tmp6);
    end;
    if ArcBinary('=',v2,Num(8)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#56#45#49#55),Num(13)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#56#45#49#55),Num(13)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteInt']);
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case45(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D18 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: Integer;
    tmp4: Integer;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v2.V.Put(Num(1));
    v1.V.Put(Num(1));
    tmp3 := ArcBinary('+',v1,Num(1)).V.N;
    tmp4 := Num(1).V.N;
    while InLoop(v1,tmp3,tmp4) do begin
      ExCheckpoint;
      Builtin('INC',[v2]);
      H.Call('InOut.WriteInt',[v1,Num(10)]);
      H.Call('InOut.WriteLn',[]);
      Advance(v1,tmp4);
    end;
    if ArcBinary('=',v2,Num(3)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#56#45#49#56),Num(17)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#56#45#49#56),Num(17)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteInt']);
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case48(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D21 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    tmp7: Integer;
    tmp8: Integer;
    tmp9: Integer;
    tmp10: Integer;
    tmp11: Integer;
    tmp12: Integer;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v2:=Scalar('BOOLEAN');
    v3:=Scalar('BOOLEAN');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v4.V.Put(Num(0));
    v6.V.Put(Num(0));
    v5.V.Put(Num(0));
    v1.V.Put(Bool(False));
    tmp7 := Bool(True).V.N;
    tmp8 := Num(1).V.N;
    while InLoop(v1,tmp7,tmp8) do begin
      ExCheckpoint;
      v4.V.Put(ArcBinary('+',v4,Num(1)));
      Advance(v1,tmp8);
    end;
    v2.V.Put(Bool(True));
    tmp9 := Bool(False).V.N;
    tmp10 := Num(1).V.N;
    while InLoop(v2,tmp9,tmp10) do begin
      ExCheckpoint;
      v5.V.Put(ArcBinary('+',v5,Num(1)));
      Advance(v2,tmp10);
    end;
    v3.V.Put(Bool(True));
    tmp11 := Bool(True).V.N;
    tmp12 := Num(1).V.N;
    while InLoop(v3,tmp11,tmp12) do begin
      ExCheckpoint;
      v6.V.Put(ArcBinary('+',v6,Num(1)));
      Advance(v3,tmp12);
    end;
    if Bool(Bool(ArcBinary('=',v4,Num(2)).V.Truth and ArcBinary('=',v6,Num(1)).V.Truth).V.Truth and ArcBinary('=',v5,Num(0)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#56#45#50#49),Num(13)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#56#45#50#49),Num(13)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case49(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P8D23 }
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
    tmp12: Integer;
    tmp13: Integer;
    tmp14: Integer;
    tmp15: Integer;
    tmp16: Integer;
    tmp17: Integer;
    tmp18: Integer;
    tmp19: Integer;
    tmp20: Integer;
    tmp21: Integer;
    tmp22: Integer;
    tmp23: Integer;
    tmp24: Integer;
    tmp25: Integer;
    tmp26: Integer;
    tmp27: Integer;
    tmp28: Integer;
    tmp29: Integer;
    tmp30: Integer;
    tmp31: Integer;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    v2.V.Put(Num(1));
    tmp12 := Num(2).V.N;
    tmp13 := Num(1).V.N;
    while InLoop(v2,tmp12,tmp13) do begin
      ExCheckpoint;
      v3.V.Put(Num(1));
      tmp14 := Num(2).V.N;
      tmp15 := Num(1).V.N;
      while InLoop(v3,tmp14,tmp15) do begin
        ExCheckpoint;
        v4.V.Put(Num(1));
        tmp16 := Num(2).V.N;
        tmp17 := Num(1).V.N;
        while InLoop(v4,tmp16,tmp17) do begin
          ExCheckpoint;
          v5.V.Put(Num(1));
          tmp18 := Num(2).V.N;
          tmp19 := Num(1).V.N;
          while InLoop(v5,tmp18,tmp19) do begin
            ExCheckpoint;
            v6.V.Put(Num(1));
            tmp20 := Num(2).V.N;
            tmp21 := Num(1).V.N;
            while InLoop(v6,tmp20,tmp21) do begin
              ExCheckpoint;
              v7.V.Put(Num(1));
              tmp22 := Num(2).V.N;
              tmp23 := Num(1).V.N;
              while InLoop(v7,tmp22,tmp23) do begin
                ExCheckpoint;
                v8.V.Put(Num(1));
                tmp24 := Num(2).V.N;
                tmp25 := Num(1).V.N;
                while InLoop(v8,tmp24,tmp25) do begin
                  ExCheckpoint;
                  v9.V.Put(Num(1));
                  tmp26 := Num(2).V.N;
                  tmp27 := Num(1).V.N;
                  while InLoop(v9,tmp26,tmp27) do begin
                    ExCheckpoint;
                    v10.V.Put(Num(1));
                    tmp28 := Num(2).V.N;
                    tmp29 := Num(1).V.N;
                    while InLoop(v10,tmp28,tmp29) do begin
                      ExCheckpoint;
                      v11.V.Put(Num(1));
                      tmp30 := Num(2).V.N;
                      tmp31 := Num(1).V.N;
                      while InLoop(v11,tmp30,tmp31) do begin
                        ExCheckpoint;
                        Builtin('INC',[v1]);
                        Advance(v11,tmp31);
                      end;
                      Advance(v10,tmp29);
                    end;
                    Advance(v9,tmp27);
                  end;
                  Advance(v8,tmp25);
                end;
                Advance(v7,tmp23);
              end;
              Advance(v6,tmp21);
            end;
            Advance(v5,tmp19);
          end;
          Advance(v4,tmp17);
        end;
        Advance(v3,tmp15);
      end;
      Advance(v2,tmp13);
    end;
    H.Call('InOut.WriteString',[TextValue(#228#207#208#213#211#212#201#205#193#209#32#199#204#213#194#201#206#193#32#215#204#207#214#197#206#206#207#211#212#201#32),Num(34)]);
    H.Call('InOut.WriteString',[TextValue(#70#79#82#45#207#208#197#210#193#212#207#210#193#32#62#61#32#49#48#32#46#46#46#57#46#56#45#50#51#32),Num(35)]);
    H.Call('InOut.WriteLn',[]);
    if ArcBinary('=',v1,Num(1024)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#56#45#50#51),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#56#45#50#51),Num(12)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case50(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P9D1 }
  var
    v1: ICell;
    v2: ICell;
    function p3(const A: array of ICell): ICell; { proc }
    begin
      Result:=nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        v1.V.Put(ArcBinary('+',v1,Num(1)));
        while True do begin
          ExCheckpoint;
          v2.V.Put(ArcBinary('-',v2,Num(1)));
          if ArcBinary('=',ArcBinary('+',v1,v2),Num(10)).V.Truth then begin
            Break;
          end;
        end;
        Exit;
      end;
      v1.V.Put(Num(0));
      v2.V.Put(Num(0));
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v1.V.Put(Num(1));
    v2.V.Put(Num(10));
    p3([]);
    if Bool(ArcBinary('=',v1,Num(2)).V.Truth and ArcBinary('=',v2,Num(8)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#57#45#49),Num(12)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#110#61),Num(2)]);
      H.Call('InOut.WriteInt',[v1,Num(5)]);
      H.Call('InOut.WriteLn',[]);
      H.Call('InOut.WriteString',[TextValue(#107#61),Num(2)]);
      H.Call('InOut.WriteInt',[v2,Num(5)]);
      H.Call('InOut.WriteLn',[]);
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#57#45#49),Num(12)]);
    end;
    if Entry='proc' then Exit(p3(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteInt']);
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case51(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P9D2 }
  begin
    Result:=nil;
    while True do begin
      ExCheckpoint;
      Break;
    end;
    H.Call('InOut.WriteString',[TextValue(#32#247#32#203#193#202#198#32#208#207#219#204#207#32#46#46#46#57#46#57#45#50),Num(12)]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case52(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P10D1 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: ICell;
    tmp4: ICell;
  begin
    Result:=nil;
    v1:=ArcRecord(['i','j','k'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
    v2:=ArcRecord(['i','j'],[Scalar('INTEGER'),Scalar('INTEGER')]);
    tmp3:=v1;
    ArcField(H,[tmp3],'i','T9P10D1.i').V.Put(Num(0));
    ArcField(H,[tmp3],'j','T9P10D1.j').V.Put(Num(0));
    ArcField(H,[tmp3],'k','T9P10D1.k').V.Put(Num(0));
    tmp4:=v2;
    ArcField(H,[tmp4],'i','T9P10D1.i').V.Put(Num(1));
    ArcField(H,[tmp4],'j','T9P10D1.j').V.Put(Num(1));
    if Bool(Bool(Bool(ArcBinary('=',v1.V.Field('i'),Num(0)).V.Truth and ArcBinary('=',v1.V.Field('j'),Num(0)).V.Truth).V.Truth and ArcBinary('=',v2.V.Field('i'),Num(1)).V.Truth).V.Truth and ArcBinary('=',v2.V.Field('j'),Num(1)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#48#45#49),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#48#45#49),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case53(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P10D2 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: ICell;
    tmp4: ICell;
  begin
    Result:=nil;
    v1:=ArcRecord(['a','b'],[Scalar('INTEGER'),Scalar('INTEGER')]);
    v2:=ArcRecord(['a','b'],[Scalar('INTEGER'),Scalar('BOOLEAN')]);
    tmp3:=v1;
    ArcField(H,[tmp3],'a','T9P10D2.a').V.Put(Num(0));
    ArcField(H,[tmp3],'b','T9P10D2.b').V.Put(Num(0));
    v1.V.Field('a').V.Put(Num(1));
    tmp4:=v2;
    ArcField(H,[tmp4],'a','T9P10D2.a').V.Put(v1.V.Field('a'));
    ArcField(H,[tmp4],'b','T9P10D2.b').V.Put(ArcBinary('=',v1.V.Field('a'),Num(1)));
    if Bool(Bool(ArcBinary('=',v1.V.Field('a'),Num(1)).V.Truth and ArcBinary('=',v2.V.Field('a'),Num(1)).V.Truth).V.Truth and v2.V.Field('b').V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#48#45#50),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#48#45#50),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case54(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P10D3 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: ICell;
  begin
    Result:=nil;
    v1:=ArcRecord(['a','n'],[ArcVector(Num(1),Num(3),Scalar('CHAR')),Scalar('INTEGER')]);
    v2:=Scalar('INTEGER');
    v1.V.Field('a').V.Item(Num(1).V.N).V.Put(TextValue(#65));
    v2.V.Put(Num(1));
    tmp3:=v1;
    ArcField(H,[tmp3],'a','T9P10D3.a').V.Item(v2.V.N).V.Put(TextValue(#66));
    v2.V.Put(Num(2));
    ArcField(H,[tmp3],'a','T9P10D3.a').V.Item(v2.V.N).V.Put(TextValue(#65));
    if Bool(Bool(ArcBinary('=',v1.V.Field('a').V.Item(Num(1).V.N),TextValue(#66)).V.Truth and ArcBinary('=',v1.V.Field('a').V.Item(Num(2).V.N),TextValue(#65)).V.Truth).V.Truth and ArcBinary('=',v2,Num(2)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#48#45#51),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#48#45#51),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case56(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P10D5 }
  var
    v1: ICell;
    tmp2: ICell;
    tmp3: ICell;
  begin
    Result:=nil;
    v1:=ArcRecord(['B','X'],[ArcRecord(['X','Y'],[Scalar('INTEGER'),Scalar('CHAR')]),Scalar('INTEGER')]);
    tmp2:=v1;
    ArcField(H,[tmp2],'B','T9P10D5.B').V.Field('X').V.Put(Num(1));
    ArcField(H,[tmp2],'X','T9P10D5.X').V.Put(Num(0));
    tmp3:=ArcField(H,[tmp2],'B','T9P10D5.B');
    ArcField(H,[tmp2,tmp3],'X','T9P10D5.X').V.Put(ArcUnary('-',ArcField(H,[tmp2,tmp3],'X','T9P10D5.X')));
    if Bool(ArcBinary('=',v1.V.Field('X'),Num(0)).V.Truth and ArcBinary('=',v1.V.Field('B').V.Field('X'),ArcUnary('-',Num(1))).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#48#45#53),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#48#45#53),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case57(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P10D6 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: ICell;
  begin
    Result:=nil;
    v1:=ArcRecord(['I','J'],[Scalar('INTEGER'),Scalar('INTEGER')]);
    v2:=Scalar('INTEGER');
    v2.V.Put(Num(10));
    tmp3:=v1;
    v2.V.Put(Num(5));
    if Bool(ArcBinary('=',v1.V.Field('I'),Num(5)).V.Truth and ArcBinary('=',v2,Num(10)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#48#45#54),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#48#45#54),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case59(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P10D8 }
  var
    v1: ICell;
    v2: ICell;
    tmp3: ICell;
  begin
    Result:=nil;
    v1:=ArcVector(Num(1),Num(2),ArcRecord(['I','J'],[Scalar('INTEGER'),Scalar('INTEGER')]));
    v2:=Scalar('INTEGER');
    v1.V.Item(Num(2).V.N).V.Field('I').V.Put(Num(5));
    v2.V.Put(Num(1));
    tmp3:=v1.V.Item(v2.V.N);
    ArcField(H,[tmp3],'J','T9P10D8.J').V.Put(Num(1));
    v2.V.Put(Num(2));
    ArcField(H,[tmp3],'I','T9P10D8.I').V.Put(Num(2));
    if Bool(ArcBinary('=',v1.V.Item(Num(1).V.N).V.Field('I'),Num(2)).V.Truth and ArcBinary('=',v1.V.Item(Num(2).V.N).V.Field('I'),Num(5)).V.Truth).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#48#45#56),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#48#45#56),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case61(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P10D10 }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    tmp4: ICell;
    tmp5: ICell;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('ADDRESS');
    v3:=Scalar('ADDRESS');
    v1.V.Put(Num(0));
    H.Call('Heap.ALLOCATE',[v2,Builtin('SIZE',[v2.V.Deref])]);
    StoreValue(v2.V.Deref.V.Field('data'),Num(0));
    StoreValue(v2.V.Deref.V.Field('link'),Scalar('ADDRESS'));
    H.Call('Heap.ALLOCATE',[v3,Builtin('SIZE',[v3.V.Deref])]);
    StoreValue(v3.V.Deref.V.Field('data'),Num(1));
    StoreValue(v3.V.Deref.V.Field('link'),Scalar('ADDRESS'));
    StoreValue(v2.V.Deref.V.Field('link'),v3);
    v3.V.Put(v2);
    tmp4:=v3.V.Deref;
    v3.V.Put(ArcField(H,[tmp4],'link','T9P10D10.link'));
    if Bool(ArcBinary('=',ArcField(H,[tmp4],'data','T9P10D10.data'),Num(0)).V.Truth and ArcBinary('=',v3.V.Deref.V.Field('data'),Num(1)).V.Truth).V.Truth then begin
      Builtin('INC',[v1]);
    end;
    tmp5:=v2.V.Deref;
    v2.V.Put(ArcField(H,[tmp5],'link','T9P10D10.link'));
    if Bool(ArcBinary('=',ArcField(H,[tmp5],'data','T9P10D10.data'),Num(0)).V.Truth and ArcBinary('=',v2.V.Deref.V.Field('data'),Num(1)).V.Truth).V.Truth then begin
      Builtin('INC',[v1]);
    end;
    if ArcBinary('=',v1,Num(2)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#48#45#49#48),Num(14)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#48#45#49#48),Num(14)]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Heap.ALLOCATE']);
  H.Require(['InOut.WriteString']);
  H.Require(['T9P10D10.rec']);
  Result:=Main([]);
end;

function Case62(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P10D11 }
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
    tmp16: ICell;
    tmp17: ICell;
    tmp18: ICell;
    tmp19: ICell;
    tmp20: ICell;
    tmp21: ICell;
    tmp22: ICell;
    tmp23: ICell;
    tmp24: ICell;
    tmp25: ICell;
    tmp26: ICell;
    tmp27: ICell;
    tmp28: ICell;
    tmp29: ICell;
    tmp30: ICell;
  begin
    Result:=nil;
    v1:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v2:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v3:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v4:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v5:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v6:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v7:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v8:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v9:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v10:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v11:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v12:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v13:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v14:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v15:=ArcRecord(['I'],[Scalar('INTEGER')]);
    v15.V.Field('I').V.Put(Num(0));
    tmp16:=v1;
    tmp17:=v2;
    tmp18:=v3;
    tmp19:=v4;
    tmp20:=v5;
    tmp21:=v6;
    tmp22:=v7;
    tmp23:=v8;
    tmp24:=v9;
    tmp25:=v10;
    tmp26:=v11;
    tmp27:=v12;
    tmp28:=v13;
    tmp29:=v14;
    tmp30:=v15;
    ArcField(H,[tmp16,tmp17,tmp18,tmp19,tmp20,tmp21,tmp22,tmp23,tmp24,tmp25,tmp26,tmp27,tmp28,tmp29,tmp30],'I','T9P10D11.I').V.Put(Num(5));
    H.Call('InOut.WriteString',[TextValue(#49#53#32#66#236#79#246#69#72#72#249#88#32#87#73#84#72#45#79#240#69#80#65#84#79#80#79#66),Num(30)]);
    H.Call('InOut.WriteLn',[]);
    if ArcBinary('=',v15.V.Field('I'),Num(5)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#48#45#49#49),Num(30)]);
      H.Call('InOut.WriteLn',[]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#48#45#49#49),Num(30)]);
      H.Call('InOut.WriteLn',[]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteLn']);
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case63(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P11D1 }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { proc1 }
    var
      v3: ICell;
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v3:=Scalar('INTEGER');
      v4:=Scalar('INTEGER');
      v3.V.Put(Num(0));
      v4.V.Put(Num(0));
      Exit;
    end;
    function p5(const A: array of ICell): ICell; { proc2 }
    var
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v6:=A[0];
      if ArcBinary('=',v6,Num(0)).V.Truth then begin
        Exit;
      end
      else begin
        v6.V.Put(ArcBinary('*',v6,Num(2)));
      end;
      v6.V.Put(Num(1));
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    p2([]);
    v1.V.Put(Num(0));
    p5([v1]);
    if ArcBinary('=',v1,Num(0)).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#49#45#49),Num(13)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#49#45#49),Num(13)]);
    end;
    if Entry='proc1' then Exit(p2(Args));
    if Entry='proc2' then Exit(p5(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case65(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P11D3 }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { func }
    var
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v3:=A[0].V.Clone;
      if ArcBinary('#',v3,Num(0)).V.Truth then begin
        v1.V.Put(Num(0));
      end
      else begin
        v1.V.Put(Num(2));
      end;
      Exit(v1.V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v1.V.Put(p2([Num(0)]));
    H.Call('InOut.WriteString',[TextValue(#69#82#82#79#82#32#73#83#32#78#79#84#32#68#69#84#69#67#84#69#68#46#46#46#57#46#49#49#45#51),Num(30)]);
    if Entry='func' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case66(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P11D4 }
    function p1(const A: array of ICell): ICell; { func }
    var
      v2: ICell;
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      v3:=Scalar('BOOLEAN');
      if ArcBinary('>',v2,Num(0)).V.Truth then begin
        v3.V.Put(Bool(True));
      end
      else begin
        v3.V.Put(Bool(False));
      end;
    end;
  begin
    Result:=nil;
    if p1([Num(0)]).V.Truth then begin
    end;
    H.Call('InOut.WriteString',[TextValue(#68#69#86#73#65#84#69#83#46#46#46#57#46#49#49#45#52),Num(17)]);
    if Entry='func' then Exit(p1(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case67(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P11D6 }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { func }
    var
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v3:=A[0].V.Clone;
      if ArcBinary('>',v3,Num(0)).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
    end;
  begin
    Result:=nil;
    v1:=Scalar('BOOLEAN');
    v1.V.Put(p2([Num(0)]));
    H.Call('InOut.WriteString',[TextValue(#69#82#82#79#82#32#73#83#32#78#79#84#32#68#69#84#69#67#84#69#68#46#46#46#57#46#49#49#45#54),Num(30)]);
    if Entry='func' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function Case68(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T9P11D7 }
    function p1(const A: array of ICell): ICell; { F }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      while True do begin
        ExCheckpoint;
        v2.V.Put(ArcBinary('-',v2,Num(1)));
        if ArcBinary('=',v2,Num(0)).V.Truth then begin
          Break;
          Exit(Bool(False).V.Clone);
        end;
        Exit(Bool(False).V.Clone);
      end;
      Exit(Bool(True).V.Clone);
    end;
  begin
    Result:=nil;
    if p1([Num(1)]).V.Truth then begin
      H.Call('InOut.WriteString',[TextValue(#80#97#115#115#46#46#46#57#46#49#49#45#55),Num(13)]);
    end
    else begin
      H.Call('InOut.WriteString',[TextValue(#70#65#73#76#46#46#46#57#46#49#49#45#55),Num(13)]);
    end;
    if Entry='F' then Exit(p1(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['InOut.WriteString']);
  Result:=Main([]);
end;

function RunCase(H:TImports; Index:Integer):ICell;
begin
  case Index of
    1: Result:=Case1(H,'',[]);
    2: Result:=Case2(H,'',[]);
    4: Result:=Case4(H,'',[]);
    5: Result:=Case5(H,'',[]);
    6: Result:=Case6(H,'',[]);
    8: Result:=Case8(H,'',[]);
    9: Result:=Case9(H,'',[]);
    10: Result:=Case10(H,'',[]);
    11: Result:=Case11(H,'',[]);
    18: Result:=Case18(H,'',[]);
    19: Result:=Case19(H,'',[]);
    22: Result:=Case22(H,'',[]);
    23: Result:=Case23(H,'',[]);
    24: Result:=Case24(H,'',[]);
    25: Result:=Case25(H,'',[]);
    26: Result:=Case26(H,'',[]);
    27: Result:=Case27(H,'',[]);
    28: Result:=Case28(H,'',[]);
    29: Result:=Case29(H,'',[]);
    30: Result:=Case30(H,'',[]);
    31: Result:=Case31(H,'',[]);
    32: Result:=Case32(H,'',[]);
    33: Result:=Case33(H,'',[]);
    35: Result:=Case35(H,'',[]);
    44: Result:=Case44(H,'',[]);
    45: Result:=Case45(H,'',[]);
    48: Result:=Case48(H,'',[]);
    49: Result:=Case49(H,'',[]);
    50: Result:=Case50(H,'',[]);
    51: Result:=Case51(H,'',[]);
    52: Result:=Case52(H,'',[]);
    53: Result:=Case53(H,'',[]);
    54: Result:=Case54(H,'',[]);
    56: Result:=Case56(H,'',[]);
    57: Result:=Case57(H,'',[]);
    59: Result:=Case59(H,'',[]);
    61: Result:=Case61(H,'',[]);
    62: Result:=Case62(H,'',[]);
    63: Result:=Case63(H,'',[]);
    65: Result:=Case65(H,'',[]);
    66: Result:=Case66(H,'',[]);
    67: Result:=Case67(H,'',[]);
    68: Result:=Case68(H,'',[]);
  else raise EMxFault.Create('No executable test at this index') end;
end;
end.

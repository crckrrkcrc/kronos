unit fcScan;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { fcScan }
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
    v158: ICell;
    v159: ICell;
    v160: ICell;
    function p22(const A: array of ICell): ICell; { MOVE }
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
      ArcMove(A[0],A[1],A[2]);
    end;
    function p26(const A: array of ICell): ICell; { CloseSou }
    var
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v27:=Scalar('INTEGER');
      v27.V.Put(H.Call('StdIO.Close',[v8]));
      if ArcBinary('<',v27,Num(0)).V.Truth then begin
        H.Call('StdIO.Why?',[v27,v21]);
        H.Call('StdIO.print',[TextValue(#32#37#115#32#37#115#32#92#110),v21,v7]);
        Builtin('HALT',[]);
      end;
    end;
    function p28(const A: array of ICell): ICell; { ERRORS }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      function p38(const A: array of ICell): ICell; { ShowLine }
      var
        v39: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v39:=A[0].V.Clone;
        v33.V.Put(v39);
      end;
      function p40(const A: array of ICell): ICell; { AddErr }
      var
        v41: ICell;
        v42: ICell;
        v43: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v41:=A[0].V.Clone;
        v42:=A[1].V.Clone;
        v43:=Scalar('INTEGER');
        if ArcBinary('>=',v42,Num(0)).V.Truth then begin
          Builtin('INC',[H.Lookup('fcScan.ErrorCo')]);
        end;
        if ArcBinary('>=',H.Lookup('fcScan.NoStmErr'),v30).V.Truth then begin
          Exit;
        end;
        v43.V.Put(ArcBinary('*',H.Lookup('fcScan.NoStmErr'),Num(3)));
        Builtin('INC',[H.Lookup('fcScan.NoStmErr')]);
        v32.V.Item(v43.V.N).V.Put(v41);
        v32.V.Item(ArcBinary('+',v43,Num(1)).V.N).V.Put(v5);
        v32.V.Item(ArcBinary('+',v43,Num(2)).V.N).V.Put(v42);
      end;
      function p44(const A: array of ICell): ICell; { DefErrorLine }
      var
        v45: ICell;
        v46: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v45:=A[0].V.Clone;
        v46:=Scalar('INTEGER');
        v37.V.Put(v45);
        if ArcBinary('=',v4.V.Item(ArcBinary('-',v37,Num(1)).V.N),v1).V.Truth then begin
          Builtin('DEC',[v37]);
        end;
        v46.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          if ArcBinary('<=',v37,v15.V.Item(v46.V.N).V.Field('pos')).V.Truth then begin
            Break;
          end
          else begin
            Builtin('INC',[v46]);
            if ArcBinary('>',v46,v16).V.Truth then begin
              v46.V.Put(Num(0));
              Break;
            end;
          end;
        end;
        if ArcBinary('=',v46,Num(0)).V.Truth then begin
          v35.V.Put(Num(0));
        end
        else begin
          v35.V.Put(v15.V.Item(ArcBinary('-',v46,Num(1)).V.N).V.Field('pos'));
        end;
        v36.V.Put(ArcBinary('-',v15.V.Item(v46.V.N).V.Field('pos'),Num(1)));
        v34.V.Put(v15.V.Item(v46.V.N).V.Field('no'));
      end;
      function p47(const A: array of ICell): ICell; { ShowErrorLine }
      var
        v48: ICell;
        v49: ICell;
        tmp50: Integer;
        tmp51: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v48:=Scalar('INTEGER');
        v49:=Scalar('INTEGER');
        H.Call('StdIO.print',[TextValue(#42#37#100#42),v34]);
        v48.V.Put(v35);
        tmp50 := ArcBinary('-',v37,Num(1)).V.N;
        tmp51 := Num(1).V.N;
        while InLoop(v48,tmp50,tmp51) do begin
          ExCheckpoint;
          H.Call('StdIO.Write',[v4.V.Item(v48.V.N)]);
          Advance(v48,tmp51);
        end;
        H.Call('StdIO.Write',[Character(127)]);
        v48.V.Put(v37);
        v49.V.Put(ArcBinary('+',ArcBinary('-',v36,v37),Num(1)));
        while Bool(ArcBinary('>',v49,Num(0)).V.Truth and ArcBinary('#',v4.V.Item(v48.V.N),v1).V.Truth).V.Truth do begin
          ExCheckpoint;
          H.Call('StdIO.Write',[v4.V.Item(v48.V.N)]);
          Builtin('INC',[v48]);
          Builtin('DEC',[v49]);
        end;
        H.Call('StdIO.WriteLn',[]);
      end;
      function p52(const A: array of ICell): ICell; { Warning }
      var
        v53: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v53:=A[0].V.Clone;
        p40([H.Lookup('fcObj.idno'),ArcUnary('-',ArcBinary('+',v53,Num(1)))]);
      end;
      function p54(const A: array of ICell): ICell; { msgWarning }
      var
        v55: ICell;
        v56: ICell;
        tmp57: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v55:=A[0].V.Clone;
        v56:=H.NewValue('fcObj.Idname');
        H.Call('StdIO.WriteString',[TextValue(#42#42#42#32#247#206#201#205#193#206#201#197#32#33#32)]);
        tmp57 := v55.V.Clone;
        if Matches(tmp57,Num(0),nil) then begin
          H.Call('StdIO.Show',[TextValue(#243#204#201#219#203#207#205#32#196#204#201#206#206#217#202#32#201#196#197#206#212#201#198#201#203#193#212#207#210)]);
        end else
        if Matches(tmp57,Num(1),nil) then begin
          H.Call('StdIO.Show',[TextValue(#240#197#210#197#205#197#206#206#193#209#32#215#208#197#210#215#217#197#32#208#207#209#215#204#209#197#212#211#209)]);
          H.Call('StdIO.WriteString',[TextValue(#206#197#32#215#32#32#204#197#215#207#202#32#222#193#211#212#201#32#207#208#197#210#193#212#207#210#193#32#208#210#201#211#215#193#201#215#193#206#201#209#58)]);
          H.Call('fcObj.IdStr',[H.Lookup('fcObj.idno'),v56]);
          H.Call('StdIO.Show',[v56]);
        end else
        if Matches(tmp57,Num(2),nil) then begin
          H.Call('StdIO.WriteString',[TextValue(#240#207#196#208#210#207#199#210#193#205#205#193#32#206#197#32#205#207#214#197#212#32#207#194#204#193#196#193#212#216#32#212#201#208#207#205#58)]);
          H.Call('fcObj.IdStr',[H.Lookup('fcObj.idno'),v56]);
          H.Call('StdIO.Show',[v56]);
        end else
        begin
          H.Call('StdIO.Show',[TextValue(#105#110#118#97#108#105#100#32#87#65#82#78#73#78#71)]);
        end;
      end;
      function p58(const A: array of ICell): ICell; { Error }
      var
        v59: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v59:=A[0].V.Clone;
        p40([ArcUnary('-',Num(1)),v59]);
      end;
      function p60(const A: array of ICell): ICell; { msgError }
      var
        v61: ICell;
        tmp62: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v61:=A[0].V.Clone;
        tmp62 := v61.V.Clone;
        if Matches(tmp62,Num(0),nil) then begin
          v31.V.Put(TextValue(#238#197#218#206#193#203#207#205#193#209#32#204#201#212#197#210#193#58));
        end else
        if Matches(tmp62,Num(1),nil) then begin
          v31.V.Put(TextValue(#243#212#210#207#203#207#215#193#209#32#203#207#206#211#212#193#206#212#193#32#206#197#32#218#193#203#204#192#222#197#206#193#32#215#32#203#193#215#217#222#203#201#58));
        end else
        if Matches(tmp62,Num(2),nil) then begin
          v31.V.Put(TextValue(#238#197#212#32#207#212#203#210#217#215#193#192#221#197#199#207#32#207#208#197#210#193#212#207#210#193#32#73#70));
        end else
        if Matches(tmp62,Num(3),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#193#211#216#32#194#213#203#215#193));
        end else
        if Matches(tmp62,Num(4),nil) then begin
          v31.V.Put(TextValue(#238#197#208#210#193#215#201#204#216#206#193#209#32#205#197#212#203#193));
        end else
        if Matches(tmp62,Num(5),nil) then begin
          v31.V.Put(TextValue(#239#219#201#194#203#193#32#215#32#207#208#201#211#193#212#197#204#197#32#196#204#201#206#217#32#212#197#203#211#212#207#215#207#202#32#208#197#210#197#205#197#206#206#207#202));
        end else
        if Matches(tmp62,Num(6),nil) then begin
          v31.V.Put(TextValue(#247#32#208#207#204#197#32#205#197#212#203#201#32#206#197#32#195#201#198#210#193#58));
        end else
        if Matches(tmp62,Num(7),nil) then begin
          v31.V.Put(TextValue(#244#201#208#32#215#217#210#193#214#197#206#201#209#32#196#207#204#214#197#206#32#194#217#212#216#32#204#207#199#201#222#197#211#203#201#202));
        end else
        if Matches(tmp62,Num(8),nil) then begin
          H.Call('StdIO.Show',[TextValue(#240#197#210#197#196#193#222#193#32#213#208#210#193#215#204#197#206#201#209#32#215#206#213#212#210#216#32#212#197#204#193#32#68#79#45#195#201#203#204#193#44)]);
          v31.V.Put(TextValue(#73#70#32#45#32#44#69#76#83#69#73#70#32#45#32#44#69#76#83#69#45#194#204#207#203#207#215#32#218#193#208#210#197#221#197#206#193#46));
        end else
        if Matches(tmp62,Num(9),nil) then begin
          v31.V.Put(TextValue(#228#215#193#214#196#217#32#215#211#212#210#197#222#193#204#193#211#216#32#207#196#206#193#32#205#197#212#203#193));
        end else
        if Matches(tmp62,Num(10),nil) then begin
          v31.V.Put(TextValue(#254#201#211#204#207#32#211#212#210#207#203#32#208#210#207#196#207#204#214#197#206#201#209#32#194#207#204#216#219#197#32#49#57));
        end else
        if Matches(tmp62,Num(11),nil) then begin
          v31.V.Put(TextValue(#239#219#201#194#203#193#32#215#32#211#208#197#195#201#198#201#203#193#195#201#201#32#198#207#210#205#193#212#193));
        end else
        if Matches(tmp62,Num(12),nil) then begin
          v31.V.Put(TextValue(#238#197#196#207#208#213#211#212#201#205#193#209#32#207#208#197#210#193#195#201#209));
        end else
        if Matches(tmp62,Num(13),nil) then begin
          v31.V.Put(TextValue(#238#197#211#207#215#205#197#211#212#201#205#217#32#212#201#208#217#32#207#208#197#210#193#206#196#207#215));
        end else
        if Matches(tmp62,Num(14),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#193#211#216#32#208#197#210#197#205#197#206#206#193#209#32#201#204#201#32#203#207#206#211#212#193#206#212#193));
        end else
        if Matches(tmp62,Num(15),nil) then begin
          v31.V.Put(TextValue(#238#197#208#210#193#215#201#204#216#206#207#197#32#215#217#210#193#214#197#206#201#197));
        end else
        if Matches(tmp62,Num(16),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#211#209#32#203#207#206#197#195#32#211#212#210#207#203#201));
        end else
        if Matches(tmp62,Num(17),nil) then begin
          v31.V.Put(TextValue(#244#201#208#32#215#217#210#193#214#197#206#201#209#32#206#197#32#211#207#215#205#197#211#212#201#205#32#211#32#212#201#208#207#205#32#208#197#210#197#205#197#206#206#207#202));
        end else
        if Matches(tmp62,Num(18),nil) then begin
          v31.V.Put(TextValue(#238#197#196#207#208#213#211#212#201#205#207#32#215#32#204#207#199#201#222#197#211#203#207#205#32#73#70));
        end else
        if Matches(tmp62,Num(19),nil) then begin
          v31.V.Put(TextValue(#238#197#215#197#210#206#217#202#32#212#201#208#32#215#217#210#193#214#197#206#201#209));
        end else
        if Matches(tmp62,Num(20),nil) then begin
          v31.V.Put(TextValue(#243#204#201#219#203#207#205#32#196#204#201#206#206#193#209#32#212#197#203#211#212#207#215#193#209#32#208#197#210#197#205#197#206#206#193#209#32#40#203#207#206#211#212#193#206#212#193#41#32#40#62#50#53#53#41));
        end else
        if Matches(tmp62,Num(21),nil) then begin
          v31.V.Put(TextValue(#238#193#210#213#219#197#206#32#208#207#210#209#196#207#203#32#207#208#201#211#193#206#201#202));
        end else
        if Matches(tmp62,Num(22),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#201#205#209#32#212#201#208#193));
        end else
        if Matches(tmp62,Num(23),nil) then begin
          v31.V.Put(TextValue(#238#197#215#197#210#206#217#202#32#196#201#193#208#193#218#207#206));
        end else
        if Matches(tmp62,Num(24),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#111#211#216#32#203#207#206#211#212#193#206#212#206#207#197#32#215#217#210#193#214#197#206#201#197));
        end else
        if Matches(tmp62,Num(25),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#211#209#32#201#196#197#206#212#201#198#201#203#193#212#207#210));
        end else
        if Matches(tmp62,Num(26),nil) then begin
          v31.V.Put(TextValue(#238#197#204#216#218#209#32#208#197#210#197#196#193#215#193#212#216#32#213#208#210#193#215#204#197#206#201#197#32#206#193#32#220#212#207#212#32#207#208#197#210#193#212#207#210));
        end else
        if Matches(tmp62,Num(27),nil) then begin
          v31.V.Put(TextValue(#244#201#208#32#215#217#210#193#214#197#206#201#209#32#196#207#204#214#197#206#32#194#217#212#216#32#195#197#204#217#202));
        end else
        if Matches(tmp62,Num(28),nil) then begin
          v31.V.Put(TextValue(#242#193#218#205#197#210#206#207#211#212#216#32#205#193#211#211#201#215#193#32#206#197#32#205#207#214#197#212#32#194#217#212#216#32#194#207#204#216#219#197#32#211#197#205#201));
        end else
        if Matches(tmp62,Num(29),nil) then begin
          v31.V.Put(TextValue(#238#197#32#218#193#203#210#217#212#207#32#212#197#204#207#32#68#79#32#204#201#194#207#32#73#70#32#45#32#207#208#197#210#193#212#207#210#193));
        end else
        if Matches(tmp62,Num(30),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#212#197#203#211#212#207#215#207#197#32#215#217#210#193#214#197#206#201#197));
        end else
        if Matches(tmp62,Num(31),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#193#210#201#198#205#197#212#201#222#197#211#203#207#197#32#215#217#210#193#214#197#206#201#197));
        end else
        if Matches(tmp62,Num(32),nil) then begin
          v31.V.Put(TextValue(#238#193#210#213#219#197#206#193#32#210#193#218#205#197#210#206#207#211#212#216#32#205#193#211#211#201#215#193));
        end else
        if Matches(tmp62,Num(33),nil) then begin
          v31.V.Put(TextValue(#247#217#200#207#196#32#218#193#32#199#210#193#206#201#195#217#32#205#193#211#211#201#215#193));
        end else
        if Matches(tmp62,Num(34),nil) then begin
          v31.V.Put(TextValue(#227#201#203#204#32#206#197#32#205#207#214#197#212#32#218#193#203#193#206#222#201#215#193#212#216#211#209#32#212#193#203#201#205#32#207#208#197#210#193#212#207#210#207#205));
        end else
        if Matches(tmp62,Num(35),nil) then begin
          v31.V.Put(TextValue(#244#207#204#216#203#207#32#208#207#211#204#197#196#206#209#209#32#210#193#218#205#197#210#206#207#211#212#216#32#205#207#214#197#212#32#194#217#212#216#32#39#42#39));
        end else
        if Matches(tmp62,Num(36),nil) then begin
          v31.V.Put(TextValue(#69#78#84#82#89#32#215#32#211#212#210#213#203#212#213#210#206#207#205#32#207#208#197#210#193#212#207#210#197));
        end else
        if Matches(tmp62,Num(37),nil) then begin
          v31.V.Put(TextValue(#238#197#203#207#210#210#197#203#212#206#207#197#32#210#193#218#205#197#221#197#206#201#197#32#207#194#223#197#203#212#207#215#32#215#32#207#194#221#197#205#32#194#204#207#203#197));
        end else
        if Matches(tmp62,Num(38),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#208#207#204#207#214#201#212#197#204#216#206#207#197#32#218#206#193#222#197#206#201#197));
        end else
        if Matches(tmp62,Num(39),nil) then begin
          v31.V.Put(TextValue(#238#197#207#214#201#196#193#206#206#217#202#32#203#207#206#197#195#32#207#208#197#210#193#212#207#210#193));
        end else
        if Matches(tmp62,Num(40),nil) then begin
          v31.V.Put(TextValue(#238#197#212#32#211#208#197#195#201#198#201#203#193#195#201#201#32#203#193#206#193#204#193));
        end else
        if Matches(tmp62,Num(41),nil) then begin
          v31.V.Put(TextValue(#238#197#215#197#210#206#207#197#32#203#204#192#222#197#215#207#197#32#211#204#207#215#207));
        end else
        if Matches(tmp62,Num(42),nil) then begin
          v31.V.Put(TextValue(#245#208#210#207#211#212#201#212#197#32#215#217#210#193#214#197#206#201#197#44#32#206#197#32#200#215#193#212#193#197#212#32#211#212#197#203#193));
        end else
        if Matches(tmp62,Num(43),nil) then begin
          v31.V.Put(TextValue(#247#32#211#212#210#207#203#197#32#208#210#207#196#207#204#214#197#206#201#209#32#215#32#54#45#207#202#32#208#207#218#201#195#201#201#32#207#214#201#196#193#204#211#209#32#206#197#32#39#48#39));
        end else
        if Matches(tmp62,Num(44),nil) then begin
          v31.V.Put(TextValue(#238#197#196#207#208#213#211#212#201#205#207#32#215#32#196#193#206#206#207#205#32#205#207#196#213#204#197));
        end else
        if Matches(tmp62,Num(45),nil) then begin
          v31.V.Put(TextValue(#243#204#201#219#203#207#205#32#205#206#207#199#207#32#208#193#210#193#205#197#212#210#207#215));
        end else
        if Matches(tmp62,Num(46),nil) then begin
          v31.V.Put(TextValue(#238#197#196#207#208#213#211#212#201#205#207#197#32#203#204#192#222#197#215#207#197#32#211#204#207#215#207));
        end else
        if Matches(tmp62,Num(47),nil) then begin
          v31.V.Put(TextValue(#235#204#192#222#197#215#207#197#32#211#204#207#215#207#32#206#197#32#197#196#201#206#211#212#215#197#206#206#207#197));
        end else
        if Matches(tmp62,Num(48),nil) then begin
          v31.V.Put(TextValue(#230#213#206#203#195#201#209#32#215#205#197#211#212#207#32#208#207#196#208#210#207#199#210#193#205#205#217#32#201#204#201#32#206#193#207#194#207#210#207#212));
        end else
        if Matches(tmp62,Num(49),nil) then begin
          v31.V.Put(TextValue(#238#197#215#197#210#206#217#202#32#212#201#208#32#208#197#210#197#205#197#206#206#207#202#32#68#79#45#195#201#203#204#193));
        end else
        if Matches(tmp62,Num(50),nil) then begin
          v31.V.Put(TextValue(#239#219#201#194#203#193#32#215#32#207#208#197#210#193#212#207#210#193#200#32#69#81#85#73#86#65#76#69#78#67#69));
        end else
        if Matches(tmp62,Num(51),nil) then begin
          v31.V.Put(TextValue(#239#219#201#194#203#193#32#215#32#206#197#209#215#206#207#205#32#68#79#45#195#201#203#204#197#32#207#208#197#210#193#212#207#210#193#32#68#65#84#65));
        end else
        if Matches(tmp62,Num(52),nil) then begin
          v31.V.Put(TextValue(#244#201#208#207#205#32#205#207#214#197#212#32#207#194#204#193#196#193#212#216#32#212#207#204#216#203#207#32#208#207#196#208#210#207#199#210#193#205#205#193#45#198#213#206#203#195#201#209));
        end else
        if Matches(tmp62,Num(53),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#207#211#216#32#201#205#209#32#208#197#210#197#205#197#206#206#207#202#32#201#204#201#32#205#193#211#211#201#215#193));
        end else
        if Matches(tmp62,Num(54),nil) then begin
          v31.V.Put(TextValue(#240#193#210#193#205#197#212#210#207#215#32#213#32#208#207#196#208#210#207#199#210#193#205#205#217#32#194#207#204#216#219#197#44#32#222#197#205#32#207#208#201#211#193#206#207));
        end else
        if Matches(tmp62,Num(55),nil) then begin
          v31.V.Put(TextValue(#244#197#203#211#212#207#215#217#197#32#201#32#193#210#201#198#205#197#212#201#222#197#211#203#201#197#32#208#197#210#197#205#197#206#206#217#197#32#215#32#207#194#221#197#205#32#194#204#207#203#197));
        end else
        if Matches(tmp62,Num(56),nil) then begin
          v31.V.Put(TextValue(#225#204#216#212#197#210#206#193#212#201#215#206#217#202#32#215#207#218#215#210#193#212#32#207#208#213#221#197#206#32#215#32#207#208#210#197#196#197#204#197#206#201#201#32#208#207#196#208#210#207#199#210#193#205#205#217));
        end else
        if Matches(tmp62,Num(57),nil) then begin
          v31.V.Put(TextValue(#225#204#216#212#197#210#206#193#212#201#215#206#217#202#32#215#207#218#215#210#193#212#32#206#197#196#207#208#213#211#212#201#205#32#215#32#198#213#206#203#195#201#201));
        end else
        if Matches(tmp62,Num(58),nil) then begin
          v31.V.Put(TextValue(#237#197#212#203#193#32#193#204#216#212#197#210#206#193#212#201#215#206#207#199#207#32#215#207#218#215#210#193#212#193#32#215#32#207#194#210#193#221#197#206#201#201#32#203#32#198#213#206#203#195#201#201));
        end else
        if Matches(tmp62,Num(59),nil) then begin
          v31.V.Put(TextValue(#70#79#82#77#65#84#32#194#197#218#32#205#197#212#203#201));
        end else
        if Matches(tmp62,Num(60),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#193#211#216#32#211#212#210#207#203#193));
        end else
        if Matches(tmp62,Num(61),nil) then begin
          v31.V.Put(TextValue(#240#197#210#197#208#207#204#206#197#206#201#197#40#32#201#211#222#197#210#208#193#206#201#197#32#41#32#203#207#206#211#212#193#206#212#217));
        end else
        if Matches(tmp62,Num(62),nil) then begin
          v31.V.Put(TextValue(#239#208#213#221#197#206#193#32#220#203#211#208#207#206#197#206#212#193#32#208#207#211#204#197#32#69#32#201#204#201#32#68));
        end else
        if Matches(tmp62,Num(63),nil) then begin
          v31.V.Put(TextValue(#239#219#201#194#203#193#32#215#32#212#201#208#197#32#208#193#210#193#205#197#212#210#193#32#211#212#193#206#196#193#210#212#206#207#202#32#198#213#206#203#195#201#201));
        end else
        if Matches(tmp62,Num(64),nil) then begin
          v31.V.Put(TextValue(#233#218#215#201#206#201#212#197#44#32#197#221#197#32#206#197#32#210#197#193#204#201#218#207#215#193#206#207));
        end else
        if Matches(tmp62,Num(65),nil) then begin
          v31.V.Put(TextValue(#238#197#32#200#215#193#212#193#197#212#32#194#213#198#197#210#193#32#196#204#209#32#207#208#197#210#193#212#207#210#193));
        end else
        if Matches(tmp62,Num(66),nil) then begin
          v31.V.Put(TextValue(#228#207#204#214#197#206#32#208#210#201#211#213#212#211#212#215#207#215#193#212#216#32#211#208#201#211#207#203#32#205#197#212#207#203));
        end else
        if Matches(tmp62,Num(67),nil) then begin
          v31.V.Put(TextValue(#254#201#211#204#207#32#205#197#212#207#203#32#194#207#204#216#219#197#32#50#53#53));
        end else
        if Matches(tmp62,Num(68),nil) then begin
          v31.V.Put(TextValue(#243#204#201#219#203#207#205#32#194#207#204#216#219#193#209#32#208#207#196#208#210#207#199#210#193#205#205#193));
        end else
        begin
          v31.V.Put(TextValue(#238#197#218#206#193#203#207#205#193#209#32#69#114#114#111#114#44#32#203#207#205#208#44));
        end;
        H.Call('StdIO.Show',[v31]);
      end;
      function p63(const A: array of ICell): ICell; { ErrorId }
      var
        v64: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v64:=A[0].V.Clone;
        p40([H.Lookup('fcObj.idno'),v64]);
      end;
      function p65(const A: array of ICell): ICell; { msgErrorId }
      var
        v66: ICell;
        v67: ICell;
        tmp68: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v66:=A[0].V.Clone;
        v67:=H.NewValue('fcObj.Idname');
        tmp68 := v66.V.Clone;
        if Matches(tmp68,Num(0),nil) then begin
          v31.V.Put(TextValue(#238#197#32#205#207#214#197#212#32#207#194#204#193#196#193#212#216#32#218#206#193#222#197#206#201#197#205#58));
        end else
        if Matches(tmp68,Num(1),nil) then begin
          v31.V.Put(TextValue(#240#207#215#212#207#210#206#207#32#207#194#39#209#215#204#197#206#32#207#194#39#197#203#212#58#32));
        end else
        if Matches(tmp68,Num(3),nil) then begin
          v31.V.Put(TextValue(#238#197#32#205#207#214#197#212#32#201#205#197#212#216#32#206#193#222#193#204#216#206#207#199#207#32#218#206#193#222#197#206#201#209));
        end else
        if Matches(tmp68,Num(4),nil) then begin
          v31.V.Put(TextValue(#252#212#207#32#206#197#32#208#207#196#208#210#207#199#210#193#205#205#193));
        end else
        if Matches(tmp68,Num(5),nil) then begin
          v31.V.Put(TextValue(#252#212#207#32#206#197#32#73#78#84#82#73#78#83#73#67#45#198#213#206#203#195#201#209#58));
        end else
        if Matches(tmp68,Num(6),nil) then begin
          v31.V.Put(TextValue(#252#212#207#32#206#197#32#212#197#203#211#212#207#215#193#209#32#208#197#210#197#205#197#206#206#193#209));
        end else
        if Matches(tmp68,Num(7),nil) then begin
          v31.V.Put(TextValue(#240#197#210#197#205#197#206#206#193#209#32#213#214#197#32#194#217#204#193#32#201#211#208#207#204#216#218#207#215#193#206#193#58));
        end else
        if Matches(tmp68,Num(8),nil) then begin
          v31.V.Put(TextValue(#238#197#32#209#215#204#209#197#212#211#209#32#208#193#210#193#205#197#212#210#207#205#58));
        end else
        if Matches(tmp68,Num(9),nil) then begin
          v31.V.Put(TextValue(#238#197#207#208#201#211#193#206#206#193#209#32#208#197#210#197#205#197#206#206#193#209#58));
        end else
        if Matches(tmp68,Num(10),nil) then begin
          v31.V.Put(TextValue(#238#197#32#205#207#214#197#212#32#194#217#212#216#32#205#193#211#211#201#215#207#205#58));
        end else
        if Matches(tmp68,Num(11),nil) then begin
          v31.V.Put(TextValue(#252#212#207#32#206#197#32#205#193#211#211#201#215#58));
        end else
        if Matches(tmp68,Num(12),nil) then begin
          v31.V.Put(TextValue(#239#214#201#196#193#204#193#211#216#32#203#207#206#211#212#193#206#212#193#58));
        end else
        if Matches(tmp68,Num(13),nil) then begin
          v31.V.Put(TextValue(#244#201#208#32#201#206#196#197#203#211#193#32#205#193#211#211#201#215#193#32#206#197#32#73#110#116#101#103#101#114#58));
        end else
        if Matches(tmp68,Num(14),nil) then begin
          v31.V.Put(TextValue(#233#206#196#197#203#211#32#205#193#211#211#201#215#193#32#206#197#32#208#193#210#193#205#197#212#210#58));
        end else
        if Matches(tmp68,Num(15),nil) then begin
          v31.V.Put(TextValue(#238#197#208#210#193#215#201#204#216#206#193#209#32#201#206#201#195#201#193#204#201#218#193#195#201#209#32#208#197#210#197#205#197#206#206#207#202#58));
        end else
        begin
          v31.V.Put(TextValue(#238#197#218#206#193#203#207#205#193#209#32#69#114#114#111#114#73#100#44#32#203#207#205#208#44));
        end;
        H.Call('StdIO.WriteString',[v31]);
        H.Call('fcObj.IdStr',[H.Lookup('fcObj.idno'),v67]);
        H.Call('StdIO.Write',[Character(32)]);
        H.Call('StdIO.Show',[v67]);
      end;
      function p69(const A: array of ICell): ICell; { FAULT }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('StdIO.Show',[TextValue(#230#193#212#193#204#216#206#207#44#32#203#207#205#208#201#204#209#195#201#209#32#208#210#197#210#215#193#206#193)]);
        Builtin('HALT',[]);
      end;
      function p70(const A: array of ICell): ICell; { Fault }
      var
        v71: ICell;
        tmp72: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v71:=A[0].V.Clone;
        tmp72 := v71.V.Clone;
        if Matches(tmp72,Num(0),nil) then begin
          v31.V.Put(TextValue(#238#197#32#200#215#193#212#193#197#212#32#194#213#198#197#210#193#32#196#204#209#32#199#197#206#197#210#201#210#213#197#205#207#199#207#32#203#207#196#193));
        end else
        if Matches(tmp72,Num(5),nil) then begin
          v31.V.Put(TextValue(#240#213#211#212#207#202#32#198#193#202#204));
          H.Call('StdIO.Show',[v31]);
          Builtin('HALT',[]);
        end else
        if Matches(tmp72,Num(7),nil) then begin
          v31.V.Put(TextValue(#206#197#32#210#197#193#204#201#218#207#215#193#206#193));
        end else
        if Matches(tmp72,Num(8),nil) then begin
          v31.V.Put(TextValue(#238#197#32#210#197#193#204#201#218#207#215#193#206#193));
        end else
        if Matches(tmp72,Num(10),nil) then begin
          v31.V.Put(TextValue(#240#213#211#212#207#202#32#211#212#197#203#59#203#207#205#208#46));
        end else
        if Matches(tmp72,Num(12),nil) then begin
          v31.V.Put(TextValue(#238#197#207#214#201#196#193#206#206#217#202#32#203#207#206#197#195#32#201#211#200#207#196#206#207#199#207#32#212#197#203#211#212#193#46));
        end else
        if Matches(tmp72,Num(13),nil) then begin
          v31.V.Put(TextValue(#238#197#212#32#208#193#205#209#212#201#32#196#204#209#32#203#213#222#201#59#32#203#207#205#208#46));
        end else
        if Matches(tmp72,Num(14),nil) then begin
          v31.V.Put(TextValue(#240#207#208#217#212#203#193#32#211#207#218#196#193#212#216#32#69#109#112#116#121#45#207#194#39#197#203#212#59#32#203#207#205#208#46));
        end else
        if Matches(tmp72,Num(15),nil) then begin
          v31.V.Put(TextValue(#240#207#208#217#212#203#193#32#210#193#211#208#193#203#207#215#193#212#216#32#69#109#112#116#121#45#207#194#39#197#203#212#59#32#203#207#205#208#46));
        end else
        if Matches(tmp72,Num(16),nil) then begin
          v31.V.Put(TextValue(#240#207#208#217#212#203#193#32#213#196#193#204#201#212#216#32#208#213#211#212#207#202#32#207#194#39#197#203#212#59#32#203#207#205#208#46));
        end else
        begin
          v31.V.Put(TextValue(#238#197#215#197#210#206#217#202#32#208#193#210#193#205#197#212#210#32#70#97#117#108#116#59#32#203#207#205#208));
        end;
        H.Call('StdIO.Show',[v31]);
        p69([]);
      end;
      function p73(const A: array of ICell): ICell; { VisSy }
      var
        v74: ICell;
        v75: ICell;
        tmp76: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v74:=A[0].V.Clone;
        v75:=A[1];
        tmp76 := v74.V.Clone;
        if Matches(tmp76,H.Lookup('fcScan.lpar'),nil) then begin
          v75.V.Put(TextValue(#39#40#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.rpar'),nil) then begin
          v75.V.Put(TextValue(#39#41#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.comma'),nil) then begin
          v75.V.Put(TextValue(#39#44#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.becomes'),nil) then begin
          v75.V.Put(TextValue(#39#61#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.plus'),nil) then begin
          v75.V.Put(TextValue(#39#43#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.minus'),nil) then begin
          v75.V.Put(TextValue(#39#45#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.slash'),nil) then begin
          v75.V.Put(TextValue(#39#47#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.times'),nil) then begin
          v75.V.Put(TextValue(#39#42#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.power'),nil) then begin
          v75.V.Put(TextValue(#39#42#42#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.cat'),nil) then begin
          v75.V.Put(TextValue(#39#47#47#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.col'),nil) then begin
          v75.V.Put(TextValue(#39#58#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.int'),nil) then begin
          v75.V.Put(TextValue(#39#73#78#84#69#71#69#82#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.real'),nil) then begin
          v75.V.Put(TextValue(#39#82#69#65#76#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.double'),nil) then begin
          v75.V.Put(TextValue(#39#68#79#85#66#76#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.complex'),nil) then begin
          v75.V.Put(TextValue(#39#67#79#77#80#76#69#88#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.log'),nil) then begin
          v75.V.Put(TextValue(#39#76#79#71#73#67#65#76#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.char'),nil) then begin
          v75.V.Put(TextValue(#39#67#72#65#82#65#67#84#69#82#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.subr'),nil) then begin
          v75.V.Put(TextValue(#39#83#85#66#82#79#85#84#73#78#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.func'),nil) then begin
          v75.V.Put(TextValue(#39#70#85#78#67#84#73#79#78#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.prog'),nil) then begin
          v75.V.Put(TextValue(#39#80#82#79#71#82#65#77#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.bdata'),nil) then begin
          v75.V.Put(TextValue(#39#66#76#79#67#75#32#68#65#84#65#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.entry'),nil) then begin
          v75.V.Put(TextValue(#39#69#78#84#82#89#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.impl'),nil) then begin
          v75.V.Put(TextValue(#39#73#77#80#76#73#67#73#84#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.comm'),nil) then begin
          v75.V.Put(TextValue(#39#67#79#77#77#79#78#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.data'),nil) then begin
          v75.V.Put(TextValue(#39#68#65#84#65#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.external'),nil) then begin
          v75.V.Put(TextValue(#39#69#88#84#69#82#78#65#76#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.equi'),nil) then begin
          v75.V.Put(TextValue(#39#69#81#85#73#86#65#76#69#78#67#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.param'),nil) then begin
          v75.V.Put(TextValue(#39#80#65#82#65#77#69#84#69#82#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.intr'),nil) then begin
          v75.V.Put(TextValue(#39#73#78#84#82#73#78#83#73#67#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.save'),nil) then begin
          v75.V.Put(TextValue(#39#83#65#86#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.dim'),nil) then begin
          v75.V.Put(TextValue(#39#68#73#77#69#78#83#73#79#78#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.call'),nil) then begin
          v75.V.Put(TextValue(#39#67#65#76#76#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.goto'),nil) then begin
          v75.V.Put(TextValue(#39#71#79#32#84#79#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.cont'),nil) then begin
          v75.V.Put(TextValue(#39#67#79#78#84#73#78#85#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.return'),nil) then begin
          v75.V.Put(TextValue(#39#82#69#84#85#82#78#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.stop'),nil) then begin
          v75.V.Put(TextValue(#39#83#84#79#80#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.rd'),nil) then begin
          v75.V.Put(TextValue(#39#82#69#65#68#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.wr'),nil) then begin
          v75.V.Put(TextValue(#39#87#82#73#84#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.pr'),nil) then begin
          v75.V.Put(TextValue(#39#80#82#73#78#84#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.asgn'),nil) then begin
          v75.V.Put(TextValue(#39#65#83#83#73#71#78#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.pause'),nil) then begin
          v75.V.Put(TextValue(#39#80#65#85#83#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.rewind'),nil) then begin
          v75.V.Put(TextValue(#39#82#69#87#73#78#68#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.backsp'),nil) then begin
          v75.V.Put(TextValue(#39#66#65#67#75#83#80#65#67#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.endfile'),nil) then begin
          v75.V.Put(TextValue(#39#69#78#68#70#73#76#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.open'),nil) then begin
          v75.V.Put(TextValue(#39#79#80#69#78#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.close'),nil) then begin
          v75.V.Put(TextValue(#39#67#76#79#83#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.then'),nil) then begin
          v75.V.Put(TextValue(#39#84#72#69#78#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.else'),nil) then begin
          v75.V.Put(TextValue(#39#69#76#83#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.elseif'),nil) then begin
          v75.V.Put(TextValue(#39#69#76#83#69#73#70#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.endif'),nil) then begin
          v75.V.Put(TextValue(#39#69#78#68#32#73#70#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.do'),nil) then begin
          v75.V.Put(TextValue(#39#68#79#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.if'),nil) then begin
          v75.V.Put(TextValue(#39#73#70#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.frmt'),nil) then begin
          v75.V.Put(TextValue(#39#70#79#82#77#65#84#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.end'),nil) then begin
          v75.V.Put(TextValue(#39#69#78#68#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.inquire'),nil) then begin
          v75.V.Put(TextValue(#39#73#78#81#85#73#82#69#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.to'),nil) then begin
          v75.V.Put(TextValue(#39#84#79#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.EOL'),nil) then begin
          v75.V.Put(TextValue(#39#69#79#76#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.lt'),nil) then begin
          v75.V.Put(TextValue(#39#46#76#84#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.le'),nil) then begin
          v75.V.Put(TextValue(#39#46#76#69#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.eq'),nil) then begin
          v75.V.Put(TextValue(#39#46#69#81#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.ne'),nil) then begin
          v75.V.Put(TextValue(#39#46#78#69#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.ge'),nil) then begin
          v75.V.Put(TextValue(#39#46#71#69#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.gt'),nil) then begin
          v75.V.Put(TextValue(#39#46#71#84#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.and'),nil) then begin
          v75.V.Put(TextValue(#39#46#65#78#68#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.or'),nil) then begin
          v75.V.Put(TextValue(#39#46#79#82#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.eqv'),nil) then begin
          v75.V.Put(TextValue(#39#46#69#81#86#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.neqv'),nil) then begin
          v75.V.Put(TextValue(#39#46#78#69#81#86#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.not'),nil) then begin
          v75.V.Put(TextValue(#39#46#78#79#84#46#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.invKW'),nil) then begin
          v75.V.Put(TextValue(#39#105#110#118#75#87#39));
        end else
        if Matches(tmp76,H.Lookup('fcScan.id'),nil) then begin
          H.Call('fcObj.IdStr',[H.Lookup('fcObj.idno'),v75]);
        end else
        if Matches(tmp76,H.Lookup('fcScan.const'),nil) then begin
          if ArcBinary('=',H.Lookup('fcScan.cType'),H.Lookup('fcScan.Int')).V.Truth then begin
            v75.V.Put(TextValue(#39#73#99#110#115#116#39));
          end
          else
          if ArcBinary('=',H.Lookup('fcScan.cType'),H.Lookup('fcScan.Real')).V.Truth then begin
            v75.V.Put(TextValue(#39#82#99#110#115#116#39));
          end
          else
          if ArcBinary('=',H.Lookup('fcScan.cType'),H.Lookup('fcScan.Double')).V.Truth then begin
            v75.V.Put(TextValue(#39#68#99#110#115#116#39));
          end
          else
          if ArcBinary('=',H.Lookup('fcScan.cType'),H.Lookup('fcScan.Complex')).V.Truth then begin
            v75.V.Put(TextValue(#39#120#99#110#115#116#39));
          end
          else
          if ArcBinary('=',H.Lookup('fcScan.cType'),H.Lookup('fcScan.Logic')).V.Truth then begin
            v75.V.Put(TextValue(#39#76#99#110#115#116#39));
          end
          else
          if ArcBinary('=',H.Lookup('fcScan.cType'),H.Lookup('fcScan.Char')).V.Truth then begin
            v75.V.Put(TextValue(#39#67#99#110#115#116#39));
          end
          else
          if ArcBinary('=',H.Lookup('fcScan.cType'),H.Lookup('fcScan.Holl')).V.Truth then begin
            v75.V.Put(TextValue(#39#72#99#110#115#116#39));
          end;
        end else
        begin
          H.Call('StdIO.WriteString',[TextValue(#32#254#212#207#45#212#207#32#206#197#32#212#207#32#215#32#86#105#115#83#121#32)]);
        end;
      end;
      function p77(const A: array of ICell): ICell; { Expected }
      var
        v78: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v78:=A[0].V.Clone;
        p40([ArcUnary('-',Num(2)),Builtin('ORD',[v78])]);
      end;
      function p79(const A: array of ICell): ICell; { msgExpected }
      var
        v80: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v80:=A[0].V.Clone;
        p73([v80,v21]);
        H.Call('StdIO.print',[TextValue(#207#214#201#196#193#204#211#209#32#211#201#205#215#207#204#32#37#115#92#110),v21]);
      end;
      function p81(const A: array of ICell): ICell; { ExpectedS }
      var
        v82: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v82:=A[0].V.Clone;
        H.Call('StdIO.print',[TextValue(#207#214#201#196#193#204#211#209#32#211#201#205#215#207#204#32#37#115#92#110),v82]);
      end;
      function p83(const A: array of ICell): ICell; { ShowErrors }
      var
        v84: ICell;
        v85: ICell;
        v86: ICell;
        v87: ICell;
        v88: ICell;
        v89: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v84:=Scalar('INTEGER');
        v85:=Scalar('INTEGER');
        v86:=Scalar('INTEGER');
        v87:=Scalar('INTEGER');
        v88:=Scalar('INTEGER');
        v89:=Scalar('INTEGER');
        v85.V.Put(ArcUnary('-',Num(1)));
        v87.V.Put(ArcUnary('-',Num(1)));
        v89.V.Put(Num(0));
        while ArcBinary('>',H.Lookup('fcScan.NoStmErr'),Num(0)).V.Truth do begin
          ExCheckpoint;
          v84.V.Put(v32.V.Item(v89.V.N));
          Builtin('INC',[v89]);
          v86.V.Put(v32.V.Item(v89.V.N));
          Builtin('INC',[v89]);
          v88.V.Put(v32.V.Item(v89.V.N));
          Builtin('INC',[v89]);
          Builtin('DEC',[H.Lookup('fcScan.NoStmErr')]);
          if v33.V.Truth then begin
            if ArcBinary('#',v86,v85).V.Truth then begin
              p44([v86]);
              v85.V.Put(v86);
              p47([]);
            end;
          end;
          if ArcBinary('=',v84,ArcUnary('-',Num(1))).V.Truth then begin
            p60([v88]);
          end
          else
          if ArcBinary('=',v84,ArcUnary('-',Num(2))).V.Truth then begin
            p79([H.Call('fcScan.Symbol',[v88])]);
          end
          else begin
            H.Lookup('fcObj.idno').V.Put(v84);
            if ArcBinary('>=',v88,Num(0)).V.Truth then begin
              p65([v88]);
            end
            else begin
              p54([ArcUnary('-',ArcBinary('+',v88,Num(1)))]);
            end;
          end;
        end;
        if ArcBinary('>=',H.Lookup('fcScan.ErrorCo'),v29).V.Truth then begin
          H.Call('StdIO.Show',[TextValue(#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42#42)]);
          H.Call('StdIO.Show',[TextValue(#32#243#204#201#219#203#207#205#32#205#206#207#199#207#32#207#219#201#194#207#203#46#32)]);
          Builtin('HALT',[]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v29:=Num(66);
      v30:=Num(5);
      v31:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v32:=ArcVector(Num(0),ArcBinary('-',ArcBinary('*',v30,Num(3)),Num(1)),Scalar('INTEGER'));
      v33:=Scalar('BOOLEAN');
      v34:=Scalar('INTEGER');
      v35:=Scalar('INTEGER');
      v36:=Scalar('INTEGER');
      v37:=Scalar('INTEGER');
    end;
    function p90(const A: array of ICell): ICell; { Digit? }
    var
      v91: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v91:=A[0].V.Clone;
      Exit(ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v91]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9))).V.Clone);
    end;
    function p92(const A: array of ICell): ICell; { Letter? }
    var
      v93: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v93:=A[0].V.Clone;
      Exit(Bool(Bool(Bool(Bool(ArcBinary('>=',Builtin('ORD',[v93]),Builtin('ORD',[TextValue(#65)])).V.Truth and ArcBinary('<=',Builtin('ORD',[v93]),Builtin('ORD',[TextValue(#90)])).V.Truth).V.Truth or Bool(ArcBinary('>=',Builtin('ORD',[v93]),Builtin('ORD',[TextValue(#97)])).V.Truth and ArcBinary('<=',Builtin('ORD',[v93]),Builtin('ORD',[TextValue(#122)])).V.Truth).V.Truth).V.Truth or Bool(ArcBinary('>=',Builtin('ORD',[v93]),Num(192)).V.Truth and ArcBinary('<=',Builtin('ORD',[v93]),Builtin('ORD',[TextValue(#254)])).V.Truth).V.Truth).V.Truth or Bool(ArcBinary('>=',Builtin('ORD',[v93]),Builtin('ORD',[TextValue(#192)])).V.Truth and ArcBinary('<=',Builtin('ORD',[v93]),Builtin('ORD',[TextValue(#222)])).V.Truth).V.Truth).V.Clone);
    end;
    function p94(const A: array of ICell): ICell; { Getch }
    begin
      Result:=nil;
      CheckCount(A,0);
      v6.V.Put(v4.V.Item(v5.V.N));
      Builtin('INC',[v5]);
      while ArcBinary('=',v6,Character(32)).V.Truth do begin
        ExCheckpoint;
        v6.V.Put(v4.V.Item(v5.V.N));
        Builtin('INC',[v5]);
      end;
    end;
    function p95(const A: array of ICell): ICell; { lookAhead }
    var
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v96:=A[0].V.Clone;
      v97:=Scalar('INTEGER');
      v98:=Scalar('INTEGER');
      v99:=Scalar('CHAR');
      v97.V.Put(v5);
      v98.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v99.V.Put(v4.V.Item(v97.V.N));
        Builtin('INC',[v97]);
        if Bool(ArcBinary('=',v99,v1).V.Truth or ArcBinary('<',v98,Num(0)).V.Truth).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        if Bool(ArcBinary('=',v99,v96).V.Truth and ArcBinary('=',v98,Num(0)).V.Truth).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        if ArcBinary('=',v99,TextValue(#40)).V.Truth then begin
          Builtin('INC',[v98]);
        end
        else
        if ArcBinary('=',v99,TextValue(#41)).V.Truth then begin
          Builtin('DEC',[v98]);
        end;
        if ArcBinary('=',v99,TextValue(#39)).V.Truth then begin
          while True do begin
            ExCheckpoint;
            v99.V.Put(v4.V.Item(v97.V.N));
            Builtin('INC',[v97]);
            if ArcBinary('=',v99,v1).V.Truth then begin
              Exit(Bool(False).V.Clone);
            end;
            if ArcBinary('=',v99,TextValue(#39)).V.Truth then begin
              v99.V.Put(v4.V.Item(v97.V.N));
              if ArcBinary('#',v99,TextValue(#39)).V.Truth then begin
                Break;
              end;
              Builtin('INC',[v97]);
            end;
          end;
          Builtin('DEC',[v97]);
        end;
      end;
    end;
    function p100(const A: array of ICell): ICell; { GetString }
    var
      v101: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v101:=Scalar('BOOLEAN');
      H.Lookup('fcScan.Slen').V.Put(Num(0));
      v101.V.Put(Bool(False));
      while True do begin
        ExCheckpoint;
        v6.V.Put(v4.V.Item(v5.V.N));
        Builtin('INC',[v5]);
        if ArcBinary('=',v6,v1).V.Truth then begin
          H.Call('fcScan.Error',[Num(1)]);
          H.Lookup('fcScan.Sval').V.Item(H.Lookup('fcScan.Slen').V.N).V.Put(v1);
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.const'));
          H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Char'));
          Exit;
        end;
        if ArcBinary('=',v6,TextValue(#39)).V.Truth then begin
          v6.V.Put(v4.V.Item(v5.V.N));
          if ArcBinary('#',v6,TextValue(#39)).V.Truth then begin
            Break;
          end;
          Builtin('INC',[v5]);
        end;
        H.Lookup('fcScan.Sval').V.Item(H.Lookup('fcScan.Slen').V.N).V.Put(v6);
        if ArcBinary('=',H.Lookup('fcScan.Slen'),H.Lookup('fcDefs.maxSlen')).V.Truth then begin
          if ArcUnary('NOT',v101).V.Truth then begin
            H.Call('fcScan.Error',[Num(20)]);
            v101.V.Put(Bool(True));
          end;
        end
        else begin
          Builtin('INC',[H.Lookup('fcScan.Slen')]);
        end;
      end;
      H.Lookup('fcScan.Sval').V.Item(H.Lookup('fcScan.Slen').V.N).V.Put(v1);
      H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.const'));
      H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Char'));
    end;
    function p102(const A: array of ICell): ICell; { GetHoll }
    var
      v103: ICell;
      v104: ICell;
      v105: ICell;
      tmp106: Integer;
      tmp107: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v103:=A[0].V.Clone;
      v104:=Scalar('INTEGER');
      v105:=Scalar('INTEGER');
      H.Lookup('fcScan.Slen').V.Put(Num(0));
      if ArcBinary('>',v103,H.Lookup('fcDefs.maxSlen')).V.Truth then begin
        H.Call('fcScan.Error',[Num(20)]);
        v104.V.Put(H.Lookup('fcDefs.maxSlen'));
      end
      else begin
        v104.V.Put(v103);
      end;
      v105.V.Put(Num(1));
      tmp106 := v104.V.N;
      tmp107 := Num(1).V.N;
      while InLoop(v105,tmp106,tmp107) do begin
        ExCheckpoint;
        v6.V.Put(v4.V.Item(v5.V.N));
        Builtin('INC',[v5]);
        if ArcBinary('=',v6,v1).V.Truth then begin
          v6.V.Put(Character(32));
          Builtin('DEC',[v5]);
        end;
        H.Lookup('fcScan.Sval').V.Item(H.Lookup('fcScan.Slen').V.N).V.Put(v6);
        Builtin('INC',[H.Lookup('fcScan.Slen')]);
        Advance(v105,tmp107);
      end;
      v105.V.Put(H.Lookup('fcScan.Slen'));
      while ArcBinary('#',ArcBinary('MOD',v105,Num(4)),Num(0)).V.Truth do begin
        ExCheckpoint;
        H.Lookup('fcScan.Sval').V.Item(v105.V.N).V.Put(Character(32));
        Builtin('INC',[v105]);
      end;
      H.Lookup('fcScan.Sval').V.Item(v105.V.N).V.Put(v1);
      H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.const'));
      H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Holl'));
    end;
    function p108(const A: array of ICell): ICell; { match }
    var
      v109: ICell;
      v110: ICell;
      v111: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v109:=A[0].V.Clone;
      v110:=Scalar('INTEGER');
      v111:=Scalar('INTEGER');
      v110.V.Put(v5);
      v111.V.Put(Num(0));
      while Bool(ArcBinary('=',v109.V.Item(v111.V.N),v6).V.Truth and ArcBinary('#',v6,v1).V.Truth).V.Truth do begin
        ExCheckpoint;
        p94([]);
        Builtin('INC',[v111]);
      end;
      if ArcBinary('#',v111,Builtin('HIGH',[v109])).V.Truth then begin
        v5.V.Put(v110);
        v6.V.Put(v4.V.Item(ArcBinary('-',v5,Num(1)).V.N));
        Exit(Bool(False).V.Clone);
      end
      else begin
        v11.V.Put(Bool(False));
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p112(const A: array of ICell): ICell; { GetKW }
    var
      tmp113: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.invKW'));
      tmp113 := v6.V.Clone;
      if Matches(tmp113,TextValue(#65),nil) then begin
        if p108([TextValue(#65#83#83#73#71#78)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.asgn'));
        end;
      end else
      if Matches(tmp113,TextValue(#66),nil) then begin
        if p108([TextValue(#66#65#67#75#83#80#65#67#69)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.backsp'));
        end;
      end else
      if Matches(tmp113,TextValue(#67),nil) then begin
        if p108([TextValue(#67#65#76#76)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.call'));
        end
        else
        if p108([TextValue(#67#76#79#83#69)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.close'));
        end
        else
        if p108([TextValue(#67#79#78#84#73#78#85#69)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.cont'));
        end;
      end else
      if Matches(tmp113,TextValue(#68),nil) then begin
        if p108([TextValue(#68#79)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.do'));
        end;
      end else
      if Matches(tmp113,TextValue(#69),nil) then begin
        if p108([TextValue(#69#76#83#69)]).V.Truth then begin
          if ArcBinary('=',v6,v1).V.Truth then begin
            H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.else'));
          end
          else
          if p108([TextValue(#73#70)]).V.Truth then begin
            H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.elseif'));
          end;
        end
        else
        if p108([TextValue(#69#78#68)]).V.Truth then begin
          if ArcBinary('=',v6,v1).V.Truth then begin
            H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.end'));
          end
          else
          if p108([TextValue(#73#70)]).V.Truth then begin
            H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.endif'));
          end
          else
          if p108([TextValue(#70#73#76#69)]).V.Truth then begin
            H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.endfile'));
          end;
        end
        else
        if p108([TextValue(#69#78#84#82#89)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.entry'));
        end;
      end else
      if Matches(tmp113,TextValue(#70),nil) then begin
        if p108([TextValue(#70#79#82#77#65#84)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.frmt'));
        end;
      end else
      if Matches(tmp113,TextValue(#71),nil) then begin
        if p108([TextValue(#71#79#84#79)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.goto'));
        end;
      end else
      if Matches(tmp113,TextValue(#73),nil) then begin
        if p108([TextValue(#73#70)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.if'));
        end
        else
        if p108([TextValue(#73#78#81#85#73#82#69)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.inquire'));
        end;
      end else
      if Matches(tmp113,TextValue(#79),nil) then begin
        if p108([TextValue(#79#80#69#78)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.open'));
        end;
      end else
      if Matches(tmp113,TextValue(#80),nil) then begin
        if p108([TextValue(#80#82#73#78#84)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.pr'));
        end
        else
        if p108([TextValue(#80#65#85#83#69)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.pause'));
        end;
      end else
      if Matches(tmp113,TextValue(#82),nil) then begin
        if p108([TextValue(#82#69#65#68)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.rd'));
        end
        else
        if p108([TextValue(#82#69#84#85#82#78)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.return'));
        end
        else
        if p108([TextValue(#82#69#87#73#78#68)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.rewind'));
        end;
      end else
      if Matches(tmp113,TextValue(#83),nil) then begin
        if p108([TextValue(#83#84#79#80)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.stop'));
        end;
      end else
      if Matches(tmp113,TextValue(#84),nil) then begin
        if p108([TextValue(#84#72#69#78)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.then'));
        end
        else
        if p108([TextValue(#84#79)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.to'));
        end;
      end else
      if Matches(tmp113,TextValue(#87),nil) then begin
        if p108([TextValue(#87#82#73#84#69)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.wr'));
        end;
      end else
      begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.invKW'));
        v11.V.Put(Bool(False));
      end;
    end;
    function p114(const A: array of ICell): ICell; { GetdclKW }
    var
      tmp115: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.invKW'));
      tmp115 := v6.V.Clone;
      if Matches(tmp115,TextValue(#66),nil) then begin
        if p108([TextValue(#66#76#79#67#75#68#65#84#65)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.bdata'));
        end;
      end else
      if Matches(tmp115,TextValue(#67),nil) then begin
        if p108([TextValue(#67#72#65#82#65#67#84#69#82)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.char'));
        end
        else
        if p108([TextValue(#67#79#77#77#79#78)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.comm'));
        end
        else
        if p108([TextValue(#67#79#77#80#76#69#88)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.complex'));
        end;
      end else
      if Matches(tmp115,TextValue(#68),nil) then begin
        if p108([TextValue(#68#73#77#69#78#83#73#79#78)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.dim'));
        end
        else
        if p108([TextValue(#68#65#84#65)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.data'));
        end
        else
        if p108([TextValue(#68#79#85#66#76#69#80#82#69#67#73#83#73#79#78)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.double'));
        end;
      end else
      if Matches(tmp115,TextValue(#69),nil) then begin
        if p108([TextValue(#69#88#84#69#82#78#65#76)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.external'));
        end
        else
        if p108([TextValue(#69#81#85#73#86#65#76#69#78#67#69)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.equi'));
        end
        else
        if p108([TextValue(#69#78#84#82#89)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.entry'));
        end;
      end else
      if Matches(tmp115,TextValue(#70),nil) then begin
        if p108([TextValue(#70#85#78#67#84#73#79#78)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.func'));
        end
        else
        if p108([TextValue(#70#79#82#77#65#84)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.frmt'));
        end;
      end else
      if Matches(tmp115,TextValue(#73),nil) then begin
        if p108([TextValue(#73#78#84#69#71#69#82)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.int'));
        end
        else
        if p108([TextValue(#73#77#80#76#73#67#73#84)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.impl'));
        end
        else
        if p108([TextValue(#73#78#84#82#73#78#83#73#67)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.intr'));
        end;
      end else
      if Matches(tmp115,TextValue(#76),nil) then begin
        if p108([TextValue(#76#79#71#73#67#65#76)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.log'));
        end;
      end else
      if Matches(tmp115,TextValue(#80),nil) then begin
        if p108([TextValue(#80#65#82#65#77#69#84#69#82)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.param'));
        end
        else
        if p108([TextValue(#80#82#79#71#82#65#77)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.prog'));
        end;
      end else
      if Matches(tmp115,TextValue(#82),nil) then begin
        if p108([TextValue(#82#69#65#76)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.real'));
        end;
      end else
      if Matches(tmp115,TextValue(#83),nil) then begin
        if p108([TextValue(#83#65#86#69)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.save'));
        end
        else
        if p108([TextValue(#83#85#66#82#79#85#84#73#78#69)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.subr'));
        end;
      end else
      begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.invKW'));
        v11.V.Put(Bool(False));
      end;
    end;
    function p116(const A: array of ICell): ICell; { Getop }
    var
      tmp117: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.invKW'));
      tmp117 := v6.V.Clone;
      if Matches(tmp117,TextValue(#65),nil) then begin
        if p108([TextValue(#65#78#68#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.and'));
        end;
      end else
      if Matches(tmp117,TextValue(#69),nil) then begin
        if p108([TextValue(#69#81#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.eq'));
        end
        else
        if p108([TextValue(#69#81#86#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.eqv'));
        end;
      end else
      if Matches(tmp117,TextValue(#70),nil) then begin
        if p108([TextValue(#70#65#76#83#69#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.const'));
          H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Logic'));
          H.Lookup('fcScan.Ival').V.Put(CastTo(Scalar('INTEGER'),Bool(False)));
        end;
      end else
      if Matches(tmp117,TextValue(#71),nil) then begin
        if p108([TextValue(#71#84#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.gt'));
        end
        else
        if p108([TextValue(#71#69#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.ge'));
        end;
      end else
      if Matches(tmp117,TextValue(#76),nil) then begin
        if p108([TextValue(#76#84#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.lt'));
        end
        else
        if p108([TextValue(#76#69#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.le'));
        end;
      end else
      if Matches(tmp117,TextValue(#78),nil) then begin
        if p108([TextValue(#78#69#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.ne'));
        end
        else
        if p108([TextValue(#78#79#84#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.not'));
        end
        else
        if p108([TextValue(#78#69#81#86#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.neqv'));
        end;
      end else
      if Matches(tmp117,TextValue(#79),nil) then begin
        if p108([TextValue(#79#82#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.or'));
        end;
      end else
      if Matches(tmp117,TextValue(#84),nil) then begin
        if p108([TextValue(#84#82#85#69#46)]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.const'));
          H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Logic'));
          H.Lookup('fcScan.Ival').V.Put(CastTo(Scalar('INTEGER'),Bool(True)));
        end;
      end else
      begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.invKW'));
        v11.V.Put(Bool(False));
      end;
    end;
    function p118(const A: array of ICell): ICell; { GetPosKW }
    var
      v119: ICell;
      tmp120: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v119:=A[0];
      if v11.V.Truth then begin
        p94([]);
      end
      else begin
        v11.V.Put(Bool(True));
      end;
      if ArcBinary('=',v6,TextValue(#41)).V.Truth then begin
        v119.V.Put(H.Lookup('fcScan.Rpar'));
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.rpar'));
        if H.Call('fcScan.KeyON',[TextValue(#108)]).V.Truth then begin
          if ArcBinary('#',H.Lookup('fcScan.sy'),H.Lookup('fcScan.invKW')).V.Truth then begin
            H.Call('fcBugs.AddStr',[TextValue(#41)]);
          end;
        end;
        Exit;
      end;
      v119.V.Put(H.Lookup('fcScan.invPkw'));
      tmp120 := v6.V.Clone;
      if Matches(tmp120,TextValue(#65),nil) then begin
        if p108([TextValue(#65#67#67#69#83#83#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.access'));
        end;
      end else
      if Matches(tmp120,TextValue(#66),nil) then begin
        if p108([TextValue(#66#76#65#78#75#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.blank'));
        end;
      end else
      if Matches(tmp120,TextValue(#68),nil) then begin
        if p108([TextValue(#68#73#82#69#67#84#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.direct'));
        end;
      end else
      if Matches(tmp120,TextValue(#69),nil) then begin
        if p108([TextValue(#69#82#82#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.err'));
        end
        else
        if p108([TextValue(#69#78#68#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.lend'));
        end
        else
        if p108([TextValue(#69#88#73#83#84#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.exist'));
        end;
      end else
      if Matches(tmp120,TextValue(#70),nil) then begin
        if p108([TextValue(#70#79#82#77#65#84#84#69#68#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.formatted'));
        end
        else
        if p108([TextValue(#70#79#82#77#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.form'));
        end
        else
        if p108([TextValue(#70#73#76#69#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.file'));
        end
        else
        if p108([TextValue(#70#77#84#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.fmt'));
        end;
      end else
      if Matches(tmp120,TextValue(#73),nil) then begin
        if p108([TextValue(#73#79#83#84#65#84#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.iostat'));
        end;
      end else
      if Matches(tmp120,TextValue(#78),nil) then begin
        if p108([TextValue(#78#65#77#69#68#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.named'));
        end
        else
        if p108([TextValue(#78#69#88#84#82#69#67#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.nextrec'));
        end
        else
        if p108([TextValue(#78#85#77#66#69#82#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.number'));
        end
        else
        if p108([TextValue(#78#65#77#69#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.name'));
        end;
      end else
      if Matches(tmp120,TextValue(#79),nil) then begin
        if p108([TextValue(#79#80#69#78#69#68#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.opened'));
        end;
      end else
      if Matches(tmp120,TextValue(#82),nil) then begin
        if p108([TextValue(#82#69#67#76#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.recl'));
        end
        else
        if p108([TextValue(#82#69#67#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.rec'));
        end;
      end else
      if Matches(tmp120,TextValue(#83),nil) then begin
        if p108([TextValue(#83#69#81#85#69#78#84#73#65#76#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.sequential'));
        end
        else
        if p108([TextValue(#83#84#65#84#85#83#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.status'));
        end;
      end else
      if Matches(tmp120,TextValue(#85),nil) then begin
        if p108([TextValue(#85#78#70#79#82#77#65#84#84#69#68#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.unformatted'));
        end
        else
        if p108([TextValue(#85#78#73#84#61)]).V.Truth then begin
          v119.V.Put(H.Lookup('fcScan.unit'));
        end;
      end else
      begin
        v119.V.Put(H.Lookup('fcScan.invPkw'));
        v11.V.Put(Bool(False));
      end;
      if H.Call('fcScan.KeyON',[TextValue(#108)]).V.Truth then begin
        if ArcBinary('#',v119,H.Lookup('fcScan.invPkw')).V.Truth then begin
          H.Call('fcBugs.VisPosKW',[v119,v21]);
          H.Call('fcBugs.AddStr',[v21]);
        end;
      end;
    end;
    function p121(const A: array of ICell): ICell; { GetIdent }
    var
      v122: ICell;
      v123: ICell;
      tmp124: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v122:=Scalar('INTEGER');
      v123:=Scalar('INTEGER');
      tmp124 := v17.V.Clone;
      if Matches(tmp124,H.Lookup('fcScan.kw'),nil) then begin
        p112([]);
      end else
      if Matches(tmp124,H.Lookup('fcScan.ass'),nil) then begin
        H.Lookup('fcObj.Ident').V.Item(Num(0).V.N).V.Put(v6);
        v122.V.Put(Num(1));
        p94([]);
        while Bool(CastTo(Scalar('BOOLEAN'),v19.V.Item(v6.V.N)).V.Truth or CastTo(Scalar('BOOLEAN'),v18.V.Item(v6.V.N)).V.Truth).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('>',v122,Num(15)).V.Truth then begin
            v122.V.Put(Num(15));
          end;
          H.Lookup('fcObj.Ident').V.Item(v122.V.N).V.Put(v6);
          Builtin('INC',[v122]);
          p94([]);
        end;
        if ArcBinary('>',v122,Num(15)).V.Truth then begin
          H.Lookup('fcObj.Ident').V.Item(Num(15).V.N).V.Put(v1);
          H.Call('fcScan.Warning',[Num(0)]);
        end
        else begin
          H.Lookup('fcObj.Ident').V.Item(v122.V.N).V.Put(v1);
        end;
        v11.V.Put(Bool(False));
        H.Lookup('fcObj.idno').V.Put(H.Call('fcObj.StrId',[H.Lookup('fcObj.Ident')]));
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.id'));
      end else
      if Matches(tmp124,H.Lookup('fcScan.dcl'),nil) then begin
        p114([]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p125(const A: array of ICell): ICell; { Fraction }
    var
      v126: ICell;
      v127: ICell;
      v128: ICell;
      v129: ICell;
      v130: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v126:=A[0].V.Clone;
      v127:=Scalar('REAL');
      v128:=Scalar('REAL');
      v129:=Scalar('INTEGER');
      v130:=Scalar('INTEGER');
      if ArcBinary('=',v6,TextValue(#46)).V.Truth then begin
        p94([]);
      end;
      H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Real'));
      H.Lookup('fcScan.Ival').V.Put(CastTo(Scalar('INTEGER'),ArcReal(1.0)));
      v127.V.Put(H.Call('fcScan.FLOAT',[v126]));
      v128.V.Put(ArcReal(1.0));
      while ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v6]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9))).V.Truth do begin
        ExCheckpoint;
        v128.V.Put(ArcBinary('/',v128,ArcReal(10.0)));
        if ArcBinary('>=',v128,v3).V.Truth then begin
          v127.V.Put(ArcBinary('+',v127,ArcBinary('*',H.Call('fcScan.FLOAT',[ArcBinary('-',Builtin('ORD',[v6]),Builtin('ORD',[TextValue(#48)]))]),v128)));
        end
        else begin
          H.Call('fcScan.Error',[Num(61)]);
        end;
        p94([]);
      end;
      if ArcBinary('=',v6,TextValue(#68)).V.Truth then begin
        H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Double'));
        v6.V.Put(TextValue(#69));
      end;
      if ArcBinary('=',Builtin('CAP',[v6]),TextValue(#69)).V.Truth then begin
        p94([]);
        v130.V.Put(ArcUnary('+',Num(1)));
        if ArcBinary('=',v6,TextValue(#45)).V.Truth then begin
          v130.V.Put(ArcUnary('-',Num(1)));
          p94([]);
        end
        else
        if ArcBinary('=',v6,TextValue(#43)).V.Truth then begin
          p94([]);
        end;
        v129.V.Put(Num(0));
        if ArcUnary('NOT',ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v6]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9)))).V.Truth then begin
          H.Call('fcScan.Error',[Num(62)]);
          Exit;
        end;
        while ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v6]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9))).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('<',v129,Num(255)).V.Truth then begin
            v129.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v129,Num(10)),Builtin('ORD',[v6])),Builtin('ORD',[TextValue(#48)])));
          end;
          p94([]);
        end;
        if ArcBinary('>',v129,Num(40)).V.Truth then begin
          H.Call('fcScan.Error',[Num(61)]);
          Exit;
        end;
        while ArcBinary('>',v129,Num(0)).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('>',v130,Num(0)).V.Truth then begin
            if ArcBinary('>',v127,ArcBinary('/',v2,ArcReal(10.0))).V.Truth then begin
              H.Call('fcScan.Error',[Num(61)]);
              Exit;
            end;
            v127.V.Put(ArcBinary('*',v127,ArcReal(10.0)));
          end
          else begin
            if ArcBinary('<',v127,v3).V.Truth then begin
              H.Call('fcScan.Error',[Num(61)]);
              Exit;
            end;
            v127.V.Put(ArcBinary('/',v127,ArcReal(10.0)));
          end;
          Builtin('DEC',[v129]);
        end;
      end;
      H.Lookup('fcScan.Ival').V.Put(CastTo(Scalar('INTEGER'),v127));
      H.Lookup('fcScan.Rval').V.Put(v127);
      v11.V.Put(Bool(False));
    end;
    function p131(const A: array of ICell): ICell; { GetNumber }
    var
      v132: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v132:=Scalar('INTEGER');
      H.Lookup('fcScan.Ival').V.Put(Num(0));
      while CastTo(Scalar('BOOLEAN'),v19.V.Item(v6.V.N)).V.Truth do begin
        ExCheckpoint;
        v132.V.Put(ArcBinary('-',Builtin('ORD',[v6]),Builtin('ORD',[TextValue(#48)])));
        if ArcBinary('>=',H.Lookup('fcScan.Ival'),ArcBinary('DIV',ArcBinary('-',Builtin('MAX',[Scalar('INTEGER')]),v132),Num(10))).V.Truth then begin
          H.Call('fcScan.Error',[Num(61)]);
        end
        else begin
          H.Lookup('fcScan.Ival').V.Put(ArcBinary('+',ArcBinary('*',H.Lookup('fcScan.Ival'),Num(10)),v132));
        end;
        p94([]);
      end;
      H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.const'));
      H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Int'));
      v11.V.Put(Bool(False));
    end;
    function p133(const A: array of ICell): ICell; { GetConst }
    var
      v134: ICell;
      v135: ICell;
      v136: ICell;
      v137: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v134:=Scalar('INTEGER');
      v135:=Scalar('INTEGER');
      v136:=Scalar('BOOLEAN');
      v137:=Scalar('BOOLEAN');
      H.Lookup('fcScan.Ival').V.Put(Num(0));
      while CastTo(Scalar('BOOLEAN'),v19.V.Item(v6.V.N)).V.Truth do begin
        ExCheckpoint;
        v134.V.Put(ArcBinary('-',Builtin('ORD',[v6]),Builtin('ORD',[TextValue(#48)])));
        if ArcBinary('>=',H.Lookup('fcScan.Ival'),ArcBinary('DIV',ArcBinary('-',Builtin('MAX',[Scalar('INTEGER')]),v134),Num(10))).V.Truth then begin
          H.Call('fcScan.Error',[Num(61)]);
        end
        else begin
          H.Lookup('fcScan.Ival').V.Put(ArcBinary('+',ArcBinary('*',H.Lookup('fcScan.Ival'),Num(10)),v134));
        end;
        p94([]);
      end;
      H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.const'));
      H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Int'));
      if Bool(ArcBinary('=',v6,TextValue(#69)).V.Truth or ArcBinary('=',v6,TextValue(#68)).V.Truth).V.Truth then begin
        p125([H.Lookup('fcScan.Ival')]);
      end
      else
      if ArcBinary('=',v6,TextValue(#72)).V.Truth then begin
        p102([H.Lookup('fcScan.Ival')]);
      end
      else
      if ArcBinary('=',v6,TextValue(#46)).V.Truth then begin
        v135.V.Put(v5);
        v137.V.Put(v11);
        v136.V.Put(Bool(False));
        p94([]);
        if ArcUnary('NOT',CastTo(Scalar('BOOLEAN'),v18.V.Item(v6.V.N))).V.Truth then begin
          v136.V.Put(Bool(True));
        end
        else
        if ArcBinary('=',v6,TextValue(#69)).V.Truth then begin
          p94([]);
          if ArcBinary('#',v6,TextValue(#81)).V.Truth then begin
            v136.V.Put(Bool(True));
          end;
        end
        else
        if ArcBinary('=',v6,TextValue(#68)).V.Truth then begin
          v136.V.Put(Bool(True));
        end;
        v5.V.Put(v135);
        v6.V.Put(v4.V.Item(ArcBinary('-',v5,Num(1)).V.N));
        v11.V.Put(v137);
        if v136.V.Truth then begin
          p125([H.Lookup('fcScan.Ival')]);
        end
        else begin
          v11.V.Put(Bool(False));
        end;
      end
      else begin
        v11.V.Put(Bool(False));
      end;
    end;
    function p138(const A: array of ICell): ICell; { GetSy }
    var
      v139: ICell;
      v140: ICell;
      tmp141: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v139:=H.NewValue('fcObj.Idname');
      v140:=Scalar('INTEGER');
      if v11.V.Truth then begin
        p94([]);
      end
      else begin
        v11.V.Put(Bool(True));
      end;
      tmp141 := v6.V.Clone;
      if Matches(tmp141,v1,nil) then begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.EOL'));
        v11.V.Put(Bool(False));
      end else
      if Matches(tmp141,TextValue(#40),nil) then begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.lpar'));
      end else
      if Matches(tmp141,TextValue(#44),nil) then begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.comma'));
      end else
      if Matches(tmp141,TextValue(#43),nil) then begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.plus'));
      end else
      if Matches(tmp141,TextValue(#47),nil) then begin
        p94([]);
        if ArcBinary('=',v6,TextValue(#47)).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.cat'));
        end
        else begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.slash'));
          v11.V.Put(Bool(False));
        end;
      end else
      if Matches(tmp141,TextValue(#41),nil) then begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.rpar'));
      end else
      if Matches(tmp141,TextValue(#45),nil) then begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.minus'));
      end else
      if Matches(tmp141,TextValue(#58),nil) then begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.col'));
      end else
      if Matches(tmp141,TextValue(#61),nil) then begin
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.becomes'));
      end else
      if Matches(tmp141,TextValue(#39),nil) then begin
        p100([]);
      end else
      if Matches(tmp141,TextValue(#48),TextValue(#57)) then begin
        p133([]);
      end else
      if Matches(tmp141,TextValue(#46),nil) then begin
        p94([]);
        if p90([v6]).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.const'));
          p125([Num(0)]);
        end
        else begin
          p116([]);
        end;
      end else
      if Matches(tmp141,TextValue(#42),nil) then begin
        p94([]);
        if ArcBinary('=',v6,TextValue(#42)).V.Truth then begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.power'));
        end
        else begin
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.times'));
          v11.V.Put(Bool(False));
        end;
      end else
      begin
        if ArcUnary('NOT',CastTo(Scalar('BOOLEAN'),v18.V.Item(v6.V.N))).V.Truth then begin
          H.Call('fcScan.Error',[Num(3)]);
          H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.invKW'));
          Exit;
        end
        else begin
          p121([]);
        end;
      end;
      if H.Call('fcScan.KeyON',[TextValue(#108)]).V.Truth then begin
        if ArcBinary('#',H.Lookup('fcScan.sy'),H.Lookup('fcScan.invKW')).V.Truth then begin
          H.Call('fcScan.VisSy',[H.Lookup('fcScan.sy'),v21]);
          H.Call('fcBugs.AddStr',[v21]);
        end;
      end;
    end;
    function p142(const A: array of ICell): ICell; { Getfsym }
    var
      tmp143: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      if v11.V.Truth then begin
        p94([]);
      end
      else begin
        v11.V.Put(Bool(True));
      end;
      tmp143 := v6.V.Clone;
      if Matches(tmp143,v1,nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.invd'));
        v11.V.Put(Bool(False));
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.EOL'));
      end else
      if Matches(tmp143,TextValue(#40),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dlpar'));
      end else
      if Matches(tmp143,TextValue(#44),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dcomma'));
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.comma'));
      end else
      if Matches(tmp143,TextValue(#43),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dplus'));
      end else
      if Matches(tmp143,TextValue(#47),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dslash'));
      end else
      if Matches(tmp143,TextValue(#41),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.drpar'));
        H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.rpar'));
      end else
      if Matches(tmp143,TextValue(#45),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dminus'));
      end else
      if Matches(tmp143,TextValue(#58),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dcolon'));
      end else
      if Matches(tmp143,TextValue(#39),nil) then begin
        p100([]);
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dstring'));
      end else
      if Matches(tmp143,TextValue(#48),TextValue(#57)) then begin
        p131([]);
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dnum'));
        if ArcBinary('>',H.Lookup('fcScan.Ival'),Num(255)).V.Truth then begin
          H.Call('fcScan.Error',[Num(11)]);
        end;
      end else
      if Matches(tmp143,TextValue(#46),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dot'));
      end else
      if Matches(tmp143,TextValue(#65),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dA'));
      end else
      if Matches(tmp143,TextValue(#73),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dI'));
      end else
      if Matches(tmp143,TextValue(#70),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dF'));
      end else
      if Matches(tmp143,TextValue(#69),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dE'));
      end else
      if Matches(tmp143,TextValue(#71),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dG'));
      end else
      if Matches(tmp143,TextValue(#68),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dD'));
      end else
      if Matches(tmp143,TextValue(#76),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dL'));
      end else
      if Matches(tmp143,TextValue(#88),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dX'));
      end else
      if Matches(tmp143,TextValue(#80),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dP'));
      end else
      if Matches(tmp143,TextValue(#72),nil) then begin
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dH'));
      end else
      if Matches(tmp143,TextValue(#84),nil) then begin
        if ArcBinary('=',v4.V.Item(v5.V.N),TextValue(#76)).V.Truth then begin
          H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dTL'));
          v6.V.Put(v4.V.Item(v5.V.N));
          Builtin('INC',[v5]);
        end
        else
        if ArcBinary('=',v4.V.Item(v5.V.N),TextValue(#82)).V.Truth then begin
          H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dTR'));
          v6.V.Put(v4.V.Item(v5.V.N));
          Builtin('INC',[v5]);
        end
        else begin
          H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dT'));
        end;
      end else
      if Matches(tmp143,TextValue(#83),nil) then begin
        if ArcBinary('=',v4.V.Item(v5.V.N),TextValue(#80)).V.Truth then begin
          H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dSP'));
          v6.V.Put(v4.V.Item(v5.V.N));
          Builtin('INC',[v5]);
        end
        else
        if ArcBinary('=',v4.V.Item(v5.V.N),TextValue(#83)).V.Truth then begin
          H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dSS'));
          v6.V.Put(v4.V.Item(v5.V.N));
          Builtin('INC',[v5]);
        end
        else begin
          H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dS'));
        end;
      end else
      if Matches(tmp143,TextValue(#66),nil) then begin
        if ArcBinary('=',v4.V.Item(v5.V.N),TextValue(#78)).V.Truth then begin
          H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dBN'));
          v6.V.Put(v4.V.Item(v5.V.N));
          Builtin('INC',[v5]);
        end
        else
        if ArcBinary('=',v4.V.Item(v5.V.N),TextValue(#90)).V.Truth then begin
          H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.dBZ'));
          v6.V.Put(v4.V.Item(v5.V.N));
          Builtin('INC',[v5]);
        end
        else begin
          H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.invd'));
        end;
      end else
      begin
        H.Call('fcScan.Error',[Num(0)]);
        H.Lookup('fcScan.fsym').V.Put(H.Lookup('fcScan.invd'));
        v11.V.Put(Bool(False));
      end;
      if H.Call('fcScan.KeyON',[TextValue(#108)]).V.Truth then begin
        if ArcBinary('#',H.Lookup('fcScan.fsym'),H.Lookup('fcScan.invd')).V.Truth then begin
          H.Call('fcBugs.Visfsym',[H.Lookup('fcScan.fsym'),v21]);
          H.Call('fcBugs.AddStr',[v21]);
        end;
      end;
    end;
    function p144(const A: array of ICell): ICell; { GetLetter }
    var
      v145: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v145:=A[0];
      if v11.V.Truth then begin
        p94([]);
      end
      else begin
        v11.V.Put(Bool(True));
      end;
      if CastTo(Scalar('BOOLEAN'),v18.V.Item(v6.V.N)).V.Truth then begin
        v145.V.Put(v6);
        Exit(Bool(True).V.Clone);
      end
      else begin
        H.Call('fcScan.Error',[Num(3)]);
        Exit(Bool(False).V.Clone);
      end;
    end;
    function p146(const A: array of ICell): ICell; { MarkPos }
    begin
      Result:=nil;
      CheckCount(A,0);
      v9.V.Put(v5);
      v12.V.Put(v11);
    end;
    function p147(const A: array of ICell): ICell; { BackUp }
    begin
      Result:=nil;
      CheckCount(A,0);
      v5.V.Put(v9);
      v6.V.Put(v4.V.Item(ArcBinary('-',v5,Num(1)).V.N));
      v11.V.Put(v12);
    end;
    function p148(const A: array of ICell): ICell; { MarkPos1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v10.V.Put(v5);
      v13.V.Put(v11);
    end;
    function p149(const A: array of ICell): ICell; { BackUp1 }
    begin
      Result:=nil;
      CheckCount(A,0);
      v5.V.Put(v10);
      v6.V.Put(v4.V.Item(ArcBinary('-',v5,Num(1)).V.N));
      v11.V.Put(v13);
    end;
    function p150(const A: array of ICell): ICell; { SkipTo }
    var
      v151: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v151:=A[0].V.Clone;
      while Bool(ArcBinary('#',H.Lookup('fcScan.sy'),v151).V.Truth and ArcBinary('#',H.Lookup('fcScan.sy'),H.Lookup('fcScan.EOL')).V.Truth).V.Truth do begin
        ExCheckpoint;
        p138([]);
      end;
    end;
    function p152(const A: array of ICell): ICell; { GetSnumber }
    var
      v153: ICell;
      v154: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v153:=A[0];
      v154:=Scalar('BOOLEAN');
      p138([]);
      v154.V.Put(Bool(False));
      if ArcBinary('=',H.Lookup('fcScan.sy'),H.Lookup('fcScan.minus')).V.Truth then begin
        v154.V.Put(Bool(True));
        p138([]);
      end
      else
      if ArcBinary('=',H.Lookup('fcScan.sy'),H.Lookup('fcScan.plus')).V.Truth then begin
        p138([]);
      end;
      if ArcBinary('#',H.Lookup('fcScan.sy'),H.Lookup('fcScan.const')).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('=',H.Lookup('fcScan.cType'),H.Lookup('fcScan.Real')).V.Truth then begin
        if v154.V.Truth then begin
          v153.V.Put(ArcUnary('-',H.Lookup('fcScan.Rval')));
        end
        else begin
          v153.V.Put(H.Lookup('fcScan.Rval'));
        end;
        Exit(Bool(False).V.Clone);
      end
      else
      if ArcBinary('=',H.Lookup('fcScan.cType'),H.Lookup('fcScan.Int')).V.Truth then begin
        v153.V.Put(H.Call('fcScan.FLOAT',[H.Lookup('fcScan.Ival')]));
        if v154.V.Truth then begin
          v153.V.Put(ArcUnary('-',v153));
        end;
        Exit(Bool(False).V.Clone);
      end
      else begin
        Exit(Bool(True).V.Clone);
      end;
    end;
    function p155(const A: array of ICell): ICell; { CxConst }
    var
      v156: ICell;
      v157: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v156:=Scalar('REAL');
      v157:=Scalar('REAL');
      p148([]);
      if p152([v156]).V.Truth then begin
        p149([]);
        Exit(Bool(False).V.Clone);
      end;
      p138([]);
      if ArcBinary('#',H.Lookup('fcScan.sy'),H.Lookup('fcScan.comma')).V.Truth then begin
        p149([]);
        Exit(Bool(False).V.Clone);
      end;
      if p152([v157]).V.Truth then begin
        p149([]);
        Exit(Bool(False).V.Clone);
      end;
      p138([]);
      if ArcBinary('#',H.Lookup('fcScan.sy'),H.Lookup('fcScan.rpar')).V.Truth then begin
        H.Call('fcScan.Expected',[H.Lookup('fcScan.rpar')]);
      end;
      H.Lookup('fcScan.Rval').V.Put(v156);
      H.Lookup('fcScan.Ival').V.Put(CastTo(Scalar('WORD'),v157));
      H.Lookup('fcScan.cType').V.Put(H.Lookup('fcScan.Complex'));
      H.Lookup('fcScan.sy').V.Put(H.Lookup('fcScan.const'));
      Exit(Bool(True).V.Clone);
    end;
    function p161(const A: array of ICell): ICell; { KeyON }
    var
      v162: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v162:=A[0].V.Clone;
      if Bool(ArcBinary('<',v162,TextValue(#97)).V.Truth or ArcBinary('>',v162,TextValue(#122)).V.Truth).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end
      else begin
        Exit(ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v162]),Builtin('ORD',[TextValue(#97)])),v20).V.Clone);
      end;
    end;
    function p163(const A: array of ICell): ICell; { SetKey }
    var
      v164: ICell;
      v165: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v164:=A[0].V.Clone;
      v165:=A[1].V.Clone;
      if Bool(ArcBinary('<',v164,TextValue(#97)).V.Truth or ArcBinary('>',v164,TextValue(#122)).V.Truth).V.Truth then begin
        Exit;
      end
      else begin
        if v165.V.Truth then begin
          Builtin('INCL',[v20,ArcBinary('-',Builtin('ORD',[v164]),Builtin('ORD',[TextValue(#97)]))]);
        end
        else begin
          Builtin('EXCL',[v20,ArcBinary('-',Builtin('ORD',[v164]),Builtin('ORD',[TextValue(#97)]))]);
        end;
      end;
    end;
    function p166(const A: array of ICell): ICell; { ONKeys }
    begin
      Result:=nil;
      CheckCount(A,0);
      v20.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(25)));
    end;
    function p167(const A: array of ICell): ICell; { OFFKeys }
    begin
      Result:=nil;
      CheckCount(A,0);
      v20.V.Put(Scalar('BITSET'));
      H.Call('fcBugs.OutStr',[]);
    end;
    function p168(const A: array of ICell): ICell; { ParsKeys }
    var
      v169: ICell;
      v170: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v169:=Scalar('INTEGER');
      v170:=Scalar('BOOLEAN');
      v169.V.Put(Num(1));
      v6.V.Put(v158.V.Item(v169.V.N));
      if ArcBinary('=',v6,TextValue(#78)).V.Truth then begin
        v170.V.Put(Bool(True));
      end
      else
      if ArcBinary('=',v6,TextValue(#70)).V.Truth then begin
        v170.V.Put(Bool(False));
        v169.V.Put(Num(2));
      end
      else begin
        Exit;
      end;
      Builtin('INC',[v169]);
      v6.V.Put(v158.V.Item(v169.V.N));
      Builtin('INC',[v169]);
      while ArcBinary('=',v6,Character(32)).V.Truth do begin
        ExCheckpoint;
        v6.V.Put(v158.V.Item(v169.V.N));
        Builtin('INC',[v169]);
      end;
      if ArcBinary('=',v6,Character(0)).V.Truth then begin
        if v170.V.Truth then begin
          p166([]);
        end
        else begin
          p167([]);
        end;
        Exit;
      end;
      while CastTo(Scalar('BOOLEAN'),v18.V.Item(v6.V.N)).V.Truth do begin
        ExCheckpoint;
        p163([v6,v170]);
        v6.V.Put(v158.V.Item(v169.V.N));
        Builtin('INC',[v169]);
        while ArcBinary('=',v6,Character(32)).V.Truth do begin
          ExCheckpoint;
          v6.V.Put(v158.V.Item(v169.V.N));
          Builtin('INC',[v169]);
        end;
      end;
    end;
    function p171(const A: array of ICell): ICell; { ContinueString? }
    var
      v172: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v172:=Scalar('INTEGER');
      v159.V.Put(H.Call('StdIO.GetS',[v8,v158]));
      Builtin('INC',[v14]);
      if ArcBinary('=',v159,Num(0)).V.Truth then begin
        v160.V.Put(Bool(True));
        p26([]);
        Exit(Bool(False).V.Clone);
      end;
      v6.V.Put(v158.V.Item(Num(0).V.N));
      v172.V.Put(Num(0));
      if Bool(Bool(ArcBinary('=',v6,TextValue(#67)).V.Truth or ArcBinary('=',v6,v1).V.Truth).V.Truth or ArcBinary('=',v6,TextValue(#42)).V.Truth).V.Truth then begin
        Exit(p171([]).V.Clone);
      end;
      if ArcBinary('=',v6,TextValue(#79)).V.Truth then begin
        p168([]);
        Exit(p171([]).V.Clone);
      end;
      while ArcBinary('=',v6,Character(32)).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v172]);
        v6.V.Put(v158.V.Item(v172.V.N));
      end;
      if ArcBinary('#',v172,Num(5)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end
      else
      if ArcBinary('=',v6,TextValue(#48)).V.Truth then begin
        H.Call('fcScan.Error',[Num(43)]);
      end;
      Exit(Bool(True).V.Clone);
    end;
    function p173(const A: array of ICell): ICell; { GetFStr }
    var
      v174: ICell;
      v175: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v174:=Scalar('INTEGER');
      v175:=Scalar('INTEGER');
      v175.V.Put(Num(0));
      p22([Builtin('ADR',[v4]),Builtin('ADR',[v158]),ArcBinary('DIV',ArcBinary('+',v159,Num(3)),Num(4))]);
      v5.V.Put(ArcBinary('-',v159,Num(1)));
      v15.V.Item(Num(0).V.N).V.Field('no').V.Put(v14);
      v15.V.Item(Num(0).V.N).V.Field('pos').V.Put(v5);
      v16.V.Put(Num(0));
      while p171([]).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v16]);
        if ArcBinary('>',v16,Num(19)).V.Truth then begin
          v175.V.Put(Num(10));
          v16.V.Put(Num(19));
        end;
        v15.V.Item(v16.V.N).V.Field('no').V.Put(v14);
        v174.V.Put(Num(6));
        v6.V.Put(v158.V.Item(Num(6).V.N));
        while ArcBinary('#',v6,v1).V.Truth do begin
          ExCheckpoint;
          v4.V.Item(v5.V.N).V.Put(v6);
          Builtin('INC',[v174]);
          v6.V.Put(v158.V.Item(v174.V.N));
          Builtin('INC',[v5]);
          if ArcBinary('>',v5,H.Lookup('fcDefs.InSize')).V.Truth then begin
            v175.V.Put(Num(65));
            Builtin('DEC',[v5]);
          end;
        end;
        v4.V.Item(v5.V.N).V.Put(v1);
        v15.V.Item(v16.V.N).V.Field('pos').V.Put(v5);
      end;
      if ArcBinary('#',v175,Num(0)).V.Truth then begin
        H.Call('fcScan.Error',[v175]);
      end;
    end;
    function p176(const A: array of ICell): ICell; { NewLine }
    var
      v177: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v177:=Scalar('INTEGER');
      if ArcBinary('#',H.Lookup('fcScan.NoStmErr'),Num(0)).V.Truth then begin
        H.Call('fcScan.ShowErrors',[]);
      end;
      if H.Lookup('fcScan.BuffIsEmpty').V.Truth then begin
        H.Call('fcScan.Fault',[Num(12)]);
      end;
      p173([]);
      H.Lookup('fcScan.BuffIsEmpty').V.Put(v160);
      v177.V.Put(Num(0));
      v5.V.Put(Num(0));
      p94([]);
      if ArcBinary('<',v5,Num(6)).V.Truth then begin
        while Bool(CastTo(Scalar('BOOLEAN'),v19.V.Item(v6.V.N)).V.Truth and ArcBinary('<',v5,Num(6)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v177.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v177,Num(10)),Builtin('ORD',[v6])),Builtin('ORD',[TextValue(#48)])));
          v6.V.Put(v4.V.Item(v5.V.N));
          Builtin('INC',[v5]);
        end;
        if ArcBinary('=',v177,Num(0)).V.Truth then begin
          H.Call('fcScan.Error',[Num(4)]);
        end;
        if ArcBinary('=',v6,Character(32)).V.Truth then begin
          p94([]);
        end;
      end;
      if ArcBinary('<',v5,Num(7)).V.Truth then begin
        if ArcBinary('#',v177,Num(0)).V.Truth then begin
          H.Call('fcScan.Error',[Num(6)]);
        end;
      end;
      H.Lookup('fcScan.Label').V.Put(v177);
      v11.V.Put(Bool(False));
      if ArcBinary('>',H.Lookup('fcScan.Label'),Num(0)).V.Truth then begin
        H.Call('objFile.pLabel',[H.Lookup('fcScan.Label')]);
      end;
      p146([]);
      Exit;
    end;
    function p178(const A: array of ICell): ICell; { SetWork }
    var
      v179: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v179:=A[0].V.Clone;
      v17.V.Put(v179);
    end;
    function p180(const A: array of ICell): ICell; { InitScan }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('fcObj.InitObjects',[]);
      H.Call('fcHeap.InitHeap',[]);
      H.Lookup('fcScan.ErrorCo').V.Put(Num(0));
    end;
    function p181(const A: array of ICell): ICell; { InitZeroScan }
    var
      v182: ICell;
      v183: ICell;
      v184: ICell;
      v185: ICell;
      tmp186: Integer;
      tmp187: Integer;
      tmp188: Integer;
      tmp189: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v182:=A[0];
      v183:=Scalar('INTEGER');
      v184:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v185:=Scalar('CHAR');
      v185.V.Put(Character(0));
      tmp186 := Character(255).V.N;
      tmp187 := Num(1).V.N;
      while InLoop(v185,tmp186,tmp187) do begin
        ExCheckpoint;
        v18.V.Item(v185.V.N).V.Put(CastTo(Scalar('CHAR'),p92([v185])));
        Advance(v185,tmp187);
      end;
      v185.V.Put(Character(0));
      tmp188 := Character(255).V.N;
      tmp189 := Num(1).V.N;
      while InLoop(v185,tmp188,tmp189) do begin
        ExCheckpoint;
        v19.V.Item(v185.V.N).V.Put(CastTo(Scalar('CHAR'),p90([v185])));
        Advance(v185,tmp189);
      end;
      H.Call('StdIO.WriteLn',[]);
      H.Call('StdIO.WriteString',[TextValue(#32#32#70#79#82#84#82#65#78#45#55#55#32#47#49#49#45#78#111#118#45#56#57#47#32)]);
      H.Call('StdIO.print',[TextValue(#34#37#115#34#92#110),v182]);
      v8.V.Put(H.Call('StdIO.Open',[v182]));
      v7.V.Put(v182);
      if ArcBinary('<',v8,Num(0)).V.Truth then begin
        H.Call('StdIO.Why?',[v8,v184]);
        H.Call('StdIO.print',[TextValue(#37#115#37#115#92#110),v182,v184]);
        Builtin('HALT',[]);
      end;
      v14.V.Put(Num(0));
      H.Lookup('fcScan.BuffIsEmpty').V.Put(Bool(False));
      v160.V.Put(Bool(False));
      H.Call('fcBugs.InitStr',[]);
      p167([]);
      v6.V.Put(TextValue(#67));
      while Bool(Bool(ArcBinary('=',v6,TextValue(#67)).V.Truth or ArcBinary('=',v6,TextValue(#42)).V.Truth).V.Truth or ArcBinary('=',v6,v1).V.Truth).V.Truth do begin
        ExCheckpoint;
        v159.V.Put(H.Call('StdIO.GetS',[v8,v158]));
        Builtin('INC',[v14]);
        if ArcBinary('=',v159,Num(0)).V.Truth then begin
          H.Call('fcScan.Fault',[Num(5)]);
        end;
        v6.V.Put(v158.V.Item(Num(0).V.N));
        if ArcBinary('=',v6,TextValue(#79)).V.Truth then begin
          p168([]);
          v6.V.Put(TextValue(#67));
        end;
      end;
      H.Lookup('fcScan.NoStmErr').V.Put(Num(0));
      H.Call('fcScan.ShowLine',[Bool(True)]);
    end;
  begin
    Result:=nil;
    v1:=Character(0);
    v2:=CastTo(Scalar('REAL'),Num(2147483647));
    v3:=CastTo(Scalar('REAL'),Num(8388608));
    v4:=ArcVector(Num(0),H.Lookup('fcDefs.InSize'),Scalar('CHAR'));
    v5:=Scalar('INTEGER');
    v6:=Scalar('CHAR');
    v7:=H.NewValue('fcScan.Filename');
    v8:=H.NewValue('StdIO.Stream');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=Scalar('BOOLEAN');
    v12:=Scalar('BOOLEAN');
    v13:=Scalar('BOOLEAN');
    v14:=Scalar('INTEGER');
    v15:=ArcVector(Num(0),Num(19),ArcRecord(['no','pos'],[Scalar('INTEGER'),Scalar('INTEGER')]));
    v16:=Scalar('INTEGER');
    v17:=H.NewValue('fcScan.Work');
    v18:=ArcVector(Character(0),Character(255),Scalar('CHAR'));
    v19:=ArcVector(Character(0),Character(255),Scalar('CHAR'));
    v20:=Scalar('BITSET');
    v21:=H.NewValue('fcObj.Idname');
    p28([]);
    v158:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v159:=Scalar('INTEGER');
    v160:=Scalar('BOOLEAN');
    if Entry='MOVE' then Exit(p22(Args));
    if Entry='CloseSou' then Exit(p26(Args));
    if Entry='ERRORS' then Exit(p28(Args));
    if Entry='Digit?' then Exit(p90(Args));
    if Entry='Letter?' then Exit(p92(Args));
    if Entry='Getch' then Exit(p94(Args));
    if Entry='lookAhead' then Exit(p95(Args));
    if Entry='GetString' then Exit(p100(Args));
    if Entry='GetHoll' then Exit(p102(Args));
    if Entry='match' then Exit(p108(Args));
    if Entry='GetKW' then Exit(p112(Args));
    if Entry='GetdclKW' then Exit(p114(Args));
    if Entry='Getop' then Exit(p116(Args));
    if Entry='GetPosKW' then Exit(p118(Args));
    if Entry='GetIdent' then Exit(p121(Args));
    if Entry='Fraction' then Exit(p125(Args));
    if Entry='GetNumber' then Exit(p131(Args));
    if Entry='GetConst' then Exit(p133(Args));
    if Entry='GetSy' then Exit(p138(Args));
    if Entry='Getfsym' then Exit(p142(Args));
    if Entry='GetLetter' then Exit(p144(Args));
    if Entry='MarkPos' then Exit(p146(Args));
    if Entry='BackUp' then Exit(p147(Args));
    if Entry='MarkPos1' then Exit(p148(Args));
    if Entry='BackUp1' then Exit(p149(Args));
    if Entry='SkipTo' then Exit(p150(Args));
    if Entry='GetSnumber' then Exit(p152(Args));
    if Entry='CxConst' then Exit(p155(Args));
    if Entry='KeyON' then Exit(p161(Args));
    if Entry='SetKey' then Exit(p163(Args));
    if Entry='ONKeys' then Exit(p166(Args));
    if Entry='OFFKeys' then Exit(p167(Args));
    if Entry='ParsKeys' then Exit(p168(Args));
    if Entry='ContinueString?' then Exit(p171(Args));
    if Entry='GetFStr' then Exit(p173(Args));
    if Entry='NewLine' then Exit(p176(Args));
    if Entry='SetWork' then Exit(p178(Args));
    if Entry='InitScan' then Exit(p180(Args));
    if Entry='InitZeroScan' then Exit(p181(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['StdIO.Close']);
  H.Require(['StdIO.GetS']);
  H.Require(['StdIO.Open']);
  H.Require(['StdIO.Show']);
  H.Require(['StdIO.Stream']);
  H.Require(['StdIO.Why?']);
  H.Require(['StdIO.Write']);
  H.Require(['StdIO.WriteLn']);
  H.Require(['StdIO.WriteString']);
  H.Require(['StdIO.print']);
  H.Require(['fcBugs.AddStr']);
  H.Require(['fcBugs.InitStr']);
  H.Require(['fcBugs.OutStr']);
  H.Require(['fcBugs.VisPosKW']);
  H.Require(['fcBugs.Visfsym']);
  H.Require(['fcDefs.InSize']);
  H.Require(['fcDefs.maxSlen']);
  H.Require(['fcHeap.InitHeap']);
  H.Require(['fcObj.IdStr']);
  H.Require(['fcObj.Ident']);
  H.Require(['fcObj.Idname']);
  H.Require(['fcObj.InitObjects']);
  H.Require(['fcObj.StrId']);
  H.Require(['fcObj.idno']);
  H.Require(['fcScan.BuffIsEmpty']);
  H.Require(['fcScan.Char']);
  H.Require(['fcScan.Complex']);
  H.Require(['fcScan.Double']);
  H.Require(['fcScan.EOL']);
  H.Require(['fcScan.Error']);
  H.Require(['fcScan.ErrorCo']);
  H.Require(['fcScan.Expected']);
  H.Require(['fcScan.FLOAT']);
  H.Require(['fcScan.Fault']);
  H.Require(['fcScan.Filename']);
  H.Require(['fcScan.Holl']);
  H.Require(['fcScan.Int']);
  H.Require(['fcScan.Ival']);
  H.Require(['fcScan.KeyON']);
  H.Require(['fcScan.Label']);
  H.Require(['fcScan.Logic']);
  H.Require(['fcScan.NoStmErr']);
  H.Require(['fcScan.Psymbol']);
  H.Require(['fcScan.Real']);
  H.Require(['fcScan.Rpar']);
  H.Require(['fcScan.Rval']);
  H.Require(['fcScan.ShowErrors']);
  H.Require(['fcScan.ShowLine']);
  H.Require(['fcScan.Slen']);
  H.Require(['fcScan.Sval']);
  H.Require(['fcScan.Symbol']);
  H.Require(['fcScan.VisSy']);
  H.Require(['fcScan.Warning']);
  H.Require(['fcScan.Work']);
  H.Require(['fcScan.access']);
  H.Require(['fcScan.and']);
  H.Require(['fcScan.asgn']);
  H.Require(['fcScan.ass']);
  H.Require(['fcScan.backsp']);
  H.Require(['fcScan.bdata']);
  H.Require(['fcScan.becomes']);
  H.Require(['fcScan.blank']);
  H.Require(['fcScan.cType']);
  H.Require(['fcScan.call']);
  H.Require(['fcScan.cat']);
  H.Require(['fcScan.char']);
  H.Require(['fcScan.close']);
  H.Require(['fcScan.col']);
  H.Require(['fcScan.comm']);
  H.Require(['fcScan.comma']);
  H.Require(['fcScan.complex']);
  H.Require(['fcScan.const']);
  H.Require(['fcScan.cont']);
  H.Require(['fcScan.dA']);
  H.Require(['fcScan.dBN']);
  H.Require(['fcScan.dBZ']);
  H.Require(['fcScan.dD']);
  H.Require(['fcScan.dE']);
  H.Require(['fcScan.dF']);
  H.Require(['fcScan.dG']);
  H.Require(['fcScan.dH']);
  H.Require(['fcScan.dI']);
  H.Require(['fcScan.dL']);
  H.Require(['fcScan.dP']);
  H.Require(['fcScan.dS']);
  H.Require(['fcScan.dSP']);
  H.Require(['fcScan.dSS']);
  H.Require(['fcScan.dT']);
  H.Require(['fcScan.dTL']);
  H.Require(['fcScan.dTR']);
  H.Require(['fcScan.dX']);
  H.Require(['fcScan.data']);
  H.Require(['fcScan.dcl']);
  H.Require(['fcScan.dcolon']);
  H.Require(['fcScan.dcomma']);
  H.Require(['fcScan.dim']);
  H.Require(['fcScan.direct']);
  H.Require(['fcScan.dlpar']);
  H.Require(['fcScan.dminus']);
  H.Require(['fcScan.dnum']);
  H.Require(['fcScan.do']);
  H.Require(['fcScan.dot']);
  H.Require(['fcScan.double']);
  H.Require(['fcScan.dplus']);
  H.Require(['fcScan.drpar']);
  H.Require(['fcScan.dslash']);
  H.Require(['fcScan.dstring']);
  H.Require(['fcScan.else']);
  H.Require(['fcScan.elseif']);
  H.Require(['fcScan.end']);
  H.Require(['fcScan.endfile']);
  H.Require(['fcScan.endif']);
  H.Require(['fcScan.entry']);
  H.Require(['fcScan.eq']);
  H.Require(['fcScan.equi']);
  H.Require(['fcScan.eqv']);
  H.Require(['fcScan.err']);
  H.Require(['fcScan.exist']);
  H.Require(['fcScan.external']);
  H.Require(['fcScan.file']);
  H.Require(['fcScan.fmt']);
  H.Require(['fcScan.form']);
  H.Require(['fcScan.formatted']);
  H.Require(['fcScan.frmt']);
  H.Require(['fcScan.fsym']);
  H.Require(['fcScan.func']);
  H.Require(['fcScan.ge']);
  H.Require(['fcScan.goto']);
  H.Require(['fcScan.gt']);
  H.Require(['fcScan.id']);
  H.Require(['fcScan.if']);
  H.Require(['fcScan.impl']);
  H.Require(['fcScan.inquire']);
  H.Require(['fcScan.int']);
  H.Require(['fcScan.intr']);
  H.Require(['fcScan.invKW']);
  H.Require(['fcScan.invPkw']);
  H.Require(['fcScan.invd']);
  H.Require(['fcScan.iostat']);
  H.Require(['fcScan.kw']);
  H.Require(['fcScan.le']);
  H.Require(['fcScan.lend']);
  H.Require(['fcScan.log']);
  H.Require(['fcScan.lpar']);
  H.Require(['fcScan.lt']);
  H.Require(['fcScan.minus']);
  H.Require(['fcScan.name']);
  H.Require(['fcScan.named']);
  H.Require(['fcScan.ne']);
  H.Require(['fcScan.neqv']);
  H.Require(['fcScan.nextrec']);
  H.Require(['fcScan.not']);
  H.Require(['fcScan.number']);
  H.Require(['fcScan.open']);
  H.Require(['fcScan.opened']);
  H.Require(['fcScan.or']);
  H.Require(['fcScan.param']);
  H.Require(['fcScan.pause']);
  H.Require(['fcScan.plus']);
  H.Require(['fcScan.power']);
  H.Require(['fcScan.pr']);
  H.Require(['fcScan.prog']);
  H.Require(['fcScan.rd']);
  H.Require(['fcScan.real']);
  H.Require(['fcScan.rec']);
  H.Require(['fcScan.recl']);
  H.Require(['fcScan.return']);
  H.Require(['fcScan.rewind']);
  H.Require(['fcScan.rpar']);
  H.Require(['fcScan.save']);
  H.Require(['fcScan.sequential']);
  H.Require(['fcScan.slash']);
  H.Require(['fcScan.status']);
  H.Require(['fcScan.stop']);
  H.Require(['fcScan.subr']);
  H.Require(['fcScan.sy']);
  H.Require(['fcScan.then']);
  H.Require(['fcScan.times']);
  H.Require(['fcScan.to']);
  H.Require(['fcScan.unformatted']);
  H.Require(['fcScan.unit']);
  H.Require(['fcScan.wr']);
  H.Require(['objFile.pLabel']);
  Result:=Main([]);
end;
end.

unit re;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { re }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v199: ICell;
    v200: ICell;
    function p4(const A: array of ICell): ICell; { nb }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('<=',v3,Builtin('HIGH',[v2])).V.Truth then begin
        Builtin('INC',[v3]);
        Exit(Builtin('ORD',[v2.V.Item(ArcBinary('-',v3,Num(1)).V.N)]).V.Clone);
      end
      else begin
        Exit(Num(0).V.Clone);
      end;
    end;
    function p5(const A: array of ICell): ICell; { nsb }
    var
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v6:=Scalar('INTEGER');
      v6.V.Put(p4([]));
      if ArcBinary('>=',v6,Num(128)).V.Truth then begin
        Exit(ArcBinary('-',v6,Num(256)).V.Clone);
      end
      else begin
        Exit(v6.V.Clone);
      end;
    end;
    function p7(const A: array of ICell): ICell; { nw }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('+',p4([]),ArcBinary('*',p4([]),Num(256))).V.Clone);
    end;
    function p8(const A: array of ICell): ICell; { reg_mnem }
    var
      v9: ICell;
      v10: ICell;
      v11: ICell;
      v12: ICell;
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v9:=A[0];
      v10:=A[1].V.Clone;
      v11:=A[2].V.Clone;
      v12:=TextValue(#97#108#99#108#100#108#98#108#97#104#99#104#100#104#98#104);
      v13:=TextValue(#97#120#99#120#100#120#98#120#115#112#98#112#115#105#100#105);
      v10.V.Put(ArcBinary('*',v10,Num(2)));
      if ArcBinary('=',v11,Num(0)).V.Truth then begin
        v9.V.Item(Num(0).V.N).V.Put(v12.V.Item(v10.V.N));
        v9.V.Item(Num(1).V.N).V.Put(v12.V.Item(ArcBinary('+',v10,Num(1)).V.N));
      end
      else begin
        v9.V.Item(Num(0).V.N).V.Put(v13.V.Item(v10.V.N));
        v9.V.Item(Num(1).V.N).V.Put(v13.V.Item(ArcBinary('+',v10,Num(1)).V.N));
      end;
      v9.V.Item(Num(2).V.N).V.Put(Character(0));
    end;
    function p14(const A: array of ICell): ICell; { access_mode }
    var
      v15: ICell;
      v16: ICell;
      v17: ICell;
      v18: ICell;
      tmp19: ICell;
      tmp20: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v15:=A[0];
      v16:=A[1].V.Clone;
      v17:=A[2].V.Clone;
      v18:=A[3].V.Clone;
      v16.V.Put(ArcBinary('MOD',v16,Num(65536)));
      if ArcBinary('#',v17,Num(0)).V.Truth then begin
        tmp19 := v18.V.Clone;
        if Matches(tmp19,Num(0),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#120#43#115#105#43#48#37#36#52#104#104#93),v16]);
        end else
        if Matches(tmp19,Num(1),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#120#43#100#105#43#48#37#36#52#104#104#93),v16]);
        end else
        if Matches(tmp19,Num(2),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#112#43#115#105#43#48#37#36#52#104#104#93),v16]);
        end else
        if Matches(tmp19,Num(3),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#112#43#100#105#43#48#37#36#52#104#104#93),v16]);
        end else
        if Matches(tmp19,Num(4),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#115#105#43#48#37#36#52#104#104#93),v16]);
        end else
        if Matches(tmp19,Num(5),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#100#105#43#48#37#36#52#104#104#93),v16]);
        end else
        if Matches(tmp19,Num(6),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#112#43#48#37#36#52#104#104#93),v16]);
        end else
        if Matches(tmp19,Num(7),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#120#43#48#37#36#52#104#104#93),v16]);
        end else
        raise EMxFault.Create('CASE range');
      end
      else begin
        tmp20 := v18.V.Clone;
        if Matches(tmp20,Num(0),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#120#43#115#105#93)]);
        end else
        if Matches(tmp20,Num(1),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#120#43#100#105#93)]);
        end else
        if Matches(tmp20,Num(2),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#112#43#115#105#93)]);
        end else
        if Matches(tmp20,Num(3),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#112#43#100#105#93)]);
        end else
        if Matches(tmp20,Num(4),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#115#105#93)]);
        end else
        if Matches(tmp20,Num(5),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#100#105#93)]);
        end else
        if Matches(tmp20,Num(6),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#112#93)]);
        end else
        if Matches(tmp20,Num(7),nil) then begin
          H.Call('Strings.print',[v15,TextValue(#91#98#120#93)]);
        end else
        raise EMxFault.Create('CASE range');
      end;
    end;
    function p21(const A: array of ICell): ICell; { app_size }
    var
      v22: ICell;
      v23: ICell;
      v24: ICell;
      tmp25: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v22:=A[0];
      v23:=A[1].V.Clone;
      v24:=A[2].V.Clone;
      tmp25 := v24.V.Clone;
      if Matches(tmp25,Num(0),nil) then begin
        H.Call('Strings.print',[v22,TextValue(#98#121#116#101#95#112#116#114#37#115),v23]);
      end else
      if Matches(tmp25,Num(1),nil) then begin
        H.Call('Strings.print',[v22,TextValue(#119#111#114#100#95#112#116#114#37#115),v23]);
      end else
      if Matches(tmp25,Num(2),nil) then begin
        H.Call('Strings.print',[v22,TextValue(#100#111#117#98#108#101#95#112#116#114#37#115),v23]);
      end else
      if Matches(tmp25,Num(3),nil) then begin
        H.Call('Strings.print',[v22,TextValue(#115#105#122#101#56#95#112#116#114#37#115),v23]);
      end else
      if Matches(tmp25,Num(4),nil) then begin
        H.Call('Strings.print',[v22,TextValue(#115#105#122#101#49#48#95#112#116#114#37#115),v23]);
      end else
      if Matches(tmp25,Num(5),nil) then begin
        H.Call('Strings.print',[v22,TextValue(#115#105#122#101#49#52#95#112#116#114#37#115),v23]);
      end else
      if Matches(tmp25,Num(6),nil) then begin
        H.Call('Strings.print',[v22,TextValue(#115#105#122#101#57#52#95#112#116#114#37#115),v23]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p26(const A: array of ICell): ICell; { prm2 }
    var
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      tmp34: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v27:=A[0];
      v28:=A[1].V.Clone;
      v29:=A[2].V.Clone;
      v30:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v31:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v32:=Scalar('INTEGER');
      v33:=Scalar('INTEGER');
      v32.V.Put(p4([]));
      p8([v30,ArcBinary('MOD',ArcBinary('DIV',v32,Num(8)),Num(8)),v28]);
      tmp34 := ArcBinary('DIV',v32,Num(64)).V.Clone;
      if Matches(tmp34,Num(0),nil) then begin
        if ArcBinary('=',ArcBinary('MOD',v32,Num(8)),Num(6)).V.Truth then begin
          H.Call('Strings.print',[v31,TextValue(#91#48#37#36#52#104#104#93),p7([])]);
        end
        else begin
          p14([v31,Num(0),Num(0),ArcBinary('MOD',v32,Num(8))]);
        end;
      end else
      if Matches(tmp34,Num(1),nil) then begin
        v33.V.Put(p4([]));
        if ArcBinary('>=',v33,Num(128)).V.Truth then begin
          v33.V.Put(ArcBinary('-',v33,Num(256)));
        end;
        p14([v31,v33,Num(1),ArcBinary('MOD',v32,Num(8))]);
      end else
      if Matches(tmp34,Num(2),nil) then begin
        p14([v31,p7([]),Num(2),ArcBinary('MOD',v32,Num(8))]);
      end else
      if Matches(tmp34,Num(3),nil) then begin
        p8([v31,ArcBinary('MOD',v32,Num(8)),v28]);
      end else
      raise EMxFault.Create('CASE range');
      if ArcBinary('=',v29,Num(0)).V.Truth then begin
        H.Call('Strings.print',[v27,TextValue(#37#115#44#37#115),v31,v30]);
      end
      else begin
        H.Call('Strings.print',[v27,TextValue(#37#115#44#37#115),v30,v31]);
      end;
    end;
    function p35(const A: array of ICell): ICell; { prm1 }
    var
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
      tmp41: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v36:=A[0];
      v37:=A[1].V.Clone;
      v38:=A[2].V.Clone;
      v39:=Scalar('INTEGER');
      v40:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      tmp41 := ArcBinary('DIV',v37,Num(64)).V.Clone;
      if Matches(tmp41,Num(0),nil) then begin
        if ArcBinary('=',ArcBinary('MOD',v37,Num(8)),Num(6)).V.Truth then begin
          H.Call('Strings.print',[v40,TextValue(#91#48#37#36#52#104#104#93),p7([])]);
        end
        else begin
          p14([v40,Num(0),Num(0),ArcBinary('MOD',v37,Num(8))]);
        end;
      end else
      if Matches(tmp41,Num(1),nil) then begin
        v39.V.Put(p4([]));
        if ArcBinary('>=',v39,Num(128)).V.Truth then begin
          v39.V.Put(ArcBinary('-',v39,Num(256)));
        end;
        p14([v40,v39,Num(1),ArcBinary('MOD',v37,Num(8))]);
      end else
      if Matches(tmp41,Num(2),nil) then begin
        p14([v40,p7([]),Num(2),ArcBinary('MOD',v37,Num(8))]);
      end else
      if Matches(tmp41,Num(3),nil) then begin
        p8([v36,ArcBinary('MOD',v37,Num(8)),v38]);
        Exit;
      end else
      raise EMxFault.Create('CASE range');
      p21([v36,v40,v38]);
    end;
    function p42(const A: array of ICell): ICell; { cmd_080 }
    var
      v43: ICell;
      v44: ICell;
      v45: ICell;
      tmp46: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v43:=A[0];
      v44:=Scalar('INTEGER');
      v45:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v44.V.Put(p4([]));
      tmp46 := ArcBinary('MOD',ArcBinary('DIV',v44,Num(8)),Num(8)).V.Clone;
      if Matches(tmp46,Num(0),nil) then begin
        p35([v45,v44,Num(0)]);
        H.Call('Strings.print',[v43,TextValue(#97#100#100#32#37#115#44#48#37#36#50#104#104),v45,p4([])]);
      end else
      if Matches(tmp46,Num(1),nil) then begin
        p35([v45,v44,Num(0)]);
        H.Call('Strings.print',[v43,TextValue(#111#114#32#32#37#115#44#48#37#36#50#104#104),v45,p4([])]);
      end else
      if Matches(tmp46,Num(2),nil) then begin
        p35([v45,v44,Num(0)]);
        H.Call('Strings.print',[v43,TextValue(#97#100#99#32#37#115#44#48#37#36#50#104#104),v45,p4([])]);
      end else
      if Matches(tmp46,Num(3),nil) then begin
        p35([v45,v44,Num(0)]);
        H.Call('Strings.print',[v43,TextValue(#115#98#98#32#37#115#44#48#37#36#50#104#104),v45,p4([])]);
      end else
      if Matches(tmp46,Num(4),nil) then begin
        p35([v45,v44,Num(0)]);
        H.Call('Strings.print',[v43,TextValue(#97#110#100#32#37#115#44#48#37#36#50#104#104),v45,p4([])]);
      end else
      if Matches(tmp46,Num(5),nil) then begin
        p35([v45,v44,Num(0)]);
        H.Call('Strings.print',[v43,TextValue(#115#117#98#32#37#115#44#48#37#36#50#104#104),v45,p4([])]);
      end else
      if Matches(tmp46,Num(6),nil) then begin
        p35([v45,v44,Num(0)]);
        H.Call('Strings.print',[v43,TextValue(#120#111#114#32#37#115#44#48#37#36#50#104#104),v45,p4([])]);
      end else
      if Matches(tmp46,Num(7),nil) then begin
        p35([v45,v44,Num(0)]);
        H.Call('Strings.print',[v43,TextValue(#99#109#112#32#37#115#44#48#37#36#50#104#104),v45,p4([])]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p47(const A: array of ICell): ICell; { cmd_081 }
    var
      v48: ICell;
      v49: ICell;
      v50: ICell;
      tmp51: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v48:=A[0];
      v49:=Scalar('INTEGER');
      v50:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v49.V.Put(p4([]));
      tmp51 := ArcBinary('MOD',ArcBinary('DIV',v49,Num(8)),Num(8)).V.Clone;
      if Matches(tmp51,Num(0),nil) then begin
        p35([v50,v49,Num(1)]);
        H.Call('Strings.print',[v48,TextValue(#97#100#100#32#37#115#44#48#37#36#52#104#104),v50,p7([])]);
      end else
      if Matches(tmp51,Num(1),nil) then begin
        p35([v50,v49,Num(1)]);
        H.Call('Strings.print',[v48,TextValue(#111#114#32#32#37#115#44#48#37#36#52#104#104),v50,p7([])]);
      end else
      if Matches(tmp51,Num(2),nil) then begin
        p35([v50,v49,Num(1)]);
        H.Call('Strings.print',[v48,TextValue(#97#100#99#32#37#115#44#48#37#36#52#104#104),v50,p7([])]);
      end else
      if Matches(tmp51,Num(3),nil) then begin
        p35([v50,v49,Num(1)]);
        H.Call('Strings.print',[v48,TextValue(#115#98#98#32#37#115#44#48#37#36#52#104#104),v50,p7([])]);
      end else
      if Matches(tmp51,Num(4),nil) then begin
        p35([v50,v49,Num(1)]);
        H.Call('Strings.print',[v48,TextValue(#97#110#100#32#37#115#44#48#37#36#52#104#104),v50,p7([])]);
      end else
      if Matches(tmp51,Num(5),nil) then begin
        p35([v50,v49,Num(1)]);
        H.Call('Strings.print',[v48,TextValue(#115#117#98#32#37#115#44#48#37#36#52#104#104),v50,p7([])]);
      end else
      if Matches(tmp51,Num(6),nil) then begin
        p35([v50,v49,Num(1)]);
        H.Call('Strings.print',[v48,TextValue(#120#111#114#32#37#115#44#48#37#36#52#104#104),v50,p7([])]);
      end else
      if Matches(tmp51,Num(7),nil) then begin
        p35([v50,v49,Num(1)]);
        H.Call('Strings.print',[v48,TextValue(#99#109#112#32#37#115#44#48#37#36#52#104#104),v50,p7([])]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p52(const A: array of ICell): ICell; { cmd_083 }
    var
      v53: ICell;
      v54: ICell;
      v55: ICell;
      tmp56: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v53:=A[0];
      v54:=Scalar('INTEGER');
      v55:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v54.V.Put(p4([]));
      tmp56 := ArcBinary('MOD',ArcBinary('DIV',v54,Num(8)),Num(8)).V.Clone;
      if Matches(tmp56,Num(0),nil) then begin
        p35([v55,v54,Num(1)]);
        H.Call('Strings.print',[v53,TextValue(#97#100#100#32#37#115#44#48#37#36#52#104#104),v55,p5([])]);
      end else
      if Matches(tmp56,Num(1),nil) then begin
        p35([v55,v54,Num(1)]);
        H.Call('Strings.print',[v53,TextValue(#111#114#32#32#37#115#44#48#37#36#52#104#104),v55,p5([])]);
      end else
      if Matches(tmp56,Num(2),nil) then begin
        p35([v55,v54,Num(1)]);
        H.Call('Strings.print',[v53,TextValue(#97#100#99#32#37#115#44#48#37#36#52#104#104),v55,p5([])]);
      end else
      if Matches(tmp56,Num(3),nil) then begin
        p35([v55,v54,Num(1)]);
        H.Call('Strings.print',[v53,TextValue(#115#98#98#32#37#115#44#48#37#36#52#104#104),v55,p5([])]);
      end else
      if Matches(tmp56,Num(4),nil) then begin
        p35([v55,v54,Num(1)]);
        H.Call('Strings.print',[v53,TextValue(#97#110#100#32#37#115#44#48#37#36#52#104#104),v55,p5([])]);
      end else
      if Matches(tmp56,Num(5),nil) then begin
        p35([v55,v54,Num(1)]);
        H.Call('Strings.print',[v53,TextValue(#115#117#98#32#37#115#44#48#37#36#52#104#104),v55,p5([])]);
      end else
      if Matches(tmp56,Num(6),nil) then begin
        p35([v55,v54,Num(1)]);
        H.Call('Strings.print',[v53,TextValue(#120#111#114#32#37#115#44#48#37#36#52#104#104),v55,p5([])]);
      end else
      if Matches(tmp56,Num(7),nil) then begin
        p35([v55,v54,Num(1)]);
        H.Call('Strings.print',[v53,TextValue(#99#109#112#32#37#115#44#48#37#36#52#104#104),v55,p5([])]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p57(const A: array of ICell): ICell; { cmd_08F }
    var
      v58: ICell;
      v59: ICell;
      v60: ICell;
      tmp61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v58:=A[0];
      v59:=Scalar('INTEGER');
      v60:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v59.V.Put(p4([]));
      tmp61 := ArcBinary('MOD',ArcBinary('DIV',v59,Num(8)),Num(8)).V.Clone;
      if Matches(tmp61,Num(0),nil) then begin
        p35([v60,v59,Num(1)]);
        H.Call('Strings.print',[v58,TextValue(#112#111#112#32#37#115),v60]);
      end else
      if Matches(tmp61,Num(1),nil) then begin
      end else
      if Matches(tmp61,Num(2),nil) then begin
      end else
      if Matches(tmp61,Num(3),nil) then begin
      end else
      if Matches(tmp61,Num(4),nil) then begin
      end else
      if Matches(tmp61,Num(5),nil) then begin
      end else
      if Matches(tmp61,Num(6),nil) then begin
      end else
      if Matches(tmp61,Num(7),nil) then begin
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p62(const A: array of ICell): ICell; { cmd_0C0 }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
      tmp66: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v63:=A[0];
      v64:=Scalar('INTEGER');
      v65:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v64.V.Put(p4([]));
      tmp66 := ArcBinary('MOD',ArcBinary('DIV',v64,Num(8)),Num(8)).V.Clone;
      if Matches(tmp66,Num(0),nil) then begin
        p35([v65,v64,Num(0)]);
        H.Call('Strings.print',[v63,TextValue(#114#111#108#32#37#115#44#48#37#36#50#104#104),v65,p4([])]);
      end else
      if Matches(tmp66,Num(1),nil) then begin
        p35([v65,v64,Num(0)]);
        H.Call('Strings.print',[v63,TextValue(#114#111#114#32#37#115#44#48#37#36#50#104#104),v65,p4([])]);
      end else
      if Matches(tmp66,Num(2),nil) then begin
        p35([v65,v64,Num(0)]);
        H.Call('Strings.print',[v63,TextValue(#114#99#108#32#37#115#44#48#37#36#50#104#104),v65,p4([])]);
      end else
      if Matches(tmp66,Num(3),nil) then begin
        p35([v65,v64,Num(0)]);
        H.Call('Strings.print',[v63,TextValue(#114#99#114#32#37#115#44#48#37#36#50#104#104),v65,p4([])]);
      end else
      if Matches(tmp66,Num(4),nil) then begin
        p35([v65,v64,Num(0)]);
        H.Call('Strings.print',[v63,TextValue(#115#104#108#32#37#115#44#48#37#36#50#104#104),v65,p4([])]);
      end else
      if Matches(tmp66,Num(5),nil) then begin
        p35([v65,v64,Num(0)]);
        H.Call('Strings.print',[v63,TextValue(#115#104#114#32#37#115#44#48#37#36#50#104#104),v65,p4([])]);
      end else
      if Matches(tmp66,Num(6),nil) then begin
        p35([v65,v64,Num(0)]);
        H.Call('Strings.print',[v63,TextValue(#115#104#108#32#37#115#44#48#37#36#50#104#104),v65,p4([])]);
      end else
      if Matches(tmp66,Num(7),nil) then begin
        p35([v65,v64,Num(0)]);
        H.Call('Strings.print',[v63,TextValue(#115#97#114#32#37#115#44#48#37#36#50#104#104),v65,p4([])]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p67(const A: array of ICell): ICell; { cmd_0C1 }
    var
      v68: ICell;
      v69: ICell;
      v70: ICell;
      tmp71: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v68:=A[0];
      v69:=Scalar('INTEGER');
      v70:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v69.V.Put(p4([]));
      tmp71 := ArcBinary('MOD',ArcBinary('DIV',v69,Num(8)),Num(8)).V.Clone;
      if Matches(tmp71,Num(0),nil) then begin
        p35([v70,v69,Num(1)]);
        H.Call('Strings.print',[v68,TextValue(#114#111#108#32#37#115#44#48#37#36#50#104#104),v70,p4([])]);
      end else
      if Matches(tmp71,Num(1),nil) then begin
        p35([v70,v69,Num(1)]);
        H.Call('Strings.print',[v68,TextValue(#114#111#114#32#37#115#44#48#37#36#50#104#104),v70,p4([])]);
      end else
      if Matches(tmp71,Num(2),nil) then begin
        p35([v70,v69,Num(1)]);
        H.Call('Strings.print',[v68,TextValue(#114#99#108#32#37#115#44#48#37#36#50#104#104),v70,p4([])]);
      end else
      if Matches(tmp71,Num(3),nil) then begin
        p35([v70,v69,Num(1)]);
        H.Call('Strings.print',[v68,TextValue(#114#99#114#32#37#115#44#48#37#36#50#104#104),v70,p4([])]);
      end else
      if Matches(tmp71,Num(4),nil) then begin
        p35([v70,v69,Num(1)]);
        H.Call('Strings.print',[v68,TextValue(#115#104#108#32#37#115#44#48#37#36#50#104#104),v70,p4([])]);
      end else
      if Matches(tmp71,Num(5),nil) then begin
        p35([v70,v69,Num(1)]);
        H.Call('Strings.print',[v68,TextValue(#115#104#114#32#37#115#44#48#37#36#50#104#104),v70,p4([])]);
      end else
      if Matches(tmp71,Num(6),nil) then begin
        p35([v70,v69,Num(1)]);
        H.Call('Strings.print',[v68,TextValue(#115#104#108#32#37#115#44#48#37#36#50#104#104),v70,p4([])]);
      end else
      if Matches(tmp71,Num(7),nil) then begin
        p35([v70,v69,Num(1)]);
        H.Call('Strings.print',[v68,TextValue(#115#97#114#32#37#115#44#48#37#36#50#104#104),v70,p4([])]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p72(const A: array of ICell): ICell; { cmd_0D0 }
    var
      v73: ICell;
      v74: ICell;
      v75: ICell;
      tmp76: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v73:=A[0];
      v74:=Scalar('INTEGER');
      v75:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v74.V.Put(p4([]));
      tmp76 := ArcBinary('MOD',ArcBinary('DIV',v74,Num(8)),Num(8)).V.Clone;
      if Matches(tmp76,Num(0),nil) then begin
        p35([v75,v74,Num(0)]);
        H.Call('Strings.print',[v73,TextValue(#114#111#108#32#37#115#44#49),v75]);
      end else
      if Matches(tmp76,Num(1),nil) then begin
        p35([v75,v74,Num(0)]);
        H.Call('Strings.print',[v73,TextValue(#114#111#114#32#37#115#44#49),v75]);
      end else
      if Matches(tmp76,Num(2),nil) then begin
        p35([v75,v74,Num(0)]);
        H.Call('Strings.print',[v73,TextValue(#114#99#108#32#37#115#44#49),v75]);
      end else
      if Matches(tmp76,Num(3),nil) then begin
        p35([v75,v74,Num(0)]);
        H.Call('Strings.print',[v73,TextValue(#114#99#114#32#37#115#44#49),v75]);
      end else
      if Matches(tmp76,Num(4),nil) then begin
        p35([v75,v74,Num(0)]);
        H.Call('Strings.print',[v73,TextValue(#115#104#108#32#37#115#44#49),v75]);
      end else
      if Matches(tmp76,Num(5),nil) then begin
        p35([v75,v74,Num(0)]);
        H.Call('Strings.print',[v73,TextValue(#115#104#114#32#37#115#44#49),v75]);
      end else
      if Matches(tmp76,Num(6),nil) then begin
        p35([v75,v74,Num(0)]);
        H.Call('Strings.print',[v73,TextValue(#115#104#108#32#37#115#44#49),v75]);
      end else
      if Matches(tmp76,Num(7),nil) then begin
        p35([v75,v74,Num(0)]);
        H.Call('Strings.print',[v73,TextValue(#115#97#114#32#37#115#44#49),v75]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p77(const A: array of ICell): ICell; { cmd_0D1 }
    var
      v78: ICell;
      v79: ICell;
      v80: ICell;
      tmp81: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v78:=A[0];
      v79:=Scalar('INTEGER');
      v80:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v79.V.Put(p4([]));
      tmp81 := ArcBinary('MOD',ArcBinary('DIV',v79,Num(8)),Num(8)).V.Clone;
      if Matches(tmp81,Num(0),nil) then begin
        p35([v80,v79,Num(1)]);
        H.Call('Strings.print',[v78,TextValue(#114#111#108#32#37#115#44#49),v80]);
      end else
      if Matches(tmp81,Num(1),nil) then begin
        p35([v80,v79,Num(1)]);
        H.Call('Strings.print',[v78,TextValue(#114#111#114#32#37#115#44#49),v80]);
      end else
      if Matches(tmp81,Num(2),nil) then begin
        p35([v80,v79,Num(1)]);
        H.Call('Strings.print',[v78,TextValue(#114#99#108#32#37#115#44#49),v80]);
      end else
      if Matches(tmp81,Num(3),nil) then begin
        p35([v80,v79,Num(1)]);
        H.Call('Strings.print',[v78,TextValue(#114#99#114#32#37#115#44#49),v80]);
      end else
      if Matches(tmp81,Num(4),nil) then begin
        p35([v80,v79,Num(1)]);
        H.Call('Strings.print',[v78,TextValue(#115#104#108#32#37#115#44#49),v80]);
      end else
      if Matches(tmp81,Num(5),nil) then begin
        p35([v80,v79,Num(1)]);
        H.Call('Strings.print',[v78,TextValue(#115#104#114#32#37#115#44#49),v80]);
      end else
      if Matches(tmp81,Num(6),nil) then begin
        p35([v80,v79,Num(1)]);
        H.Call('Strings.print',[v78,TextValue(#115#104#108#32#37#115#44#49),v80]);
      end else
      if Matches(tmp81,Num(7),nil) then begin
        p35([v80,v79,Num(1)]);
        H.Call('Strings.print',[v78,TextValue(#115#97#114#32#37#115#44#49),v80]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p82(const A: array of ICell): ICell; { cmd_0D2 }
    var
      v83: ICell;
      v84: ICell;
      v85: ICell;
      tmp86: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v83:=A[0];
      v84:=Scalar('INTEGER');
      v85:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v84.V.Put(p4([]));
      tmp86 := ArcBinary('MOD',ArcBinary('DIV',v84,Num(8)),Num(8)).V.Clone;
      if Matches(tmp86,Num(0),nil) then begin
        p35([v85,v84,Num(0)]);
        H.Call('Strings.print',[v83,TextValue(#114#111#108#32#37#115#44#99#108),v85]);
      end else
      if Matches(tmp86,Num(1),nil) then begin
        p35([v85,v84,Num(0)]);
        H.Call('Strings.print',[v83,TextValue(#114#111#114#32#37#115#44#99#108),v85]);
      end else
      if Matches(tmp86,Num(2),nil) then begin
        p35([v85,v84,Num(0)]);
        H.Call('Strings.print',[v83,TextValue(#114#99#108#32#37#115#44#99#108),v85]);
      end else
      if Matches(tmp86,Num(3),nil) then begin
        p35([v85,v84,Num(0)]);
        H.Call('Strings.print',[v83,TextValue(#114#99#114#32#37#115#44#99#108),v85]);
      end else
      if Matches(tmp86,Num(4),nil) then begin
        p35([v85,v84,Num(0)]);
        H.Call('Strings.print',[v83,TextValue(#115#104#108#32#37#115#44#99#108),v85]);
      end else
      if Matches(tmp86,Num(5),nil) then begin
        p35([v85,v84,Num(0)]);
        H.Call('Strings.print',[v83,TextValue(#115#104#114#32#37#115#44#99#108),v85]);
      end else
      if Matches(tmp86,Num(6),nil) then begin
        p35([v85,v84,Num(0)]);
        H.Call('Strings.print',[v83,TextValue(#115#104#108#32#37#115#44#99#108),v85]);
      end else
      if Matches(tmp86,Num(7),nil) then begin
        p35([v85,v84,Num(0)]);
        H.Call('Strings.print',[v83,TextValue(#115#97#114#32#37#115#44#99#108),v85]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p87(const A: array of ICell): ICell; { cmd_0D3 }
    var
      v88: ICell;
      v89: ICell;
      v90: ICell;
      tmp91: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v88:=A[0];
      v89:=Scalar('INTEGER');
      v90:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v89.V.Put(p4([]));
      tmp91 := ArcBinary('MOD',ArcBinary('DIV',v89,Num(8)),Num(8)).V.Clone;
      if Matches(tmp91,Num(0),nil) then begin
        p35([v90,v89,Num(1)]);
        H.Call('Strings.print',[v88,TextValue(#114#111#108#32#37#115#44#99#108),v90]);
      end else
      if Matches(tmp91,Num(1),nil) then begin
        p35([v90,v89,Num(1)]);
        H.Call('Strings.print',[v88,TextValue(#114#111#114#32#37#115#44#99#108),v90]);
      end else
      if Matches(tmp91,Num(2),nil) then begin
        p35([v90,v89,Num(1)]);
        H.Call('Strings.print',[v88,TextValue(#114#99#108#32#37#115#44#99#108),v90]);
      end else
      if Matches(tmp91,Num(3),nil) then begin
        p35([v90,v89,Num(1)]);
        H.Call('Strings.print',[v88,TextValue(#114#99#114#32#37#115#44#99#108),v90]);
      end else
      if Matches(tmp91,Num(4),nil) then begin
        p35([v90,v89,Num(1)]);
        H.Call('Strings.print',[v88,TextValue(#115#104#108#32#37#115#44#99#108),v90]);
      end else
      if Matches(tmp91,Num(5),nil) then begin
        p35([v90,v89,Num(1)]);
        H.Call('Strings.print',[v88,TextValue(#115#104#114#32#37#115#44#99#108),v90]);
      end else
      if Matches(tmp91,Num(6),nil) then begin
        p35([v90,v89,Num(1)]);
        H.Call('Strings.print',[v88,TextValue(#115#104#108#32#37#115#44#99#108),v90]);
      end else
      if Matches(tmp91,Num(7),nil) then begin
        p35([v90,v89,Num(1)]);
        H.Call('Strings.print',[v88,TextValue(#115#97#114#32#37#115#44#99#108),v90]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p92(const A: array of ICell): ICell; { cmd_0D4 }
    var
      v93: ICell;
      v94: ICell;
      tmp95: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v93:=A[0];
      v94:=Scalar('INTEGER');
      v94.V.Put(p4([]));
      tmp95 := v94.V.Clone;
      if Matches(tmp95,Num(10),nil) then begin
        H.Call('Strings.print',[v93,TextValue(#97#97#109)]);
      end else
      begin
        H.Call('Strings.print',[v93,TextValue(#100#119#32#48#37#36#50#104#68#52#104),v94]);
      end;
    end;
    function p96(const A: array of ICell): ICell; { cmd_0D5 }
    var
      v97: ICell;
      v98: ICell;
      tmp99: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v97:=A[0];
      v98:=Scalar('INTEGER');
      v98.V.Put(p4([]));
      tmp99 := v98.V.Clone;
      if Matches(tmp99,Num(10),nil) then begin
        H.Call('Strings.print',[v97,TextValue(#97#97#100)]);
      end else
      begin
        H.Call('Strings.print',[v97,TextValue(#100#119#32#48#37#36#50#104#68#53#104),v98]);
      end;
    end;
    function p100(const A: array of ICell): ICell; { prm1fpp }
    var
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      tmp107: ICell;
      tmp108: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v101:=A[0];
      v102:=A[1].V.Clone;
      v103:=A[2].V.Clone;
      v104:=Scalar('INTEGER');
      v105:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v106:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      tmp107 := v103.V.Clone;
      if Matches(tmp107,Num(1),nil) then begin
        v105.V.Put(TextValue(#119#111#114#100#95#112#116#114));
      end else
      if Matches(tmp107,Num(2),nil) then begin
        v105.V.Put(TextValue(#100#111#117#98#95#112#116#114));
      end else
      if Matches(tmp107,Num(3),nil) then begin
        v105.V.Put(TextValue(#113#117#97#100#95#112#116#114));
      end else
      if Matches(tmp107,Num(4),nil) then begin
        v105.V.Put(TextValue(#98#116#49#48#95#112#116#114));
      end else
      if Matches(tmp107,Num(5),nil) then begin
        v105.V.Put(TextValue(#98#116#49#52#95#112#116#114));
      end else
      if Matches(tmp107,Num(6),nil) then begin
        v105.V.Put(TextValue(#98#116#57#52#95#112#116#114));
      end else
      raise EMxFault.Create('CASE range');
      tmp108 := ArcBinary('DIV',v102,Num(64)).V.Clone;
      if Matches(tmp108,Num(0),nil) then begin
        if ArcBinary('=',ArcBinary('MOD',v102,Num(8)),Num(6)).V.Truth then begin
          H.Call('Strings.print',[v106,TextValue(#91#48#37#36#52#104#104#93),p7([])]);
        end
        else begin
          p14([v106,Num(0),Num(0),ArcBinary('MOD',v102,Num(8))]);
        end;
      end else
      if Matches(tmp108,Num(1),nil) then begin
        v104.V.Put(p4([]));
        if ArcBinary('>=',v104,Num(128)).V.Truth then begin
          v104.V.Put(ArcBinary('-',v104,Num(256)));
        end;
        p14([v106,v104,Num(1),ArcBinary('MOD',v102,Num(8))]);
      end else
      if Matches(tmp108,Num(2),nil) then begin
        p14([v106,p7([]),Num(2),ArcBinary('MOD',v102,Num(8))]);
      end else
      if Matches(tmp108,Num(3),nil) then begin
        H.Call('Strings.print',[v101,TextValue(#115#116#40#37#100#41),ArcBinary('MOD',v102,Num(8))]);
        Exit;
      end else
      raise EMxFault.Create('CASE range');
      H.Call('Strings.print',[v101,TextValue(#37#115#37#115),v105,v106]);
    end;
    function p109(const A: array of ICell): ICell; { cmd_0D8 }
    var
      v110: ICell;
      v111: ICell;
      v112: ICell;
      tmp113: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v110:=A[0];
      v111:=Scalar('INTEGER');
      v112:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v111.V.Put(p4([]));
      tmp113 := ArcBinary('MOD',ArcBinary('DIV',v111,Num(8)),Num(8)).V.Clone;
      if Matches(tmp113,Num(0),nil) then begin
        p100([v112,v111,Num(2)]);
        H.Call('Strings.print',[v110,TextValue(#102#97#100#100#32#32#115#116#44#37#115),v112]);
      end else
      if Matches(tmp113,Num(1),nil) then begin
        p100([v112,v111,Num(2)]);
        H.Call('Strings.print',[v110,TextValue(#102#109#117#108#32#32#115#116#44#37#115),v112]);
      end else
      if Matches(tmp113,Num(2),nil) then begin
        p100([v112,v111,Num(2)]);
        H.Call('Strings.print',[v110,TextValue(#102#99#111#109#32#32#115#116#44#37#115),v112]);
      end else
      if Matches(tmp113,Num(3),nil) then begin
        p100([v112,v111,Num(2)]);
        H.Call('Strings.print',[v110,TextValue(#102#99#111#109#112#32#115#116#44#37#115),v112]);
      end else
      if Matches(tmp113,Num(4),nil) then begin
        p100([v112,v111,Num(2)]);
        H.Call('Strings.print',[v110,TextValue(#102#115#117#98#32#32#115#116#44#37#115),v112]);
      end else
      if Matches(tmp113,Num(5),nil) then begin
        p100([v112,v111,Num(2)]);
        H.Call('Strings.print',[v110,TextValue(#102#115#117#98#114#32#115#116#44#37#115),v112]);
      end else
      if Matches(tmp113,Num(6),nil) then begin
        p100([v112,v111,Num(2)]);
        H.Call('Strings.print',[v110,TextValue(#102#100#105#118#32#32#115#116#44#37#115),v112]);
      end else
      if Matches(tmp113,Num(7),nil) then begin
        p100([v112,v111,Num(2)]);
        H.Call('Strings.print',[v110,TextValue(#102#100#105#118#114#32#115#116#44#37#115),v112]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p114(const A: array of ICell): ICell; { cmd_0D9 }
    var
      v115: ICell;
      v116: ICell;
      v117: ICell;
      v118: ICell;
      tmp119: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v115:=A[0];
      v116:=Scalar('INTEGER');
      v117:=Scalar('INTEGER');
      v118:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v116.V.Put(p4([]));
      v117.V.Put(ArcBinary('DIV',v116,Num(64)));
      tmp119 := ArcBinary('MOD',ArcBinary('DIV',v116,Num(8)),Num(8)).V.Clone;
      if Matches(tmp119,Num(0),nil) then begin
        p100([v118,v116,Num(2)]);
        H.Call('Strings.print',[v115,TextValue(#102#108#100#32#32#32#37#115),v118]);
      end else
      if Matches(tmp119,Num(1),nil) then begin
        if ArcBinary('=',v117,Num(3)).V.Truth then begin
          p100([v118,v116,Num(1)]);
          H.Call('Strings.print',[v115,TextValue(#102#120#99#104#32#32#37#115),v118]);
        end;
      end else
      if Matches(tmp119,Num(2),nil) then begin
        if ArcBinary('=',v116,Num(208)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#110#111#112)]);
        end
        else
        if ArcBinary('<',v117,Num(3)).V.Truth then begin
          p100([v118,v116,Num(2)]);
          H.Call('Strings.print',[v115,TextValue(#102#115#116#32#32#32#37#115),v118]);
        end;
      end else
      if Matches(tmp119,Num(3),nil) then begin
        p100([v118,v116,Num(2)]);
        H.Call('Strings.print',[v115,TextValue(#102#115#116#112#32#32#37#115),v118]);
      end else
      if Matches(tmp119,Num(4),nil) then begin
        if ArcBinary('=',v116,Num(224)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#99#104#115)]);
        end
        else
        if ArcBinary('=',v116,Num(225)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#97#98#115)]);
        end
        else
        if ArcBinary('=',v116,Num(228)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#116#115#116)]);
        end
        else
        if ArcBinary('=',v116,Num(229)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#120#97#109)]);
        end
        else
        if ArcBinary('<',v117,Num(3)).V.Truth then begin
          p100([v118,v116,Num(5)]);
          H.Call('Strings.print',[v115,TextValue(#102#108#100#101#110#118#32#37#115),v118]);
        end;
      end else
      if Matches(tmp119,Num(5),nil) then begin
        if ArcBinary('=',v116,Num(232)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#108#100#49)]);
        end
        else
        if ArcBinary('=',v116,Num(233)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#108#100#108#50#116)]);
        end
        else
        if ArcBinary('=',v116,Num(234)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#108#100#108#50#101)]);
        end
        else
        if ArcBinary('=',v116,Num(235)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#108#100#112#105)]);
        end
        else
        if ArcBinary('=',v116,Num(236)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#108#100#108#103#50)]);
        end
        else
        if ArcBinary('=',v116,Num(237)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#108#100#108#110#50)]);
        end
        else
        if ArcBinary('=',v116,Num(238)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#108#100#122)]);
        end
        else
        if ArcBinary('<',v117,Num(3)).V.Truth then begin
          p100([v118,v116,Num(1)]);
          H.Call('Strings.print',[v115,TextValue(#102#108#100#99#119#32#37#115),v118]);
        end;
      end else
      if Matches(tmp119,Num(6),nil) then begin
        if ArcBinary('=',v116,Num(240)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#50#120#109#49)]);
        end
        else
        if ArcBinary('=',v116,Num(241)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#121#108#50#120)]);
        end
        else
        if ArcBinary('=',v116,Num(242)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#112#116#97#110)]);
        end
        else
        if ArcBinary('=',v116,Num(243)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#112#97#116#97#110)]);
        end
        else
        if ArcBinary('=',v116,Num(244)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#120#116#114#97#99#116)]);
        end
        else
        if ArcBinary('=',v116,Num(246)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#100#101#99#115#116#112)]);
        end
        else
        if ArcBinary('=',v116,Num(247)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#105#110#99#115#116#112)]);
        end
        else
        if ArcBinary('<',v117,Num(3)).V.Truth then begin
          p100([v118,v116,Num(5)]);
          H.Call('Strings.print',[v115,TextValue(#102#115#116#101#110#118#32#37#115),v118]);
        end;
      end else
      if Matches(tmp119,Num(7),nil) then begin
        if ArcBinary('=',v116,Num(248)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#112#114#101#109)]);
        end
        else
        if ArcBinary('=',v116,Num(249)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#121#108#50#120#112#49)]);
        end
        else
        if ArcBinary('=',v116,Num(250)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#115#113#114#116)]);
        end
        else
        if ArcBinary('=',v116,Num(252)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#114#110#100#105#110#116)]);
        end
        else
        if ArcBinary('=',v116,Num(253)).V.Truth then begin
          H.Call('Strings.print',[v115,TextValue(#102#115#99#97#108#101)]);
        end
        else
        if ArcBinary('<',v117,Num(3)).V.Truth then begin
          p100([v118,v116,Num(1)]);
          H.Call('Strings.print',[v115,TextValue(#102#115#116#99#119#32#37#115),v118]);
        end;
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p120(const A: array of ICell): ICell; { cmd_0DA }
    var
      v121: ICell;
      v122: ICell;
      v123: ICell;
      v124: ICell;
      tmp125: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v121:=A[0];
      v122:=Scalar('INTEGER');
      v123:=Scalar('INTEGER');
      v124:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v122.V.Put(p4([]));
      v123.V.Put(ArcBinary('DIV',v122,Num(64)));
      if ArcBinary('=',v123,Num(3)).V.Truth then begin
        Exit;
      end;
      tmp125 := ArcBinary('MOD',ArcBinary('DIV',v122,Num(8)),Num(8)).V.Clone;
      if Matches(tmp125,Num(0),nil) then begin
        p100([v124,v122,Num(2)]);
        H.Call('Strings.print',[v121,TextValue(#102#105#97#100#100#32#37#115),v124]);
      end else
      if Matches(tmp125,Num(1),nil) then begin
        p100([v124,v122,Num(2)]);
        H.Call('Strings.print',[v121,TextValue(#102#105#109#117#108#32#37#115),v124]);
      end else
      if Matches(tmp125,Num(2),nil) then begin
        p100([v124,v122,Num(2)]);
        H.Call('Strings.print',[v121,TextValue(#102#105#99#111#109#32#37#115),v124]);
      end else
      if Matches(tmp125,Num(3),nil) then begin
        p100([v124,v122,Num(2)]);
        H.Call('Strings.print',[v121,TextValue(#102#105#99#111#109#112#32#37#115),v124]);
      end else
      if Matches(tmp125,Num(4),nil) then begin
        p100([v124,v122,Num(2)]);
        H.Call('Strings.print',[v121,TextValue(#102#105#115#117#98#32#37#115),v124]);
      end else
      if Matches(tmp125,Num(5),nil) then begin
        p100([v124,v122,Num(2)]);
        H.Call('Strings.print',[v121,TextValue(#102#105#115#117#98#114#32#37#115),v124]);
      end else
      if Matches(tmp125,Num(6),nil) then begin
        p100([v124,v122,Num(2)]);
        H.Call('Strings.print',[v121,TextValue(#102#105#100#105#118#32#37#115),v124]);
      end else
      if Matches(tmp125,Num(7),nil) then begin
        p100([v124,v122,Num(2)]);
        H.Call('Strings.print',[v121,TextValue(#102#105#100#105#118#114#32#37#115),v124]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p126(const A: array of ICell): ICell; { cmd_0DB }
    var
      v127: ICell;
      v128: ICell;
      v129: ICell;
      v130: ICell;
      tmp131: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v127:=A[0];
      v128:=Scalar('INTEGER');
      v129:=Scalar('INTEGER');
      v130:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v128.V.Put(p4([]));
      v129.V.Put(ArcBinary('DIV',v128,Num(64)));
      tmp131 := ArcBinary('MOD',ArcBinary('DIV',v128,Num(8)),Num(8)).V.Clone;
      if Matches(tmp131,Num(0),nil) then begin
        p100([v130,v128,Num(2)]);
        H.Call('Strings.print',[v127,TextValue(#102#105#108#100#32#37#115),v130]);
      end else
      if Matches(tmp131,Num(1),nil) then begin
      end else
      if Matches(tmp131,Num(2),nil) then begin
        p100([v130,v128,Num(2)]);
        H.Call('Strings.print',[v127,TextValue(#102#105#115#116#32#37#115),v130]);
      end else
      if Matches(tmp131,Num(3),nil) then begin
        p100([v130,v128,Num(2)]);
        H.Call('Strings.print',[v127,TextValue(#102#105#115#116#112#32#37#115),v130]);
      end else
      if Matches(tmp131,Num(4),nil) then begin
        if ArcBinary('=',v128,Num(224)).V.Truth then begin
          H.Call('Strings.print',[v127,TextValue(#102#101#110#105)]);
        end
        else
        if ArcBinary('=',v128,Num(225)).V.Truth then begin
          H.Call('Strings.print',[v127,TextValue(#102#100#105#115#105)]);
        end
        else
        if ArcBinary('=',v128,Num(226)).V.Truth then begin
          H.Call('Strings.print',[v127,TextValue(#102#99#108#101#120)]);
        end
        else
        if ArcBinary('=',v128,Num(227)).V.Truth then begin
          H.Call('Strings.print',[v127,TextValue(#102#105#110#105#116)]);
        end;
      end else
      if Matches(tmp131,Num(5),nil) then begin
        p100([v130,v128,Num(4)]);
        H.Call('Strings.print',[v127,TextValue(#102#108#100#32#37#115),v130]);
      end else
      if Matches(tmp131,Num(6),nil) then begin
      end else
      if Matches(tmp131,Num(7),nil) then begin
        p100([v130,v128,Num(4)]);
        H.Call('Strings.print',[v127,TextValue(#102#115#116#112#32#37#115),v130]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p132(const A: array of ICell): ICell; { cmd_0DD }
    var
      v133: ICell;
      v134: ICell;
      v135: ICell;
      v136: ICell;
      tmp137: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v133:=A[0];
      v134:=Scalar('INTEGER');
      v135:=Scalar('INTEGER');
      v136:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v134.V.Put(p4([]));
      v135.V.Put(ArcBinary('DIV',v134,Num(64)));
      if ArcBinary('=',v135,Num(3)).V.Truth then begin
        Exit;
      end;
      tmp137 := ArcBinary('MOD',ArcBinary('DIV',v134,Num(8)),Num(8)).V.Clone;
      if Matches(tmp137,Num(0),nil) then begin
        p100([v136,v134,Num(3)]);
        H.Call('Strings.print',[v133,TextValue(#102#108#100#32#32#37#115),v136]);
      end else
      if Matches(tmp137,Num(1),nil) then begin
      end else
      if Matches(tmp137,Num(2),nil) then begin
        p100([v136,v134,Num(3)]);
        H.Call('Strings.print',[v133,TextValue(#102#115#116#32#32#32#32#37#115),v136]);
      end else
      if Matches(tmp137,Num(3),nil) then begin
        p100([v136,v134,Num(3)]);
        H.Call('Strings.print',[v133,TextValue(#102#115#116#112#32#32#32#37#115),v136]);
      end else
      if Matches(tmp137,Num(4),nil) then begin
        p100([v136,v134,Num(6)]);
        H.Call('Strings.print',[v133,TextValue(#102#114#115#116#111#114#32#37#115),v136]);
      end else
      if Matches(tmp137,Num(5),nil) then begin
      end else
      if Matches(tmp137,Num(6),nil) then begin
        p100([v136,v134,Num(6)]);
        H.Call('Strings.print',[v133,TextValue(#102#115#97#118#101#32#32#37#115),v136]);
      end else
      if Matches(tmp137,Num(7),nil) then begin
        p100([v136,v134,Num(1)]);
        H.Call('Strings.print',[v133,TextValue(#102#115#116#115#119#32#32#37#115),v136]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p138(const A: array of ICell): ICell; { cmd_0DE }
    var
      v139: ICell;
      v140: ICell;
      v141: ICell;
      v142: ICell;
      tmp143: ICell;
      tmp144: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v139:=A[0];
      v140:=Scalar('INTEGER');
      v141:=Scalar('INTEGER');
      v142:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v140.V.Put(p4([]));
      v141.V.Put(ArcBinary('DIV',v140,Num(64)));
      if ArcBinary('=',v141,Num(3)).V.Truth then begin
        tmp143 := ArcBinary('MOD',ArcBinary('DIV',v140,Num(8)),Num(8)).V.Clone;
        if Matches(tmp143,Num(0),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#97#100#100#112#32#32#37#115#44#115#116),v142]);
        end else
        if Matches(tmp143,Num(1),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#109#117#108#112#32#32#37#115#44#115#116),v142]);
        end else
        if Matches(tmp143,Num(2),nil) then begin
        end else
        if Matches(tmp143,Num(3),nil) then begin
          if ArcBinary('=',v140,Num(217)).V.Truth then begin
            H.Call('Strings.print',[v139,TextValue(#102#99#111#109#112#112)]);
          end;
        end else
        if Matches(tmp143,Num(4),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#115#117#98#114#112#32#37#115#44#115#116),v142]);
        end else
        if Matches(tmp143,Num(5),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#115#117#98#112#32#32#37#115#44#115#116),v142]);
        end else
        if Matches(tmp143,Num(6),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#100#105#118#114#112#32#37#115#44#115#116),v142]);
        end else
        if Matches(tmp143,Num(7),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#100#105#118#112#32#32#37#115#44#115#116),v142]);
        end else
        raise EMxFault.Create('CASE range');
      end
      else begin
        tmp144 := ArcBinary('MOD',ArcBinary('DIV',v140,Num(8)),Num(8)).V.Clone;
        if Matches(tmp144,Num(0),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#105#97#100#100#32#37#115),v142]);
        end else
        if Matches(tmp144,Num(1),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#105#109#117#108#32#37#115),v142]);
        end else
        if Matches(tmp144,Num(2),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#105#99#111#109#32#37#115),v142]);
        end else
        if Matches(tmp144,Num(3),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#105#99#111#109#112#32#37#115),v142]);
        end else
        if Matches(tmp144,Num(4),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#105#115#117#98#114#32#37#115),v142]);
        end else
        if Matches(tmp144,Num(5),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#105#115#117#98#32#37#115),v142]);
        end else
        if Matches(tmp144,Num(6),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#105#100#105#118#114#32#37#115),v142]);
        end else
        if Matches(tmp144,Num(7),nil) then begin
          p100([v142,v140,Num(1)]);
          H.Call('Strings.print',[v139,TextValue(#102#105#100#105#118#32#37#115),v142]);
        end else
        raise EMxFault.Create('CASE range');
      end;
    end;
    function p145(const A: array of ICell): ICell; { cmd_0FF }
    var
      v146: ICell;
      v147: ICell;
      v148: ICell;
      tmp149: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v146:=A[0];
      v147:=Scalar('INTEGER');
      v148:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v147.V.Put(p4([]));
      tmp149 := ArcBinary('MOD',ArcBinary('DIV',v147,Num(8)),Num(8)).V.Clone;
      if Matches(tmp149,Num(0),nil) then begin
        p35([v148,v147,Num(1)]);
        H.Call('Strings.print',[v146,TextValue(#105#110#99#32#37#115),v148]);
      end else
      if Matches(tmp149,Num(1),nil) then begin
        p35([v148,v147,Num(1)]);
        H.Call('Strings.print',[v146,TextValue(#100#101#99#32#37#115),v148]);
      end else
      if Matches(tmp149,Num(2),nil) then begin
        p35([v148,v147,Num(1)]);
        H.Call('Strings.print',[v146,TextValue(#99#97#108#108#32#91#37#115#93),v148]);
      end else
      if Matches(tmp149,Num(3),nil) then begin
        p35([v148,v147,Num(1)]);
        H.Call('Strings.print',[v146,TextValue(#99#97#108#108#32#91#42#93#91#37#115#93),v148]);
      end else
      if Matches(tmp149,Num(4),nil) then begin
        p35([v148,v147,Num(1)]);
        H.Call('Strings.print',[v146,TextValue(#106#109#112#32#32#91#37#115#93),v148]);
      end else
      if Matches(tmp149,Num(5),nil) then begin
        p35([v148,v147,Num(1)]);
        H.Call('Strings.print',[v146,TextValue(#106#109#112#108#32#91#37#115#93),v148]);
      end else
      if Matches(tmp149,Num(6),nil) then begin
        p35([v148,v147,Num(1)]);
        H.Call('Strings.print',[v146,TextValue(#112#117#115#104#32#37#115),v148]);
      end else
      if Matches(tmp149,Num(7),nil) then begin
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p150(const A: array of ICell): ICell; { cmd_0FE }
    var
      v151: ICell;
      v152: ICell;
      v153: ICell;
      tmp154: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v151:=A[0];
      v152:=Scalar('INTEGER');
      v153:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v152.V.Put(p4([]));
      tmp154 := ArcBinary('MOD',ArcBinary('DIV',v152,Num(8)),Num(8)).V.Clone;
      if Matches(tmp154,Num(0),nil) then begin
        p35([v153,v152,Num(0)]);
        H.Call('Strings.print',[v151,TextValue(#105#110#99#32#37#115),v153]);
      end else
      if Matches(tmp154,Num(1),nil) then begin
        p35([v153,v152,Num(0)]);
        H.Call('Strings.print',[v151,TextValue(#100#101#99#32#37#115),v153]);
      end else
      if Matches(tmp154,Num(2),nil) then begin
      end else
      if Matches(tmp154,Num(3),nil) then begin
      end else
      if Matches(tmp154,Num(4),nil) then begin
      end else
      if Matches(tmp154,Num(5),nil) then begin
      end else
      if Matches(tmp154,Num(6),nil) then begin
      end else
      if Matches(tmp154,Num(7),nil) then begin
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p155(const A: array of ICell): ICell; { cmd_0F6 }
    var
      v156: ICell;
      v157: ICell;
      v158: ICell;
      tmp159: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v156:=A[0];
      v157:=Scalar('INTEGER');
      v158:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v157.V.Put(p4([]));
      tmp159 := ArcBinary('MOD',ArcBinary('DIV',v157,Num(8)),Num(8)).V.Clone;
      if Matches(tmp159,Num(0),nil) then begin
        p35([v158,v157,Num(0)]);
        H.Call('Strings.print',[v156,TextValue(#116#101#115#116#32#37#115#44#48#37#36#50#104#104),v158,p4([])]);
      end else
      if Matches(tmp159,Num(1),nil) then begin
      end else
      if Matches(tmp159,Num(2),nil) then begin
        p35([v158,v157,Num(0)]);
        H.Call('Strings.print',[v156,TextValue(#110#111#116#32#37#115),v158]);
      end else
      if Matches(tmp159,Num(3),nil) then begin
        p35([v158,v157,Num(0)]);
        H.Call('Strings.print',[v156,TextValue(#110#101#103#32#37#115),v158]);
      end else
      if Matches(tmp159,Num(4),nil) then begin
        p35([v158,v157,Num(0)]);
        H.Call('Strings.print',[v156,TextValue(#109#117#108#32#97#108#44#37#115),v158]);
      end else
      if Matches(tmp159,Num(5),nil) then begin
        p35([v158,v157,Num(0)]);
        H.Call('Strings.print',[v156,TextValue(#105#109#117#108#32#97#108#44#37#115),v158]);
      end else
      if Matches(tmp159,Num(6),nil) then begin
        p35([v158,v157,Num(0)]);
        H.Call('Strings.print',[v156,TextValue(#100#105#118#32#97#108#44#37#115),v158]);
      end else
      if Matches(tmp159,Num(7),nil) then begin
        p35([v158,v157,Num(0)]);
        H.Call('Strings.print',[v156,TextValue(#105#100#105#118#32#97#108#44#37#115),v158]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p160(const A: array of ICell): ICell; { cmd_0F7 }
    var
      v161: ICell;
      v162: ICell;
      v163: ICell;
      tmp164: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v161:=A[0];
      v162:=Scalar('INTEGER');
      v163:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v162.V.Put(p4([]));
      tmp164 := ArcBinary('MOD',ArcBinary('DIV',v162,Num(8)),Num(8)).V.Clone;
      if Matches(tmp164,Num(0),nil) then begin
        p35([v163,v162,Num(1)]);
        H.Call('Strings.print',[v161,TextValue(#116#101#115#116#32#37#115#44#48#37#36#52#104#104),v163,p7([])]);
      end else
      if Matches(tmp164,Num(1),nil) then begin
      end else
      if Matches(tmp164,Num(2),nil) then begin
        p35([v163,v162,Num(1)]);
        H.Call('Strings.print',[v161,TextValue(#110#111#116#32#37#115),v163]);
      end else
      if Matches(tmp164,Num(3),nil) then begin
        p35([v163,v162,Num(1)]);
        H.Call('Strings.print',[v161,TextValue(#110#101#103#32#37#115),v163]);
      end else
      if Matches(tmp164,Num(4),nil) then begin
        p35([v163,v162,Num(1)]);
        H.Call('Strings.print',[v161,TextValue(#109#117#108#32#97#120#44#37#115),v163]);
      end else
      if Matches(tmp164,Num(5),nil) then begin
        p35([v163,v162,Num(1)]);
        H.Call('Strings.print',[v161,TextValue(#105#109#117#108#32#97#120#44#37#115),v163]);
      end else
      if Matches(tmp164,Num(6),nil) then begin
        p35([v163,v162,Num(1)]);
        H.Call('Strings.print',[v161,TextValue(#100#105#118#32#97#120#44#37#115),v163]);
      end else
      if Matches(tmp164,Num(7),nil) then begin
        p35([v163,v162,Num(1)]);
        H.Call('Strings.print',[v161,TextValue(#105#100#105#118#32#97#120#44#37#115),v163]);
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p165(const A: array of ICell): ICell; { cmd_0C6 }
    var
      v166: ICell;
      v167: ICell;
      v168: ICell;
      tmp169: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v166:=A[0];
      v167:=Scalar('INTEGER');
      v168:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v167.V.Put(p4([]));
      tmp169 := ArcBinary('MOD',ArcBinary('DIV',v167,Num(8)),Num(8)).V.Clone;
      if Matches(tmp169,Num(0),nil) then begin
        p35([v168,v167,Num(0)]);
        H.Call('Strings.print',[v166,TextValue(#109#111#118#32#37#115#44#48#37#36#50#104#104),v168,p4([])]);
      end else
      if Matches(tmp169,Num(1),nil) then begin
      end else
      if Matches(tmp169,Num(2),nil) then begin
      end else
      if Matches(tmp169,Num(3),nil) then begin
      end else
      if Matches(tmp169,Num(4),nil) then begin
      end else
      if Matches(tmp169,Num(5),nil) then begin
      end else
      if Matches(tmp169,Num(6),nil) then begin
      end else
      if Matches(tmp169,Num(7),nil) then begin
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p170(const A: array of ICell): ICell; { cmd_0C7 }
    var
      v171: ICell;
      v172: ICell;
      v173: ICell;
      tmp174: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v171:=A[0];
      v172:=Scalar('INTEGER');
      v173:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v172.V.Put(p4([]));
      tmp174 := ArcBinary('MOD',ArcBinary('DIV',v172,Num(8)),Num(8)).V.Clone;
      if Matches(tmp174,Num(0),nil) then begin
        p35([v173,v172,Num(1)]);
        H.Call('Strings.print',[v171,TextValue(#109#111#118#32#37#115#44#48#37#36#52#104#104),v173,p7([])]);
      end else
      if Matches(tmp174,Num(1),nil) then begin
      end else
      if Matches(tmp174,Num(2),nil) then begin
      end else
      if Matches(tmp174,Num(3),nil) then begin
      end else
      if Matches(tmp174,Num(4),nil) then begin
      end else
      if Matches(tmp174,Num(5),nil) then begin
      end else
      if Matches(tmp174,Num(6),nil) then begin
      end else
      if Matches(tmp174,Num(7),nil) then begin
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p175(const A: array of ICell): ICell; { cmd_08C }
    var
      v176: ICell;
      v177: ICell;
      v178: ICell;
      tmp179: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v176:=A[0];
      v177:=Scalar('INTEGER');
      v178:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v177.V.Put(p4([]));
      tmp179 := ArcBinary('MOD',ArcBinary('DIV',v177,Num(8)),Num(8)).V.Clone;
      if Matches(tmp179,Num(0),nil) then begin
        p35([v178,v177,Num(1)]);
        H.Call('Strings.print',[v176,TextValue(#109#111#118#32#37#115#44#101#115),v178]);
      end else
      if Matches(tmp179,Num(1),nil) then begin
        p35([v178,v177,Num(1)]);
        H.Call('Strings.print',[v176,TextValue(#109#111#118#32#37#115#44#99#115),v178]);
      end else
      if Matches(tmp179,Num(2),nil) then begin
        p35([v178,v177,Num(1)]);
        H.Call('Strings.print',[v176,TextValue(#109#111#118#32#37#115#44#115#115),v178]);
      end else
      if Matches(tmp179,Num(3),nil) then begin
        p35([v178,v177,Num(1)]);
        H.Call('Strings.print',[v176,TextValue(#109#111#118#32#37#115#44#100#115),v178]);
      end else
      if Matches(tmp179,Num(4),nil) then begin
      end else
      if Matches(tmp179,Num(5),nil) then begin
      end else
      if Matches(tmp179,Num(6),nil) then begin
      end else
      if Matches(tmp179,Num(7),nil) then begin
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p180(const A: array of ICell): ICell; { cmd_08E }
    var
      v181: ICell;
      v182: ICell;
      v183: ICell;
      tmp184: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v181:=A[0];
      v182:=Scalar('INTEGER');
      v183:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v182.V.Put(p4([]));
      tmp184 := ArcBinary('MOD',ArcBinary('DIV',v182,Num(8)),Num(8)).V.Clone;
      if Matches(tmp184,Num(0),nil) then begin
        p35([v183,v182,Num(1)]);
        H.Call('Strings.print',[v181,TextValue(#109#111#118#32#101#115#44#37#115),v183]);
      end else
      if Matches(tmp184,Num(1),nil) then begin
        p35([v183,v182,Num(1)]);
        H.Call('Strings.print',[v181,TextValue(#109#111#118#32#99#115#44#37#115),v183]);
      end else
      if Matches(tmp184,Num(2),nil) then begin
        p35([v183,v182,Num(1)]);
        H.Call('Strings.print',[v181,TextValue(#109#111#118#32#115#115#44#37#115),v183]);
      end else
      if Matches(tmp184,Num(3),nil) then begin
        p35([v183,v182,Num(1)]);
        H.Call('Strings.print',[v181,TextValue(#109#111#118#32#100#115#44#37#115),v183]);
      end else
      if Matches(tmp184,Num(4),nil) then begin
      end else
      if Matches(tmp184,Num(5),nil) then begin
      end else
      if Matches(tmp184,Num(6),nil) then begin
      end else
      if Matches(tmp184,Num(7),nil) then begin
      end else
      raise EMxFault.Create('CASE range');
    end;
    function p185(const A: array of ICell): ICell; { vis_cmd }
    var
      v186: ICell;
      v187: ICell;
      v188: ICell;
      v189: ICell;
      v190: ICell;
      tmp191: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v186:=A[0].V.Clone;
      v187:=A[1];
      v188:=ArcVector(Num(0),Num(31),Scalar('CHAR'));
      v189:=Scalar('INTEGER');
      v190:=Scalar('INTEGER');
      H.Call('Strings.print',[v187,TextValue(#63#63#63#32#48#37#36#50#104#104),v186]);
      tmp191 := v186.V.Clone;
      if Matches(tmp191,Num(55),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#97#97#97)]);
      end else
      if Matches(tmp191,Num(213),nil) then begin
        p96([v187]);
      end else
      if Matches(tmp191,Num(212),nil) then begin
        p92([v187]);
      end else
      if Matches(tmp191,Num(63),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#97#97#115)]);
      end else
      if Matches(tmp191,Num(18),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#97#100#99#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(16),nil) then begin
        p26([v188,Num(0),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#97#100#99#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(19),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#97#100#99#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(17),nil) then begin
        p26([v188,Num(1),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#97#100#99#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(20),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#97#100#99#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(21),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#97#100#99#32#97#120#44#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(26),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#115#98#98#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(24),nil) then begin
        p26([v188,Num(0),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#115#98#98#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(27),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#115#98#98#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(25),nil) then begin
        p26([v188,Num(1),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#115#98#98#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(28),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#115#98#98#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(29),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#115#98#98#32#97#120#44#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(128),nil) then begin
        p42([v187]);
      end else
      if Matches(tmp191,Num(129),nil) then begin
        p47([v187]);
      end else
      if Matches(tmp191,Num(131),nil) then begin
        p52([v187]);
      end else
      if Matches(tmp191,Num(2),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#97#100#100#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(0),nil) then begin
        p26([v188,Num(0),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#97#100#100#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(3),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#97#100#100#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(1),nil) then begin
        p26([v188,Num(1),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#97#100#100#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(4),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#97#100#100#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(5),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#97#100#100#32#97#120#44#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(42),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#115#117#98#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(40),nil) then begin
        p26([v188,Num(0),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#115#117#98#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(43),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#115#117#98#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(41),nil) then begin
        p26([v188,Num(1),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#115#117#98#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(44),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#115#117#98#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(45),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#115#117#98#32#97#120#44#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(34),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#97#110#100#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(32),nil) then begin
        p26([v188,Num(0),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#97#110#100#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(35),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#97#110#100#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(33),nil) then begin
        p26([v188,Num(1),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#97#110#100#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(36),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#97#110#100#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(37),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#97#110#100#32#97#120#44#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(50),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#120#111#114#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(48),nil) then begin
        p26([v188,Num(0),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#120#111#114#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(51),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#120#111#114#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(49),nil) then begin
        p26([v188,Num(1),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#120#111#114#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(52),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#120#111#114#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(53),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#120#111#114#32#97#120#44#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(232),nil) then begin
        v189.V.Put(p7([]));
        H.Call('Strings.print',[v187,TextValue(#99#97#108#108#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',v3,v189),Num(65536))]);
      end else
      if Matches(tmp191,Num(255),nil) then begin
        p145([v187]);
      end else
      if Matches(tmp191,Num(154),nil) then begin
        v189.V.Put(p7([]));
        v190.V.Put(p7([]));
        H.Call('Strings.print',[v187,TextValue(#99#97#108#108#32#48#37#36#52#104#104#91#48#37#36#52#104#104#93),v190,v189]);
      end else
      if Matches(tmp191,Num(234),nil) then begin
        v189.V.Put(p7([]));
        v190.V.Put(p7([]));
        H.Call('Strings.print',[v187,TextValue(#106#109#112#32#48#37#36#52#104#104#91#48#37#36#52#104#104#93),v190,v189]);
      end else
      if Matches(tmp191,Num(152),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#99#98#119)]);
      end else
      if Matches(tmp191,Num(248),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#99#108#99)]);
      end else
      if Matches(tmp191,Num(252),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#99#108#100)]);
      end else
      if Matches(tmp191,Num(250),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#99#108#105)]);
      end else
      if Matches(tmp191,Num(245),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#99#109#99)]);
      end else
      if Matches(tmp191,Num(58),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#99#109#112#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(56),nil) then begin
        p26([v188,Num(0),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#99#109#112#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(59),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#99#109#112#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(57),nil) then begin
        p26([v188,Num(1),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#99#109#112#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(60),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#99#109#112#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(61),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#99#109#112#32#97#120#44#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(153),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#99#119#100)]);
      end else
      if Matches(tmp191,Num(39),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#100#97#97)]);
      end else
      if Matches(tmp191,Num(47),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#100#97#115)]);
      end else
      if Matches(tmp191,Num(72),Num(79)) then begin
        p8([v188,ArcBinary('MOD',v186,Num(8)),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#100#101#99#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(254),nil) then begin
        p150([v187]);
      end else
      if Matches(tmp191,Num(246),nil) then begin
        p155([v187]);
      end else
      if Matches(tmp191,Num(247),nil) then begin
        p160([v187]);
      end else
      if Matches(tmp191,Num(244),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#104#108#116)]);
      end else
      if Matches(tmp191,Num(228),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#105#110#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(229),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#105#110#32#97#120#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(230),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#111#117#116#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(231),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#111#117#116#32#97#120#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(236),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#105#110#32#97#108#44#91#100#120#93)]);
      end else
      if Matches(tmp191,Num(237),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#105#110#32#97#120#44#91#100#120#93)]);
      end else
      if Matches(tmp191,Num(238),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#111#117#116#32#97#108#44#91#100#120#93)]);
      end else
      if Matches(tmp191,Num(239),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#111#117#116#32#97#120#44#91#100#120#93)]);
      end else
      if Matches(tmp191,Num(64),Num(71)) then begin
        p8([v188,ArcBinary('MOD',v186,Num(8)),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#105#110#99#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(204),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#105#110#116#32#51)]);
      end else
      if Matches(tmp191,Num(205),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#105#110#116#32#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(206),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#105#110#116#111#32#52)]);
      end else
      if Matches(tmp191,Num(207),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#105#114#101#116)]);
      end else
      if Matches(tmp191,Num(112),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#111#32#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(113),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#110#111#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(114),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#99#32#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(115),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#110#99#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(116),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#122#32#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(117),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#110#122#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(118),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#98#101#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(119),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#97#32#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(120),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#115#32#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(121),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#110#115#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(122),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#112#32#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(123),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#110#112#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(124),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#108#32#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(125),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#103#101#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(126),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#108#101#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(127),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#103#32#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(233),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#109#112#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p7([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(235),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#109#112#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(227),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#106#99#120#122#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(159),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#108#97#104#102)]);
      end else
      if Matches(tmp191,Num(196),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#108#101#115#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(197),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#108#100#115#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(141),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#108#101#97#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(240),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#108#111#99#107)]);
      end else
      if Matches(tmp191,Num(224),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#108#111#111#112#110#122#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(225),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#108#111#111#112#122#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(226),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#108#111#111#112#32#48#37#36#52#104#104),ArcBinary('MOD',ArcBinary('+',p5([]),v3),Num(65536))]);
      end else
      if Matches(tmp191,Num(138),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(136),nil) then begin
        p26([v188,Num(0),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(139),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(137),nil) then begin
        p26([v188,Num(1),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(160),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#97#108#44#91#48#37#36#52#104#104#93),p7([])]);
      end else
      if Matches(tmp191,Num(161),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#97#120#44#91#48#37#36#52#104#104#93),p7([])]);
      end else
      if Matches(tmp191,Num(162),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#91#48#37#36#52#104#104#93#44#97#108),p7([])]);
      end else
      if Matches(tmp191,Num(163),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#91#48#37#36#52#104#104#93#44#97#120),p7([])]);
      end else
      if Matches(tmp191,Num(176),Num(183)) then begin
        p8([v188,ArcBinary('MOD',v186,Num(8)),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#37#115#44#48#37#36#50#104#104),v188,p4([])]);
      end else
      if Matches(tmp191,Num(184),Num(191)) then begin
        p8([v188,ArcBinary('MOD',v186,Num(8)),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#109#111#118#32#37#115#44#48#37#36#52#104#104),v188,p7([])]);
      end else
      if Matches(tmp191,Num(198),nil) then begin
        p165([v187]);
      end else
      if Matches(tmp191,Num(199),nil) then begin
        p170([v187]);
      end else
      if Matches(tmp191,Num(140),nil) then begin
        p175([v187]);
      end else
      if Matches(tmp191,Num(142),nil) then begin
        p180([v187]);
      end else
      if Matches(tmp191,Num(143),nil) then begin
        p57([v187]);
      end else
      if Matches(tmp191,Num(144),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#110#111#112)]);
      end else
      if Matches(tmp191,Num(10),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#111#114#32#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(8),nil) then begin
        p26([v188,Num(0),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#111#114#32#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(11),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#111#114#32#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(9),nil) then begin
        p26([v188,Num(1),Num(0)]);
        H.Call('Strings.print',[v187,TextValue(#111#114#32#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(12),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#111#114#32#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(13),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#111#114#32#32#97#120#44#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(88),Num(95)) then begin
        p8([v188,ArcBinary('MOD',v186,Num(8)),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#112#111#112#32#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(80),Num(87)) then begin
        p8([v188,ArcBinary('MOD',v186,Num(8)),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#112#117#115#104#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(7),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#111#112#32#32#101#115)]);
      end else
      if Matches(tmp191,Num(23),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#111#112#32#32#115#115)]);
      end else
      if Matches(tmp191,Num(31),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#111#112#32#32#100#115)]);
      end else
      if Matches(tmp191,Num(6),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#117#115#104#32#101#115)]);
      end else
      if Matches(tmp191,Num(14),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#117#115#104#32#99#115)]);
      end else
      if Matches(tmp191,Num(22),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#117#115#104#32#115#115)]);
      end else
      if Matches(tmp191,Num(30),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#117#115#104#32#100#115)]);
      end else
      if Matches(tmp191,Num(157),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#111#112#102)]);
      end else
      if Matches(tmp191,Num(156),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#117#115#104#102)]);
      end else
      if Matches(tmp191,Num(243),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#114#101#112#122)]);
      end else
      if Matches(tmp191,Num(242),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#114#101#112#110#122)]);
      end else
      if Matches(tmp191,Num(195),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#114#101#116)]);
      end else
      if Matches(tmp191,Num(203),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#114#101#116#32#115#101#103)]);
      end else
      if Matches(tmp191,Num(194),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#114#101#116#32#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(202),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#114#101#116#32#115#101#103#44#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(158),nil) then begin
        v187.V.Put(TextValue(#115#97#104#102));
      end else
      if Matches(tmp191,Num(249),nil) then begin
        v187.V.Put(TextValue(#115#116#99));
      end else
      if Matches(tmp191,Num(253),nil) then begin
        v187.V.Put(TextValue(#115#116#100));
      end else
      if Matches(tmp191,Num(251),nil) then begin
        v187.V.Put(TextValue(#115#116#105));
      end else
      if Matches(tmp191,Num(166),nil) then begin
        v187.V.Put(TextValue(#99#109#112#115));
      end else
      if Matches(tmp191,Num(167),nil) then begin
        v187.V.Put(TextValue(#99#109#112#115#32#119#111#114#100));
      end else
      if Matches(tmp191,Num(164),nil) then begin
        v187.V.Put(TextValue(#109#111#118#115));
      end else
      if Matches(tmp191,Num(165),nil) then begin
        v187.V.Put(TextValue(#109#111#118#115#32#119#111#114#100));
      end else
      if Matches(tmp191,Num(174),nil) then begin
        v187.V.Put(TextValue(#115#99#97#115));
      end else
      if Matches(tmp191,Num(175),nil) then begin
        v187.V.Put(TextValue(#115#99#97#115#32#119#111#114#100));
      end else
      if Matches(tmp191,Num(172),nil) then begin
        v187.V.Put(TextValue(#108#111#100#115));
      end else
      if Matches(tmp191,Num(173),nil) then begin
        v187.V.Put(TextValue(#108#111#100#115#32#119#111#114#100));
      end else
      if Matches(tmp191,Num(170),nil) then begin
        v187.V.Put(TextValue(#115#116#111#115));
      end else
      if Matches(tmp191,Num(171),nil) then begin
        v187.V.Put(TextValue(#115#116#111#115#32#119#111#114#100));
      end else
      if Matches(tmp191,Num(155),nil) then begin
        v187.V.Put(TextValue(#119#97#105#116));
      end else
      if Matches(tmp191,Num(215),nil) then begin
        v187.V.Put(TextValue(#120#108#97#116));
      end else
      if Matches(tmp191,Num(132),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#116#101#115#116#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(133),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#116#101#115#116#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(168),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#116#101#115#116#32#97#108#44#48#37#36#50#104#104),p4([])]);
      end else
      if Matches(tmp191,Num(169),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#116#101#115#116#32#97#120#44#48#37#36#50#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(134),nil) then begin
        p26([v188,Num(0),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#120#99#104#103#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(135),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#120#99#104#103#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(145),Num(151)) then begin
        p8([v188,ArcBinary('MOD',v186,Num(8)),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#120#99#104#103#32#97#120#44#37#115),v188]);
      end else
      if Matches(tmp191,Num(98),nil) then begin
        p26([v188,Num(1),Num(1)]);
        H.Call('Strings.print',[v187,TextValue(#98#111#117#110#100#32#37#115),v188]);
      end else
      if Matches(tmp191,Num(200),nil) then begin
        v189.V.Put(p7([]));
        v190.V.Put(p4([]));
        H.Call('Strings.print',[v187,TextValue(#101#110#116#101#114#32#48#37#36#52#104#104#44#48#37#36#50#104#104),v189,v190]);
      end else
      if Matches(tmp191,Num(201),nil) then begin
        v187.V.Put(TextValue(#108#101#97#118#101));
      end else
      if Matches(tmp191,Num(97),nil) then begin
        v187.V.Put(TextValue(#112#111#112#97));
      end else
      if Matches(tmp191,Num(96),nil) then begin
        v187.V.Put(TextValue(#112#117#115#104#97));
      end else
      if Matches(tmp191,Num(106),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#117#115#104#32#48#37#36#52#104#104),p5([])]);
      end else
      if Matches(tmp191,Num(104),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#112#117#115#104#32#48#37#36#52#104#104),p7([])]);
      end else
      if Matches(tmp191,Num(38),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#115#101#103#32#32#101#115)]);
      end else
      if Matches(tmp191,Num(54),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#115#101#103#32#32#115#115)]);
      end else
      if Matches(tmp191,Num(46),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#115#101#103#32#32#99#115)]);
      end else
      if Matches(tmp191,Num(62),nil) then begin
        H.Call('Strings.print',[v187,TextValue(#115#101#103#32#32#100#115)]);
      end else
      if Matches(tmp191,Num(208),nil) then begin
        p72([v187]);
      end else
      if Matches(tmp191,Num(209),nil) then begin
        p77([v187]);
      end else
      if Matches(tmp191,Num(210),nil) then begin
        p82([v187]);
      end else
      if Matches(tmp191,Num(211),nil) then begin
        p87([v187]);
      end else
      if Matches(tmp191,Num(192),nil) then begin
        p62([v187]);
      end else
      if Matches(tmp191,Num(193),nil) then begin
        p67([v187]);
      end else
      if Matches(tmp191,Num(216),nil) then begin
        p109([v187]);
      end else
      if Matches(tmp191,Num(217),nil) then begin
        p114([v187]);
      end else
      if Matches(tmp191,Num(218),nil) then begin
        p120([v187]);
      end else
      if Matches(tmp191,Num(219),nil) then begin
        p126([v187]);
      end else
      if Matches(tmp191,Num(221),nil) then begin
        p132([v187]);
      end else
      if Matches(tmp191,Num(222),nil) then begin
        p138([v187]);
      end else
      begin
      end;
    end;
    function p192(const A: array of ICell): ICell; { vis_code }
    var
      v193: ICell;
      v194: ICell;
      tmp195: Integer;
      tmp196: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v193:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      v194:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      v3.V.Put(Num(2));
      while ArcBinary('<=',v3,Builtin('HIGH',[v2])).V.Truth do begin
        ExCheckpoint;
        H.Lookup('re.i').V.Put(v3);
        p185([p4([]),v193]);
        H.Call('StdIO.print',[TextValue(#48#37#36#52#104#104#58#32),H.Lookup('re.i')]);
        v194.V.Put(TextValue(''));
        H.Lookup('re.j').V.Put(H.Lookup('re.i'));
        tmp195 := ArcBinary('-',v3,Num(1)).V.N;
        tmp196 := Num(1).V.N;
        while InLoop(H.Lookup('re.j'),tmp195,tmp196) do begin
          ExCheckpoint;
          H.Call('Strings.append',[v194,TextValue(#37#36#50#104),v2.V.Item(H.Lookup('re.j').V.N)]);
          Advance(H.Lookup('re.j'),tmp196);
        end;
        H.Call('StdIO.print',[TextValue(#37#45#49#53#115#32#32#37#115#92#110),v194,v193]);
      end;
    end;
    function p197(const A: array of ICell): ICell; { chk_io }
    var
      v198: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v198:=A[0].V.Clone;
      if H.Lookup('BIO.done').V.Truth then begin
        Exit;
      end;
      H.Call('Terminal.perror',[H.Lookup('BIO.error'),TextValue(#73#79#32#101#114#114#111#114#44#32#102#105#108#101#32#34#37#115#34#44#32#37#37#115#46#92#110),v198]);
      Builtin('HALT',[H.Lookup('BIO.error')]);
    end;
  begin
    Result:=nil;
    v1:=ArcVector(Num(0),Num(-1),Scalar('CHAR'));
    v2:=ArcVector(Num(0),Num(-1),Scalar('CHAR'));
    v3:=Scalar('INTEGER');
    v199:=H.NewValue('BIO.FILE');
    v200:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
    H.Call('re.STORAGE.NEW.Heap.NEW',[v2]);
    if ArcBinary('#',Builtin('LEN',[H.Lookup('tskArgs.words')]),Num(1)).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#114#101#32#60#99#111#100#101#32#102#105#108#101#32#110#97#109#101#62#92#110)]);
      Builtin('HALT',[]);
    end;
    H.Call('Strings.print',[v200,TextValue(#37#115#46#111#98#106),H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
    H.Call('BIO.open',[v199,v200,TextValue(#114)]);
    p197([v200]);
    H.Call('BIO.close',[v199]);
    p197([v200]);
    if Entry='nb' then Exit(p4(Args));
    if Entry='nsb' then Exit(p5(Args));
    if Entry='nw' then Exit(p7(Args));
    if Entry='reg_mnem' then Exit(p8(Args));
    if Entry='access_mode' then Exit(p14(Args));
    if Entry='app_size' then Exit(p21(Args));
    if Entry='prm2' then Exit(p26(Args));
    if Entry='prm1' then Exit(p35(Args));
    if Entry='cmd_080' then Exit(p42(Args));
    if Entry='cmd_081' then Exit(p47(Args));
    if Entry='cmd_083' then Exit(p52(Args));
    if Entry='cmd_08F' then Exit(p57(Args));
    if Entry='cmd_0C0' then Exit(p62(Args));
    if Entry='cmd_0C1' then Exit(p67(Args));
    if Entry='cmd_0D0' then Exit(p72(Args));
    if Entry='cmd_0D1' then Exit(p77(Args));
    if Entry='cmd_0D2' then Exit(p82(Args));
    if Entry='cmd_0D3' then Exit(p87(Args));
    if Entry='cmd_0D4' then Exit(p92(Args));
    if Entry='cmd_0D5' then Exit(p96(Args));
    if Entry='prm1fpp' then Exit(p100(Args));
    if Entry='cmd_0D8' then Exit(p109(Args));
    if Entry='cmd_0D9' then Exit(p114(Args));
    if Entry='cmd_0DA' then Exit(p120(Args));
    if Entry='cmd_0DB' then Exit(p126(Args));
    if Entry='cmd_0DD' then Exit(p132(Args));
    if Entry='cmd_0DE' then Exit(p138(Args));
    if Entry='cmd_0FF' then Exit(p145(Args));
    if Entry='cmd_0FE' then Exit(p150(Args));
    if Entry='cmd_0F6' then Exit(p155(Args));
    if Entry='cmd_0F7' then Exit(p160(Args));
    if Entry='cmd_0C6' then Exit(p165(Args));
    if Entry='cmd_0C7' then Exit(p170(Args));
    if Entry='cmd_08C' then Exit(p175(Args));
    if Entry='cmd_08E' then Exit(p180(Args));
    if Entry='vis_cmd' then Exit(p185(Args));
    if Entry='vis_code' then Exit(p192(Args));
    if Entry='chk_io' then Exit(p197(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.FILE']);
  H.Require(['BIO.close']);
  H.Require(['BIO.done']);
  H.Require(['BIO.error']);
  H.Require(['BIO.open']);
  H.Require(['StdIO.print']);
  H.Require(['Strings.append']);
  H.Require(['Strings.print']);
  H.Require(['Terminal.perror']);
  H.Require(['Terminal.print']);
  H.Require(['re.STORAGE.NEW.Heap.NEW']);
  H.Require(['re.i']);
  H.Require(['re.j']);
  H.Require(['tskArgs.words']);
  Result:=Main([]);
end;
end.

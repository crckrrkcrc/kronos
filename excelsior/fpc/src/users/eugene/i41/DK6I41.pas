unit DK6I41;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { DK6I41 }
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
    v153: ICell;
    v154: ICell;
    v155: ICell;
    v156: ICell;
    tmp157: ICell;
    tmp158: ICell;
    tmp159: ICell;
    tmp160: ICell;
    tmp161: ICell;
    tmp162: ICell;
    function p25(const A: array of ICell): ICell; { MOVE }
    var
      v26: ICell;
      v27: ICell;
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v26:=A[0].V.Clone;
      v27:=A[1].V.Clone;
      v28:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p29(const A: array of ICell): ICell; { out }
    var
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v30:=A[0].V.Clone;
      v31:=A[1].V.Clone;
      Result:=H.Call('DK6I41.CODE.out.3bb4221452',A);
    end;
    function p32(const A: array of ICell): ICell; { SETM }
    var
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v33:=A[0].V.Clone;
      Result:=H.Call('DK6I41.CODE.SETM.c6114fcdb9',A);
    end;
    function p34(const A: array of ICell): ICell; { GETM }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('DK6I41.CODE.GETM.a3a53b9218',A);
    end;
    function p35(const A: array of ICell): ICell; { TRANSFER }
    var
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v36:=A[0];
      v37:=A[1];
      Result:=H.Call('DK6I41.CODE.TRANSFER.b6b1ecf2b1',A);
    end;
    function p38(const A: array of ICell): ICell; { ticker }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('>',v19,Num(0)).V.Truth then begin
        Builtin('DEC',[v19]);
        if ArcBinary('=',v19,Num(0)).V.Truth then begin
          v19.V.Put(Num(0));
          v20.V.Put(ArcBinary('#',v11.V.Deref.V.Item(Num(1).V.N),Character(0)));
          StoreValue(v11.V.Deref.V.Item(Num(1).V.N),Character(0));
          H.Call('Scheduler.Send',[v17]);
        end;
      end;
    end;
    function p39(const A: array of ICell): ICell; { trap_proc }
    var
      v40: ICell;
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v40:=Scalar('BITSET');
      v41:=Scalar('INTEGER');
      while True do begin
        ExCheckpoint;
        p29([v3,Num(0)]);
        if ArcBinary('#',v12.V.Deref.V.Item(Num(3).V.N),Character(0)).V.Truth then begin
          v40.V.Put(CastTo(Scalar('BITSET'),v12.V.Deref.V.Item(Num(1).V.N)));
          StoreValue(v12.V.Deref.V.Item(Num(3).V.N),Character(0));
          if ArcBinary('IN',Num(2),v40).V.Truth then begin
            v41.V.Put(Num(0));
            if ArcBinary('IN',Num(4),v40).V.Truth then begin
              Builtin('INC',[v41,Num(1)]);
            end;
            if ArcBinary('IN',Num(5),v40).V.Truth then begin
              Builtin('INC',[v41,Num(2)]);
            end;
            if ArcUnary('NOT',ArcBinary('IN',Num(3),v40)).V.Truth then begin
              Builtin('INC',[v41,Num(4)]);
            end;
            v16.V.Item(v41.V.N).V.Field('mount').V.Put(Bool(False));
          end;
          if ArcBinary('IN',Num(0),v40).V.Truth then begin
            v23.V.Put(v40);
            H.Call('Scheduler.Send',[v17]);
            v19.V.Put(Num(0));
          end;
        end;
        p35([v24,v24]);
      end;
    end;
    function p42(const A: array of ICell): ICell; { exec }
    begin
      Result:=nil;
      CheckCount(A,0);
      StoreValue(v11.V.Deref.V.Item(Num(1).V.N),Character(255));
      p29([v3,Num(1)]);
      H.Call('Scheduler.InitSignal',[v17]);
      v20.V.Put(Bool(False));
      v19.V.Put(Num(200));
      H.Call('Scheduler.Wait',[v17]);
      if v20.V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p43(const A: array of ICell): ICell; { reset }
    var
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v44:=Scalar('ADDRESS');
      v45:=Scalar('BOOLEAN');
      p29([v3,Num(2)]);
      p29([v3,Num(0)]);
      v44.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v4,Num(4)))));
      StoreValue(v44.V.Deref.V.Item(Num(0).V.N),Character(1));
      StoreValue(v44.V.Deref.V.Item(Num(1).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(2).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',v5,Num(16))));
      StoreValue(v44.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v44.V.Deref.V.Item(Num(4).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v5,Num(16))));
      StoreValue(v44.V.Deref.V.Item(Num(5).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v5,Num(4096))));
      StoreValue(v11.V.Deref.V.Item(Num(0).V.N),Character(1));
      StoreValue(v11.V.Deref.V.Item(Num(2).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',ArcBinary('+',v6,Num(4)),Num(16))));
      StoreValue(v11.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v11.V.Deref.V.Item(Num(4).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',ArcBinary('+',v6,Num(4)),Num(16))));
      StoreValue(v11.V.Deref.V.Item(Num(5).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',ArcBinary('+',v6,Num(4)),Num(4096))));
      StoreValue(v11.V.Deref.V.Item(Num(8).V.N),Character(1));
      StoreValue(v11.V.Deref.V.Item(Num(10).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',ArcBinary('+',v5,Num(14)),Num(16))));
      StoreValue(v11.V.Deref.V.Item(Num(11).V.N),Character(0));
      StoreValue(v11.V.Deref.V.Item(Num(12).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',ArcBinary('+',v5,Num(14)),Num(16))));
      StoreValue(v11.V.Deref.V.Item(Num(13).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',ArcBinary('+',v5,Num(14)),Num(4096))));
      StoreValue(v11.V.Deref.V.Item(Num(14).V.N),Character(4));
      StoreValue(v11.V.Deref.V.Item(Num(15).V.N),Character(0));
      StoreValue(v12.V.Deref.V.Item(Num(2).V.N),Character(0));
      StoreValue(v12.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v12.V.Deref.V.Item(Num(4).V.N),Character(0));
      StoreValue(v12.V.Deref.V.Item(Num(5).V.N),Character(0));
      StoreValue(v12.V.Deref.V.Item(Num(6).V.N),Character(0));
      StoreValue(v12.V.Deref.V.Item(Num(7).V.N),Character(0));
      v45.V.Put(p42([]));
      StoreValue(v12.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v12.V.Deref.V.Item(Num(8).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',v7,Num(16))));
      StoreValue(v12.V.Deref.V.Item(Num(9).V.N),Character(0));
      StoreValue(v12.V.Deref.V.Item(Num(10).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v7,Num(16))));
      StoreValue(v12.V.Deref.V.Item(Num(11).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v7,Num(4096))));
      StoreValue(v13.V.Deref.V.Item(Num(0).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(1).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(2).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(3).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(26).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(27).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(28).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(29).V.N),Character(0));
      Exit(v45.V.Clone);
    end;
    function p46(const A: array of ICell): ICell; { wrPWW }
    var
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v47:=A[0].V.Clone;
      v48:=A[1].V.Clone;
      v49:=A[2].V.Clone;
      v50:=A[3].V.Clone;
      v51:=A[4].V.Clone;
      v52:=A[5].V.Clone;
      v53:=A[6].V.Clone;
      v54:=Scalar('INTEGER');
      if ArcBinary('<',v47,Num(4)).V.Truth then begin
        StoreValue(v13.V.Deref.V.Item(Num(8).V.N),Character(3));
      end
      else begin
        StoreValue(v13.V.Deref.V.Item(Num(8).V.N),Character(0));
      end;
      StoreValue(v13.V.Deref.V.Item(Num(9).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(10).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',v47,Num(4))));
      StoreValue(v13.V.Deref.V.Item(Num(11).V.N),CastTo(Scalar('CHAR'),v52));
      StoreValue(v13.V.Deref.V.Item(Num(12).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(13).V.N),Character(0));
      StoreValue(v13.V.Deref.V.Item(Num(14).V.N),CastTo(Scalar('CHAR'),v48));
      StoreValue(v13.V.Deref.V.Item(Num(15).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v48,Num(8))));
      StoreValue(v13.V.Deref.V.Item(Num(16).V.N),CastTo(Scalar('CHAR'),v49));
      StoreValue(v13.V.Deref.V.Item(Num(17).V.N),CastTo(Scalar('CHAR'),v50));
      if ArcBinary('=',v53,Scalar('ADDRESS')).V.Truth then begin
        StoreValue(v13.V.Deref.V.Item(Num(18).V.N),Character(0));
        StoreValue(v13.V.Deref.V.Item(Num(19).V.N),Character(0));
        StoreValue(v13.V.Deref.V.Item(Num(20).V.N),Character(0));
        StoreValue(v13.V.Deref.V.Item(Num(21).V.N),Character(0));
      end
      else begin
        v54.V.Put(ArcBinary('*',ArcBinary('-',CastTo(Scalar('INTEGER'),v53),Num(15728640)),Num(4)));
        Builtin('ASSERT',[ArcBinary('>=',v54,Num(0))]);
        StoreValue(v13.V.Deref.V.Item(Num(18).V.N),CastTo(Scalar('CHAR'),ArcBinary('MOD',v54,Num(16))));
        StoreValue(v13.V.Deref.V.Item(Num(19).V.N),Character(0));
        StoreValue(v13.V.Deref.V.Item(Num(20).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v54,Num(16))));
        StoreValue(v13.V.Deref.V.Item(Num(21).V.N),CastTo(Scalar('CHAR'),ArcBinary('DIV',v54,Num(4096))));
      end;
      StoreValue(v13.V.Deref.V.Item(Num(22).V.N),CastTo(Scalar('CHAR'),v51));
      StoreValue(v13.V.Deref.V.Item(Num(23).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v51,Num(8))));
      StoreValue(v13.V.Deref.V.Item(Num(24).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v51,Num(16))));
      StoreValue(v13.V.Deref.V.Item(Num(25).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',v51,Num(24))));
    end;
    function p55(const A: array of ICell): ICell; { set_type }
    var
      v56: ICell;
      tmp57: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v56:=A[0].V.Clone;
      tmp57:=v16.V.Item(v56.V.N);
      StoreValue(v14.V.Deref.V.Item(Num(0).V.N),CastTo(Scalar('CHAR'),ArcField(H,[tmp57],'cyls','DK6I41.cyls')));
      StoreValue(v14.V.Deref.V.Item(Num(1).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',ArcField(H,[tmp57],'cyls','DK6I41.cyls'),Num(8))));
      StoreValue(v14.V.Deref.V.Item(Num(2).V.N),Character(0));
      StoreValue(v14.V.Deref.V.Item(Num(3).V.N),CastTo(Scalar('CHAR'),ArcField(H,[tmp57],'heads','DK6I41.heads')));
      StoreValue(v14.V.Deref.V.Item(Num(4).V.N),CastTo(Scalar('CHAR'),ArcField(H,[tmp57],'sec_no','DK6I41.sec_no')));
      StoreValue(v14.V.Deref.V.Item(Num(5).V.N),CastTo(Scalar('CHAR'),ArcField(H,[tmp57],'sec_sz','DK6I41.sec_sz')));
      StoreValue(v14.V.Deref.V.Item(Num(6).V.N),CastTo(Scalar('CHAR'),ArcBinary('>>',ArcField(H,[tmp57],'sec_sz','DK6I41.sec_sz'),Num(8))));
      if ArcBinary('<',v56,Num(4)).V.Truth then begin
        StoreValue(v14.V.Deref.V.Item(Num(7).V.N),Character(1));
      end
      else begin
        StoreValue(v14.V.Deref.V.Item(Num(7).V.N),Character(0));
      end;
      p46([v56,Num(0),Num(0),Num(0),Num(8),Num(0),v14]);
      Exit(p42([]).V.Clone);
    end;
    function p58(const A: array of ICell): ICell; { err? }
    var
      v59: ICell;
      v60: ICell;
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0];
      v60:=Scalar('INTEGER');
      v61:=Scalar('BITSET');
      v59.V.Put(Bool(False));
      if ArcBinary('#',v23,Scalar('BITSET')).V.Truth then begin
        v61.V.Put(v23);
        v23.V.Put(Scalar('BITSET'));
        if ArcUnary('NOT',ArcBinary('IN',Num(7),v61)).V.Truth then begin
          Exit(Bool(False).V.Clone);
        end;
        v59.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(6),v61)));
        v60.V.Put(Num(0));
        if ArcBinary('IN',Num(4),v61).V.Truth then begin
          Builtin('INC',[v60]);
        end;
        if ArcBinary('IN',Num(5),v61).V.Truth then begin
          Builtin('INC',[v60,Num(2)]);
        end;
        p46([v60,Num(0),Num(0),Num(0),Num(12),Num(1),v14]);
        if p42([]).V.Truth then begin
          Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
        end;
        if ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.NotReady').V.Clone);
        end;
        if ArcBinary('IN',Num(3),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.NotImplemented').V.Clone);
        end;
        if ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.NotFoundSID').V.Clone);
        end;
        if ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.NotReady').V.Clone);
        end;
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(1).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.WriteProtect').V.Clone);
        end;
        if ArcBinary('IN',Num(3),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.DataCRC').V.Clone);
        end;
        if ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.HeaderCRC').V.Clone);
        end;
        if ArcBinary('IN',Num(5),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.HardError').V.Clone);
        end;
        if ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.SeekError').V.Clone);
        end;
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v14.V.Deref.V.Item(Num(2).V.N))).V.Truth then begin
          Exit(H.Lookup('FsPublic.SeekError').V.Clone);
        end;
        Exit(Bool(True).V.Clone);
      end
      else begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
    end;
    function p62(const A: array of ICell): ICell; { read_sec }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
      tmp73: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v63:=A[0].V.Clone;
      v64:=A[1].V.Clone;
      v65:=A[2].V.Clone;
      v66:=A[3].V.Clone;
      v67:=Scalar('BOOLEAN');
      v68:=Scalar('BOOLEAN');
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      tmp73:=v16.V.Item(v63.V.N);
      v71.V.Put(ArcBinary('DIV',v64,ArcField(H,[tmp73],'sec_no','DK6I41.sec_no')));
      v64.V.Put(ArcBinary('MOD',v64,ArcField(H,[tmp73],'sec_no','DK6I41.sec_no')));
      v72.V.Put(ArcBinary('DIV',v71,ArcField(H,[tmp73],'heads','DK6I41.heads')));
      v71.V.Put(ArcBinary('MOD',v71,ArcField(H,[tmp73],'heads','DK6I41.heads')));
      if ArcBinary('<',v63,Num(4)).V.Truth then begin
        Builtin('INC',[v64]);
      end;
      v69.V.Put(v22);
      repeat
        ExCheckpoint;
        p46([v63,v72,v71,v64,v66,Num(4),v65]);
        v67.V.Put(p42([]));
        if ArcUnary('NOT',v67).V.Truth then begin
          v67.V.Put(p58([v68]));
        end
        else begin
          v68.V.Put(Bool(False));
        end;
        Builtin('DEC',[v69]);
      until Bool(Bool(ArcUnary('NOT',v67).V.Truth or ArcUnary('NOT',v68).V.Truth).V.Truth or ArcBinary('=',v69,Num(0)).V.Truth).V.Truth;
      Exit(v67.V.Clone);
    end;
    function p74(const A: array of ICell): ICell; { write_sec }
    var
      v75: ICell;
      v76: ICell;
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
      v84: ICell;
      tmp85: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v75:=A[0].V.Clone;
      v76:=A[1].V.Clone;
      v77:=A[2].V.Clone;
      v78:=A[3].V.Clone;
      v79:=Scalar('BOOLEAN');
      v80:=Scalar('BOOLEAN');
      v81:=Scalar('INTEGER');
      v82:=Scalar('INTEGER');
      v83:=Scalar('INTEGER');
      v84:=Scalar('INTEGER');
      tmp85:=v16.V.Item(v75.V.N);
      v83.V.Put(ArcBinary('DIV',v76,ArcField(H,[tmp85],'sec_no','DK6I41.sec_no')));
      v76.V.Put(ArcBinary('MOD',v76,ArcField(H,[tmp85],'sec_no','DK6I41.sec_no')));
      v84.V.Put(ArcBinary('DIV',v83,ArcField(H,[tmp85],'heads','DK6I41.heads')));
      v83.V.Put(ArcBinary('MOD',v83,ArcField(H,[tmp85],'heads','DK6I41.heads')));
      if ArcBinary('<',v75,Num(4)).V.Truth then begin
        Builtin('INC',[v76]);
      end;
      v81.V.Put(v22);
      repeat
        ExCheckpoint;
        p46([v75,v84,v83,v76,v78,Num(6),v77]);
        v79.V.Put(p42([]));
        if ArcUnary('NOT',v79).V.Truth then begin
          v79.V.Put(p58([v80]));
        end
        else begin
          v80.V.Put(Bool(False));
        end;
        Builtin('DEC',[v81]);
      until Bool(Bool(ArcUnary('NOT',v79).V.Truth or ArcUnary('NOT',v80).V.Truth).V.Truth or ArcBinary('=',v81,Num(0)).V.Truth).V.Truth;
      Exit(v79.V.Clone);
    end;
    function p86(const A: array of ICell): ICell; { mount }
    var
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v87:=A[0].V.Clone;
      v88:=Scalar('BOOLEAN');
      v89:=Scalar('BOOLEAN');
      v90:=Scalar('BITSET');
      v88.V.Put(p62([v87,Num(0),v15,Num(1)]));
      if v88.V.Truth then begin
        Exit(v88.V.Clone);
      end;
      p46([v87,Num(0),Num(0),Num(1),Num(5),Num(3),v15]);
      v88.V.Put(p42([]));
      if ArcUnary('NOT',v88).V.Truth then begin
        v88.V.Put(p58([v89]));
      end;
      if ArcUnary('NOT',v88).V.Truth then begin
        v90.V.Put(ArcBinary('*',CastTo(Scalar('BITSET'),v15.V.Deref.V.Item(Num(4).V.N)),AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil)));
        if ArcBinary('=',v90,Scalar('BITSET')).V.Truth then begin
          v16.V.Item(v87.V.N).V.Field('sec_sz').V.Put(Num(128));
        end;
        if ArcBinary('=',v90,AddRange(Scalar('BITSET'),Num(4),nil)).V.Truth then begin
          v16.V.Item(v87.V.N).V.Field('sec_sz').V.Put(Num(256));
        end;
        if ArcBinary('=',v90,AddRange(Scalar('BITSET'),Num(5),nil)).V.Truth then begin
          v16.V.Item(v87.V.N).V.Field('sec_sz').V.Put(Num(512));
        end;
        if ArcBinary('=',v90,AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil)).V.Truth then begin
          v16.V.Item(v87.V.N).V.Field('sec_sz').V.Put(Num(1024));
        end;
      end;
      Exit(v88.V.Clone);
    end;
    function p91(const A: array of ICell): ICell; { DKRead }
    var
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
      tmp101: Integer;
      tmp102: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v92:=A[0].V.Clone;
      v93:=A[1].V.Clone;
      v94:=A[2].V.Clone;
      v95:=A[3].V.Clone;
      v96:=Scalar('BOOLEAN');
      v97:=Scalar('BOOLEAN');
      v98:=Scalar('INTEGER');
      v99:=Scalar('INTEGER');
      v100:=Scalar('ADDRESS');
      if Bool(ArcBinary('<',v92,Num(0)).V.Truth or ArcBinary('>',v92,Builtin('HIGH',[v16])).V.Truth).V.Truth then begin
        Exit(H.Lookup('FsPublic.NoSuchDrive').V.Clone);
      end;
      H.Call('Scheduler.EnterGate',[v18]);
      H.Call('Scheduler.?1',[]);
      v99.V.Put(ArcBinary('DIV',ArcBinary('*',v93,Num(4096)),v16.V.Item(v92.V.N).V.Field('sec_sz')));
      v97.V.Put(Bool(ArcBinary('>=',v94,CastTo(Scalar('ADDRESS'),Num(15728640))).V.Truth and ArcBinary('<=',v94,CastTo(Scalar('ADDRESS'),Num(15990783))).V.Truth));
      if v97.V.Truth then begin
        v96.V.Put(p62([v92,v99,v94,v95]));
      end
      else begin
        v96.V.Put(p62([v92,v99,v15,v95]));
        p25([v94,v15,ArcBinary('DIV',v95,Num(4))]);
        v100.V.Put(v94);
        v98.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),v95),AddRange(Scalar('BITSET'),Num(0),Num(1)))));
        tmp101 := ArcBinary('-',v95,Num(1)).V.N;
        tmp102 := Num(1).V.N;
        while InLoop(v98,tmp101,tmp102) do begin
          ExCheckpoint;
          StoreValue(v100.V.Deref.V.Item(v98.V.N),v15.V.Deref.V.Item(v98.V.N));
          Advance(v98,tmp102);
        end;
      end;
      H.Call('Scheduler.ExitGate',[v18]);
      H.Call('Scheduler.?0',[]);
      Exit(v96.V.Clone);
    end;
    function p103(const A: array of ICell): ICell; { DKWrite }
    var
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      v114: ICell;
      v115: ICell;
      v116: ICell;
      tmp117: ICell;
      tmp118: Integer;
      tmp119: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v104:=A[0].V.Clone;
      v105:=A[1].V.Clone;
      v106:=A[2].V.Clone;
      v107:=A[3].V.Clone;
      v108:=Scalar('BOOLEAN');
      v109:=Scalar('BOOLEAN');
      v110:=Scalar('BOOLEAN');
      v111:=Scalar('INTEGER');
      v112:=Scalar('INTEGER');
      v113:=Scalar('INTEGER');
      v114:=Scalar('INTEGER');
      v115:=Scalar('INTEGER');
      v116:=Scalar('ADDRESS');
      if Bool(ArcBinary('<',v104,Num(0)).V.Truth or ArcBinary('>',v104,Builtin('HIGH',[v16])).V.Truth).V.Truth then begin
        Exit(H.Lookup('FsPublic.NoSuchDrive').V.Clone);
      end;
      H.Call('Scheduler.EnterGate',[v18]);
      H.Call('Scheduler.?1',[]);
      tmp117:=v16.V.Item(v104.V.N);
      v111.V.Put(ArcBinary('DIV',ArcBinary('*',v105,Num(4096)),ArcField(H,[tmp117],'sec_sz','DK6I41.sec_sz')));
      v114.V.Put(ArcBinary('-',v107,ArcBinary('*',ArcBinary('DIV',v107,ArcField(H,[tmp117],'sec_sz','DK6I41.sec_sz')),ArcField(H,[tmp117],'sec_sz','DK6I41.sec_sz'))));
      v115.V.Put(ArcBinary('MOD',ArcBinary('-',ArcField(H,[tmp117],'sec_sz','DK6I41.sec_sz'),v114),ArcField(H,[tmp117],'sec_sz','DK6I41.sec_sz')));
      v107.V.Put(ArcBinary('-',v107,v114));
      v110.V.Put(Bool(ArcBinary('>=',v106,CastTo(Scalar('ADDRESS'),Num(15728640))).V.Truth and ArcBinary('<=',v106,CastTo(Scalar('ADDRESS'),Num(15990783))).V.Truth));
      if ArcBinary('>',v115,Num(0)).V.Truth then begin
        v108.V.Put(p62([v104,ArcBinary('+',v111,ArcBinary('DIV',v107,v16.V.Item(v104.V.N).V.Field('sec_sz'))),ArcBinary('+',CastTo(Scalar('ADDRESS'),v15),ArcBinary('DIV',v107,Num(4))),v16.V.Item(v104.V.N).V.Field('sec_sz')]));
        if v108.V.Truth then begin
          H.Call('Scheduler.ExitGate',[v18]);
          H.Call('Scheduler.?0',[]);
          Exit(v108.V.Clone);
        end;
      end;
      if v110.V.Truth then begin
        v108.V.Put(p74([v104,v111,v106,v107]));
        if Bool(ArcUnary('NOT',v108).V.Truth and ArcBinary('>',v114,Num(0)).V.Truth).V.Truth then begin
          v108.V.Put(p74([v104,ArcBinary('+',v111,ArcBinary('DIV',v107,v16.V.Item(v104.V.N).V.Field('sec_sz'))),ArcBinary('+',CastTo(Scalar('ADDRESS'),v15),ArcBinary('DIV',v107,Num(4))),v16.V.Item(v104.V.N).V.Field('sec_sz')]));
        end;
      end
      else begin
        p25([v15,v106,ArcBinary('DIV',ArcBinary('+',v107,v114),Num(4))]);
        v116.V.Put(v106);
        v112.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('-',CastTo(Scalar('BITSET'),ArcBinary('+',v107,v114)),AddRange(Scalar('BITSET'),Num(0),Num(1)))));
        tmp118 := ArcBinary('-',ArcBinary('+',v107,v114),Num(1)).V.N;
        tmp119 := Num(1).V.N;
        while InLoop(v112,tmp118,tmp119) do begin
          ExCheckpoint;
          StoreValue(v15.V.Deref.V.Item(v112.V.N),v116.V.Deref.V.Item(v112.V.N));
          Advance(v112,tmp119);
        end;
        v108.V.Put(p74([v104,v111,v15,ArcBinary('+',ArcBinary('+',v107,v114),v115)]));
      end;
      H.Call('Scheduler.ExitGate',[v18]);
      H.Call('Scheduler.?0',[]);
      Exit(v108.V.Clone);
    end;
    function p120(const A: array of ICell): ICell; { DKFormat }
    var
      v121: ICell;
      v122: ICell;
      v123: ICell;
      v124: ICell;
      v125: ICell;
      v126: ICell;
      tmp127: ICell;
      tmp128: Integer;
      tmp129: Integer;
      tmp130: Integer;
      tmp131: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v121:=A[0].V.Clone;
      v122:=A[1].V.Clone;
      v123:=Scalar('BOOLEAN');
      v124:=Scalar('BOOLEAN');
      v125:=Scalar('INTEGER');
      v126:=Scalar('INTEGER');
      if Bool(ArcBinary('<',v121,Num(0)).V.Truth or ArcBinary('>',v121,Builtin('HIGH',[v16])).V.Truth).V.Truth then begin
        Exit(H.Lookup('FsPublic.NoSuchDrive').V.Clone);
      end;
      v16.V.Item(v121.V.N).V.Field('mount').V.Put(Bool(True));
      if ArcBinary('#',v122,Num(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      tmp127:=v16.V.Item(v121.V.N);
      v126.V.Put(Num(0));
      tmp128 := ArcBinary('-',ArcField(H,[tmp127],'cyls','DK6I41.cyls'),Num(1)).V.N;
      tmp129 := Num(1).V.N;
      while InLoop(v126,tmp128,tmp129) do begin
        ExCheckpoint;
        v125.V.Put(Num(0));
        tmp130 := ArcBinary('-',ArcField(H,[tmp127],'heads','DK6I41.heads'),Num(1)).V.N;
        tmp131 := Num(1).V.N;
        while InLoop(v125,tmp130,tmp131) do begin
          ExCheckpoint;
          StoreValue(v15.V.Deref.V.Item(Num(0).V.N),Character(0));
          StoreValue(v15.V.Deref.V.Item(Num(1).V.N),CastTo(Scalar('CHAR'),Num(229)));
          StoreValue(v15.V.Deref.V.Item(Num(2).V.N),CastTo(Scalar('CHAR'),Num(229)));
          StoreValue(v15.V.Deref.V.Item(Num(3).V.N),CastTo(Scalar('CHAR'),Num(229)));
          StoreValue(v15.V.Deref.V.Item(Num(4).V.N),CastTo(Scalar('CHAR'),Num(229)));
          StoreValue(v15.V.Deref.V.Item(Num(5).V.N),Character(1));
          p46([v121,v126,v125,Num(1),Num(6),Num(2),v15]);
          v123.V.Put(p42([]));
          if ArcUnary('NOT',v123).V.Truth then begin
            v123.V.Put(p58([v124]));
          end;
          if v123.V.Truth then begin
            Exit(v123.V.Clone);
          end;
          Advance(v125,tmp131);
        end;
        Advance(v126,tmp129);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p132(const A: array of ICell): ICell; { InitDK }
    var
      v133: ICell;
      v134: ICell;
      v135: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v133:=A[0].V.Clone;
      v134:=Scalar('BOOLEAN');
      v135:=Scalar('BOOLEAN');
      v22.V.Put(Num(8));
      v19.V.Put(Num(0));
      v23.V.Put(Scalar('BITSET'));
      if H.Call('Scheduler.InsertAction',[Callback(@p38)]).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
      if p43([]).V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      if p55([Num(4)]).V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      v134.V.Put(p58([v135]));
      if Bool(v134.V.Truth and ArcBinary('#',v134,H.Lookup('FsPublic.NotReady')).V.Truth).V.Truth then begin
        Exit(v134.V.Clone);
      end;
      if p55([Num(0)]).V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      v134.V.Put(p58([v135]));
      if Bool(v134.V.Truth and ArcBinary('#',v134,H.Lookup('FsPublic.NotReady')).V.Truth).V.Truth then begin
        Exit(v134.V.Clone);
      end;
      if p55([Num(1)]).V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      v134.V.Put(p58([v135]));
      if Bool(v134.V.Truth and ArcBinary('#',v134,H.Lookup('FsPublic.NotReady')).V.Truth).V.Truth then begin
        Exit(v134.V.Clone);
      end;
      if p55([Num(2)]).V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      v134.V.Put(p58([v135]));
      if Bool(v134.V.Truth and ArcBinary('#',v134,H.Lookup('FsPublic.NotReady')).V.Truth).V.Truth then begin
        Exit(v134.V.Clone);
      end;
      if p55([Num(3)]).V.Truth then begin
        Exit(H.Lookup('FsPublic.TimeOut').V.Clone);
      end;
      v134.V.Put(p58([v135]));
      if Bool(v134.V.Truth and ArcBinary('#',v134,H.Lookup('FsPublic.NotReady')).V.Truth).V.Truth then begin
        Exit(v134.V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p136(const A: array of ICell): ICell; { DKCFE }
    var
      v137: ICell;
      v138: ICell;
      v139: ICell;
      v140: ICell;
      v141: ICell;
      v142: ICell;
      tmp143: ICell;
      tmp144: ICell;
      tmp145: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v137:=A[0].V.Clone;
      v138:=A[1].V.Clone;
      v139:=A[2].V.Clone;
      v140:=Scalar('BOOLEAN');
      v141:=Scalar('ADDRESS');
      v142:=Scalar('ADDRESS');
      H.Call('Scheduler.EnterGate',[v18]);
      H.Call('Scheduler.?1',[]);
      v140.V.Put(Bool(False));
      tmp143 := v138.V.Clone;
      if Matches(tmp143,Num(0),nil) then begin
        tmp144:=v16.V.Item(v137.V.N);
        if ArcBinary('<',v137,Num(4)).V.Truth then begin
          StoreValue(v139.V.Deref,ArcBinary('DIV',ArcBinary('*',ArcBinary('*',ArcBinary('*',ArcField(H,[tmp144],'heads','DK6I41.heads'),ArcField(H,[tmp144],'cyls','DK6I41.cyls')),ArcField(H,[tmp144],'sec_no','DK6I41.sec_no')),ArcField(H,[tmp144],'sec_sz','DK6I41.sec_sz')),Num(4096)));
        end
        else begin
          StoreValue(v139.V.Deref,ArcBinary('DIV',ArcBinary('*',ArcBinary('*',ArcBinary('*',ArcField(H,[tmp144],'heads','DK6I41.heads'),ArcBinary('-',ArcField(H,[tmp144],'cyls','DK6I41.cyls'),Num(1))),ArcField(H,[tmp144],'sec_no','DK6I41.sec_no')),ArcField(H,[tmp144],'sec_sz','DK6I41.sec_sz')),Num(4096)));
        end;
      end else
      if Matches(tmp143,Num(1),nil) then begin
        v141.V.Put(v139);
        StoreValue(v141.V.Deref,TextValue(#68#75#54#73#52#49));
      end else
      if Matches(tmp143,Num(2),nil) then begin
      end else
      if Matches(tmp143,Num(3),nil) then begin
        v22.V.Put(v139.V.Deref);
        if ArcBinary('<',v22,Num(1)).V.Truth then begin
          v22.V.Put(Num(1));
        end;
        if ArcBinary('>',v22,Num(8)).V.Truth then begin
          v22.V.Put(Num(8));
        end;
      end else
      if Matches(tmp143,Num(4),nil) then begin
        v140.V.Put(p132([v139]));
      end else
      if Matches(tmp143,Num(5),nil) then begin
        if ArcBinary('#',v139,Scalar('ADDRESS')).V.Truth then begin
          v140.V.Put(p120([v137,v139.V.Deref]));
        end
        else begin
          v140.V.Put(H.Lookup('FsPublic.NoSuchCFE'));
        end;
      end else
      if Matches(tmp143,Num(6),nil) then begin
        v142.V.Put(v139);
        if ArcBinary('#',v142,Scalar('ADDRESS')).V.Truth then begin
          tmp145:=v16.V.Item(v137.V.N);
          if ArcBinary('>',v142.V.Deref.V.Field('t'),Num(0)).V.Truth then begin
            ArcField(H,[tmp145],'cyls','DK6I41.cyls').V.Put(v142.V.Deref.V.Field('t'));
          end;
          if ArcBinary('>',v142.V.Deref.V.Field('h'),Num(0)).V.Truth then begin
            ArcField(H,[tmp145],'heads','DK6I41.heads').V.Put(v142.V.Deref.V.Field('h'));
          end;
          if ArcBinary('>',v142.V.Deref.V.Field('s'),Num(0)).V.Truth then begin
            ArcField(H,[tmp145],'sec_no','DK6I41.sec_no').V.Put(v142.V.Deref.V.Field('s'));
          end;
          if ArcBinary('>',v142.V.Deref.V.Field('z'),Num(0)).V.Truth then begin
            ArcField(H,[tmp145],'sec_sz','DK6I41.sec_sz').V.Put(v142.V.Deref.V.Field('z'));
          end;
          H.Call('Terminal.print',[TextValue(#68#114#105#118#101#32#37#100#58#32#104#101#97#100#115#61#37#100#32#116#114#97#99#107#115#61#37#100#32#115#101#99#110#111#61#37#100#32#115#101#99#115#105#122#101#61#37#100#92#110),v137,ArcField(H,[tmp145],'heads','DK6I41.heads'),ArcField(H,[tmp145],'cyls','DK6I41.cyls'),ArcField(H,[tmp145],'sec_no','DK6I41.sec_no'),ArcField(H,[tmp145],'sec_sz','DK6I41.sec_sz')]);
        end
        else begin
          v140.V.Put(H.Lookup('FsPublic.NoSuchCFE'));
        end;
      end else
      begin
        v140.V.Put(H.Lookup('FsPublic.NoSuchCFE'));
      end;
      H.Call('Scheduler.ExitGate',[v18]);
      H.Call('Scheduler.?0',[]);
      Exit(v140.V.Clone);
    end;
    function p146(const A: array of ICell): ICell; { Stop }
    var
      v147: ICell;
      v148: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v147:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v148:=Scalar('BOOLEAN');
      H.Call('Scheduler.RemoveAction',[Callback(@p38)]);
      v148.V.Put(H.Call('FsDrv.RemDriver',[v21]));
      if v148.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v148,v147]);
        H.Call('Terminal.print',[TextValue(#37#115#92#110),v147]);
      end;
    end;
    function p149(const A: array of ICell): ICell; { InitDrv }
    var
      v150: ICell;
      v151: ICell;
      v152: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v150:=H.NewValue('Scheduler.ProcessId');
      v151:=Scalar('BOOLEAN');
      v152:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v11.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v5,Num(4)))));
      v12.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v6,Num(4)))));
      v13.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v7,Num(4)))));
      v14.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v8,Num(4)))));
      v15.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v9,Num(4)))));
      H.Call('Scheduler.InitGate',[v18]);
      H.Call('Scheduler.InitSignal',[v17]);
      v150.V.Put(H.Call('Scheduler.MyTask',[]));
      p25([Builtin('ADR',[v21]),v150.V.Deref.V.Field('ParmLink'),Num(1)]);
      v21.V.Item(Num(2).V.N).V.Put(Character(0));
      H.Call('Resource.Final',[Callback(@p146)]);
      v151.V.Put(H.Call('FsDrv.IamDriver',[v21,AddRange(Scalar('BITSET'),Num(0),Num(5)),H.Lookup('DK6I41.blocked'),Callback(@p91),Callback(@p103),Callback(@p136)]));
      if v151.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v151,v152]);
        H.Call('Terminal.print',[TextValue(#37#115#92#110),v152]);
        Builtin('HALT',[Num(1)]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(24);
    v2:=Num(61408);
    v3:=ArcBinary('<<',v2,Num(30));
    v4:=ArcBinary('*',v2,Num(16));
    v5:=Num(786432);
    v6:=ArcBinary('+',v5,Num(16));
    v7:=ArcBinary('+',v6,Num(16));
    v8:=ArcBinary('+',v7,Num(32));
    v9:=ArcBinary('+',v8,Num(12));
    v10:=ArcBinary('+',v9,Num(4096));
    v11:=Scalar('ADDRESS');
    v12:=Scalar('ADDRESS');
    v13:=Scalar('ADDRESS');
    v14:=Scalar('ADDRESS');
    v15:=Scalar('ADDRESS');
    v16:=ArcVector(Num(0),Num(5),ArcRecord(['cyls','heads','sec_no','sec_sz','mount'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BOOLEAN')]));
    v17:=H.NewValue('Scheduler.Signal');
    v18:=H.NewValue('Scheduler.Gate');
    v19:=Scalar('INTEGER');
    v20:=Scalar('BOOLEAN');
    v21:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
    v22:=Scalar('INTEGER');
    v23:=Scalar('BITSET');
    v24:=H.NewValue('Scheduler.PROCESS');
    v153:=H.NewValue('Scheduler.Signal');
    v154:=ArcVector(Num(0),Num(99),Scalar('INTEGER'));
    v155:=Scalar('ADDRESS');
    v156:=H.NewValue('Scheduler.PROCESS');
    p32([ArcBinary('-',p34([]),AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
    H.Call('Scheduler.new_process',[Callback(@p39),Builtin('ADR',[v154]),Builtin('SIZE',[v154]),v156]);
    v155.V.Put(ArcBinary('*',v1,Num(2)));
    StoreValue(v155.V.Deref,v156);
    Builtin('INC',[v155]);
    StoreValue(v155.V.Deref,Builtin('ADR',[v24]));
    tmp157:=v16.V.Item(Num(0).V.N);
    ArcField(H,[tmp157],'cyls','DK6I41.cyls').V.Put(Num(80));
    ArcField(H,[tmp157],'heads','DK6I41.heads').V.Put(Num(1));
    ArcField(H,[tmp157],'sec_no','DK6I41.sec_no').V.Put(Num(4));
    ArcField(H,[tmp157],'sec_sz','DK6I41.sec_sz').V.Put(Num(1024));
    Callback(@p86).V.Put(Bool(False));
    tmp158:=v16.V.Item(Num(1).V.N);
    ArcField(H,[tmp158],'cyls','DK6I41.cyls').V.Put(Num(40));
    ArcField(H,[tmp158],'heads','DK6I41.heads').V.Put(Num(2));
    ArcField(H,[tmp158],'sec_no','DK6I41.sec_no').V.Put(Num(5));
    ArcField(H,[tmp158],'sec_sz','DK6I41.sec_sz').V.Put(Num(1024));
    Callback(@p86).V.Put(Bool(False));
    tmp159:=v16.V.Item(Num(2).V.N);
    ArcField(H,[tmp159],'cyls','DK6I41.cyls').V.Put(Num(40));
    ArcField(H,[tmp159],'heads','DK6I41.heads').V.Put(Num(2));
    ArcField(H,[tmp159],'sec_no','DK6I41.sec_no').V.Put(Num(5));
    ArcField(H,[tmp159],'sec_sz','DK6I41.sec_sz').V.Put(Num(1024));
    Callback(@p86).V.Put(Bool(False));
    tmp160:=v16.V.Item(Num(3).V.N);
    ArcField(H,[tmp160],'cyls','DK6I41.cyls').V.Put(Num(40));
    ArcField(H,[tmp160],'heads','DK6I41.heads').V.Put(Num(2));
    ArcField(H,[tmp160],'sec_no','DK6I41.sec_no').V.Put(Num(5));
    ArcField(H,[tmp160],'sec_sz','DK6I41.sec_sz').V.Put(Num(1024));
    Callback(@p86).V.Put(Bool(False));
    tmp161:=v16.V.Item(Num(4).V.N);
    ArcField(H,[tmp161],'cyls','DK6I41.cyls').V.Put(Num(320));
    ArcField(H,[tmp161],'heads','DK6I41.heads').V.Put(Num(8));
    ArcField(H,[tmp161],'sec_no','DK6I41.sec_no').V.Put(Num(9));
    ArcField(H,[tmp161],'sec_sz','DK6I41.sec_sz').V.Put(Num(1024));
    Callback(@p86).V.Put(Bool(True));
    tmp162:=v16.V.Item(Num(5).V.N);
    ArcField(H,[tmp162],'cyls','DK6I41.cyls').V.Put(Num(320));
    ArcField(H,[tmp162],'heads','DK6I41.heads').V.Put(Num(8));
    ArcField(H,[tmp162],'sec_no','DK6I41.sec_no').V.Put(Num(9));
    ArcField(H,[tmp162],'sec_sz','DK6I41.sec_sz').V.Put(Num(1024));
    Callback(@p86).V.Put(Bool(True));
    p149([]);
    H.Call('Scheduler.InitSignal',[v153]);
    H.Call('Scheduler.Wait',[v153]);
    if Entry='MOVE' then Exit(p25(Args));
    if Entry='out' then Exit(p29(Args));
    if Entry='SETM' then Exit(p32(Args));
    if Entry='GETM' then Exit(p34(Args));
    if Entry='TRANSFER' then Exit(p35(Args));
    if Entry='ticker' then Exit(p38(Args));
    if Entry='trap_proc' then Exit(p39(Args));
    if Entry='exec' then Exit(p42(Args));
    if Entry='reset' then Exit(p43(Args));
    if Entry='wrPWW' then Exit(p46(Args));
    if Entry='set_type' then Exit(p55(Args));
    if Entry='err?' then Exit(p58(Args));
    if Entry='read_sec' then Exit(p62(Args));
    if Entry='write_sec' then Exit(p74(Args));
    if Entry='mount' then Exit(p86(Args));
    if Entry='DKRead' then Exit(p91(Args));
    if Entry='DKWrite' then Exit(p103(Args));
    if Entry='DKFormat' then Exit(p120(Args));
    if Entry='InitDK' then Exit(p132(Args));
    if Entry='DKCFE' then Exit(p136(Args));
    if Entry='Stop' then Exit(p146(Args));
    if Entry='InitDrv' then Exit(p149(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['DK6I41.CODE.GETM.a3a53b9218']);
  H.Require(['DK6I41.CODE.SETM.c6114fcdb9']);
  H.Require(['DK6I41.CODE.TRANSFER.b6b1ecf2b1']);
  H.Require(['DK6I41.CODE.out.3bb4221452']);
  H.Require(['DK6I41.blocked']);
  H.Require(['FsDrv.IamDriver']);
  H.Require(['FsDrv.RemDriver']);
  H.Require(['FsPublic.DataCRC']);
  H.Require(['FsPublic.HardError']);
  H.Require(['FsPublic.HeaderCRC']);
  H.Require(['FsPublic.NoSuchCFE']);
  H.Require(['FsPublic.NoSuchDrive']);
  H.Require(['FsPublic.NotFoundSID']);
  H.Require(['FsPublic.NotImplemented']);
  H.Require(['FsPublic.NotReady']);
  H.Require(['FsPublic.SeekError']);
  H.Require(['FsPublic.TimeOut']);
  H.Require(['FsPublic.VisFSerr']);
  H.Require(['FsPublic.WriteProtect']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.?0']);
  H.Require(['Scheduler.?1']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.InsertAction']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.PROCESS']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.RemoveAction']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Scheduler.new_process']);
  H.Require(['Terminal.print']);
  Result:=Main([]);
end;
end.

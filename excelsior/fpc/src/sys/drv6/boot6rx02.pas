unit boot6rx02;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { bootDSK }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v42: ICell;
    function p8(const A: array of ICell): ICell; { wait }
    var
      v9: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v9:=A[0].V.Clone;
      Result:=H.Call('bootDSK.CODE.wait.1302a03b8c',A);
    end;
    function p10(const A: array of ICell): ICell; { r }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('bootDSK.CODE.r.d5e9655f8f',A);
    end;
    function p11(const A: array of ICell): ICell; { push }
    var
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0].V.Clone;
      Result:=H.Call('bootDSK.CODE.push.e3b0c44298',A);
    end;
    function p13(const A: array of ICell): ICell; { drop }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('bootDSK.CODE.drop.6178747895',A);
    end;
    function p14(const A: array of ICell): ICell; { inp }
    var
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v15:=A[0].V.Clone;
      Result:=H.Call('bootDSK.CODE.inp.b85a47dee8',A);
    end;
    function p16(const A: array of ICell): ICell; { out }
    var
      v17: ICell;
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v17:=A[0].V.Clone;
      v18:=A[1].V.Clone;
      Result:=H.Call('bootDSK.CODE.out.7b49b0f06f',A);
    end;
    function p19(const A: array of ICell): ICell; { read_sector }
    var
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v20:=A[0].V.Clone;
      v21:=A[1].V.Clone;
      v22:=A[2].V.Clone;
      v23:=A[3];
      v24:=Scalar('INTEGER');
      v25:=Scalar('BITSET');
      v23.V.Put(Num(0));
      if ArcBinary('#',p14([v2]),AddRange(Scalar('BITSET'),Num(5),nil)).V.Truth then begin
        v23.V.Put(ArcUnary('-',Num(1)));
        Exit;
      end;
      p8([AddRange(Scalar('BITSET'),Num(5),nil)]);
      p16([v2,ArcBinary('+',v4,ArcBinary('*',v1,Num(16)))]);
      p8([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p16([v3,v21]);
      p8([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p16([v3,v20]);
      p8([AddRange(Scalar('BITSET'),Num(5),nil)]);
      v25.V.Put(p14([v2]));
      p16([v2,Num(0)]);
      if ArcBinary('#',ArcBinary('*',v25,AddRange(Scalar('BITSET'),Num(15),nil)),Scalar('BITSET')).V.Truth then begin
        v23.V.Put(CastTo(Scalar('INTEGER'),v25));
        Exit;
      end;
      p16([v2,v5]);
      p11([v22]);
      v24.V.Put(Num(32));
      repeat
        ExCheckpoint;
        p10([]);
        v24.V.Put(ArcBinary('-',v24,Num(1)));
      until ArcBinary('=',v24,Num(0)).V.Truth;
      p13([]);
    end;
    function p26(const A: array of ICell): ICell; { read }
    var
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v27:=A[0].V.Clone;
      v28:=A[1].V.Clone;
      v29:=A[2];
      v30:=A[3];
      v31:=Scalar('INTEGER');
      v32:=Scalar('INTEGER');
      v33:=Scalar('INTEGER');
      v34:=Scalar('INTEGER');
      v35:=Scalar('INTEGER');
      v36:=Scalar('INTEGER');
      v37:=Scalar('INTEGER');
      v38:=Scalar('INTEGER');
      v39:=Scalar('INTEGER');
      v40:=Scalar('INTEGER');
      v29.V.Put(Num(0));
      if ArcBinary('#',p14([v2]),AddRange(Scalar('BITSET'),Num(5),nil)).V.Truth then begin
        v39.V.Put(ArcUnary('-',Num(1)));
        Exit;
      end;
      v35.V.Put(Num(4096));
      v31.V.Put(ArcBinary('DIV',v35,Num(128)));
      v32.V.Put(ArcBinary('MOD',ArcBinary('*',v27,Num(32)),Num(26)));
      v34.V.Put(ArcBinary('DIV',ArcBinary('*',v27,Num(32)),Num(26)));
      v33.V.Put(Num(0));
      while ArcBinary('>',v35,Num(0)).V.Truth do begin
        ExCheckpoint;
        v37.V.Put(v33);
        v40.V.Put(Num(0));
        while Bool(ArcBinary('<',v40,v6).V.Truth and ArcBinary('>',v35,Num(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v36.V.Put(v32);
          v38.V.Put(v37);
          while Bool(Bool(ArcBinary('<',v36,Num(26)).V.Truth and ArcBinary('>',v35,Num(0)).V.Truth).V.Truth and ArcBinary('<',v38,v31).V.Truth).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('IN',v36,v7.V.Item(v40.V.N)).V.Truth then begin
              if ArcUnary('NOT',ArcBinary('IN',v38,v30)).V.Truth then begin
                p19([v34,ArcBinary('+',v36,Num(1)),ArcBinary('+',v28,ArcBinary('*',v38,Num(32))),v39]);
                if ArcBinary('=',v39,Num(0)).V.Truth then begin
                  Builtin('INCL',[v30,v38]);
                end
                else begin
                  v29.V.Put(v39);
                end;
              end;
              v35.V.Put(ArcBinary('-',v35,Num(128)));
              v33.V.Put(ArcBinary('+',v33,Num(1)));
            end;
            v36.V.Put(ArcBinary('+',v36,Num(1)));
            v38.V.Put(ArcBinary('+',v38,Num(1)));
          end;
          v40.V.Put(ArcBinary('+',v40,Num(1)));
        end;
        v32.V.Put(Num(0));
        v34.V.Put(ArcBinary('+',v34,Num(1)));
      end;
    end;
    function p41(const A: array of ICell): ICell; { reset }
    begin
      Result:=nil;
      CheckCount(A,0);
      repeat
        ExCheckpoint;
        repeat
          ExCheckpoint;
          p16([v2,Num(16384)]);
        until ArcBinary('=',p14([v2]),Scalar('BITSET')).V.Truth;
        repeat
          ExCheckpoint;
        until ArcBinary('#',p14([v2]),Scalar('BITSET')).V.Truth;
      until ArcBinary('=',ArcBinary('-',p14([v2]),AddRange(Scalar('BITSET'),Num(15),nil)),AddRange(Scalar('BITSET'),Num(5),nil)).V.Truth;
    end;
    function p43(const A: array of ICell): ICell; { read_block }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v44:=A[0].V.Clone;
      v45:=A[1].V.Clone;
      v46:=A[2];
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      v49:=Scalar('BITSET');
      v49.V.Put(Scalar('BITSET'));
      v46.V.Put(Num(0));
      v48.V.Put(Num(8));
      if ArcUnary('NOT',v42).V.Truth then begin
        p41([]);
        v42.V.Put(Bool(True));
      end;
      while True do begin
        ExCheckpoint;
        p26([v44,v45,v47,v49]);
        if ArcBinary('=',v47,Num(0)).V.Truth then begin
          Exit;
        end;
        p41([]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(0);
    v2:=ArcBinary('DIV',Num(65144),Num(2));
    v3:=ArcBinary('+',v2,Num(1));
    v4:=Num(7);
    v5:=Num(3);
    v6:=Num(2);
    v7:=ArcVector(Num(0),Num(3),Scalar('BITSET'));
    v42:=Scalar('BOOLEAN');
    v42.V.Put(Bool(False));
    H.Lookup('bootDSK.boot_device').V.Put(TextValue(#114#120#48));
    H.Lookup('bootDSK.boot_device').V.Item(Num(2).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v1)));
    if ArcBinary('=',v6,Num(2)).V.Truth then begin
      v7.V.Item(Num(0).V.N).V.Put(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil),Num(4),nil),Num(6),nil),Num(8),nil),Num(10),nil),Num(12),nil),Num(14),nil),Num(16),nil),Num(18),nil),Num(20),nil),Num(22),nil),Num(24),nil));
      v7.V.Item(Num(1).V.N).V.Put(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(7),nil),Num(9),nil),Num(11),nil),Num(13),nil),Num(15),nil),Num(17),nil),Num(19),nil),Num(21),nil),Num(23),nil),Num(25),nil));
    end
    else
    if ArcBinary('=',v6,Num(3)).V.Truth then begin
      v7.V.Item(Num(0).V.N).V.Put(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(3),nil),Num(6),nil),Num(9),nil),Num(12),nil),Num(15),nil),Num(18),nil),Num(21),nil),Num(24),nil));
      v7.V.Item(Num(1).V.N).V.Put(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(4),nil),Num(7),nil),Num(10),nil),Num(13),nil),Num(16),nil),Num(19),nil),Num(22),nil),Num(25),nil));
      v7.V.Item(Num(2).V.N).V.Put(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(5),nil),Num(8),nil),Num(11),nil),Num(14),nil),Num(17),nil),Num(20),nil),Num(23),nil),Num(2),nil));
    end;
    if Entry='wait' then Exit(p8(Args));
    if Entry='r' then Exit(p10(Args));
    if Entry='push' then Exit(p11(Args));
    if Entry='drop' then Exit(p13(Args));
    if Entry='inp' then Exit(p14(Args));
    if Entry='out' then Exit(p16(Args));
    if Entry='read_sector' then Exit(p19(Args));
    if Entry='read' then Exit(p26(Args));
    if Entry='reset' then Exit(p41(Args));
    if Entry='read_block' then Exit(p43(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['bootDSK.CODE.drop.6178747895']);
  H.Require(['bootDSK.CODE.inp.b85a47dee8']);
  H.Require(['bootDSK.CODE.out.7b49b0f06f']);
  H.Require(['bootDSK.CODE.push.e3b0c44298']);
  H.Require(['bootDSK.CODE.r.d5e9655f8f']);
  H.Require(['bootDSK.CODE.wait.1302a03b8c']);
  H.Require(['bootDSK.boot_device']);
  Result:=Main([]);
end;
end.

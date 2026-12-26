unit boot6fd4110;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { bootDSK }
  var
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
    function p1(const A: array of ICell): ICell; { inp }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      Result:=H.Call('bootDSK.CODE.inp.b85a47dee8',A);
    end;
    function p3(const A: array of ICell): ICell; { out }
    var
      v4: ICell;
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v4:=A[0].V.Clone;
      v5:=A[1].V.Clone;
      Result:=H.Call('bootDSK.CODE.out.7b49b0f06f',A);
    end;
    function p6(const A: array of ICell): ICell; { move }
    var
      v7: ICell;
      v8: ICell;
      v9: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v7:=A[0].V.Clone;
      v8:=A[1].V.Clone;
      v9:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p25(const A: array of ICell): ICell; { wait }
    var
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      repeat
        ExCheckpoint;
      until ArcBinary('#',ArcBinary('*',v26,p1([v10])),Scalar('BITSET')).V.Truth;
    end;
    function p27(const A: array of ICell): ICell; { read_sector }
    var
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v28:=A[0].V.Clone;
      v29:=A[1];
      v30:=Scalar('INTEGER');
      v31:=Scalar('INTEGER');
      v29.V.Put(Num(0));
      v31.V.Put(ArcBinary('+',ArcBinary('MOD',v28,v16),Num(1)));
      v30.V.Put(ArcBinary('DIV',v28,v16));
      p25([AddRange(Scalar('BITSET'),Num(5),nil)]);
      p3([v10,ArcBinary('+',ArcBinary('+',v21,ArcBinary('*',v24,Num(16))),v14)]);
      p25([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p3([v11,v31]);
      p25([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p3([v11,v30]);
      p25([AddRange(Scalar('BITSET'),Num(5),nil)]);
      if ArcBinary('IN',Num(15),p1([v10])).V.Truth then begin
        v29.V.Put(CastTo(Scalar('INTEGER'),p1([v10])));
        Exit;
      end;
      p3([v10,ArcBinary('+',ArcBinary('+',v20,v14),ArcBinary('*',v24,Num(16)))]);
      p25([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p3([v11,ArcBinary('DIV',v15,Num(2))]);
      p25([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p3([v11,Num(0)]);
      p25([AddRange(Scalar('BITSET'),Num(5),nil)]);
      if ArcBinary('IN',Num(15),p1([v10])).V.Truth then begin
        v29.V.Put(CastTo(Scalar('INTEGER'),p1([v10])));
        Exit;
      end;
    end;
    function p32(const A: array of ICell): ICell; { sector_io }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v33:=A[0].V.Clone;
      v34:=A[1].V.Clone;
      v35:=A[2];
      v36:=Scalar('INTEGER');
      v36.V.Put(Num(4));
      repeat
        ExCheckpoint;
        p27([v33,v35]);
        if ArcBinary('#',v35,Num(0)).V.Truth then begin
          p3([v10,ArcBinary('+',Num(16384),ArcBinary('*',v24,Num(16)))]);
          Builtin('DEC',[v36]);
        end;
      until Bool(ArcBinary('=',v35,Num(0)).V.Truth or ArcBinary('=',v36,Num(0)).V.Truth).V.Truth;
      p6([v34,Num(4194304),ArcBinary('DIV',v15,Num(4))]);
    end;
    function p37(const A: array of ICell): ICell; { read_block }
    var
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v38:=A[0].V.Clone;
      v39:=A[1].V.Clone;
      v40:=A[2];
      v41:=Scalar('INTEGER');
      v42:=Scalar('INTEGER');
      v43:=Scalar('INTEGER');
      v44:=Scalar('INTEGER');
      v45:=Scalar('INTEGER');
      v46:=Scalar('INTEGER');
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      v49:=Scalar('INTEGER');
      v40.V.Put(Num(0));
      H.Call('bootTTY.write_str',[TextValue(#13)]);
      H.Call('bootTTY.write_int',[v38,Num(0)]);
      v45.V.Put(Num(4096));
      v42.V.Put(ArcBinary('DIV',Num(4096),v15));
      v47.V.Put(ArcBinary('MOD',ArcBinary('*',v38,ArcBinary('DIV',Num(4096),v15)),v16));
      v43.V.Put(ArcBinary('DIV',ArcBinary('*',v38,ArcBinary('DIV',Num(4096),v15)),v16));
      v41.V.Put(Num(0));
      while ArcBinary('>',v45,Num(0)).V.Truth do begin
        ExCheckpoint;
        v48.V.Put(v41);
        v49.V.Put(Num(0));
        while Bool(ArcBinary('<',v49,v18).V.Truth and ArcBinary('>',v45,Num(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v44.V.Put(v47);
          v46.V.Put(v48);
          while Bool(Bool(ArcBinary('<',v44,v16).V.Truth and ArcBinary('>',v45,Num(0)).V.Truth).V.Truth and ArcBinary('<',v46,v42).V.Truth).V.Truth do begin
            ExCheckpoint;
            if ArcBinary('IN',v44,v19.V.Item(v49.V.N)).V.Truth then begin
              p32([ArcBinary('+',ArcBinary('*',v43,v16),v44),ArcBinary('+',v39,ArcBinary('*',v46,ArcBinary('DIV',v15,Num(4)))),v40]);
              if ArcBinary('#',v40,Num(0)).V.Truth then begin
                Exit;
              end;
              Builtin('DEC',[v45,v15]);
              Builtin('INC',[v41]);
            end;
            Builtin('INC',[v44]);
            Builtin('INC',[v46]);
          end;
          Builtin('INC',[v49]);
        end;
        v47.V.Put(Num(0));
        Builtin('INC',[v43]);
      end;
    end;
  begin
    Result:=nil;
    v10:=ArcBinary('DIV',Num(65144),Num(2));
    v11:=ArcBinary('+',v10,Num(1));
    v12:=Num(256);
    v13:=Num(0);
    v14:=v12;
    v15:=ArcBinary('+',ArcBinary('DIV',v14,Num(2)),Num(128));
    v16:=Num(26);
    v17:=Num(77);
    v18:=Num(2);
    v19:=ArcVector(Num(0),ArcBinary('-',v18,Num(1)),Scalar('BITSET'));
    v20:=Num(3);
    v21:=Num(7);
    v22:=Num(11);
    v23:=Num(15);
    v24:=Num(0);
    p3([v10,ArcBinary('+',Num(16384),ArcBinary('*',v24,Num(16)))]);
    v19.V.Item(Num(0).V.N).V.Put(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(2),nil),Num(4),nil),Num(6),nil),Num(8),nil),Num(10),nil),Num(12),nil),Num(14),nil),Num(16),nil),Num(18),nil),Num(20),nil),Num(22),nil),Num(24),nil));
    v19.V.Item(Num(1).V.N).V.Put(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(7),nil),Num(9),nil),Num(11),nil),Num(13),nil),Num(15),nil),Num(17),nil),Num(19),nil),Num(21),nil),Num(23),nil),Num(25),nil));
    H.Lookup('bootDSK.boot_device').V.Put(TextValue(#102#100#48));
    if Entry='inp' then Exit(p1(Args));
    if Entry='out' then Exit(p3(Args));
    if Entry='move' then Exit(p6(Args));
    if Entry='wait' then Exit(p25(Args));
    if Entry='read_sector' then Exit(p27(Args));
    if Entry='sector_io' then Exit(p32(Args));
    if Entry='read_block' then Exit(p37(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['bootDSK.CODE.inp.b85a47dee8']);
  H.Require(['bootDSK.CODE.out.7b49b0f06f']);
  H.Require(['bootDSK.boot_device']);
  H.Require(['bootTTY.write_int']);
  H.Require(['bootTTY.write_str']);
  Result:=Main([]);
end;
end.

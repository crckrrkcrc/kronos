unit test6;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
const CaseCount=2;
function RunCase(H:TImports; Index:Integer):ICell;
implementation
uses ExArchive,ExKronos;
function Case1(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T }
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
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v3.V.Put(Num(0));
    v1.V.Put(Num(0));
    tmp7 := Num(9).V.N;
    tmp8 := Num(1).V.N;
    while InLoop(v1,tmp7,tmp8) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('INC',[v3]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp8);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,Num(10))]);
    v3.V.Put(Num(0));
    v1.V.Put(v3);
    tmp9 := Num(9).V.N;
    tmp10 := Num(1).V.N;
    while InLoop(v1,tmp9,tmp10) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('INC',[v3]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp10);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,Num(10))]);
    v5.V.Put(Num(20));
    v3.V.Put(Num(0));
    v1.V.Put(Num(0));
    tmp11 := ArcBinary('DIV',ArcBinary('+',ArcBinary('+',v5,Num(7)),v3),Num(3)).V.N;
    tmp12 := Num(1).V.N;
    while InLoop(v1,tmp11,tmp12) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('INC',[v3]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp12);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,Num(10))]);
    v3.V.Put(Num(0));
    v1.V.Put(v3);
    tmp13 := ArcBinary('+',v3,Num(9)).V.N;
    tmp14 := Num(1).V.N;
    while InLoop(v1,tmp13,tmp14) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('INC',[v3]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp14);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,Num(10))]);
    v3.V.Put(Num(0));
    v1.V.Put(Num(0));
    tmp15 := ArcBinary('+',v1,Num(9)).V.N;
    tmp16 := Num(1).V.N;
    while InLoop(v1,tmp15,tmp16) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('INC',[v3]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp16);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,Num(10))]);
    v3.V.Put(Num(0));
    v1.V.Put(Num(0));
    tmp17 := Num(9).V.N;
    tmp18 := Num(2).V.N;
    while InLoop(v1,tmp17,tmp18) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('INC',[v3,Num(2)]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp18);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,Num(10))]);
    v3.V.Put(Num(0));
    v1.V.Put(v3);
    tmp19 := Num(9).V.N;
    tmp20 := Num(2).V.N;
    while InLoop(v1,tmp19,tmp20) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('INC',[v3,Num(2)]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp20);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,Num(10))]);
    v5.V.Put(Num(20));
    v3.V.Put(Num(0));
    v1.V.Put(Num(0));
    tmp21 := ArcBinary('DIV',ArcBinary('+',ArcBinary('+',v5,Num(7)),v3),Num(3)).V.N;
    tmp22 := Num(4).V.N;
    while InLoop(v1,tmp21,tmp22) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('INC',[v3,Num(4)]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp22);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,Num(12))]);
    v3.V.Put(Num(0));
    v1.V.Put(v3);
    tmp23 := ArcBinary('+',v3,Num(9)).V.N;
    tmp24 := ArcUnary('-',Num(1)).V.N;
    while InLoop(v1,tmp23,tmp24) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('INC',[v3]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp24);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,Num(0))]);
    v3.V.Put(Num(0));
    v1.V.Put(Num(0));
    tmp25 := ArcBinary('-',v1,Num(9)).V.N;
    tmp26 := ArcUnary('-',Num(1)).V.N;
    while InLoop(v1,tmp25,tmp26) do begin
      ExCheckpoint;
      Builtin('ASSERT',[ArcBinary('=',v1,v3)]);
      Builtin('DEC',[v3]);
      if ArcBinary('#',v4,v5).V.Truth then begin
        v5.V.Put(v6);
      end
      else begin
      end;
      Advance(v1,tmp26);
    end;
    Builtin('ASSERT',[ArcBinary('=',v3,ArcUnary('-',Num(10)))]);
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  Result:=Main([]);
end;

function Case2(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { T }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { p1 }
    var
      v3: ICell;
      v4: ICell;
      function p5(const A: array of ICell): ICell; { p2 }
      var
        v6: ICell;
        v7: ICell;
        function p8(const A: array of ICell): ICell; { p3 }
        var
          v9: ICell;
          v10: ICell;
          function p11(const A: array of ICell): ICell; { p4 }
          var
            v12: ICell;
            v13: ICell;
            function p14(const A: array of ICell): ICell; { p5 }
            var
              v15: ICell;
              v16: ICell;
              function p17(const A: array of ICell): ICell; { p6 }
              var
                v18: ICell;
                v19: ICell;
                function p20(const A: array of ICell): ICell; { p7 }
                var
                  v21: ICell;
                  v22: ICell;
                  function p23(const A: array of ICell): ICell; { p8 }
                  var
                    v24: ICell;
                    v25: ICell;
                    function p26(const A: array of ICell): ICell; { p9 }
                    var
                      v27: ICell;
                      v28: ICell;
                      function p29(const A: array of ICell): ICell; { p0 }
                      var
                        v30: ICell;
                      begin
                        Result:=nil;
                        CheckCount(A,1);
                        v30:=A[0].V.Clone;
                        Builtin('ASSERT',[ArcBinary('=',v30,ArcBinary('+',Num(333),Num(9)))]);
                        Builtin('ASSERT',[ArcBinary('=',v4,ArcBinary('+',Num(333),Num(10)))]);
                        Builtin('ASSERT',[ArcBinary('=',v7,ArcBinary('+',Num(333),Num(11)))]);
                        Builtin('ASSERT',[ArcBinary('=',v10,ArcBinary('+',Num(333),Num(12)))]);
                        Builtin('ASSERT',[ArcBinary('=',v13,ArcBinary('+',Num(333),Num(13)))]);
                        Builtin('ASSERT',[ArcBinary('=',v16,ArcBinary('+',Num(333),Num(14)))]);
                        Builtin('ASSERT',[ArcBinary('=',v19,ArcBinary('+',Num(333),Num(15)))]);
                        Builtin('ASSERT',[ArcBinary('=',v22,ArcBinary('+',Num(333),Num(16)))]);
                        Builtin('ASSERT',[ArcBinary('=',v25,ArcBinary('+',Num(333),Num(17)))]);
                        Builtin('ASSERT',[ArcBinary('=',v28,ArcBinary('+',Num(333),Num(18)))]);
                        Builtin('ASSERT',[ArcBinary('=',v3,ArcBinary('+',Num(333),Num(0)))]);
                        Builtin('ASSERT',[ArcBinary('=',v6,ArcBinary('+',Num(333),Num(1)))]);
                        Builtin('ASSERT',[ArcBinary('=',v9,ArcBinary('+',Num(333),Num(2)))]);
                        Builtin('ASSERT',[ArcBinary('=',v12,ArcBinary('+',Num(333),Num(3)))]);
                        Builtin('ASSERT',[ArcBinary('=',v15,ArcBinary('+',Num(333),Num(4)))]);
                        Builtin('ASSERT',[ArcBinary('=',v18,ArcBinary('+',Num(333),Num(5)))]);
                        Builtin('ASSERT',[ArcBinary('=',v21,ArcBinary('+',Num(333),Num(6)))]);
                        Builtin('ASSERT',[ArcBinary('=',v24,ArcBinary('+',Num(333),Num(7)))]);
                        Builtin('ASSERT',[ArcBinary('=',v27,ArcBinary('+',Num(333),Num(8)))]);
                      end;
                    begin
                      Result:=nil;
                      CheckCount(A,1);
                      v27:=A[0].V.Clone;
                      v28:=Scalar('INTEGER');
                      v28.V.Put(ArcBinary('+',v27,Num(10)));
                      p29([ArcBinary('+',v27,Num(1))]);
                      Builtin('INC',[v1]);
                    end;
                  begin
                    Result:=nil;
                    CheckCount(A,1);
                    v24:=A[0].V.Clone;
                    v25:=Scalar('INTEGER');
                    v25.V.Put(ArcBinary('+',v24,Num(10)));
                    p26([ArcBinary('+',v24,Num(1))]);
                    Builtin('INC',[v1]);
                  end;
                begin
                  Result:=nil;
                  CheckCount(A,1);
                  v21:=A[0].V.Clone;
                  v22:=Scalar('INTEGER');
                  v22.V.Put(ArcBinary('+',v21,Num(10)));
                  p23([ArcBinary('+',v21,Num(1))]);
                  Builtin('INC',[v1]);
                end;
              begin
                Result:=nil;
                CheckCount(A,1);
                v18:=A[0].V.Clone;
                v19:=Scalar('INTEGER');
                v19.V.Put(ArcBinary('+',v18,Num(10)));
                p20([ArcBinary('+',v18,Num(1))]);
                Builtin('INC',[v1]);
              end;
            begin
              Result:=nil;
              CheckCount(A,1);
              v15:=A[0].V.Clone;
              v16:=Scalar('INTEGER');
              v16.V.Put(ArcBinary('+',v15,Num(10)));
              p17([ArcBinary('+',v15,Num(1))]);
              Builtin('INC',[v1]);
            end;
          begin
            Result:=nil;
            CheckCount(A,1);
            v12:=A[0].V.Clone;
            v13:=Scalar('INTEGER');
            v13.V.Put(ArcBinary('+',v12,Num(10)));
            p14([ArcBinary('+',v12,Num(1))]);
            Builtin('INC',[v1]);
          end;
        begin
          Result:=nil;
          CheckCount(A,1);
          v9:=A[0].V.Clone;
          v10:=Scalar('INTEGER');
          v10.V.Put(ArcBinary('+',v9,Num(10)));
          p11([ArcBinary('+',v9,Num(1))]);
          Builtin('INC',[v1]);
        end;
      begin
        Result:=nil;
        CheckCount(A,1);
        v6:=A[0].V.Clone;
        v7:=Scalar('INTEGER');
        v7.V.Put(ArcBinary('+',v6,Num(10)));
        p8([ArcBinary('+',v6,Num(1))]);
        Builtin('INC',[v1]);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v3:=A[0].V.Clone;
      v4:=Scalar('INTEGER');
      v4.V.Put(ArcBinary('+',v3,Num(10)));
      p5([ArcBinary('+',v3,Num(1))]);
      Builtin('INC',[v1]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('INTEGER');
    v1.V.Put(Num(0));
    p2([Num(333)]);
    Builtin('ASSERT',[ArcBinary('=',v1,Num(9))]);
    if Entry='p1' then Exit(p2(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  Result:=Main([]);
end;

function RunCase(H:TImports; Index:Integer):ICell;
begin
  case Index of
    1: Result:=Case1(H,'',[]);
    2: Result:=Case2(H,'',[]);
  else raise EMxFault.Create('No executable test at this index') end;
end;
end.

unit vector;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { VectorFragment }
    function p1(const A: array of ICell): ICell; { Vector }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
      v5: ICell;
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v2:=A[0].V.Clone;
      v3:=A[1].V.Clone;
      v4:=Scalar('CARDINAL');
      v5:=Scalar('CARDINAL');
      v6:=Scalar('CARDINAL');
      v7:=Scalar('CARDINAL');
      v8:=Scalar('CARDINAL');
      v9:=Scalar('CARDINAL');
      v10:=Scalar('CARDINAL');
      if ArcBinary('=',H.Lookup('VectorFragment.X'),v2).V.Truth then begin
        while True do begin
          ExCheckpoint;
          H.Call('VectorFragment.Point',[H.Lookup('VectorFragment.X'),H.Lookup('VectorFragment.Y')]);
          if ArcBinary('=',v3,H.Lookup('VectorFragment.Y')).V.Truth then begin
            Exit;
          end;
          if ArcBinary('<',v3,H.Lookup('VectorFragment.Y')).V.Truth then begin
            Builtin('DEC',[H.Lookup('VectorFragment.Y')]);
          end
          else begin
            Builtin('INC',[H.Lookup('VectorFragment.Y')]);
          end;
        end;
      end;
      if ArcBinary('=',H.Lookup('VectorFragment.Y'),v3).V.Truth then begin
        while True do begin
          ExCheckpoint;
          H.Call('VectorFragment.Point',[H.Lookup('VectorFragment.X'),H.Lookup('VectorFragment.Y')]);
          if ArcBinary('=',v2,H.Lookup('VectorFragment.X')).V.Truth then begin
            Exit;
          end;
          if ArcBinary('<',v2,H.Lookup('VectorFragment.X')).V.Truth then begin
            Builtin('DEC',[H.Lookup('VectorFragment.X')]);
          end
          else begin
            Builtin('INC',[H.Lookup('VectorFragment.X')]);
          end;
        end;
      end;
      v4.V.Put(ArcBinary('-',v2,H.Lookup('VectorFragment.X')));
      v5.V.Put(ArcBinary('-',v3,H.Lookup('VectorFragment.Y')));
      v8.V.Put(Builtin('ABS',[v4]));
      v9.V.Put(Builtin('ABS',[v5]));
      v6.V.Put(ArcBinary('DIV',v8,Num(2)));
      v7.V.Put(ArcBinary('DIV',v9,Num(2)));
      if ArcBinary('>',v4,v5).V.Truth then begin
        while True do begin
          ExCheckpoint;
          H.Call('VectorFragment.Point',[H.Lookup('VectorFragment.X'),H.Lookup('VectorFragment.Y')]);
          if ArcBinary('=',H.Lookup('VectorFragment.X'),v2).V.Truth then begin
            H.Call('VectorFragment.Point',[v2,v3]);
            Exit;
          end;
          if ArcBinary('>',v4,Num(0)).V.Truth then begin
            Builtin('INC',[H.Lookup('VectorFragment.X')]);
          end
          else begin
            Builtin('DEC',[H.Lookup('VectorFragment.X')]);
          end;
          Builtin('INC',[v7,v9]);
          if ArcBinary('>=',v7,v8).V.Truth then begin
            Builtin('DEC',[v7,v8]);
            if ArcBinary('>',v5,Num(0)).V.Truth then begin
              Builtin('INC',[H.Lookup('VectorFragment.Y')]);
            end
            else begin
              Builtin('DEC',[H.Lookup('VectorFragment.Y')]);
            end;
          end;
        end;
      end
      else begin
        while True do begin
          ExCheckpoint;
          H.Call('VectorFragment.Point',[H.Lookup('VectorFragment.X'),H.Lookup('VectorFragment.Y')]);
          if ArcBinary('=',H.Lookup('VectorFragment.Y'),v3).V.Truth then begin
            H.Call('VectorFragment.Point',[v2,v3]);
            Exit;
          end;
          if ArcBinary('>',v5,Num(0)).V.Truth then begin
            Builtin('INC',[H.Lookup('VectorFragment.Y')]);
          end
          else begin
            Builtin('DEC',[H.Lookup('VectorFragment.Y')]);
          end;
          Builtin('INC',[v6,v8]);
          if ArcBinary('>=',v6,v9).V.Truth then begin
            Builtin('DEC',[v6,v9]);
            if ArcBinary('>',v4,Num(0)).V.Truth then begin
              Builtin('INC',[H.Lookup('VectorFragment.X')]);
            end
            else begin
              Builtin('DEC',[H.Lookup('VectorFragment.X')]);
            end;
          end;
        end;
      end;
    end;
  begin
    Result:=nil;
    if Entry='Vector' then Exit(p1(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['VectorFragment.Point']);
  H.Require(['VectorFragment.X']);
  H.Require(['VectorFragment.Y']);
  Result:=Main([]);
end;
end.

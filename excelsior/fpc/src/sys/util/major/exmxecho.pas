unit ExMxecho;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;
procedure Run(Task: TExTask);
implementation
uses SysUtils, ExKronos, ExBIO, ExDefErrors, ExFormats, ExMxRuntime;
procedure Run(Task: TExTask);
var Mx: TMxRuntime;
var
  v_parm: TMxString;
  v_i: TExInteger;
begin
  Mx := TMxRuntime.Create(Task);
  try
    try
      Mx.GetStr(#65#82#71#83#0, v_parm);
      if Mx.EnvDone then begin
        v_i := 0;
        while ((v_i < TExInteger(High(v_parm))) and (v_parm[v_i] <> #0)) do begin
          ExKronos.ExCheckpoint;
          if ((v_parm[v_i] = #92) and (v_parm[(v_i + 1)] = #110)) then begin
            v_parm[v_i] := #13;
            Inc(v_i);
            v_parm[v_i] := #10;
          end;
          Inc(v_i);
        end;
        Mx.Print(#37#115#0, [ExFormats.ByteStringOf(v_parm)]);
      end;
    except
      on EMxStop do ;
    end;
  finally
    Mx.Free;
  end;
end;
end.

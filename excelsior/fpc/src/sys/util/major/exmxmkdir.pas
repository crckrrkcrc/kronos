unit ExMxmkdir;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;
procedure Run(Task: TExTask);
implementation
uses SysUtils, ExKronos, ExBIO, ExDefErrors, ExFormats, ExMxRuntime;
procedure Run(Task: TExTask);
var Mx: TMxRuntime;
var
  v_i: TExInteger;
  procedure local_pusage();
  begin
    Mx.Print(#32#32#34#109#107#100#105#114#34#32#32#109#97#107#101#32#100#105#114#101#99#116#111#114#105#101#115#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110#0, []);
    Mx.Print(#114#117#110#92#110#0, []);
    Mx.Print(#32#32#32#109#107#100#105#114#32#123#100#105#114#101#99#116#111#114#121#95#110#97#109#101#125#92#110#0, []);
    Mx.Print(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#111#112#111#108#100#44#32#68#101#99#32#49#56#32#56#57#92#110#0, []);
  end;

begin
  Mx := TMxRuntime.Create(Task);
  try
    try
      if (TExInteger(High(Task.Args.Words)) < 0) then begin
        local_pusage;
        Mx.Stop(0);
      end;
      for v_i := 0 to TExInteger(High(Task.Args.Words)) do begin
        ExKronos.ExCheckpoint;
        Mx.MakeDir(Task.Args.Words[v_i], False);
        if (not Mx.Done) then begin
          Mx.PError(Mx.Error, #109#97#107#101#32#100#105#114#101#99#116#111#114#121#32#34#37#115#34#58#32#37#37#115#92#110#0, [Task.Args.Words[v_i]]);
          Mx.Stop(1);
        end;
      end;
    except
      on EMxStop do ;
    end;
  finally
    Mx.Free;
  end;
end;
end.

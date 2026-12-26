unit ExMxdu;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;
procedure Run(Task: TExTask);
implementation
uses SysUtils, ExKronos, ExBIO, ExDefErrors, ExFormats, ExMxRuntime;
procedure Run(Task: TExTask);
var Mx: TMxRuntime;
var
  v_f: TExBIO;
  procedure local_pusage();
  begin
    Mx.Print(#32#32#34#100#117#34#32#32#100#105#115#107#32#117#115#97#103#101#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110#0, []);
    Mx.Print(#114#117#110#92#110#0, []);
    Mx.Print(#32#32#32#100#117#32#32#91#112#97#116#104#93#92#110#0, []);
    Mx.Print(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#76#101#111#112#111#108#100#44#32#68#101#99#32#50#56#32#56#57#92#110#0, []);
  end;

  procedure local_p(const p_s: array of TExChar; p_n: TExInteger);
  begin
    if (p_n > 1000) then begin
      Mx.Print(#37#115#37#50#100#44#37#48#51#100#75#0, [ExFormats.ByteStringOf(p_s), (p_n DIV 1000), (p_n MOD 1000)]);
    end else begin
      Mx.Print(#37#115#37#48#51#100#75#0, [ExFormats.ByteStringOf(p_s), p_n]);
    end;
  end;

  procedure local_du(p_file: TExBIO; const p_name: array of TExChar);
  var
    v_f, v_u, v_t, v_prc: TExInteger;
  begin
    Mx.DiskUsage(p_file, v_f, v_u);
    if (not Mx.Done) then begin
      Mx.PError(Mx.Error, #100#117#40#34#37#115#34#41#58#32#37#37#115#92#110#0, [ExFormats.ByteStringOf(p_name)]);
      Mx.Stop(Mx.Error);
    end;
    v_t := (v_f + v_u);
    v_t := (v_t DIV 1024);
    v_f := (v_f DIV 1024);
    v_u := (v_u DIV 1024);
    Mx.Print(#97#116#32#34#37#115#34#0, [ExFormats.ByteStringOf(p_name)]);
    local_p(#32#32#116#111#116#97#108#58#32#0, v_t);
    v_prc := ((v_f * 100) DIV v_t);
    local_p(#32#32#32#102#114#101#101#58#32#0, v_f);
    Mx.Print(#32#40#37#100#37#37#41#0, [v_prc]);
    local_p(#32#32#32#117#115#101#100#58#32#0, v_u);
    Mx.Print(#32#40#37#100#37#37#41#92#110#0, [(100 - v_prc)]);
  end;

begin
  Mx := TMxRuntime.Create(Task);
  try
    try
      if Task.Args.Flag(#45, #104) then begin
        local_pusage;
        Mx.Stop(0);
      end;
      if (TExInteger(High(Task.Args.Words)) < 0) then begin
        local_du(Mx.CurrentDir, MxChars(#46));
      end else begin
        Mx.Open(v_f, Task.Args.Words[0], #0);
        if (not Mx.Done) then begin
          Mx.PError(Mx.Error, #111#112#101#110#40#34#37#115#34#41#58#32#37#37#115#92#110#0, [Task.Args.Words[0]]);
          Mx.Stop(Mx.Error);
        end;
        local_du(v_f, MxChars(Task.Args.Words[0]));
      end;
    except
      on EMxStop do ;
    end;
  finally
    Mx.Free;
  end;
end;
end.

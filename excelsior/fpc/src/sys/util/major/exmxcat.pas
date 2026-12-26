unit ExMxcat;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;
procedure Run(Task: TExTask);
implementation
uses SysUtils, ExKronos, ExBIO, ExDefErrors, ExFormats, ExMxRuntime;
procedure Run(Task: TExTask);
var Mx: TMxRuntime;
var
  v_in, v_out: TExBIO;
var
  v_i: TExInteger;
  procedure local_serr(const p_info: array of TExChar);
  begin
    Mx.PError(Mx.Error, #92#110#99#97#116#58#32#37#115#32#45#32#37#37#115#92#110#0, [ExFormats.ByteStringOf(p_info)]);
    Mx.Stop(Mx.Error);
  end;

  procedure local_cat_file();
  const
    bsz = 512;
  var
    v_buf: array[0..(bsz - 1)] of TExChar;
    v_size, v_req: TExInteger;
  begin
    v_size := Mx.Eof(v_in);
    if (not Mx.Done) then begin
      local_serr(#103#101#116#32#108#101#110#103#116#104#0);
    end;
    while (v_size > 0) do begin
      ExKronos.ExCheckpoint;
      if (v_size > bsz) then begin
        v_req := bsz;
      end else begin
        v_req := v_size;
      end;
      Mx.Get(v_in, v_buf, v_req);
      if (not Mx.Done) then begin
        local_serr(#114#101#97#100#0);
      end;
      Mx.Put(v_out, v_buf, v_req);
      if (not Mx.Done) then begin
        local_serr(#119#114#105#116#101#0);
      end;
      Dec(v_size, v_req);
    end;
  end;

  procedure local_cat_serial();
  var
    v_ch: TExChar;
  begin
    while True do begin
      ExKronos.ExCheckpoint;
      Mx.GetCh(v_in, v_ch);
      if (not Mx.Done) then begin
        if (Mx.Error = K_no_data) then begin
          Exit;
        end;
        local_serr(#114#101#97#100#0);
      end;
      Mx.PutCh(v_out, v_ch);
      if (not Mx.Done) then begin
        local_serr(#119#114#105#116#101#0);
      end;
    end;
  end;

  procedure local_help();
  begin
    Mx.Print(#32#32#32#32#34#99#97#116#34#32#32#99#111#110#99#97#116#101#110#97#116#101#32#102#105#108#101#115#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#109#32#32#32#32#40#99#41#32#75#82#79#78#79#83#92#110#117#115#97#103#101#58#92#110#32#32#32#32#32#99#97#116#32#32#123#102#105#108#101#95#110#97#109#101#125#32#91#45#104#93#92#110#0, []);
  end;

begin
  Mx := TMxRuntime.Create(Task);
  try
    try
      if Task.Args.Flag(#45, #104) then begin
        local_help;
        Mx.Stop(0);
      end;
      v_in := Task.IO.Input;
      v_out := Mx.StdOut;
      if (TExInteger(High(Task.Args.Words)) < 0) then begin
        if Mx.IsTty(v_in) then begin
          local_cat_serial;
        end else begin
          local_cat_file;
        end;
      end else begin
        for v_i := 0 to TExInteger(High(Task.Args.Words)) do begin
          ExKronos.ExCheckpoint;
          Mx.Open(v_in, Task.Args.Words[v_i], #114);
          if (not Mx.Done) then begin
            local_serr(MxChars(Task.Args.Words[v_i]));
          end;
          if Mx.IsTty(v_in) then begin
            local_cat_serial;
          end else begin
            local_cat_file;
          end;
          Mx.Close(v_in);
          if (not Mx.Done) then begin
            local_serr(MxChars(Task.Args.Words[v_i]));
          end;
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

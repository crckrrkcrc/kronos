  procedure DateText(Stamp: Integer);
  const Months:PAnsiChar='JanFebMarAprMayJunJulAugSepOctNovDec';
  var D: TArmDate;
      {$I usrgrammaroutput.inc}
  begin
    osKernel.ClockOp(clkUnpack,Stamp,@D);
    Used:=0;
    Decimal(D.Day,2); Put('-');
    Flush;
    if D.Month in [1..12] then StdIO.WriteString(@Months[(D.Month-1)*3],3);
    Put('-'); Decimal(D.Year-1900,2,'0'); Put(' '); Decimal(D.Hour,2);
    Put(':'); Decimal(D.Minute,2,'0'); Put('.'); Decimal(D.Second,2,'0');
    EndLine
  end;

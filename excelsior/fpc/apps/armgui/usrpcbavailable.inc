  function Available: Boolean;
  var Request: TCopyRequest;
      Status: Integer;
  begin
    Request.Source:=@Path;
    Status:=BIO.CopyOp(cmStat,0,@Request);
    if Status=0 then Exit(True);
    {$ifdef PED_CDS}
    Text('При открытии файла '); Text(@Path); Text(' : (defErrors '); Number(Status); Text('.'#10);
    {$else}
    Text('IO error, file "'); Text(@Path); Text('", ');
    if Status=copyMissing then Text('no such entry')
    else begin Text('error '); Number(Status) end;
    Text('.'#10);
    {$endif}
    Result:=False
  end;

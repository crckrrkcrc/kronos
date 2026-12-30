{ PutText writes to the original MX address, without video translation. }
function LegacyBufferFits(Address,Last,Words: Integer): Boolean;
begin
  Result := (Last=-1) or ((Last>=0) and (Last<=1048576) and
    (Address>0) and (Address<Words) and (Last div 4<Words-Address));
end;

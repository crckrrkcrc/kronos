const DictionaryBudget=16*1024*1024;

function DictionaryIndexCost(Bytes: Integer): Integer;
begin
  { File, visit map and stack including reallocation. }
  Result:=Bytes+Bytes div 4+Bytes*3+256
end;

function DictionaryEntryCost(KeyBytes,ValueBytes: Integer): Integer;
begin
  { Two string allocations and four pairs of string references. }
  Result:=KeyBytes+ValueBytes+128+4*2*SizeOf(Pointer)
end;

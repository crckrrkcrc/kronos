IMPLEMENTATION MODULE LoadCount;
VAR count: INTEGER;
PROCEDURE next(): INTEGER;
BEGIN
  INC(count);
  RETURN count
END next;
BEGIN
  count:=40
END LoadCount.

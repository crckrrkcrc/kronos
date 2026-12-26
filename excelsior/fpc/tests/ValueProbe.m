MODULE ValueProbe;
IMPORT tskEnv;
FROM Probe IMPORT check, source, visit, finish;
CONST keys = ARRAY OF INTEGER {3,5,8};
TYPE numbers = ARRAY [1..3] OF INTEGER;
VAR values: numbers;
    sum,i: INTEGER;
    flags: BITSET;
    text: STRING;

PROCEDURE add(VAR n: INTEGER; x: INTEGER);
BEGIN INC(n,x) END add;

PROCEDURE visitItem(x: INTEGER): INTEGER;
BEGIN
  CASE x OF
    |1..2: RETURN values[x]+sum
    |3,5: RETURN sum
  ELSE RETURN -1
  END
END visitItem;

PROCEDURE change(copy: numbers);
BEGIN copy[1]:=100 END change;

PROCEDURE total(SEQ args: INTEGER): INTEGER;
  VAR j,n: INTEGER;
BEGIN
  n:=0;
  FOR j:=0 TO HIGH(args) DO INC(n,args[j]) END;
  RETURN n
END total;

BEGIN
  sum:=0;
  FOR i:=3 TO 1 BY -1 DO
    values[i]:=keys[i-1];
    add(sum,values[i])
  END;
  change(values);
  check(sum=16);
  check(total(3,5,8)=sum);
  check(visit(visitItem,1)=19);
  check(visitItem(2)=21);
  check(visitItem(4)=-1);
  check(visitItem(5)=16);
  flags:={0..3,31}; EXCL(flags,1);
  check((31 IN flags) & NOT (1 IN flags));
  check((FALSE & (values[4]=0)) OR TRUE);
  text:='Hello'; check(text='Hello');
  REPEAT DEC(sum) UNTIL sum=source;
  check(sum=7);
  tskEnv.final(finish);
  HALT(sum)
END ValueProbe.

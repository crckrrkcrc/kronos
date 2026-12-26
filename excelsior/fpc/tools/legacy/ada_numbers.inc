(* Numeric helpers missing from the scanner interface. Operate on the
   four words of adaNum.long_int with a base-256 carry. *)
TYPE adaBytes=ARRAY [0..15] OF CHAR;
PROCEDURE long_zero(VAR v: long_int);
BEGIN v.i[0]:=0; v.i[1]:=0; v.i[2]:=0; v.i[3]:=0 END long_zero;
PROCEDURE times(VAR v: long_int; k,carry: INTEGER);
  VAR a: adaBytes; j: INTEGER;
BEGIN
  a:=adaBytes(v);
  FOR j:=0 TO HIGH(a) DO
    carry:=ORD(a[j])*k+carry; a[j]:=CHAR(carry MOD 256); carry:=carry DIV 256
  END;
  IF (carry#0) OR (ORD(a[15])>=128) THEN ovr:=TRUE; long_zero(v)
  ELSE v:=long_int(a) END
END times;
PROCEDURE mul_short(VAR v: long_int; k: INTEGER);
BEGIN times(v,k,0) END mul_short;
PROCEDURE add_short(VAR v: long_int; k: INTEGER);
BEGIN times(v,1,k) END add_short;
PROCEDURE mul(VAR v: long_int; m: long_int);
  VAR a,b,c: adaBytes; i,j,k,r: INTEGER;
BEGIN
  a:=adaBytes(v); b:=adaBytes(m); long_zero(v); c:=adaBytes(v);
  FOR i:=0 TO 15 DO
    r:=0;
    FOR j:=0 TO 15 DO
      k:=i+j; r:=r+ORD(a[i])*ORD(b[j]);
      IF k<=15 THEN
        r:=r+ORD(c[k]); c[k]:=CHAR(r MOD 256); r:=r DIV 256
      ELSIF r#0 THEN ovr:=TRUE; RETURN END
    END
  END;
  IF ORD(c[15])>=128 THEN ovr:=TRUE ELSE v:=long_int(c) END
END mul;
PROCEDURE div(VAR v: long_int; m: long_int);
  VAR a,b,q,r: adaBytes; i,j,k,d: INTEGER;
BEGIN
  a:=adaBytes(v); b:=adaBytes(m); long_zero(v); q:=adaBytes(v); r:=q;
  j:=15; WHILE (j>=0) & (b[j]=0c) DO DEC(j) END;
  IF j<0 THEN ovr:=TRUE; RETURN END;
  FOR i:=127 TO 0 BY -1 DO
    d:=ORD((ORD(a[i DIV 8]) DIV INTEGER({i MOD 8})) MOD 2=1);
    FOR j:=0 TO 15 DO k:=2*ORD(r[j])+d; r[j]:=CHAR(k MOD 256); d:=k DIV 256 END;
    j:=15; WHILE (j>=0) & (r[j]=b[j]) DO DEC(j) END;
    IF (j<0) OR (r[j]>b[j]) THEN
      d:=0;
      FOR j:=0 TO 15 DO
        k:=256+ORD(r[j])-ORD(b[j])-d; d:=1-k DIV 256; r[j]:=CHAR(k MOD 256)
      END;
      q[i DIV 8]:=CHAR(ORD(q[i DIV 8])+INTEGER({i MOD 8}))
    END
  END;
  v:=long_int(q)
END div;
(* Magnitudes only. The lexer handles the sign outside numeric literals.
   The normalized value is man * 2 ** (exp-128), as in adaNum.normal. *)
PROCEDURE twice(VAR a: adaBytes): INTEGER;
  VAR i,c: INTEGER;
BEGIN
  c:=0;
  FOR i:=0 TO 15 DO
    c:=c+2*ORD(a[i]); a[i]:=CHAR(c MOD 256); c:=c DIV 256
  END;
  RETURN c
END twice;
PROCEDURE int_float(n: long_int; VAR x: long_float);
  VAR a: adaBytes;
BEGIN
  a:=adaBytes(n); x.sig:=FALSE; x.exp:=128;
  WHILE (x.exp>0) & (ORD(a[15])<128) DO
    IF twice(a)#0 THEN ovr:=TRUE END; DEC(x.exp)
  END;
  x.man:=long_int(a)
END int_float;
PROCEDURE fdiv(VAR x,y: long_float);
  VAR a,b,q: adaBytes; j,k,c,d,i: INTEGER;
BEGIN
  a:=adaBytes(x.man); b:=adaBytes(y.man);
  IF ORD(b[15])<128 THEN ovr:=TRUE; RETURN END;
  IF ORD(a[15])<128 THEN RETURN END;
  long_zero(x.man); q:=adaBytes(x.man);
  x.exp:=x.exp-y.exp+1; c:=0; i:=127;
  WHILE i>=0 DO
    j:=15; WHILE (j>=0) & (a[j]=b[j]) DO DEC(j) END;
    IF (c#0) OR (j<0) OR (a[j]>b[j]) THEN
      d:=0;
      FOR j:=0 TO 15 DO
        k:=256+ORD(a[j])-ORD(b[j])-d; d:=1-k DIV 256; a[j]:=CHAR(k MOD 256)
      END;
      q[i DIV 8]:=CHAR(ORD(q[i DIV 8])+INTEGER({i MOD 8})); DEC(i)
    ELSIF i=127 THEN DEC(x.exp)
    ELSE DEC(i)
    END;
    c:=twice(a)
  END;
  x.man:=long_int(q)
END fdiv;
PROCEDURE fmul(VAR x,y: long_float);
  VAR a,b,c: adaBytes; p: ARRAY [0..31] OF INTEGER; i,j,k,r: INTEGER;
BEGIN
  a:=adaBytes(x.man); b:=adaBytes(y.man);
  IF (ORD(a[15])<128) OR (ORD(b[15])<128) THEN long_zero(x.man); x.exp:=0; RETURN END;
  FOR i:=0 TO 31 DO p[i]:=0 END;
  FOR i:=0 TO 15 DO
    FOR j:=0 TO 15 DO INC(p[i+j],ORD(a[i])*ORD(b[j])) END
  END;
  FOR i:=0 TO 30 DO INC(p[i+1],p[i] DIV 256); p[i]:=p[i] MOD 256 END;
  INC(x.exp,y.exp);
  IF p[31]<128 THEN
    DEC(x.exp);
    FOR i:=16 TO 31 DO c[i-16]:=CHAR((2*p[i]) MOD 256+p[i-1] DIV 128) END
  ELSE
    FOR i:=16 TO 31 DO c[i-16]:=CHAR(p[i]) END
  END;
  x.man:=long_int(c)
END fmul;

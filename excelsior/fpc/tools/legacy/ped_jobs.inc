(* Statically linked gate models. Inputs are numbered from 1 and the
   output follows the inputs. Keep the original event queue and delays. *)
PROCEDURE Gate(pinNo: INTEGER; state: BOOLEAN);
  VAR k: Object; a,b,y: BOOLEAN; out: INTEGER;
BEGIN
  k:=Chip^.ChipType;
  IF (k^.Name='BUF') OR (k^.Name='NOT') THEN out:=2 ELSE out:=3 END;
  IF pinNo>=out THEN RETURN END;
  a:=State?(1);
  IF pinNo=1 THEN a:=state END;
  IF out=2 THEN
    IF k^.Name='NOT' THEN y:=NOT a ELSE y:=a END
  ELSE
    b:=State?(2);
    IF pinNo=2 THEN b:=state END;
    IF k^.Name='AND' THEN y:=a & b
    ELSIF k^.Name='OR' THEN y:=a OR b
    ELSE y:=a#b END
  END;
  NewIvent(out,1,y)
END Gate;

PROCEDURE Setup(c: Object);
  VAR k: Object; n: INTEGER;
BEGIN
  IF Tag(c)#chip THEN RETURN END;
  k:=c^.ChipType;
  IF k=NIL THEN print('Missing type for %s\n',c^.Name); HALT(1) END;
  IF Flag?('p') THEN RETURN END;
  IF (k^.Name='BUF') OR (k^.Name='NOT') THEN n:=2
  ELSIF (k^.Name='AND') OR (k^.Name='OR') OR (k^.Name='XOR') THEN n:=3
  ELSE print('Missing emulation model %s for %s\n',k^.Name,c^.Name); HALT(1) END;
  WHILE n>0 DO
    DEC(n);
    IF Lget(c^.Pins,n)=NIL THEN print('Missing pin: %s\n',c^.Name); HALT(1) END
  END
END Setup;

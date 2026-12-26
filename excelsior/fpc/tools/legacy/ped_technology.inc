(* Derive only the dimensions present in this model, in PED units. *)
PROCEDURE CollectTools(o: Object);
  VAR j: INTEGER;
BEGIN
  IF Tag(o)#signal THEN RETURN END;
  StartConductor(o);
  WHILE NOT Empty DO
    j:=0;
    IF ViasSize=0 THEN
      WHILE (j<16) & (Tracks[j].diameter#0) & (Tracks[j].diameter#2*Size) DO INC(j) END;
      IF j=16 THEN print('Too many track widths\n'); HALT(1) END;
      Tracks[j].diameter:=2*Size
    ELSE
      WHILE (j<16) & (Pins[j].diameter0#0) &
        ((Pins[j].diameter0#2*Size) OR (Vias[j].dril#ViasSize)) DO INC(j) END;
      IF (j=16) OR (ViasSize>15) THEN print('Unsupported drill table\n'); HALT(1) END;
      Pins[j].diameter0:=2*Size; Pins[j].diameter1:=2*Size;
      Vias[j].type:=j; Vias[j].dril:=ViasSize
    END;
    NextConductor
  END
END CollectTools;

DEFINITION MODULE Keyboard;
PROCEDURE ReadKey(): CHAR;
PROCEDURE PeekKey(): CHAR;
CONST up=200c; dw=201c; right=202c; left=203c;
      uppg=204c; dwpg=205c; home=206c; end=207c;
      delc=210c; insc=211c; newln=213c;
      cr=15c; lf=12c; space=40c; empty=0c;
VAR gold,silver,bronze,insln,delln,dupln,rtab,ltab,upswp,dwswp: CHAR;
END Keyboard.
